#!/usr/bin/env python3
"""Apply verified, minimal, idempotent patches to an apktool-decompiled G'Okeyboard tree.

Each patch corresponds to a concrete defect documented in AUDIT_REPORT.md.
Run via GitHub Actions right between `apktool d` and `apktool b`:

    python3 patches/apply_patches.py build/apktool_src
"""

from __future__ import annotations

import pathlib
import re
import sys


def read_text(path: pathlib.Path) -> str:
    return path.read_text(encoding="utf-8")


def write_text(path: pathlib.Path, content: str) -> None:
    path.write_text(content, encoding="utf-8")


def find_smali(root: pathlib.Path, rel_path: str) -> pathlib.Path | None:
    """Locate a smali file across smali/ and smali_classesN/ directories."""
    for d in sorted(root.glob("smali*")):
        candidate = d / rel_path
        if candidate.is_file():
            return candidate
    return None


def patch_strings_xml(root: pathlib.Path, log: list[str]) -> None:
    strings_xml = root / "res" / "values" / "strings.xml"
    if not strings_xml.is_file():
        log.append("[SKIP] res/values/strings.xml not found")
        return

    src = read_text(strings_xml)
    orig = src

    # Trim trailing spaces from app_name and title_activity_m while preserving apktool quoting
    src = re.sub(
        r'(<string name="app_name">"?[^"<]*?)[ \t]+("?</string>)',
        r"\1\2",
        src,
    )
    src = re.sub(
        r'(<string name="title_activity_m">"?[^"<]*?)[ \t]+("?</string>)',
        r"\1\2",
        src,
    )
    # Collapse extra spaces around G'Okeyboard in string/se while preserving quoting
    src = re.sub(
        r'(<string name="se">"?Please select G\\?\'Okeyboard)[ \t]{2,}(before configuring settings"?)</string>',
        r"\1 \2</string>",
        src,
    )
    # Fix typo "Toggle langauges" -> "Toggle languages"
    src = src.replace("Toggle langauges", "Toggle languages")

    if src != orig:
        write_text(strings_xml, src)
        log.append("[OK] res/values/strings.xml: trimmed trailing spaces & fixed 'Toggle languages' typo")
    else:
        log.append("[NOOP] res/values/strings.xml: already patched or pattern not matched")


def patch_drawable_bg(root: pathlib.Path, log: list[str]) -> None:
    bg_xml = root / "res" / "drawable" / "bg.xml"
    if not bg_xml.is_file():
        log.append("[SKIP] res/drawable/bg.xml not found")
        return

    src = read_text(bg_xml)
    orig = src
    src = re.sub(r"[ \t]*<border\b[^>]*/>\r?\n?", "", src)

    if src != orig:
        write_text(bg_xml, src)
        log.append("[OK] res/drawable/bg.xml: removed invalid <border> tag inside <shape>")
    else:
        log.append("[NOOP] res/drawable/bg.xml: already clean")


def patch_expandable_dictionary_volatile(root: pathlib.Path, log: list[str]) -> None:
    smali = find_smali(root, "kl/ime/oh/ExpandableDictionary.smali")
    if not smali:
        log.append("[SKIP] ExpandableDictionary.smali not found")
        return

    src = read_text(smali)
    if ".field private volatile mUpdatingDictionary:Z" in src:
        log.append("[NOOP] ExpandableDictionary.smali: mUpdatingDictionary already volatile")
        return

    new_src, count = re.subn(
        r"^(\.field private )mUpdatingDictionary:Z",
        r"\1volatile mUpdatingDictionary:Z",
        src,
        count=1,
        flags=re.M,
    )
    if count == 1:
        write_text(smali, new_src)
        log.append("[OK] ExpandableDictionary.smali: marked mUpdatingDictionary volatile")
    else:
        log.append("[WARN] ExpandableDictionary.smali: field pattern not matched")


def patch_notification_cancel_id(root: pathlib.Path, log: list[str]) -> None:
    smali = find_smali(root, "kl/ime/oh/M.smali")
    if not smali:
        log.append("[SKIP] M.smali not found")
        return

    src = read_text(smali)
    method_pat = re.compile(
        r"(\.method (?:public|private) static noti1\(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/content/Intent;\)V.*?\.end method)",
        re.S,
    )
    m = method_pat.search(src)
    if not m:
        log.append("[WARN] M.smali: noti1 method not found")
        return

    body = m.group(1)
    if "const/16 v1, 0xb" in body and "cancel(I)V" in body:
        log.append("[NOOP] M.smali: noti1 cancel ID already patched to 11 (0xb)")
        return

    new_body, count = re.subn(
        r"([ \t]*)(invoke-virtual \{(\w+), (\w+)\}, Landroid/app/NotificationManager;->cancel\(I\)V)",
        lambda mm: (
            f"{mm.group(1)}const/16 {mm.group(4)}, 0xb\n\n"
            f"{mm.group(1)}{mm.group(2)}"
        ),
        body,
        count=1,
    )
    if count == 1:
        # Ensure we use 0xb without breaking setOngoing(true) on the notify branch
        # (verified: cancel branch jumps immediately to return-void).
        new_src = src[: m.start()] + new_body + src[m.end() :]
        write_text(smali, new_src)
        log.append("[OK] M.smali: noti1 now cancels notification ID 11 (0xb) matching notify()")
    else:
        log.append("[WARN] M.smali: noti1 cancel call pattern not matched")


def patch_crashlog_filename(root: pathlib.Path, log: list[str]) -> None:
    smali = find_smali(root, "kl/ime/go/GOKSettingsUI.smali")
    if not smali:
        log.append("[SKIP] GOKSettingsUI.smali not found")
        return

    src = read_text(smali)
    orig = src
    for target in ('"crashlog_g\\\'okeyboard_"', '"crashlog_g\'okeyboard_"'):
        src = src.replace(target, '"crashlog_gokeyboard_"')
    if src != orig:
        write_text(smali, src)
        log.append("[OK] GOKSettingsUI.smali: sanitized apostrophe from crashlog filename")
    else:
        log.append("[NOOP] GOKSettingsUI.smali: crashlog filename already clean or not matched")


def patch_voice_register_receiver(root: pathlib.Path, log: list[str]) -> None:
    """Fix Android 14+ (API 34) SecurityException in VoiceRecognitionTrigger.register().

    Adds SDK_INT >= 33 guard to pass Context.RECEIVER_EXPORTED (0x2) when
    registering the system CONNECTIVITY_CHANGE broadcast receiver.
    """
    smali = find_smali(root, "kl/ime/voice/VoiceRecognitionTrigger.smali")
    if not smali:
        log.append("[SKIP] VoiceRecognitionTrigger.smali not found")
        return

    src = read_text(smali)
    method_pat = re.compile(
        r"(\.method public register\(Lkl/ime/voice/VoiceRecognitionTrigger\$Listener;\)V.*?\.end method)",
        re.S,
    )
    m = method_pat.search(src)
    if not m:
        log.append("[WARN] VoiceRecognitionTrigger.smali: register method not found")
        return

    body = m.group(1)
    if "registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)" in body:
        log.append("[NOOP] VoiceRecognitionTrigger.smali: register already patched for API 33+")
        return

    locals_m = re.search(r"^([ \t]*)\.locals (\d+)$", body, re.M)
    if not locals_m:
        log.append("[WARN] VoiceRecognitionTrigger.smali: .locals directive not found")
        return

    old_locals = int(locals_m.group(2))
    flag_reg = f"v{old_locals}"  # newly allocated local register

    inv_pat = re.compile(
        r"^([ \t]*)(invoke-virtual \{(\w+), (\w+), (\w+)\}, "
        r"Landroid/inputmethodservice/InputMethodService;->registerReceiver"
        r"\(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;\)Landroid/content/Intent;)$",
        re.M,
    )
    im = inv_pat.search(body)
    if not im:
        log.append("[WARN] VoiceRecognitionTrigger.smali: registerReceiver call pattern not matched")
        return

    indent, orig_call, r_svc, r_recv, r_filter = im.groups()
    if flag_reg in (r_svc, r_recv, r_filter):
        log.append("[WARN] VoiceRecognitionTrigger.smali: register collision avoided")
        return

    sdk_reg = f"v{old_locals}"
    tmp_reg = f"v{old_locals + 1}"
    replacement = (
        f"{indent}sget {sdk_reg}, Landroid/os/Build$VERSION;->SDK_INT:I\n\n"
        f"{indent}const/16 {tmp_reg}, 0x21\n\n"
        f"{indent}if-lt {sdk_reg}, {tmp_reg}, :cond_gok_legacy_reg\n\n"
        f"{indent}const/4 {tmp_reg}, 0x2\n\n"
        f"{indent}invoke-virtual {{{r_svc}, {r_recv}, {r_filter}, {tmp_reg}}}, "
        f"Landroid/inputmethodservice/InputMethodService;->registerReceiver"
        f"(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;\n\n"
        f"{indent}goto :goto_gok_reg_done\n\n"
        f"{indent}:cond_gok_legacy_reg\n"
        f"{indent}{orig_call}\n\n"
        f"{indent}:goto_gok_reg_done"
    )

    new_body = body[: im.start()] + replacement + body[im.end() :]
    new_body = re.sub(
        r"^([ \t]*)\.locals \d+$",
        rf"\1.locals {old_locals + 2}",
        new_body,
        count=1,
        flags=re.M,
    )

    # Guard against register index > 15 (invoke-virtual/range would be needed)
    if old_locals + 2 > 15:
        log.append("[WARN] VoiceRecognitionTrigger.smali: too many locals for non-range invoke")
        return

    new_src = src[: m.start()] + new_body + src[m.end() :]
    write_text(smali, new_src)
    log.append("[OK] VoiceRecognitionTrigger.smali: added API 33+ RECEIVER_EXPORTED flag to registerReceiver")


def patch_ime_unregister_guard(root: pathlib.Path, log: list[str]) -> None:
    """Guard I.onDestroy() unregisterReceiver against null/not-registered exceptions."""
    smali = find_smali(root, "kl/ime/oh/I.smali")
    if not smali:
        log.append("[SKIP] I.smali not found")
        return

    src = read_text(smali)
    method_pat = re.compile(r"(\.method public onDestroy\(\)V.*?\.end method)", re.S)
    m = method_pat.search(src)
    if not m:
        log.append("[WARN] I.smali: onDestroy method not found")
        return

    body = m.group(1)
    if ":try_start_gok_unreg" in body:
        log.append("[NOOP] I.smali: onDestroy unregisterReceiver already guarded")
        return

    unreg_pat = re.compile(
        r"^([ \t]*)(invoke-virtual \{(\w+), (\w+)\}, Lkl/ime/oh/I;->unregisterReceiver"
        r"\(Landroid/content/BroadcastReceiver;\)V)$",
        re.M,
    )
    um = unreg_pat.search(body)
    if not um:
        log.append("[WARN] I.smali: unregisterReceiver call not matched in onDestroy")
        return

    indent, orig_call, r_this, r_recv = um.groups()
    guarded = (
        f"{indent}:try_start_gok_unreg\n"
        f"{indent}if-eqz {r_recv}, :cond_gok_skip_unreg\n\n"
        f"{indent}{orig_call}\n"
        f"{indent}:cond_gok_skip_unreg\n"
        f"{indent}:try_end_gok_unreg\n"
        f"{indent}.catch Ljava/lang/IllegalArgumentException; {{:try_start_gok_unreg .. :try_end_gok_unreg}} :catch_gok_unreg\n\n"
        f"{indent}goto :goto_gok_after_unreg\n\n"
        f"{indent}:catch_gok_unreg\n"
        f"{indent}move-exception {r_recv}\n\n"
        f"{indent}:goto_gok_after_unreg"
    )

    new_body = body[: um.start()] + guarded + body[um.end() :]
    new_src = src[: m.start()] + new_body + src[m.end() :]
    write_text(smali, new_src)
    log.append("[OK] I.smali: guarded onDestroy unregisterReceiver against null/IllegalArgumentException")


def patch_ime_register_receiver(root: pathlib.Path, log: list[str]) -> None:
    """Add API 33+ RECEIVER_EXPORTED guard to I.onCreate() registerReceiver call."""
    smali = find_smali(root, "kl/ime/oh/I.smali")
    if not smali:
        return

    src = read_text(smali)
    method_pat = re.compile(r"(\.method public onCreate\(\)V.*?\.end method)", re.S)
    m = method_pat.search(src)
    if not m:
        log.append("[WARN] I.smali: onCreate method not found")
        return

    body = m.group(1)
    if "registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)" in body:
        log.append("[NOOP] I.smali: onCreate registerReceiver already patched for API 33+")
        return

    locals_m = re.search(r"^([ \t]*)\.locals (\d+)$", body, re.M)
    if not locals_m:
        log.append("[WARN] I.smali: .locals not found in onCreate")
        return

    old_locals = int(locals_m.group(2))
    if old_locals + 2 > 15:
        log.append("[WARN] I.smali: too many locals in onCreate for non-range invoke")
        return

    inv_pat = re.compile(
        r"^([ \t]*)(invoke-virtual \{(\w+), (\w+), (\w+)\}, "
        r"Lkl/ime/oh/I;->registerReceiver"
        r"\(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;\)Landroid/content/Intent;)$",
        re.M,
    )
    im = inv_pat.search(body)
    if not im:
        log.append("[WARN] I.smali: registerReceiver call not matched in onCreate")
        return

    indent, orig_call, r_this, r_recv, r_filter = im.groups()
    sdk_reg = f"v{old_locals}"
    tmp_reg = f"v{old_locals + 1}"
    replacement = (
        f"{indent}sget {sdk_reg}, Landroid/os/Build$VERSION;->SDK_INT:I\n\n"
        f"{indent}const/16 {tmp_reg}, 0x21\n\n"
        f"{indent}if-lt {sdk_reg}, {tmp_reg}, :cond_gok_i_legacy_reg\n\n"
        f"{indent}const/4 {tmp_reg}, 0x2\n\n"
        f"{indent}invoke-virtual {{{r_this}, {r_recv}, {r_filter}, {tmp_reg}}}, "
        f"Lkl/ime/oh/I;->registerReceiver"
        f"(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;\n\n"
        f"{indent}goto :goto_gok_i_reg_done\n\n"
        f"{indent}:cond_gok_i_legacy_reg\n"
        f"{indent}{orig_call}\n\n"
        f"{indent}:goto_gok_i_reg_done"
    )

    new_body = body[: im.start()] + replacement + body[im.end() :]
    new_body = re.sub(
        r"^([ \t]*)\.locals \d+$",
        rf"\1.locals {old_locals + 2}",
        new_body,
        count=1,
        flags=re.M,
    )
    new_src = src[: m.start()] + new_body + src[m.end() :]
    write_text(smali, new_src)
    log.append("[OK] I.smali: added API 33+ RECEIVER_EXPORTED flag to onCreate registerReceiver")


# ---------------------------------------------------------------------------
# P0 security/privacy patches (see AUDIT_REPORT.md §5-6, §10)
# ---------------------------------------------------------------------------

def _method_body(src: str, header: str) -> tuple[re.Match[str] | None, str]:
    m = re.search(r"(\.method [^\n]*" + re.escape(header) + r"[^\n]*\n.*?\.end method)", src, re.S)
    return (m, m.group(1)) if m else (None, "")


def _replace_method(src: str, header: str, new_body: str) -> str:
    m, _ = _method_body(src, header)
    if not m:
        raise ValueError(f"method not found: {header}")
    return src[: m.start()] + new_body + src[m.end() :]


def _sub_once(body: str, old: str, new: str, what: str) -> str:
    if body.count(old) != 1:
        raise ValueError(f"anchor count {body.count(old)} != 1 for {what}")
    return body.replace(old, new, 1)


_GOK_CLIP_HELPERS = '''

.method private static gokIsSensitiveClip(Landroid/content/ClipData;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :gok_sens_done

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :gok_sens_done

    :try_start_gok_sens
    invoke-virtual {p0}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v1

    if-eqz v1, :gok_sens_done

    invoke-virtual {v1}, Landroid/content/ClipDescription;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v1

    if-eqz v1, :gok_sens_done

    const-string v2, "android.content.extra.IS_SENSITIVE"

    invoke-virtual {v1, v2, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_gok_sens
    .catchall {:try_start_gok_sens .. :try_end_gok_sens} :gok_sens_catch

    :gok_sens_done
    return v0

    :gok_sens_catch
    move-exception v1

    const/4 v0, 0x0

    return v0
.end method

.method private static gokTrimClipboard(Lkl/ime/oh/CM;)V
    .locals 3

    if-eqz p0, :gok_trim_done

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    if-eqz v0, :gok_trim_done

    const/16 v2, 0x14

    :gok_trim_loop
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-le v1, v2, :gok_trim_sz

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    goto :gok_trim_loop

    :gok_trim_sz
    iget v1, p0, Lkl/ime/oh/CM;->sz:I

    if-le v1, v2, :gok_trim_done

    iput v2, p0, Lkl/ime/oh/CM;->sz:I

    :gok_trim_done
    return-void
.end method

.method public static gokDeleteClipboardTxt(Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :gok_del_done

    :try_start_gok_del
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :gok_del_internal

    new-instance v1, Ljava/io/File;

    const-string v2, "clipboard.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :gok_del_internal
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :gok_del_done

    new-instance v1, Ljava/io/File;

    const-string v2, "clipboard.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_gok_del
    .catchall {:try_start_gok_del .. :try_end_gok_del} :gok_del_catch

    :gok_del_done
    return-void

    :gok_del_catch
    move-exception v0

    return-void
.end method

.method private static gokNormalizeClipboardPrefs(Landroid/content/Context;)V
    .locals 4

    if-eqz p0, :gok_norm_done

    :try_start_gok_norm
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "modern_cb_unlimited"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v1, "modern_cb_limit"

    const/16 v2, 0x14

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-nez v3, :gok_norm_fix

    if-lez v2, :gok_norm_fix

    const/16 v3, 0x14

    if-le v2, v3, :gok_norm_done

    :gok_norm_fix
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "modern_cb_unlimited"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-lez v2, :gok_norm_set20

    const/16 v3, 0x14

    if-le v2, v3, :gok_norm_commit

    :gok_norm_set20
    const-string v1, "modern_cb_limit"

    const/16 v2, 0x14

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    :gok_norm_commit
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_gok_norm
    .catchall {:try_start_gok_norm .. :try_end_gok_norm} :gok_norm_catch

    :gok_norm_done
    return-void

    :gok_norm_catch
    move-exception v0

    return-void
.end method
'''


def patch_p01_clipboard(root: pathlib.Path, log: list[str]) -> None:
    """P0-1: cap history at 20, honour IS_SENSITIVE, single internal store.

    Clipboard history now lives only in the app-private greo_clipboard_store
    SharedPreferences (max 20, newest kept). The plaintext clipboard.txt in
    the external files dir is deleted and never recreated; sensitive clips
    (EXTRA_IS_SENSITIVE, API 33+) never enter history. Clearing removes both
    copies unconditionally.
    """
    smali = find_smali(root, "kl/ime/go/ModernKit.smali")
    if not smali:
        log.append("[SKIP] P0-1 ModernKit.smali not found")
        return
    src = read_text(smali)
    if "gokIsSensitiveClip" in src:
        log.append("[NOOP] P0-1 ModernKit.smali: clipboard already patched")
    else:
        try:
            # initClipboard
            _, body = _method_body(src, "initClipboard(Lkl/ime/oh/CM;Landroid/content/ClipboardManager;)V")
            body = _sub_once(body, "    const/4 v5, 0x1\n\n    if-eqz v0, :cond_8",
                "    const/4 v5, 0x1\n\n"
                "    invoke-static {v0}, Lkl/ime/go/ModernKit;->gokNormalizeClipboardPrefs(Landroid/content/Context;)V\n\n"
                "    invoke-static {v0}, Lkl/ime/go/ModernKit;->gokDeleteClipboardTxt(Landroid/content/Context;)V\n\n"
                "    if-eqz v0, :cond_8", "initClipboard normalize")
            body, n = re.subn(r"    :cond_5\n.*?    :cond_6\n", "    :cond_5\n    :cond_6\n", body, count=1, flags=re.S)
            if n != 1 or "readClipboardTxt" in body:
                raise ValueError("initClipboard txt branch not removed")
            body = _sub_once(body, "    :goto_3\n    const-string v0, \"modern_cb_unlimited\"",
                "    :goto_3\n"
                "    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokTrimClipboard(Lkl/ime/oh/CM;)V\n\n"
                "    const-string v0, \"modern_cb_unlimited\"", "initClipboard trim")
            body = _sub_once(body, "    if-eqz v0, :cond_7", "    goto :cond_7", "initClipboard unlimited")
            body = _sub_once(body,
                "    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I\n\n    move-result v6",
                "    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I\n\n    move-result v6\n\n"
                "    const/16 v7, 0x14\n\n"
                "    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I\n\n    move-result v6",
                "initClipboard clamp")
            body = _sub_once(body, "    const-string v7, \"modern_cb_limit\"\n\n    const/16 v8, 0x64",
                "    const-string v7, \"modern_cb_limit\"\n\n    const/16 v8, 0x14", "initClipboard default limit")
            body = _sub_once(body, "    :goto_6\n    if-eqz v3, :cond_c",
                "    :goto_6\n    if-eqz v3, :cond_c\n\n"
                "    invoke-static {v3}, Lkl/ime/go/ModernKit;->gokIsSensitiveClip(Landroid/content/ClipData;)Z\n\n"
                "    move-result v0\n\n"
                "    if-nez v0, :cond_c", "initClipboard sensitive")
            src = _replace_method(src, "initClipboard(Lkl/ime/oh/CM;Landroid/content/ClipboardManager;)V", body)

            # onClipboardUpdated
            _, body = _method_body(src, "onClipboardUpdated(Lkl/ime/oh/CM;Landroid/content/ClipboardManager;)V")
            body = _sub_once(body, "    :goto_3\n    if-eqz v2, :cond_6",
                "    :goto_3\n    const/4 v5, 0x0\n\n    if-eqz v2, :cond_6", "onClipboardUpdated unlimited")
            body = _sub_once(body,
                "    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I\n\n    move-result v3",
                "    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I\n\n    move-result v3\n\n"
                "    const/16 v6, 0x14\n\n"
                "    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I\n\n    move-result v3",
                "onClipboardUpdated clamp")
            if "const/16 v7, 0x64" in body:
                body = body.replace("const/16 v7, 0x64", "const/16 v7, 0x14", 1)
            body = _sub_once(body,
                "    move-result-object p1\n\n    .line 835\n    if-eqz p1, :cond_11",
                "    move-result-object p1\n\n    .line 835\n    if-eqz p1, :cond_11\n\n"
                "    invoke-static {p1}, Lkl/ime/go/ModernKit;->gokIsSensitiveClip(Landroid/content/ClipData;)Z\n\n"
                "    move-result v8\n\n"
                "    if-nez v8, :cond_11", "onClipboardUpdated sensitive")
            src = _replace_method(src, "onClipboardUpdated(Lkl/ime/oh/CM;Landroid/content/ClipboardManager;)V", body)

            # persistClipboardList
            _, body = _method_body(src, "persistClipboardList(Lkl/ime/oh/CM;)V")
            body = _sub_once(body, "    :cond_1\n    :try_start_0",
                "    :cond_1\n"
                "    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokTrimClipboard(Lkl/ime/oh/CM;)V\n\n"
                "    :try_start_0", "persist trim")
            body = _sub_once(body,
                "    check-cast v3, Landroid/content/ClipData;\n\n    .line 939\n    if-eqz v3, :cond_2",
                "    check-cast v3, Landroid/content/ClipData;\n\n    .line 939\n    if-eqz v3, :cond_2\n\n"
                "    invoke-static {v3}, Lkl/ime/go/ModernKit;->gokIsSensitiveClip(Landroid/content/ClipData;)Z\n\n"
                "    move-result v4\n\n"
                "    if-nez v4, :cond_2", "persist sensitive")
            body = _sub_once(body,
                "invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->writeClipboardTxtPreserving(Landroid/content/Context;Ljava/util/List;)V",
                "invoke-static {v0}, Lkl/ime/go/ModernKit;->gokDeleteClipboardTxt(Landroid/content/Context;)V",
                "persist no txt")
            src = _replace_method(src, "persistClipboardList(Lkl/ime/oh/CM;)V", body)

            # clearClipboardHistory: always delete the txt copy too
            _, body = _method_body(src, "clearClipboardHistory()V")
            old_clear = (
                "    invoke-static {v0}, Lkl/ime/go/ModernKit;->isKeepPermanentClipboard(Landroid/content/Context;)Z\n\n"
                "    move-result v1\n\n"
                "    if-nez v1, :cond_1\n\n"
                "    new-instance v1, Ljava/util/ArrayList;\n\n"
                "    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V\n\n"
                "    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->writeClipboardTxt(Landroid/content/Context;Ljava/util/List;)V")
            body = _sub_once(body, old_clear,
                "    invoke-static {v0}, Lkl/ime/go/ModernKit;->gokDeleteClipboardTxt(Landroid/content/Context;)V",
                "clear deletes txt")
            src = _replace_method(src, "clearClipboardHistory()V", body)

            # ensureStorageFiles: do not recreate clipboard.txt
            _, body = _method_body(src, "ensureStorageFiles(Landroid/content/Context;)V")
            body, n = re.subn(
                r"    :try_start_0\n    new-instance v0, Ljava/io/File;\n\n    const-string v1, \"clipboard\.txt\".*?    :cond_1\n",
                "    :try_start_0\n", body, count=1, flags=re.S)
            if n != 1 or "clipboard.txt" in body:
                raise ValueError("ensureStorageFiles clipboard.txt block not removed")
            src = _replace_method(src, "ensureStorageFiles(Landroid/content/Context;)V", body)

            # Stub the txt reader/writers entirely.
            src = _replace_method(src, "readClipboardTxt(Landroid/content/Context;)Ljava/util/List;",
                ".method public static readClipboardTxt(Landroid/content/Context;)Ljava/util/List;\n"
                "    .locals 1\n\n"
                "    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokDeleteClipboardTxt(Landroid/content/Context;)V\n\n"
                "    new-instance v0, Ljava/util/ArrayList;\n\n"
                "    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V\n\n"
                "    return-object v0\n"
                ".end method")
            for hdr in ("writeClipboardTxt(Landroid/content/Context;Ljava/util/List;)V",
                        "writeClipboardTxtPreserving(Landroid/content/Context;Ljava/util/List;)V"):
                src = _replace_method(src, hdr,
                    f".method private static {hdr}\n"
                    "    .locals 0\n\n"
                    "    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokDeleteClipboardTxt(Landroid/content/Context;)V\n\n"
                    "    return-void\n"
                    ".end method")

            src = src.rstrip() + "\n" + _GOK_CLIP_HELPERS
            write_text(smali, src)
            log.append("[OK] P0-1 ModernKit.smali: clipboard capped at 20, sensitive clips skipped, "
                       "clipboard.txt deleted/never written, clear removes all copies")
        except ValueError as exc:
            log.append(f"[WARN] P0-1 ModernKit.smali: {exc}")

    # ClipboardFilePage: stub the file writer/reader behind "Saved Copy History".
    page = find_smali(root, "kl/ime/go/ClipboardFilePage.smali")
    if not page:
        log.append("[SKIP] P0-1 ClipboardFilePage.smali not found")
    else:
        src = read_text(page)
        if "gokDeleteClipboardTxt" in src:
            log.append("[NOOP] P0-1 ClipboardFilePage.smali: already patched")
        else:
            try:
                src = _replace_method(src, "writeSections(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)V",
                    ".method private static writeSections(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)V\n"
                    "    .locals 0\n\n"
                    "    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokDeleteClipboardTxt(Landroid/content/Context;)V\n\n"
                    "    return-void\n"
                    ".end method")
                m, _ = _method_body(src, "readRawFile(Landroid/content/Context;)Ljava/lang/String;")
                if m:
                    header = m.group(1).split("\n", 1)[0]
                    src = _replace_method(src, "readRawFile(Landroid/content/Context;)Ljava/lang/String;",
                        header + "\n    .locals 1\n\n    const-string v0, \"\"\n\n    return-object v0\n.end method")
                write_text(page, src)
                log.append("[OK] P0-1 ClipboardFilePage.smali: clipboard.txt writer/reader stubbed")
            except ValueError as exc:
                log.append(f"[WARN] P0-1 ClipboardFilePage.smali: {exc}")

    # Defaults for fresh installs / reset.
    defaults = find_smali(root, "kl/ime/go/DefaultSettings.smali")
    if defaults:
        src = read_text(defaults)
        new = src.replace("__modern_cb_unlimited::true::B", "__modern_cb_unlimited::false::B")
        new = new.replace("__modern_cb_limit::500::I", "__modern_cb_limit::20::I")
        if new != src:
            write_text(defaults, new)
            log.append("[OK] P0-1 DefaultSettings.smali: unlimited=false, limit=20")
        else:
            log.append("[NOOP] P0-1 DefaultSettings.smali: defaults already patched")

    # Backup exclusion rules (cloud backup + device transfer).
    xml_dir = root / "res" / "xml"
    xml_dir.mkdir(parents=True, exist_ok=True)
    rules = {
        "backup_rules.xml": (
            '<?xml version="1.0" encoding="utf-8"?>\n'
            "<full-backup-content>\n"
            '    <exclude domain="sharedpref" path="greo_clipboard_store.xml"/>\n'
            '    <exclude domain="external" path="clipboard.txt"/>\n'
            "</full-backup-content>\n"),
        "data_extraction_rules.xml": (
            '<?xml version="1.0" encoding="utf-8"?>\n'
            "<data-extraction-rules>\n"
            "    <cloud-backup>\n"
            '        <exclude domain="sharedpref" path="greo_clipboard_store.xml"/>\n'
            '        <exclude domain="external" path="clipboard.txt"/>\n'
            "    </cloud-backup>\n"
            "    <device-transfer>\n"
            '        <exclude domain="sharedpref" path="greo_clipboard_store.xml"/>\n'
            '        <exclude domain="external" path="clipboard.txt"/>\n'
            "    </device-transfer>\n"
            "</data-extraction-rules>\n"),
    }
    for name, content in rules.items():
        path = xml_dir / name
        if path.is_file() and read_text(path) == content:
            log.append(f"[NOOP] P0-1 res/xml/{name}: already present")
        else:
            write_text(path, content)
            log.append(f"[OK] P0-1 res/xml/{name}: clipboard excluded from backup/transfer")

    manifest = root / "AndroidManifest.xml"
    if manifest.is_file():
        src = read_text(manifest)
        if "dataExtractionRules" in src and "fullBackupContent" in src:
            log.append("[NOOP] P0-1 AndroidManifest.xml: backup rules already referenced")
        else:
            new, n = re.subn(r'(<application\b[^>]*?android:allowBackup="true")',
                r'\1 android:dataExtractionRules="@xml/data_extraction_rules" '
                r'android:fullBackupContent="@xml/backup_rules"', src, count=1)
            if n == 1:
                write_text(manifest, new)
                log.append("[OK] P0-1 AndroidManifest.xml: dataExtractionRules + fullBackupContent added")
            else:
                log.append("[WARN] P0-1 AndroidManifest.xml: <application allowBackup> anchor not matched")


def patch_p02_handwriting_plugin(root: pathlib.Path, log: list[str]) -> None:
    """P0-2: load handwriting plugin code only from a same-signer package.

    Dropping CONTEXT_IGNORE_SECURITY makes the framework itself require the
    plugin certificate to match this app's; a fake klye.hanwriting signed by
    anyone else fails closed (SecurityException -> existing catchall ->
    loadHW() == false). NOTE: the original Honso-signed plugin will stop
    loading until it is re-signed with the G'Okeyboard key or its fingerprint
    is pinned here.
    """
    smali = find_smali(root, "kl/ime/oh/H.smali")
    if not smali:
        log.append("[SKIP] P0-2 H.smali not found")
        return
    src = read_text(smali)
    if "# P0-2:" in src:
        log.append("[NOOP] P0-2 H.smali: plugin signature check already patched")
        return
    try:
        _, body = _method_body(src, "loadHW()Z")
        # v4 must stay 3 (reused as array length/index below); flag goes in v5.
        body = _sub_once(body,
            "    const/4 v4, 0x3\n\n"
            "    invoke-virtual {v3, v0, v4}, Lkl/ime/oh/I;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;",
            "    const/4 v4, 0x3\n\n"
            "    # P0-2: INCLUDE_CODE (2) without IGNORE_SECURITY; framework requires same signer\n"
            "    const/4 v5, 0x2\n\n"
            "    invoke-virtual {v3, v0, v5}, Lkl/ime/oh/I;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;",
            "loadHW flag")
        src = _replace_method(src, "loadHW()Z", body)
        write_text(smali, src)
        log.append("[OK] P0-2 H.smali: handwriting plugin code only loads from same-signer package")
    except ValueError as exc:
        log.append(f"[WARN] P0-2 H.smali: {exc}")


def patch_p03_settings_import(root: pathlib.Path, log: list[str]) -> None:
    """P0-3: close external settings-import entry points; fix charAt(3) crash.

    IESet becomes non-exported and loses its BROWSABLE/EDIT intent filters,
    so no other app or web page can trigger a silent settings import or a
    layout/macro injection. Import from inside the app (Settings ->
    Import/Export, explicit intent) keeps working. A length/null guard
    before charAt(3) removes the okeyboard:x crash as defense in depth.
    """
    manifest = root / "AndroidManifest.xml"
    if not manifest.is_file():
        log.append("[SKIP] P0-3 AndroidManifest.xml not found")
    else:
        src = read_text(manifest)
        m = re.search(r'<activity\b[^>]*android:name="kl\.ime\.oh\.IESet"[^>]*>.*?</activity>', src, re.S)
        if not m:
            log.append("[WARN] P0-3 AndroidManifest.xml: IESet activity not found")
        else:
            block = m.group(0)
            if 'android:exported="false"' in block and 'android:scheme="okeyboard"' not in block:
                log.append("[NOOP] P0-3 AndroidManifest.xml: IESet already non-exported")
            else:
                new_block = block.replace('android:exported="true"', 'android:exported="false"', 1)
                # Drop every intent-filter except the internal kl.ime.oh.ie one.
                def _keep_filter(fm: re.Match[str]) -> str:
                    return fm.group(0) if "kl.ime.oh.ie" in fm.group(0) else ""
                new_block = re.sub(r"[ \t]*<intent-filter\b.*?</intent-filter>\n?", _keep_filter, new_block, flags=re.S)
                if "kl.ime.oh.ie" not in new_block:
                    log.append("[WARN] P0-3 AndroidManifest.xml: internal ie filter would be lost; skipped")
                else:
                    write_text(manifest, src[: m.start()] + new_block + src[m.end() :])
                    log.append("[OK] P0-3 AndroidManifest.xml: IESet exported=false, "
                               "BROWSABLE/EDIT import filters removed")

    smali = find_smali(root, "kl/ime/oh/IESet.smali")
    if not smali:
        log.append("[SKIP] P0-3 IESet.smali not found")
        return
    src = read_text(smali)
    if "# P0-3:" in src:
        log.append("[NOOP] P0-3 IESet.smali: charAt(3) guard already present")
        return
    try:
        _, body = _method_body(src, "hi(Landroid/content/Intent;)Z")
        body = _sub_once(body,
            "    move-object v4, p1\n\n    const/4 p1, 0x3",
            "    move-object v4, p1\n\n"
            "    # P0-3: length/null guard before charAt(3)\n"
            "    if-nez v4, :p03_nn\n\n"
            "    invoke-virtual {p0}, Lkl/ime/oh/IESet;->finish()V\n\n"
            "    return v2\n\n"
            "    :p03_nn\n"
            "    invoke-virtual {v4}, Ljava/lang/String;->length()I\n\n"
            "    move-result p1\n\n"
            "    const/4 v0, 0x4\n\n"
            "    if-ge p1, v0, :p03_len_ok\n\n"
            "    invoke-virtual {p0}, Lkl/ime/oh/IESet;->finish()V\n\n"
            "    return v2\n\n"
            "    :p03_len_ok\n"
            "    const/4 p1, 0x3",
            "charAt guard")
        src = _replace_method(src, "hi(Landroid/content/Intent;)Z", body)
        write_text(smali, src)
        log.append("[OK] P0-3 IESet.smali: charAt(3) length/null guard added")
    except ValueError as exc:
        log.append(f"[WARN] P0-3 IESet.smali: {exc}")


def patch_p04_native_fallback(root: pathlib.Path, log: list[str]) -> None:
    """P0-4: never System.exit on native load failure; degrade gracefully.

    If libjni_ime.so cannot load (non-arm64, 16 KB page size, ...), the
    keyboard stays alive without the main binary dictionary instead of the
    process exiting silently. All four native entry points are guarded.
    Extra ABIs cannot be produced from the existing .so.
    """
    smali = find_smali(root, "kl/ime/oh/BinaryDictionary.smali")
    if not smali:
        log.append("[SKIP] P0-4 BinaryDictionary.smali not found")
        return
    src = read_text(smali)
    if "nativeUnavailable" in src:
        log.append("[NOOP] P0-4 BinaryDictionary.smali: native fallback already patched")
    else:
        try:
            src = _sub_once(src, ".field private static sbuf:Ljava/nio/ByteBuffer;",
                ".field private static sbuf:Ljava/nio/ByteBuffer;\n\n.field static nativeUnavailable:Z",
                "nativeUnavailable field")
            _, body = _method_body(src, "<clinit>()V")
            body = _sub_once(body,
                "    const/4 v0, 0x0\n\n    .line 76\n    invoke-static {v0}, Ljava/lang/System;->exit(I)V",
                "    const/4 v0, 0x1\n\n"
                "    sput-boolean v0, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z",
                "clinit exit")
            src = _replace_method(src, "<clinit>()V", body)

            # Wrapper for the public native toAccentLess (JNI name is bound,
            # so the native method itself cannot be renamed).
            _, body = _method_body(src, "toAccentLess(I)I")
            wrapper = body + (
                "\n\n.method public static toAccentLessSafe(I)I\n"
                "    .locals 1\n\n"
                "    sget-boolean v0, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z\n\n"
                "    if-nez v0, :p04_fallback\n\n"
                "    invoke-static {p0}, Lkl/ime/oh/BinaryDictionary;->toAccentLess(I)I\n\n"
                "    move-result p0\n\n"
                "    :p04_fallback\n"
                "    return p0\n"
                ".end method")
            src = _replace_method(src, "toAccentLess(I)I", wrapper)

            _, body = _method_body(src, "getWords(I[IZLkl/ime/oh/Dictionary$WordCallback;I)I")
            body = _sub_once(body, "    .locals 15\n",
                "    .locals 15\n\n"
                "    sget-boolean v0, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z\n\n"
                "    if-eqz v0, :p04_gw_ok\n\n"
                "    const/4 v0, 0x0\n\n"
                "    return v0\n\n"
                "    :p04_gw_ok\n", "getWords guard")
            src = _replace_method(src, "getWords(I[IZLkl/ime/oh/Dictionary$WordCallback;I)I", body)

            _, body = _method_body(src, "getWords([Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;[I)V")
            body = _sub_once(body, "    .locals 20\n",
                "    .locals 20\n\n"
                "    sget-boolean v0, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z\n\n"
                "    if-eqz v0, :p04_gws_ok\n\n"
                "    return-void\n\n"
                "    :p04_gws_ok\n", "getWords(String[]) guard")
            src = _replace_method(src, "getWords([Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;[I)V", body)

            _, body = _method_body(src, "getFreq(Ljava/lang/CharSequence;)I")
            body = _sub_once(body, "    const/4 v1, -0x1\n",
                "    const/4 v1, -0x1\n\n"
                "    sget-boolean v2, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z\n\n"
                "    if-nez v2, :cond_3\n", "getFreq guard")
            src = _replace_method(src, "getFreq(Ljava/lang/CharSequence;)I", body)

            _, body = _method_body(src, "isValidWord(Ljava/lang/CharSequence;)Z")
            body = _sub_once(body, "    const/4 v1, 0x0\n",
                "    const/4 v1, 0x0\n\n"
                "    sget-boolean v2, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z\n\n"
                "    if-eqz v2, :p04_ivw_ok\n\n"
                "    const/4 v0, 0x1\n\n"
                "    return v0\n\n"
                "    :p04_ivw_ok\n", "isValidWord guard")
            src = _replace_method(src, "isValidWord(Ljava/lang/CharSequence;)Z", body)

            # Do not load the dictionary buffer when native is unavailable.
            _, body = _method_body(src, "<init>(Landroid/content/Context;[IIII)V")
            body = _sub_once(body,
                "    invoke-direct {p0, p1, p2, p4, p5}, Lkl/ime/oh/BinaryDictionary;->loadDictionary(Landroid/content/Context;[III)V",
                "    sget-boolean v0, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z\n\n"
                "    if-nez v0, :cond_1\n\n"
                "    invoke-direct {p0, p1, p2, p4, p5}, Lkl/ime/oh/BinaryDictionary;->loadDictionary(Landroid/content/Context;[III)V",
                "ctor loadDictionary guard")
            src = _replace_method(src, "<init>(Landroid/content/Context;[IIII)V", body)

            write_text(smali, src)
            log.append("[OK] P0-4 BinaryDictionary.smali: System.exit removed, native entry points guarded")
        except ValueError as exc:
            log.append(f"[WARN] P0-4 BinaryDictionary.smali: {exc}")
            return

    # Redirect toAccentLess call sites to the safe wrapper (not the definition).
    total = 0
    for rel in ("kl/ime/oh/ExpandableDictionary.smali", "kl/ime/oh/Suggest.smali",
                "kl/ime/oh/TT.smali", "kl/ime/oh/Zh.smali"):
        f = find_smali(root, rel)
        if not f:
            log.append(f"[WARN] P0-4 {rel} not found")
            continue
        src = read_text(f)
        new = src.replace("Lkl/ime/oh/BinaryDictionary;->toAccentLess(I)I",
                          "Lkl/ime/oh/BinaryDictionary;->toAccentLessSafe(I)I")
        total += src.count("Lkl/ime/oh/BinaryDictionary;->toAccentLess(I)I")
        if new != src:
            write_text(f, new)
    log.append(f"[OK] P0-4 toAccentLess call sites redirected to safe wrapper: {total} "
               "(0 on re-run is expected)")

    # User dictionary: keep the Java trie fallback when native is unavailable.
    ud = find_smali(root, "kl/ime/oh/UserDictionary.smali")
    if ud:
        src = read_text(ud)
        if "nativeUnavailable" in src:
            log.append("[NOOP] P0-4 UserDictionary.smali: already patched")
        else:
            try:
                _, body = _method_body(src, "loadDictionaryAsync()V")
                body = _sub_once(body, "    new-instance v1, Lkl/ime/oh/BinaryDictionary;",
                    "    sget-boolean v1, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z\n\n"
                    "    if-nez v1, :cond_2\n\n"
                    "    new-instance v1, Lkl/ime/oh/BinaryDictionary;",
                    "dicU2 guard")
                src = _replace_method(src, "loadDictionaryAsync()V", body)
                write_text(ud, src)
                log.append("[OK] P0-4 UserDictionary.smali: Java trie fallback kept when native unavailable")
            except ValueError as exc:
                log.append(f"[WARN] P0-4 UserDictionary.smali: {exc}")


def patch_p05_no_personalized_learning(root: pathlib.Path, log: list[str]) -> None:
    """P0-5: honour IME_FLAG_NO_PERSONALIZED_LEARNING and numeric passwords.

    A dedicated npl field gates word/next-word learning and disables
    prediction/suggestions in incognito-style fields, without the
    password-only side effects of pw (delete behaviour, auto-capital).
    Numeric password fields (inputType & 0xfff == 0x12) now set pw/pw1.
    """
    smali = find_smali(root, "kl/ime/oh/I.smali")
    if not smali:
        log.append("[SKIP] P0-5 I.smali not found")
        return
    src = read_text(smali)
    if "->npl:Z" in src:
        log.append("[NOOP] P0-5 I.smali: no-personalized-learning already patched")
        return
    try:
        src = _sub_once(src, ".field pw:Z\n", ".field pw:Z\n\n.field npl:Z\n", "npl field")

        _, body = _method_body(src, "osi(Landroid/view/inputmethod/EditorInfo;)V")
        # Reset npl alongside pw/pw1 (anchor: pw1 reset in the header block).
        body = _sub_once(body,
            "    iput-boolean v0, p0, Lkl/ime/oh/I;->pw1:Z\n",
            "    iput-boolean v0, p0, Lkl/ime/oh/I;->pw1:Z\n\n"
            "    iput-boolean v0, p0, Lkl/ime/oh/I;->npl:Z\n", "osi npl reset")
        # Capture imeOptions/inputType while p1 is still the EditorInfo.
        body = _sub_once(body,
            "    iput-boolean v1, p0, Lkl/ime/oh/I;->sc:Z\n",
            "    iput-boolean v1, p0, Lkl/ime/oh/I;->sc:Z\n\n"
            "    iget v2, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I\n\n"
            "    const v3, 0x1000000\n\n"
            "    and-int/2addr v2, v3\n\n"
            "    if-eqz v2, :p05_npl_done\n\n"
            "    iput-boolean v1, p0, Lkl/ime/oh/I;->npl:Z\n\n"
            "    :p05_npl_done\n"
            "    iget v2, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I\n\n"
            "    and-int/lit16 v2, v2, 0xfff\n\n"
            "    const/16 v3, 0x12\n\n"
            "    if-ne v2, v3, :p05_num_done\n\n"
            "    iput-boolean v1, p0, Lkl/ime/oh/I;->pw:Z\n\n"
            "    iput-boolean v1, p0, Lkl/ime/oh/I;->pw1:Z\n\n"
            "    :p05_num_done\n", "osi flag capture")
        # Apply at the common exit.
        body = _sub_once(body, "    :goto_1\n",
            "    :goto_1\n"
            "    iget-boolean v2, p0, Lkl/ime/oh/I;->npl:Z\n\n"
            "    iget-boolean v3, p0, Lkl/ime/oh/I;->pw:Z\n\n"
            "    or-int/2addr v2, v3\n\n"
            "    if-eqz v2, :p05_apply_done\n\n"
            "    const/4 v2, 0x0\n\n"
            "    iput-boolean v2, p0, Lkl/ime/oh/I;->ap:Z\n\n"
            "    iput-boolean v2, p0, Lkl/ime/oh/I;->ps:Z\n\n"
            "    iput-boolean v2, p0, Lkl/ime/oh/I;->sc:Z\n\n"
            "    :p05_apply_done\n", "osi apply")
        src = _replace_method(src, "osi(Landroid/view/inputmethod/EditorInfo;)V", body)

        _, body = _method_body(src, "addWordToDictionary(Ljava/lang/CharSequence;Z)V")
        body = _sub_once(body, "    .locals 3\n",
            "    .locals 3\n\n"
            "    iget-boolean v0, p0, Lkl/ime/oh/I;->npl:Z\n\n"
            "    if-nez v0, :p05_no_learn\n\n"
            "    iget-boolean v0, p0, Lkl/ime/oh/I;->pw:Z\n\n"
            "    if-eqz v0, :p05_learn_ok\n\n"
            "    :p05_no_learn\n"
            "    return-void\n\n"
            "    :p05_learn_ok\n", "addWordToDictionary gate")
        src = _replace_method(src, "addWordToDictionary(Ljava/lang/CharSequence;Z)V", body)

        _, body = _method_body(src, "prw(Ljava/lang/CharSequence;)V")
        body = _sub_once(body, "    .locals 8\n",
            "    .locals 8\n\n"
            "    iget-boolean v0, p0, Lkl/ime/oh/I;->npl:Z\n\n"
            "    if-nez v0, :p05_prw_block\n\n"
            "    iget-boolean v0, p0, Lkl/ime/oh/I;->pw:Z\n\n"
            "    if-eqz v0, :p05_prw_ok\n\n"
            "    :p05_prw_block\n"
            "    const/4 v0, 0x0\n\n"
            "    iput-object v0, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;\n\n"
            "    iput-object v0, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;\n\n"
            "    return-void\n\n"
            "    :p05_prw_ok\n", "prw gate")
        src = _replace_method(src, "prw(Ljava/lang/CharSequence;)V", body)

        write_text(smali, src)
        log.append("[OK] P0-5 I.smali: IME_FLAG_NO_PERSONALIZED_LEARNING honoured, "
                   "numeric password marked, learning gated")
    except ValueError as exc:
        log.append(f"[WARN] P0-5 I.smali: {exc}")



def patch_package_name_prerelease(root: pathlib.Path, log: list[str]) -> None:
    """Rename the app package go.okeyboard.alpha -> go.okeyboard.prerelease.

    Replaces only exact references to this app's own package, in both dotted
    (go.okeyboard.alpha) and slash (go/okeyboard/alpha) form, across the
    decoded text tree: AndroidManifest.xml (package attribute, provider
    authorities, custom permissions, intent actions, process names),
    res/**/*.xml (ime_method, prefs, backup rules), and smali string
    constants. In build 193 the only literal occurrence is the manifest
    package attribute; code reads its own package dynamically via
    getPackageName(), so it follows the rename automatically.

    Deliberately NOT changed:
    - klye.* plugin packages in <queries> and smali: those are other apps.
    - kl.ime.* class namespaces: Java package of the code, not the app id.
    - The word "alpha" elsewhere (opacity: setAlpha, alpha_key, ...).
    - versionName (2.0.1-alpha): a version label, not the package name.
    - original/ and binary assets/lib: apktool's pristine copies.

    Consequence: Android treats this as a brand-new app. It does not update
    the alpha install in place, app data/settings do not migrate, and the
    IME must be enabled again in system settings.
    """
    old_dotted, new_dotted = "go.okeyboard.alpha", "go.okeyboard.prerelease"
    old_slash, new_slash = "go/okeyboard/alpha", "go/okeyboard/prerelease"
    text_suffixes = {".xml", ".smali", ".yml", ".txt", ".json", ".properties"}
    skip_dirs = {"original", "lib", "assets", "unknown"}
    changed: list[str] = []
    total = 0
    already = False
    for path in sorted(root.rglob("*")):
        if not path.is_file() or path.suffix not in text_suffixes:
            continue
        if skip_dirs.intersection(path.relative_to(root).parts):
            continue
        try:
            src = read_text(path)
        except (UnicodeDecodeError, OSError):
            continue
        if new_dotted in src or new_slash in src:
            already = True
        count = src.count(old_dotted) + src.count(old_slash)
        if count:
            write_text(path, src.replace(old_dotted, new_dotted)
                                 .replace(old_slash, new_slash))
            changed.append(f"{path.relative_to(root)} x{count}")
            total += count
    if changed:
        log.append("[OK] package rename go.okeyboard.alpha -> "
                   f"go.okeyboard.prerelease ({total} reference(s): "
                   + ", ".join(changed) + ")")
    elif already:
        log.append("[NOOP] package already go.okeyboard.prerelease")
    else:
        log.append("[WARN] package rename: no go.okeyboard.alpha reference "
                   "found and prerelease not present")


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <apktool_decoded_dir>", file=sys.stderr)
        return 2

    root = pathlib.Path(sys.argv[1]).resolve()
    if not root.is_dir():
        print(f"Error: directory does not exist: {root}", file=sys.stderr)
        return 2

    log: list[str] = []
    patch_package_name_prerelease(root, log)
    patch_strings_xml(root, log)
    patch_drawable_bg(root, log)
    patch_expandable_dictionary_volatile(root, log)
    patch_notification_cancel_id(root, log)
    patch_crashlog_filename(root, log)
    patch_voice_register_receiver(root, log)
    patch_ime_register_receiver(root, log)
    patch_ime_unregister_guard(root, log)
    patch_p01_clipboard(root, log)
    patch_p02_handwriting_plugin(root, log)
    patch_p03_settings_import(root, log)
    patch_p04_native_fallback(root, log)
    patch_p05_no_personalized_learning(root, log)

    print("=== G'Okeyboard Patch Report ===")
    for entry in log:
        print(entry)

    warns = [l for l in log if l.startswith("[WARN]")]
    if warns:
        print(f"\nCompleted with {len(warns)} warning(s).", file=sys.stderr)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
