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

.method private static gokEffectiveClipboardLimit()I
    .locals 4

    # Default (unlimited off): hard cap 20. Only an explicit user choice of
    # "Limit Clipboard Tak Terbatas" (modern_cb_unlimited=true) lifts the cap,
    # to the app's own original 9999 ceiling. Never inferred from absence:
    # a missing key means off.
    const/16 v0, 0x14

    :try_start_gok_eff
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-nez v1, :gok_eff_ctx

    sget-object v1, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    :gok_eff_ctx
    if-eqz v1, :gok_eff_done

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "modern_cb_unlimited"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :gok_eff_limited

    const/16 v0, 0x270f

    goto :gok_eff_done

    :gok_eff_limited
    const-string v2, "modern_cb_limit"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :gok_eff_done

    if-le v1, v0, :gok_eff_use

    goto :gok_eff_done

    :gok_eff_use
    move v0, v1
    :try_end_gok_eff
    .catchall {:try_start_gok_eff .. :try_end_gok_eff} :gok_eff_catch

    :gok_eff_done
    return v0

    :gok_eff_catch
    move-exception v1

    const/16 v0, 0x14

    return v0
.end method

.method private static gokTrimClipboard(Lkl/ime/oh/CM;)V
    .locals 3

    if-eqz p0, :gok_trim_done

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    if-eqz v0, :gok_trim_done

    invoke-static {}, Lkl/ime/go/ModernKit;->gokEffectiveClipboardLimit()I

    move-result v2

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
    .locals 5

    # Seed safe defaults ONLY when a key is absent. An explicit user choice
    # (modern_cb_unlimited=true) must survive restart: the previous version
    # of this method rewrote it to false on every initClipboard, which made
    # the "Limit Clipboard Tak Terbatas" toggle impossible to keep on.
    if-eqz p0, :gok_norm_done

    :try_start_gok_norm
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "modern_cb_unlimited"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    const-string v1, "modern_cb_limit"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v2, :gok_norm_fix

    if-eqz v3, :gok_norm_fix

    goto :gok_norm_done

    :gok_norm_fix
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez v2, :gok_norm_limit

    const-string v1, "modern_cb_unlimited"

    const/4 v4, 0x0

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    :gok_norm_limit
    if-nez v3, :gok_norm_commit

    const-string v1, "modern_cb_limit"

    const/16 v4, 0x14

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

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
            # Honour an explicit unlimited=true (do not force cond_7); a
            # missing key defaults to false, and cm.sz is the effective
            # limit (20 when off, 9999 ceiling when the user turned it on).
            body = _sub_once(body,
                "    const-string v0, \"modern_cb_unlimited\"\n\n"
                "    invoke-interface {v6, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z",
                "    const-string v0, \"modern_cb_unlimited\"\n\n"
                "    const/4 v7, 0x0\n\n"
                "    invoke-interface {v6, v0, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z",
                "initClipboard unlimited default off")
            body = _sub_once(body,
                "    :cond_7\n    iput v6, p0, Lkl/ime/oh/CM;->sz:I",
                "    :cond_7\n"
                "    invoke-static {}, Lkl/ime/go/ModernKit;->gokEffectiveClipboardLimit()I\n\n"
                "    move-result v6\n\n"
                "    iput v6, p0, Lkl/ime/oh/CM;->sz:I",
                "initClipboard effective limit")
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
            # Honour explicit unlimited=true; missing key / no prefs = off.
            body = _sub_once(body,
                "    const-string v5, \"modern_cb_unlimited\"\n\n"
                "    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z",
                "    const-string v5, \"modern_cb_unlimited\"\n\n"
                "    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z",
                "onClipboardUpdated unlimited default off")
            body = _sub_once(body,
                "    :cond_5\n    :goto_2\n    const/4 v5, 0x1",
                "    :cond_5\n    :goto_2\n    const/4 v5, 0x0",
                "onClipboardUpdated no-prefs off")
            body = _sub_once(body,
                "    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I\n\n    move-result v3",
                "    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I\n\n    move-result v3\n\n"
                "    if-eqz v5, :gok_upd_capped\n\n"
                "    const/16 v3, 0x270f\n\n"
                "    goto :gok_upd_max_done\n\n"
                "    :gok_upd_capped\n"
                "    const/16 v6, 0x14\n\n"
                "    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I\n\n"
                "    move-result v3\n\n"
                "    :gok_upd_max_done",
                "onClipboardUpdated effective max")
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
            log.append("[OK] P0-1 ModernKit.smali: clipboard capped at 20 unless user enabled unlimited, sensitive clips skipped, "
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
    if "# P0-2:" in src or "# P1-7:" in src:
        log.append("[NOOP] P0-2 H.smali: plugin signature check already patched (see P1-7 pin)")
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

def patch_password_setting_respect(root: pathlib.Path, log: list[str]) -> None:
    """Password fields follow the in-app I.pw setting; learning never records.

    Legacy option: prefs.xml CheckBoxPreference key "I.pw", title @string/pw
    ("Password"), summary @string/pw_ ("Keep prediction on for password
    field"), defaultValue=false; read by S into I.pwp (companion I.pwlm /
    "Show Password" caps displayed candidate length via pw1). Text/web/
    visible password variations already honoured pwp for the suggestion bar
    (sc), but P0-5 forced numeric password (0x12) to pw=true/sc=false
    regardless of the setting, and the learning gates keyed on pw, so with
    the option ON a text password could still be learned (pw=false).
    Fix: numeric password mirrors text password (pw1 always, pw only when
    the option is OFF, sc restored at the common exit when ON unless
    IME_FLAG_NO_PERSONALIZED_LEARNING), and learning gates key on pw1 so no
    password field is ever learned, option on or off.
    """
    smali = find_smali(root, "kl/ime/oh/I.smali")
    if not smali:
        log.append("[SKIP] password-setting I.smali not found")
        return
    src = read_text(smali)
    if "pwpw_apply" in src:
        log.append("[NOOP] password-setting I.smali: already patched")
        return
    if "->npl:Z" not in src:
        log.append("[WARN] password-setting I.smali: P0-5 not applied first")
        return
    try:
        src = _sub_once(src, ".field npl:Z\n",
                        ".field npl:Z\n\n.field pwn:Z\n", "pwn field")

        _, body = _method_body(src, "osi(Landroid/view/inputmethod/EditorInfo;)V")
        body = _sub_once(body,
            "    iput-boolean v0, p0, Lkl/ime/oh/I;->npl:Z\n",
            "    iput-boolean v0, p0, Lkl/ime/oh/I;->npl:Z\n\n"
            "    iput-boolean v0, p0, Lkl/ime/oh/I;->pwn:Z\n", "osi pwn reset")
        # Numeric password: pw1/pwn always; pw only when I.pw option is off.
        body = _sub_once(body,
            "    if-ne v2, v3, :p05_num_done\n\n"
            "    iput-boolean v1, p0, Lkl/ime/oh/I;->pw:Z\n\n"
            "    iput-boolean v1, p0, Lkl/ime/oh/I;->pw1:Z\n\n"
            "    :p05_num_done\n",
            "    if-ne v2, v3, :p05_num_done\n\n"
            "    iput-boolean v1, p0, Lkl/ime/oh/I;->pw1:Z\n\n"
            "    iput-boolean v1, p0, Lkl/ime/oh/I;->pwn:Z\n\n"
            "    iget-boolean v2, p0, Lkl/ime/oh/I;->pwp:Z\n\n"
            "    if-nez v2, :p05_num_done\n\n"
            "    iput-boolean v1, p0, Lkl/ime/oh/I;->pw:Z\n\n"
            "    :p05_num_done\n", "osi numeric password setting")
        # Common exit: numeric password + option on + no NPL flag restores
        # the suggestion bar (numeric path cleared sc); otherwise P0-5 apply.
        body = _sub_once(body,
            "    :goto_1\n"
            "    iget-boolean v2, p0, Lkl/ime/oh/I;->npl:Z\n",
            "    :goto_1\n"
            "    iget-boolean v2, p0, Lkl/ime/oh/I;->pwn:Z\n\n"
            "    if-eqz v2, :pwpw_apply\n\n"
            "    iget-boolean v2, p0, Lkl/ime/oh/I;->pwp:Z\n\n"
            "    if-eqz v2, :pwpw_apply\n\n"
            "    iget-boolean v2, p0, Lkl/ime/oh/I;->npl:Z\n\n"
            "    if-nez v2, :pwpw_apply\n\n"
            "    const/4 v2, 0x0\n\n"
            "    iput-boolean v2, p0, Lkl/ime/oh/I;->ap:Z\n\n"
            "    iput-boolean v2, p0, Lkl/ime/oh/I;->ps:Z\n\n"
            "    iput-boolean v2, p0, Lkl/ime/oh/I;->ac:Z\n\n"
            "    const/4 v2, 0x1\n\n"
            "    iput-boolean v2, p0, Lkl/ime/oh/I;->sc:Z\n\n"
            "    goto :p05_apply_done\n\n"
            "    :pwpw_apply\n"
            "    iget-boolean v2, p0, Lkl/ime/oh/I;->npl:Z\n", "osi exit setting")
        src = _replace_method(src, "osi(Landroid/view/inputmethod/EditorInfo;)V", body)

        # Learning gates: key on pw1 (any password field), not pw.
        _, body = _method_body(src, "addWordToDictionary(Ljava/lang/CharSequence;Z)V")
        body = _sub_once(body,
            "    iget-boolean v0, p0, Lkl/ime/oh/I;->pw:Z\n\n"
            "    if-eqz v0, :p05_learn_ok\n",
            "    iget-boolean v0, p0, Lkl/ime/oh/I;->pw1:Z\n\n"
            "    if-eqz v0, :p05_learn_ok\n", "addWordToDictionary pw1 gate")
        src = _replace_method(src, "addWordToDictionary(Ljava/lang/CharSequence;Z)V", body)

        _, body = _method_body(src, "prw(Ljava/lang/CharSequence;)V")
        body = _sub_once(body,
            "    iget-boolean v0, p0, Lkl/ime/oh/I;->pw:Z\n\n"
            "    if-eqz v0, :p05_prw_ok\n",
            "    iget-boolean v0, p0, Lkl/ime/oh/I;->pw1:Z\n\n"
            "    if-eqz v0, :p05_prw_ok\n", "prw pw1 gate")
        src = _replace_method(src, "prw(Ljava/lang/CharSequence;)V", body)

        write_text(smali, src)
        log.append("[OK] password-setting I.smali: I.pw option honoured for "
                   "text+numeric password, learning gated on pw1")
    except ValueError as exc:
        log.append(f"[WARN] password-setting I.smali: {exc}")


# ---------------------------------------------------------------------------
# P1 batch pertama (see AUDIT_REPORT.md §3.2, §3.4, §5.5, §5.6, §6.3, §6.6)
# ---------------------------------------------------------------------------

def patch_p11_ime_subtype(root: pathlib.Path, log: list[str]) -> None:
    """P1-1: declare an Indonesian keyboard subtype in ime_method.xml.

    Evidence: DefaultSettings ships lc::in as the default language code and
    the UI/layouts are Latin/QWERTY. Only this one subtype is declared; the
    many klye.plugin.* dictionary languages are managed internally by the
    app and are not claimed as system subtypes. in_ID is the legacy locale
    form Android expects in imeSubtypeLocale; languageTag carries BCP-47.
    """
    path = root / "res" / "xml" / "ime_method.xml"
    if not path.is_file():
        log.append("[SKIP] P1-1 res/xml/ime_method.xml not found")
        return
    src = read_text(path)
    if "imeSubtypeLocale" in src:
        log.append("[NOOP] P1-1 ime_method.xml: subtype already declared")
        return
    new = (
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<input-method xmlns:android="http://schemas.android.com/apk/res/android"\n'
        '    android:isDefault="true"\n'
        '    android:settingsActivity="kl.ime.oh.SA"\n'
        '    android:supportsInlineSuggestions="true">\n'
        '    <subtype\n'
        '        android:label="@string/app_name"\n'
        '        android:icon="@drawable/ic_launcher"\n'
        '        android:imeSubtypeLocale="in_ID"\n'
        '        android:languageTag="id-ID"\n'
        '        android:imeSubtypeMode="keyboard" />\n'
        '</input-method>\n'
    )
    write_text(path, new)
    log.append("[OK] P1-1 ime_method.xml: Indonesian (in_ID/id-ID) keyboard subtype declared")


def patch_p12_exported_launcher(root: pathlib.Path, log: list[str]) -> None:
    """P1-2: only the launcher (M) and IME service (I) stay exported.

    BQS/VO/SP are started with explicit intents from inside the app;
    IEAT/IEUD/IENW with implicit intents from GOKSettingsUI in the same app,
    which Android still resolves for non-exported activities of the same
    uid. Their LAUNCHER categories (extra launcher icons) are removed; the
    internal action filters are kept. SA was already non-exported and IESet
    was closed by P0-3.
    """
    manifest = root / "AndroidManifest.xml"
    if not manifest.is_file():
        log.append("[SKIP] P1-2 AndroidManifest.xml not found")
        return
    src = read_text(manifest)
    changed = []
    for name in ("BQS", "VO", "SP", "IESet", "IEAT", "IEUD", "IENW"):
        m = re.search(r'<activity\b[^>]*android:name="kl\.ime\.oh\.' + name + r'"[^>]*>.*?</activity>',
                      src, re.S)
        if not m:
            log.append(f"[WARN] P1-2 AndroidManifest.xml: {name} activity not found")
            continue
        block = m.group(0)
        new_block = block.replace('android:exported="true"', 'android:exported="false"', 1)
        new_block = re.sub(r'[ \t]*<category android:name="android\.intent\.category\.LAUNCHER" ?/>\n?',
                           "", new_block)
        if new_block != block:
            src = src[: m.start()] + new_block + src[m.end() :]
            changed.append(name)
    if changed:
        write_text(manifest, src)
        log.append("[OK] P1-2 AndroidManifest.xml: non-exported + launcher icon removed: "
                   + ", ".join(changed))
    else:
        log.append("[NOOP] P1-2 AndroidManifest.xml: exported/launcher already tidied")


def patch_p13_lifecycle_guards(root: pathlib.Path, log: list[str]) -> None:
    """P1-3: lifecycle crash guards (audit §6.3, §5.6).

    - I.onDestroy releases the shake sensor (ss0) and null-guards S.s
      (unregisterReceiver was already guarded by an earlier patch).
    - ss0/ss1 use `this` instead of the static M.i and null-guard the
      SensorManager / default sensor.
    - I$3.onSensorChanged guards values length and M.i/M.i.t null.
    - gxt()/gst() return null when InputConnection is gone; rctd() guards
      null extracted text / textBeforeCursor.
    - onStartInputView voice-result tail guards VO.r length and pn nulls.
    - SP.onPause null-guards M.v.
    """
    smali = find_smali(root, "kl/ime/oh/I.smali")
    if not smali:
        log.append("[SKIP] P1-3 I.smali not found")
        return
    src = read_text(smali)
    if "# P1-3:" in src:
        log.append("[NOOP] P1-3 I.smali: lifecycle guards already present")
    else:
        try:
            _, body = _method_body(src, "onDestroy()V")
            body = _sub_once(body,
                "    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V\n",
                "    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V\n\n"
                "    # P1-3: release shake sensor + null-guard static state\n"
                "    :try_start_p13_ss\n"
                "    invoke-direct {p0}, Lkl/ime/oh/I;->ss0()V\n"
                "    :try_end_p13_ss\n"
                "    .catchall {:try_start_p13_ss .. :try_end_p13_ss} :catch_p13_ss\n\n"
                "    goto :goto_p13_ss\n\n"
                "    :catch_p13_ss\n"
                "    move-exception v0\n\n"
                "    :goto_p13_ss\n", "onDestroy ss0")
            body = _sub_once(body,
                "    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;\n\n"
                "    invoke-virtual {v0}, Lkl/ime/oh/S;->s()V",
                "    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;\n\n"
                "    if-eqz v0, :cond_p13_s\n\n"
                "    invoke-virtual {v0}, Lkl/ime/oh/S;->s()V\n\n"
                "    :cond_p13_s", "onDestroy S.s guard")
            src = _replace_method(src, "onDestroy()V", body)

            for hdr in ("ss0()V", "ss1()V"):
                _, body = _method_body(src, hdr)
                body = _sub_once(body,
                    "    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;\n",
                    "    move-object v0, p0\n", hdr + " this")
                body = _sub_once(body,
                    "    check-cast v0, Landroid/hardware/SensorManager;\n",
                    "    check-cast v0, Landroid/hardware/SensorManager;\n\n"
                    "    if-eqz v0, :cond_0\n", hdr + " sensor manager guard")
                if hdr == "ss1()V":
                    body = _sub_once(body,
                        "    move-result-object v2\n\n    const/4 v3, 0x3",
                        "    move-result-object v2\n\n"
                        "    if-eqz v2, :cond_0\n\n"
                        "    const/4 v3, 0x3", "ss1 sensor guard")
                src = _replace_method(src, hdr, body)

            _, body = _method_body(src, "gxt()Landroid/view/inputmethod/ExtractedText;")
            body = _sub_once(body, "    .locals 3\n",
                "    .locals 3\n\n"
                "    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;\n\n"
                "    if-nez v0, :p13_gxt_ok\n\n"
                "    const/4 v0, 0x0\n\n"
                "    return-object v0\n\n"
                "    :p13_gxt_ok\n"
                "    iget-object v0, p0, Lkl/ime/oh/I;->etr:Landroid/view/inputmethod/ExtractedTextRequest;\n\n"
                "    if-nez v0, :p13_gxt_ok2\n\n"
                "    const/4 v0, 0x0\n\n"
                "    return-object v0\n\n"
                "    :p13_gxt_ok2\n", "gxt guard")
            src = _replace_method(src, "gxt()Landroid/view/inputmethod/ExtractedText;", body)

            _, body = _method_body(src, "gst()Ljava/lang/CharSequence;")
            body = _sub_once(body,
                "    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;\n\n"
                "    const/4 v1, 0x0",
                "    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;\n\n"
                "    if-nez v0, :p13_gst_ok\n\n"
                "    const/4 v0, 0x0\n\n"
                "    return-object v0\n\n"
                "    :p13_gst_ok\n"
                "    const/4 v1, 0x0", "gst guard")
            src = _replace_method(src, "gst()Ljava/lang/CharSequence;", body)

            _, body = _method_body(src, "rctd(Z)B")
            body = _sub_once(body,
                "    iget-object v4, v2, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;\n",
                "    iget-object v4, v2, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;\n\n"
                "    if-eqz v4, :cond_c\n", "rctd text guard")
            body = _sub_once(body,
                "    move-result-object v2\n\n    .line 1794\n"
                "    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I",
                "    move-result-object v2\n\n"
                "    if-eqz v2, :cond_d\n\n"
                "    .line 1794\n"
                "    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I",
                "rctd beforeCursor guard")
            src = _replace_method(src, "rctd(Z)B", body)

            # Voice-result tail of onStartInputView (outside its try-catch).
            _, body = _method_body(src, "onStartInputView(Landroid/view/inputmethod/EditorInfo;Z)V")
            body = _sub_once(body,
                "    sget-object p1, Lkl/ime/oh/VO;->r:[Ljava/lang/String;\n\n"
                "    if-eqz p1, :cond_6\n\n"
                "    iget-object p1, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;\n",
                "    sget-object p1, Lkl/ime/oh/VO;->r:[Ljava/lang/String;\n\n"
                "    if-eqz p1, :cond_6\n\n"
                "    array-length p1, p1\n\n"
                "    if-eqz p1, :cond_6\n\n"
                "    sget-object p1, Lkl/ime/oh/VO;->pn:Ljava/lang/String;\n\n"
                "    if-eqz p1, :cond_6\n\n"
                "    iget-object p1, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;\n\n"
                "    if-eqz p1, :cond_6\n", "voice result guard")
            src = _replace_method(src, "onStartInputView(Landroid/view/inputmethod/EditorInfo;Z)V", body)

            write_text(smali, src)
            log.append("[OK] P1-3 I.smali: onDestroy sensor release, sensor/InputConnection/voice guards")
        except ValueError as exc:
            log.append(f"[WARN] P1-3 I.smali: {exc}")

    sensor = find_smali(root, "kl/ime/oh/I$3.smali")
    if sensor:
        src = read_text(sensor)
        if "# P1-3:" in src:
            log.append("[NOOP] P1-3 I$3.smali: sensor guards already present")
        else:
            try:
                _, body = _method_body(src, "onSensorChanged(Landroid/hardware/SensorEvent;)V")
                body = _sub_once(body, "    .locals 3\n",
                    "    .locals 3\n\n"
                    "    # P1-3: guard event values and static IME state\n"
                    "    if-eqz p1, :p13_sens_ret\n\n"
                    "    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F\n\n"
                    "    if-eqz v0, :p13_sens_ret\n\n"
                    "    array-length v0, v0\n\n"
                    "    const/4 v1, 0x2\n\n"
                    "    if-ge v0, v1, :p13_sens_ok\n\n"
                    "    :p13_sens_ret\n"
                    "    return-void\n\n"
                    "    :p13_sens_ok\n", "onSensorChanged values guard")
                body = _sub_once(body,
                    "    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;\n\n"
                    "    iget-object p1, p1, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;\n\n"
                    "    invoke-virtual {p1}, Lkl/ime/oh/I$T;->vo()V",
                    "    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;\n\n"
                    "    if-eqz p1, :cond_1\n\n"
                    "    iget-object p1, p1, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;\n\n"
                    "    if-eqz p1, :cond_1\n\n"
                    "    invoke-virtual {p1}, Lkl/ime/oh/I$T;->vo()V",
                    "onSensorChanged state guard")
                src = _replace_method(src, "onSensorChanged(Landroid/hardware/SensorEvent;)V", body)
                write_text(sensor, src)
                log.append("[OK] P1-3 I$3.smali: sensor event/state null guards")
            except ValueError as exc:
                log.append(f"[WARN] P1-3 I$3.smali: {exc}")

    sp = find_smali(root, "kl/ime/oh/SP.smali")
    if sp:
        src = read_text(sp)
        if "# P1-3:" in src:
            log.append("[NOOP] P1-3 SP.smali: onPause guard already present")
        else:
            try:
                _, body = _method_body(src, "onPause()V")
                body = _sub_once(body,
                    "    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;\n\n"
                    "    invoke-virtual {v0}, Lkl/ime/oh/V;->ss()V",
                    "    # P1-3: IME view may not exist yet\n"
                    "    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;\n\n"
                    "    if-eqz v0, :cond_p13_sp\n\n"
                    "    invoke-virtual {v0}, Lkl/ime/oh/V;->ss()V\n\n"
                    "    :cond_p13_sp", "SP.onPause guard")
                src = _replace_method(src, "onPause()V", body)
                write_text(sp, src)
                log.append("[OK] P1-3 SP.smali: onPause null-guards M.v")
            except ValueError as exc:
                log.append(f"[WARN] P1-3 SP.smali: {exc}")


_GOK_NOTIF_HELPER = '''

.method static gokRequestNotificationPermission(Landroid/app/Activity;)V
    .locals 3

    # P1-4: POST_NOTIFICATIONS runtime request (API 33+), launcher only
    if-eqz p0, :p14_req_done

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :p14_req_done

    :try_start_p14_req
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :p14_req_done

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/16 v0, 0x193

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_p14_req
    .catchall {:try_start_p14_req .. :try_end_p14_req} :catch_p14_req

    :p14_req_done
    return-void

    :catch_p14_req
    move-exception v0

    return-void
.end method
'''


def patch_p14_notifications(root: pathlib.Path, log: list[str]) -> None:
    """P1-4: NotificationChannel + POST_NOTIFICATIONS so notifications show.

    M.noti1() is the update/error feedback path. On targetSdk 34 it needs a
    channel (API 26+) and the runtime permission (API 33+); without both,
    notify() is silently dropped. The permission is therefore added to the
    manifest and requested once from the launcher activity M.onCreate --
    never from the IME service. Denial simply keeps notifications off.
    """
    manifest = root / "AndroidManifest.xml"
    if manifest.is_file():
        src = read_text(manifest)
        if "POST_NOTIFICATIONS" in src:
            log.append("[NOOP] P1-4 AndroidManifest.xml: POST_NOTIFICATIONS already declared")
        else:
            new, n = re.subn(r'(<uses-permission android:name="android\.permission\.VIBRATE" ?/>)',
                r'\1\n    <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />',
                src, count=1)
            if n == 1:
                write_text(manifest, new)
                log.append("[OK] P1-4 AndroidManifest.xml: POST_NOTIFICATIONS permission added")
            else:
                log.append("[WARN] P1-4 AndroidManifest.xml: VIBRATE permission anchor not matched")

    smali = find_smali(root, "kl/ime/oh/M.smali")
    if not smali:
        log.append("[SKIP] P1-4 M.smali not found")
        return
    src = read_text(smali)
    if "gokRequestNotificationPermission" in src:
        log.append("[NOOP] P1-4 M.smali: channel + permission request already present")
        return
    try:
        _, body = _method_body(src, "noti1(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/content/Intent;)V")
        body = _sub_once(body, "    .locals 4\n", "    .locals 7\n", "noti1 locals")
        body = _sub_once(body,
            "    new-instance v2, Landroid/app/Notification$Builder;\n\n"
            "    invoke-direct {v2, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V",
            "    # P1-4: create channel (API 26+) and build with it\n"
            "    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I\n\n"
            "    const/16 v5, 0x1a\n\n"
            "    if-lt v4, v5, :p14_legacy_builder\n\n"
            "    new-instance v4, Landroid/app/NotificationChannel;\n\n"
            "    const-string v5, \"gokeyboard\"\n\n"
            "    sget v6, Lkl/ime/oh/R$string;->app_name:I\n\n"
            "    invoke-virtual {p0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;\n\n"
            "    move-result-object v6\n\n"
            "    const/4 v3, 0x3\n\n"
            "    invoke-direct {v4, v5, v6, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V\n\n"
            "    invoke-virtual {v0, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V\n\n"
            "    new-instance v2, Landroid/app/Notification$Builder;\n\n"
            "    invoke-direct {v2, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V\n\n"
            "    goto :p14_builder_done\n\n"
            "    :p14_legacy_builder\n"
            "    new-instance v2, Landroid/app/Notification$Builder;\n\n"
            "    invoke-direct {v2, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V\n\n"
            "    :p14_builder_done", "noti1 channel")
        src = _replace_method(src, "noti1(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/content/Intent;)V", body)

        _, body = _method_body(src, "onCreate(Landroid/os/Bundle;)V")
        body = _sub_once(body,
            "    invoke-static {p0}, Lkl/ime/go/ModernKit;->setupModernHome(Landroid/app/Activity;)V\n\n"
            "    return-void",
            "    invoke-static {p0}, Lkl/ime/go/ModernKit;->setupModernHome(Landroid/app/Activity;)V\n\n"
            "    invoke-static {p0}, Lkl/ime/oh/M;->gokRequestNotificationPermission(Landroid/app/Activity;)V\n\n"
            "    return-void", "M.onCreate permission request")
        src = _replace_method(src, "onCreate(Landroid/os/Bundle;)V", body)

        src = src.rstrip() + "\n" + _GOK_NOTIF_HELPER
        write_text(smali, src)
        log.append("[OK] P1-4 M.smali: NotificationChannel 'gokeyboard' + POST_NOTIFICATIONS request in launcher")
    except ValueError as exc:
        log.append(f"[WARN] P1-4 M.smali: {exc}")


def patch_p15_logging(root: pathlib.Path, log: list[str]) -> None:
    """P1-5: production logging off by default and off the hot path.

    - M.d (the Log.v gate) no longer defaults to true in <clinit>; there is
      no user switch for it, so verbose logcat logging is simply off.
    - shouldRecordLog() defaults modern_log_crash_only to true when the key
      is missing, matching DefaultSettings (was: record everything).
    - writeLogLine() now delegates to the existing async executor
      (GOKSettingsUI.runAsyncLog); the real file writer becomes
      writeLogLineSync(), which was an empty stub, so the async path
      actually writes instead of dropping lines. Crash-path callers that
      need the line on disk before process death keep using the sync writer
      through the executor queue ordering.
    """
    m = find_smali(root, "kl/ime/oh/M.smali")
    if m:
        src = read_text(m)
        if "# P1-5:" in src:
            log.append("[NOOP] P1-5 M.smali: Log.v gate already off")
        else:
            try:
                _, body = _method_body(src, "<clinit>()V")
                body = _sub_once(body,
                    "    const/4 v0, 0x1\n\n    sput-boolean v0, Lkl/ime/oh/M;->d:Z",
                    "    # P1-5: verbose logcat logging off in production\n"
                    "    const/4 v0, 0x0\n\n    sput-boolean v0, Lkl/ime/oh/M;->d:Z",
                    "M.d default")
                src = _replace_method(src, "<clinit>()V", body)
                write_text(m, src)
                log.append("[OK] P1-5 M.smali: Log.v gate defaults to off")
            except ValueError as exc:
                log.append(f"[WARN] P1-5 M.smali: {exc}")

    ui = find_smali(root, "kl/ime/go/GOKSettingsUI.smali")
    if ui:
        src = read_text(ui)
        if "# P1-5:" in src:
            log.append("[NOOP] P1-5 GOKSettingsUI.smali: log default already crash-only")
        else:
            try:
                _, body = _method_body(src, "shouldRecordLog(Ljava/lang/String;Ljava/lang/String;)Z")
                body = _sub_once(body,
                    "    const/4 v1, 0x0\n\n    if-nez v0, :cond_1",
                    "    # P1-5: missing key means crash-only, matching DefaultSettings\n"
                    "    const/4 v1, 0x1\n\n    if-nez v0, :cond_1",
                    "shouldRecordLog default")
                src = _replace_method(src, "shouldRecordLog(Ljava/lang/String;Ljava/lang/String;)Z", body)
                write_text(ui, src)
                log.append("[OK] P1-5 GOKSettingsUI.smali: modern_log_crash_only defaults to true")
            except ValueError as exc:
                log.append(f"[WARN] P1-5 GOKSettingsUI.smali: {exc}")

    mk = find_smali(root, "kl/ime/go/ModernKit.smali")
    if mk:
        src = read_text(mk)
        if "# P1-5:" in src:
            log.append("[NOOP] P1-5 ModernKit.smali: log writer already async")
        else:
            try:
                _, writer = _method_body(src, "writeLogLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V")
                _, stub = _method_body(src, "writeLogLineSync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V")
                if "return-void" not in stub or len(stub) > 300:
                    raise ValueError("writeLogLineSync is not the expected empty stub")
                sync_writer = writer.replace(
                    ".method private static writeLogLine(",
                    ".method public static writeLogLineSync(", 1)
                delegate = (
                    ".method private static writeLogLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V\n"
                    "    .locals 0\n\n"
                    "    # P1-5: file logging off the caller (IME) thread\n"
                    "    invoke-static {p0, p1, p2}, Lkl/ime/go/GOKSettingsUI;->runAsyncLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V\n\n"
                    "    return-void\n"
                    ".end method")
                src = _replace_method(src, "writeLogLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", delegate)
                src = _replace_method(src, "writeLogLineSync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", sync_writer)
                write_text(mk, src)
                log.append("[OK] P1-5 ModernKit.smali: writeLogLine async via executor, sync writer restored")
            except ValueError as exc:
                log.append(f"[WARN] P1-5 ModernKit.smali: {exc}")


def patch_p16_commit_to_apply(root: pathlib.Path, log: list[str]) -> None:
    """P1-6: SharedPreferences commit() -> apply() on safe/hot paths.

    No call site consumes commit()'s boolean result (verified: 77 sites,
    0 move-result). apply() updates memory synchronously, so in-process
    readers see new values immediately; only disk persistence is async.
    Kept synchronous where durability-before-return matters: settings
    import (IESet, importVerbatim), reset-to-defaults, clipboard clear and
    clipboard prefs migration/normalisation, and I.onCreate initialisation.
    """
    keep_methods = ("clearClipboardHistory", "getClipboardPrefs",
                    "importVerbatimSettingsFromReader", "resetAllToDefaults",
                    "gokNormalizeClipboardPrefs", "gokApplyNeutralDefaults",
                    # clipboard toggles: choice must be on disk before restart
                    "lambda$renderClipboardPage$40",
                    "lambda$renderClipboardPage$41")
    converted = 0
    kept = 0
    for path in sorted(root.glob("smali*")):
        for f in sorted(path.rglob("*.smali")):
            lines = read_text(f).splitlines(keepends=True)
            method = ""
            changed = False
            for i, line in enumerate(lines):
                if line.startswith(".method"):
                    method = line
                if "SharedPreferences$Editor;->commit()Z" in line:
                    keep = (f.name == "IESet.smali"
                            or any(k in method for k in keep_methods)
                            or (f.name == "I.smali" and "onCreate()V" in method))
                    if keep:
                        kept += 1
                    else:
                        lines[i] = line.replace(
                            "SharedPreferences$Editor;->commit()Z",
                            "SharedPreferences$Editor;->apply()V")
                        converted += 1
                        changed = True
            if changed:
                write_text(f, "".join(lines))
    if converted:
        log.append(f"[OK] P1-6 commit()->apply(): {converted} call sites converted, "
                   f"{kept} kept synchronous (import/reset/clear/init)")
    else:
        log.append(f"[NOOP] P1-6 commit()->apply(): already converted ({kept} kept synchronous)")



def patch_clipboard_permanent_persistence(root: pathlib.Path, log: list[str]) -> None:
    """Fix: "Limit Clipboard Tak Terbatas" could not stay enabled.

    Root cause was our own P0 normaliser rewriting modern_cb_unlimited to
    false on every initClipboard (fixed in patch_p01_clipboard helpers).
    This patch aligns every remaining default with "off unless the user
    explicitly turns it on", so UI, readers and reset/import defaults agree,
    and restores synchronous commit() for the two clipboard toggles so the
    choice is on disk before a restart. "Save Clipboard Permanently"
    (modern_cb_keep_permanent, default on) is deliberately untouched.
    """
    mk = find_smali(root, "kl/ime/go/ModernKit.smali")
    if mk:
        src = read_text(mk)
        try:
            _, body = _method_body(src, "resetAllToDefaults(Landroid/content/Context;)V")
            if ('const-string v7, "modern_cb_unlimited"\n\n'
                    '    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z\n\n'
                    '    move-result v8\n\n'
                    '    if-nez v8, :cond_6\n\n'
                    '    invoke-interface {v4, v7, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean' in body):
                log.append("[NOOP] clipboard-permanent ModernKit reset defaults already off/20")
            else:
                body = _sub_once(body,
                    '    const-string v7, "modern_cb_unlimited"\n\n'
                    '    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z\n\n'
                    '    move-result v8\n\n'
                    '    if-nez v8, :cond_6\n\n'
                    '    invoke-interface {v4, v7, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;',
                    '    const-string v7, "modern_cb_unlimited"\n\n'
                    '    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z\n\n'
                    '    move-result v8\n\n'
                    '    if-nez v8, :cond_6\n\n'
                    '    invoke-interface {v4, v7, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;',
                    "ModernKit reset unlimited default off")
                body = _sub_once(body,
                    '    const-string v7, "modern_cb_limit"\n\n'
                    '    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z\n\n'
                    '    move-result v8\n\n'
                    '    if-nez v8, :cond_7\n\n'
                    '    const/16 v8, 0x64',
                    '    const-string v7, "modern_cb_limit"\n\n'
                    '    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z\n\n'
                    '    move-result v8\n\n'
                    '    if-nez v8, :cond_7\n\n'
                    '    const/16 v8, 0x14',
                    "ModernKit reset limit default 20")
                src = _replace_method(src, "resetAllToDefaults(Landroid/content/Context;)V", body)
                write_text(mk, src)
                log.append("[OK] clipboard-permanent ModernKit reset defaults: unlimited off, limit 20")
        except ValueError as exc:
            log.append(f"[WARN] clipboard-permanent ModernKit: {exc}")

    ui = find_smali(root, "kl/ime/go/GOKSettingsUI.smali")
    if not ui:
        log.append("[SKIP] clipboard-permanent GOKSettingsUI.smali not found")
        return
    src = read_text(ui)
    if "gokClipboardToggleCommit" in src:
        log.append("[NOOP] clipboard-permanent GOKSettingsUI already patched")
        return
    try:
        # renderClipboardPage: toggle starts from stored value, default off;
        # limit seek default 20. v14 is 0 at the unlimited read; v12 stays 1
        # for keep-permanent/popup defaults.
        _, body = _method_body(src, "renderClipboardPage(Landroid/app/Activity;)V")
        body = _sub_once(body,
            '    const-string v0, "modern_cb_unlimited"\n\n'
            '    invoke-interface {v10, v0, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z',
            '    const-string v0, "modern_cb_unlimited"\n\n'
            '    invoke-interface {v10, v0, v14}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z',
            "renderClipboardPage unlimited default off")
        body = _sub_once(body,
            '    const-string v0, "modern_cb_limit"\n\n'
            '    const/16 v1, 0x64',
            '    const-string v0, "modern_cb_limit"\n\n'
            '    const/16 v1, 0x14',
            "renderClipboardPage limit default 20")
        src = _replace_method(src, "renderClipboardPage(Landroid/app/Activity;)V", body)

        # Seek-row callback: missing key means off.
        hdr39 = "lambda$renderClipboardPage$39(Landroid/content/SharedPreferences;I)V"
        _, body = _method_body(src, hdr39)
        body = _sub_once(body,
            '    const-string v0, "modern_cb_unlimited"\n\n'
            '    const/4 v1, 0x1',
            '    const-string v0, "modern_cb_unlimited"\n\n'
            '    const/4 v1, 0x0',
            "lambda39 unlimited default off")
        src = _replace_method(src, hdr39, body)

        # Unlimited toggle callback: limit default 20; synchronous commit so
        # the explicit choice survives an immediate restart/force-stop.
        hdr40 = ("lambda$renderClipboardPage$40(Landroid/content/SharedPreferences;"
                 "Landroid/widget/LinearLayout;Lkl/ime/go/GOKSettingsUI$GboardSwitch;Z)V")
        _, body = _method_body(src, hdr40)
        body = _sub_once(body,
            '    const-string p1, "modern_cb_limit"\n\n'
            '    const/16 p2, 0x64',
            '    const-string p1, "modern_cb_limit"\n\n'
            '    const/16 p2, 0x14',
            "lambda40 limit default 20")
        # P1-6 turned commit() into apply() here; restore commit() for the
        # toggle writes in this method (both of them).
        body = body.replace(
            "Landroid/content/SharedPreferences$Editor;->apply()V",
            "Landroid/content/SharedPreferences$Editor;->commit()Z")
        body = body.replace(".line 1970", ".line 1970  # gokClipboardToggleCommit", 1)
        src = _replace_method(src, hdr40, body)

        # Keep-permanent toggle: synchronous commit too.
        hdr41 = ("lambda$renderClipboardPage$41(Landroid/content/SharedPreferences;"
                 "Lkl/ime/go/GOKSettingsUI$GboardSwitch;Z)V")
        _, body = _method_body(src, hdr41)
        body = body.replace(
            "Landroid/content/SharedPreferences$Editor;->apply()V",
            "Landroid/content/SharedPreferences$Editor;->commit()Z")
        src = _replace_method(src, hdr41, body)

        # Reset/import defaults in settings UI: absent keys seed off/20,
        # never silently on. Keep-permanent absent still seeds on (v3).
        _, body = _method_body(src, "resetAllToDefaults(Landroid/content/Context;)V")
        body = _sub_once(body,
            '    const-string v1, "modern_cb_unlimited"\n\n'
            '    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z\n\n'
            '    move-result v4\n\n'
            '    if-nez v4, :cond_6\n\n'
            '    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;',
            '    const-string v1, "modern_cb_unlimited"\n\n'
            '    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z\n\n'
            '    move-result v4\n\n'
            '    if-nez v4, :cond_6\n\n'
            '    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;',
            "GOK reset unlimited default off")
        body = _sub_once(body,
            '    const-string v1, "modern_cb_limit"\n\n'
            '    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z\n\n'
            '    move-result v4\n\n'
            '    if-nez v4, :cond_7\n\n'
            '    const/16 v4, 0x64',
            '    const-string v1, "modern_cb_limit"\n\n'
            '    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z\n\n'
            '    move-result v4\n\n'
            '    if-nez v4, :cond_7\n\n'
            '    const/16 v4, 0x14',
            "GOK reset limit default 20")
        src = _replace_method(src, "resetAllToDefaults(Landroid/content/Context;)V", body)

        write_text(ui, src)
        log.append("[OK] clipboard-permanent GOKSettingsUI: unlimited default off, "
                   "limit default 20, toggle writes commit synchronously")
    except ValueError as exc:
        log.append(f"[WARN] clipboard-permanent GOKSettingsUI: {exc}")

# Pinned Honso (CN=Kwan Lye) signing certificate, SHA-256 of the DER cert.
# Source: apkcube listing for klye.hanwriting 3.3.1, cross-checked against
# other Honso plugins (klye.plugin.km, klye.plugin.pt_br) with the same cert.
_GOK_HONSO_CERT_SHA256 = "30a18300be41ea12b82e6f4abf65661993342081b42c5ca8685b5523ae4f42c6"

_GOK_SIGNER_HELPERS = '''

.method private static gokSha256Hex([B)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    if-eqz p0, :p17_hex_done

    :try_start_p17_hex
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0123456789abcdef"

    const/4 v3, 0x0

    array-length v4, p0

    :p17_hex_loop
    if-ge v3, v4, :p17_hex_end

    aget-byte v5, p0, v3

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v0, v5, 0x4

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v5, v5, 0xf

    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :p17_hex_loop

    :p17_hex_end
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_p17_hex
    .catchall {:try_start_p17_hex .. :try_end_p17_hex} :catch_p17_hex

    :p17_hex_done
    return-object v0

    :catch_p17_hex
    move-exception v1

    const-string v0, ""

    return-object v0
.end method

.method private static gokSignerHexes(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    if-eqz p0, :p17_hexes_done

    if-eqz p1, :p17_hexes_done

    :try_start_p17_hexes
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :p17_legacy_sigs

    const v2, 0x8000000

    invoke-virtual {p0, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    if-eqz v3, :p17_hexes_done

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz v3, :p17_hexes_done

    invoke-virtual {v3}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result v4

    if-eqz v4, :p17_history

    invoke-virtual {v3}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object v3

    goto :p17_convert

    :p17_history
    invoke-virtual {v3}, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;

    move-result-object v3

    goto :p17_convert

    :p17_legacy_sigs
    const/16 v2, 0x40

    invoke-virtual {p0, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    if-eqz v3, :p17_hexes_done

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    :p17_convert
    if-eqz v3, :p17_hexes_done

    array-length v4, v3

    new-array v5, v4, [Ljava/lang/String;

    const/4 v1, 0x0

    :p17_hexes_loop
    if-ge v1, v4, :p17_hexes_ret

    aget-object v2, v3, v1

    if-eqz v2, :p17_hexes_next

    invoke-virtual {v2}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v2

    invoke-static {v2}, Lkl/ime/oh/H;->gokSha256Hex([B)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v1

    :p17_hexes_next
    add-int/lit8 v1, v1, 0x1

    goto :p17_hexes_loop

    :p17_hexes_ret
    move-object v0, v5
    :try_end_p17_hexes
    .catchall {:try_start_p17_hexes .. :try_end_p17_hexes} :catch_p17_hexes

    :p17_hexes_done
    return-object v0

    :catch_p17_hexes
    move-exception v1

    return-object v0
.end method

.method private static gokPluginSignerOk(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :p17_ok_done

    if-eqz p1, :p17_ok_done

    :try_start_p17_ok
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    if-eqz v1, :p17_ok_done

    invoke-static {v1, p1}, Lkl/ime/oh/H;->gokSignerHexes(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    if-eqz v3, :p17_ok_done

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkl/ime/oh/H;->gokSignerHexes(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    array-length v3, v2

    :p17_outer
    if-ge v5, v3, :p17_ok_done

    aget-object v6, v2, v5

    if-eqz v6, :p17_outer_next

    const-string v7, "30a18300be41ea12b82e6f4abf65661993342081b42c5ca8685b5523ae4f42c6"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :p17_own_loop_init

    const/4 v0, 0x1

    goto :p17_ok_done

    :p17_own_loop_init
    const/4 v7, 0x0

    array-length v8, v4

    :p17_inner
    if-ge v7, v8, :p17_outer_next

    aget-object v8, v4, v7

    if-eqz v8, :p17_inner_next

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :p17_inner_next

    const/4 v0, 0x1

    goto :p17_ok_done

    :p17_inner_next
    add-int/lit8 v7, v7, 0x1

    array-length v8, v4

    goto :p17_inner

    :p17_outer_next
    add-int/lit8 v5, v5, 0x1

    goto :p17_outer
    :try_end_p17_ok
    .catchall {:try_start_p17_ok .. :try_end_p17_ok} :catch_p17_ok

    :p17_ok_done
    return v0

    :catch_p17_ok
    move-exception v1

    const/4 v0, 0x0

    return v0
.end method
'''


def patch_p17_honso_plugin_pin(root: pathlib.Path, log: list[str]) -> None:
    """P1-7: official Honso handwriting plugin works, fakes still rejected.

    Supersedes the P0-2 same-signer-only rule: before any plugin code is
    loaded, H.loadHW() verifies the plugin signer certificate. Loading is
    allowed only when the signer is (a) this app's own signer, or (b) the
    pinned Honso certificate (CN=Kwan Lye, SHA-256 in
    _GOK_HONSO_CERT_SHA256, from the apkcube listing for
    klye.hanwriting 3.3.1 and cross-checked on other Honso plugins).
    Because the verified Honso signer differs from ours, createPackageContext
    goes back to INCLUDE_CODE|IGNORE_SECURITY (3) -- our explicit pin check
    replaces the framework same-signer check. Anything else fails closed.

    Other klye.* dictionary plugins are only read as data/resources via
    I.cpc() with flags=0 (no code loading); that path is left untouched so
    dictionary plugins keep working. Their data still reaches the native
    dictionary parser, which remains a documented residual risk.
    """
    smali = find_smali(root, "kl/ime/oh/H.smali")
    if not smali:
        log.append("[SKIP] P1-7 H.smali not found")
        return
    src = read_text(smali)
    if _GOK_HONSO_CERT_SHA256 in src:
        log.append("[NOOP] P1-7 H.smali: Honso fingerprint pin already present")
        return
    try:
        _, body = _method_body(src, "loadHW()Z")
        body = _sub_once(body,
            "    :cond_0\n    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;\n",
            "    :cond_0\n    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;\n\n"
            "    # P1-7: verify plugin signer (own signer or pinned Honso cert)\n"
            "    invoke-static {v3, v0}, Lkl/ime/oh/H;->gokPluginSignerOk(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
            "    move-result v5\n\n"
            "    if-nez v5, :p17_signer_ok\n\n"
            "    return v2\n\n"
            "    :p17_signer_ok\n", "loadHW signer check")
        # P0-2 had set flag 2 in v5; verified loading needs flag 3 in v4.
        if "const/4 v5, 0x2" in body:
            body = _sub_once(body,
                "    # P0-2: INCLUDE_CODE (2) without IGNORE_SECURITY; framework requires same signer\n"
                "    const/4 v5, 0x2\n\n"
                "    invoke-virtual {v3, v0, v5}, Lkl/ime/oh/I;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;",
                "    # P1-7: signer verified above; INCLUDE_CODE|IGNORE_SECURITY\n"
                "    invoke-virtual {v3, v0, v4}, Lkl/ime/oh/I;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;",
                "loadHW flag restore")
        src = _replace_method(src, "loadHW()Z", body)
        src = src.rstrip() + "\n" + _GOK_SIGNER_HELPERS
        write_text(smali, src)
        log.append("[OK] P1-7 H.smali: Honso plugin allowed via pinned cert SHA-256 "
                   + _GOK_HONSO_CERT_SHA256[:12] + "…, other signers rejected")
    except ValueError as exc:
        log.append(f"[WARN] P1-7 H.smali: {exc}")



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



def patch_r1_binary_dictionary(root: pathlib.Path, log: list[str]) -> None:
    """Item 1: binary dictionary stream/buffer/native-result hardening.

    - loadDictionary reads each raw resource to EOF into a byte array sized
      by the actual bytes (available() is only a hint and one Channel.read
      may be partial); on any failure the dictionary is left null/length 0
      instead of a half-filled buffer being fed to native code.
    - alc() always allocates a fresh direct buffer per instance; the old
      shared static sbuf let a second dictionary overwrite the first.
    - Native suggestion counts are clamped to [0, MAX_WORDS=80] before
      indexing mFrequencies/mOutputChars, over-long input words are
      skipped instead of overflowing int[88], and both getWords variants
      are synchronized because mOutputChars/mFrequencies/f0..f2 are static.
    - getFreq guards the empty word before charArray[0].
    Dictionary file format is unchanged.
    """
    smali = find_smali(root, "kl/ime/oh/BinaryDictionary.smali")
    if not smali:
        log.append("[SKIP] R1 BinaryDictionary.smali not found")
        return
    src = read_text(smali)
    if "# R1:" in src:
        if "# R1-fix:" in src:
            log.append("[NOOP] R1 BinaryDictionary.smali: already patched")
            return
        # Repair trees patched by the earlier R1 version: its scan-bound
        # branch (if-ge v6, 0x58) can skip the in-loop sget-object v4,
        # and v4 still holds [I from the getSuggestionsNative arguments,
        # so [I + [C merges to Object at addWord([C...) and ART rejects
        # the class (VerifyError, 2026-12-23 device log, [0xA5] v4).
        # Load v4 = mOutputChars before the scan loop so every path to
        # addWord carries [C.
        pattern = re.compile(
            r"(    :goto_3\n"
            r"    # R1: never scan past one 88-char output slot\n"
            r"    const/16 v1, 0x58\n\n"
            r"    if-ge v6, v1, :cond_\w+\n\n"
            r"    sget-object v4, Lkl/ime/oh/BinaryDictionary;->mOutputChars:\[C\n)")
        fixed, n = pattern.subn(
            "    # R1-fix: v4=[C before scan loop (VerifyError merge fix)\n"
            "    sget-object v4, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C\n\n"
            r"\1", src, count=1)
        if n == 1:
            write_text(smali, fixed)
            log.append("[OK] R1-fix BinaryDictionary.smali: v4 loaded as [C "
                       "before scan loop (VerifyError repair)")
        else:
            log.append("[WARN] R1-fix BinaryDictionary.smali: old R1 scan "
                       "pattern not found, v4 merge not repaired")
        return
    try:
        alc = (
            ".method private alc(I)Ljava/nio/ByteBuffer;\n"
            "    .locals 1\n\n"
            "    # R1: fresh direct buffer per instance (no shared static sbuf aliasing)\n"
            "    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;\n\n"
            "    move-result-object p1\n\n"
            "    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;\n\n"
            "    move-result-object p1\n\n"
            "    return-object p1\n"
            ".end method"
        )
        src = _replace_method(src, "alc(I)Ljava/nio/ByteBuffer;", alc)

        load = '''.method private final loadDictionary(Landroid/content/Context;[III)V
    .locals 8

    # R1: read every raw resource fully to EOF; size the direct buffer from
    # the actual byte count, never from available() or a single read().
    :try_start_r1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v2, v1, [B

    const/4 v3, 0x0

    :r1_res_loop
    array-length v4, p2

    if-ge v3, v4, :r1_res_done

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    aget v5, p2, v3

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v4

    :r1_read_loop
    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :r1_read_done

    const/4 v6, 0x0

    invoke-virtual {v0, v2, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :r1_read_loop

    :r1_read_done
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    add-int/lit8 v3, v3, 0x1

    goto :r1_res_loop

    :r1_res_done
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    array-length v1, v0

    if-lez v1, :r1_empty

    invoke-direct {p0, v1}, Lkl/ime/oh/BinaryDictionary;->alc(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iput-object v2, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    iput v1, p0, Lkl/ime/oh/BinaryDictionary;->mDictLength:I

    goto :r1_done

    :r1_empty
    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    iput v0, p0, Lkl/ime/oh/BinaryDictionary;->mDictLength:I
    :try_end_r1
    .catchall {:try_start_r1 .. :try_end_r1} :r1_catch

    :r1_done
    return-void

    :r1_catch
    move-exception v0

    const/4 v1, 0x0

    iput-object v1, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    iput v1, p0, Lkl/ime/oh/BinaryDictionary;->mDictLength:I

    :try_start_r1_toast
    const-string v2, "No available memory for binary dictionary"

    const/4 v3, 0x1

    invoke-static {p1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :try_end_r1_toast
    .catchall {:try_start_r1_toast .. :try_end_r1_toast} :r1_toast_catch

    return-void

    :r1_toast_catch
    move-exception v0

    return-void
.end method'''
        src = _replace_method(src, "loadDictionary(Landroid/content/Context;[III)V", load)

        clamp = (
            "    move-result v0\n\n"
            "    # R1: clamp native suggestion count to [0, MAX_WORDS]\n"
            "    if-gez v0, :r1_clamp_hi_{tag}\n\n"
            "    const/4 v0, 0x0\n\n"
            "    :r1_clamp_hi_{tag}\n"
            "    const/16 v1, 0x50\n\n"
            "    if-le v0, v1, :r1_clamp_done_{tag}\n\n"
            "    move v0, v1\n\n"
            "    :r1_clamp_done_{tag}\n"
        )
        # Private getWords: v1 is reused as loop index right after, safe.
        _, body = _method_body(src, "getWords(I[IZLkl/ime/oh/Dictionary$WordCallback;I)I")
        body = body.replace(".method private getWords(", ".method private declared-synchronized getWords(", 1)
        anchor = ("    invoke-direct/range {v0 .. v11}, Lkl/ime/oh/BinaryDictionary;->"
                  "getSuggestionsNative(Ljava/nio/ByteBuffer;II[II[C[IIIII)I\n\n    move-result v0\n")
        body = _sub_once(body, anchor,
                         anchor.replace("    move-result v0\n", clamp.format(tag="a")), "clamp a")
        src = _replace_method(src, "getWords(I[IZLkl/ime/oh/Dictionary$WordCallback;I)I", body)

        # Public getWords(String[]): v1 reused in loop right after, safe.
        _, body = _method_body(src, "getWords([Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;[I)V")
        body = body.replace(".method public getWords(", ".method public declared-synchronized getWords(", 1)
        # Skip words that cannot fit int[88] instead of overflowing it.
        body = _sub_once(body,
            "    move-result v5\n\n    const/4 v1, 0x0\n",
            "    move-result v5\n\n"
            "    # R1: skip over-long words (input buffer is int[88])\n"
            "    const/16 v1, 0x58\n\n"
            "    if-lt v5, v1, :r1_word_ok\n\n"
            "    move/from16 v18, v9\n\n"
            "    move/from16 v19, v11\n\n"
            "    const/16 v16, 0x0\n\n"
            "    goto/16 :goto_4\n\n"
            "    :r1_word_ok\n"
            "    const/4 v1, 0x0\n", "word length guard")
        # Bound the output scan to one 88-char slot like the private variant.
        body = _sub_once(body,
            "    :goto_3\n"
            "    sget-object v4, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C\n",
            # R1-fix: v4 must be [C on every path to addWord([C...). The
            # bound branch below can skip the in-loop sget, and v4 held
            # [I (input buffer) from the getSuggestionsNative arguments,
            # so the merge was Object -> VerifyError on ART
            # (2026-12-23 device log, [0xA5] v4). Load before the loop.
            "    # R1-fix: v4=[C before scan loop (VerifyError merge fix)\n"
            "    sget-object v4, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C\n\n"
            "    :goto_3\n"
            "    # R1: never scan past one 88-char output slot\n"
            "    const/16 v1, 0x58\n\n"
            "    if-ge v6, v1, :cond_4\n\n"
            "    sget-object v4, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C\n", "scan bound")
        anchor = ("    invoke-direct/range {v0 .. v11}, Lkl/ime/oh/BinaryDictionary;->"
                  "getSuggestionsNative(Ljava/nio/ByteBuffer;II[II[C[IIIII)I\n\n    move-result v0\n")
        body = _sub_once(body, anchor,
                         anchor.replace("    move-result v0\n", clamp.format(tag="b")), "clamp b")
        src = _replace_method(src, "getWords([Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;[I)V", body)

        # getFreq: empty word must not reach charArray[0].
        _, body = _method_body(src, "getFreq(Ljava/lang/CharSequence;)I")
        if "array-length" in body and "r1_freq" not in body:
            m = re.search(r"(invoke-virtual \{p1\}, Ljava/lang/CharSequence;->toString\(\)Ljava/lang/String;\n"
                          r"\n    move-result-object (\w+)\n)", body)
            if m:
                reg = m.group(2)
                body = body[: m.end()] + (
                    "\n    # R1: empty word guard\n"
                    f"    invoke-virtual {{{reg}}}, Ljava/lang/String;->length()I\n\n"
                    "    move-result v2\n\n"
                    "    if-nez v2, :r1_freq_ok\n\n"
                    "    const/4 v1, -0x1\n\n"
                    "    return v1\n\n"
                    "    :r1_freq_ok\n"
                ) + body[m.end() :]
                src = _replace_method(src, "getFreq(Ljava/lang/CharSequence;)I", body)

        write_text(smali, src)
        log.append("[OK] R1 BinaryDictionary.smali: full stream read, per-instance buffer, "
                   "native results clamped, getWords synchronized")
    except ValueError as exc:
        log.append(f"[WARN] R1 BinaryDictionary.smali: {exc}")


def patch_r2_user_dictionary_import(root: pathlib.Path, log: list[str]) -> None:
    """Item 2: transactional user-dictionary import.

    The whole file is parsed and validated first (3 fields per non-empty
    line, non-empty word, integer frequency clamped to 0..255). Only then
    is one ContentProviderOperation batch (delete + inserts) applied via
    applyBatch on the user_dictionary authority, so a corrupt file or a
    provider failure leaves the existing dictionary untouched instead of
    the old delete-first-then-insert behaviour.
    """
    smali = find_smali(root, "kl/ime/oh/UserDictionary.smali")
    if not smali:
        log.append("[SKIP] R2 UserDictionary.smali not found")
        return
    src = read_text(smali)
    if "# R2:" in src:
        log.append("[NOOP] R2 UserDictionary.smali: already patched")
        return
    imp = '''.method public imp(Ljava/lang/String;)V
    .locals 12

    # R2: validate everything first, then apply delete+inserts as one
    # provider batch. Any failure leaves the old dictionary intact.
    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :r2_invalid

    :try_start_r2
    const-string v2, "MLK_UDic_"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v2, p1

    const/4 v3, 0x3

    if-lt v2, v3, :r2_missing

    const/4 v2, 0x1

    aget-object p1, p1, v2

    const-string v2, "\\n"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x1

    :r2_loop
    array-length v4, p1

    if-ge v3, v4, :r2_apply

    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :r2_next

    const-string v5, "::"

    const/4 v6, 0x3

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    array-length v7, v5

    if-eq v7, v6, :r2_fields

    const-string v5, "\\t"

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    array-length v7, v5

    if-eq v7, v6, :r2_fields

    const-string v5, " "

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    array-length v7, v5

    if-eq v7, v6, :r2_fields

    move v1, v3

    goto :r2_invalid

    :r2_fields
    const/4 v7, 0x0

    aget-object v7, v5, v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :r2_bad_line

    const/4 v8, 0x1

    aget-object v8, v5, v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    if-gez v8, :r2_freq_hi

    const/4 v8, 0x0

    :r2_freq_hi
    const/16 v9, 0xff

    if-le v8, v9, :r2_freq_ok

    move v8, v9

    :r2_freq_ok
    const/4 v9, 0x2

    aget-object v9, v5, v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Landroid/content/ContentValues;

    invoke-direct {v10}, Landroid/content/ContentValues;-><init>()V

    const-string v11, "word"

    invoke-virtual {v10, v11, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string v11, "frequency"

    invoke-virtual {v10, v11, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v11, "locale"

    const-string v7, "null"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :r2_locale

    const/4 v9, 0x0

    :r2_locale
    invoke-virtual {v10, v11, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :r2_next
    add-int/lit8 v3, v3, 0x1

    goto :r2_loop

    :r2_bad_line
    move v1, v3

    goto :r2_invalid

    :r2_apply
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sget-object v4, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v4}, Landroid/content/ContentProviderOperation;->newDelete(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    :r2_batch_loop
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :r2_batch_done

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/ContentValues;

    sget-object v6, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v6}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/ContentProviderOperation$Builder;->withValues(Landroid/content/ContentValues;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :r2_batch_loop

    :r2_batch_done
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "user_dictionary"

    invoke-virtual {v4, v5, v3}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;
    :try_end_r2
    .catchall {:try_start_r2 .. :try_end_r2} :r2_catch

    const-string p1, "Saved"

    invoke-static {v0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :r2_missing
    const-string p1, "Missing MLK_UDic_Begin or MLK_UDic_End"

    invoke-static {v0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :r2_catch
    move-exception p1

    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :r2_invalid
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid data, aborted at line "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " (existing dictionary unchanged)"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method'''
    try:
        src = _replace_method(src, "imp(Ljava/lang/String;)V", imp)
        write_text(smali, src)
        log.append("[OK] R2 UserDictionary.smali: import validated first, applied as one provider batch")
    except ValueError as exc:
        log.append(f"[WARN] R2 UserDictionary.smali: {exc}")


_GOK_INSETS_LISTENER = '''.class public final Lkl/ime/go/GokInsetsListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnApplyWindowInsetsListener;


.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    # R5: pad the decor view by the system bars so edge-to-edge content
    # (targetSdk 35 on Android 15+) is not hidden behind them.
    :try_start_r5
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V
    :try_end_r5
    .catchall {:try_start_r5 .. :try_end_r5} :r5_catch

    return-object p2

    :r5_catch
    move-exception v0

    return-object p2
.end method
'''

_GOK_INSETS_HELPER = '''

.method public static gokApplySystemBarInsets(Landroid/app/Activity;)V
    .locals 3

    # R5: only needed where edge-to-edge is enforced (Android 15+ with
    # targetSdk 35); older versions already inset the decor view.
    if-eqz p0, :r5_done

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :r5_done

    :try_start_r5h
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :r5_done

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lkl/ime/go/GokInsetsListener;

    invoke-direct {v1}, Lkl/ime/go/GokInsetsListener;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    invoke-virtual {v0}, Landroid/view/View;->requestApplyInsets()V
    :try_end_r5h
    .catchall {:try_start_r5h .. :try_end_r5h} :r5h_catch

    :r5_done
    return-void

    :r5h_catch
    move-exception v0

    return-void
.end method
'''


def patch_r5_target_sdk_35(root: pathlib.Path, log: list[str]) -> None:
    """Item 5: targetSdk 34 -> 35 with edge-to-edge handling.

    35 (not 36) is the deliberate step: it is the first enforced
    edge-to-edge release, while 36 additionally turns predictive back on
    by default, which this app (onBackPressed everywhere) is not ready
    for. android:enableOnBackInvokedCallback="false" keeps back behaviour
    unchanged at 35. Settings activities pad their decor view by the
    system-bar insets on Android 15+; the IME already compensates the
    gesture bar in V.us()/GOKSettingsUI (SDK>=35 bottom margin) and
    ImeNavColor colours the navigation bar, both kept as-is.
    Visual verification on a real Android 15+ device is still required.
    """
    yml = root / "apktool.yml"
    if yml.is_file():
        src = read_text(yml)
        new = re.sub(r"targetSdkVersion:\s*34\b", "targetSdkVersion: 35", src)
        if new != src:
            write_text(yml, new)
            log.append("[OK] R5 apktool.yml: targetSdkVersion 34 -> 35")
        else:
            log.append("[NOOP] R5 apktool.yml: targetSdkVersion already 35 or not found")
    else:
        log.append("[WARN] R5 apktool.yml not found")

    manifest = root / "AndroidManifest.xml"
    if manifest.is_file():
        src = read_text(manifest)
        if "enableOnBackInvokedCallback" not in src:
            new = src.replace("<application ", '<application android:enableOnBackInvokedCallback="false" ', 1)
            if new != src:
                write_text(manifest, new)
                log.append("[OK] R5 AndroidManifest.xml: predictive back kept opt-out at targetSdk 35")
            else:
                log.append("[WARN] R5 AndroidManifest.xml: <application anchor not found")
        else:
            log.append("[NOOP] R5 AndroidManifest.xml: enableOnBackInvokedCallback already set")

    listener = find_smali(root, "kl/ime/go/ImeNavColor.smali")
    if not listener:
        log.append("[SKIP] R5 ImeNavColor.smali not found")
        return
    listener_path = listener.parent / "GokInsetsListener.smali"
    if not listener_path.is_file() or read_text(listener_path) != _GOK_INSETS_LISTENER:
        write_text(listener_path, _GOK_INSETS_LISTENER)
        log.append("[OK] R5 GokInsetsListener.smali: system-bar insets listener written")
    else:
        log.append("[NOOP] R5 GokInsetsListener.smali: already present")

    src = read_text(listener)
    if "gokApplySystemBarInsets" not in src:
        write_text(listener, src.rstrip() + "\n" + _GOK_INSETS_HELPER)
        log.append("[OK] R5 ImeNavColor.smali: gokApplySystemBarInsets helper added")
    else:
        log.append("[NOOP] R5 ImeNavColor.smali: insets helper already present")

    call = ("\n    # R5: edge-to-edge system-bar insets (Android 15+)\n"
            "    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->gokApplySystemBarInsets(Landroid/app/Activity;)V\n")
    done, noop = [], []
    for name in ("M", "SA", "SP", "BQS", "VO", "IESet", "IEAT", "IEUD", "IENW"):
        f = find_smali(root, f"kl/ime/oh/{name}.smali")
        if not f:
            log.append(f"[WARN] R5 {name}.smali not found")
            continue
        src = read_text(f)
        if "gokApplySystemBarInsets" in src:
            noop.append(name)
            continue
        m = re.search(r"(\.method [^\n]*onCreate\(Landroid/os/Bundle;\)V\n.*?invoke-super \{p0, p1\}, [^\n]*onCreate\(Landroid/os/Bundle;\)V\n)",
                      src, re.S)
        if not m:
            log.append(f"[WARN] R5 {name}.smali: onCreate super anchor not found")
            continue
        src = src[: m.end()] + call + src[m.end() :]
        write_text(f, src)
        done.append(name)
    if done:
        log.append("[OK] R5 insets applied in onCreate: " + ", ".join(done))
    if noop:
        log.append("[NOOP] R5 insets already applied: " + ", ".join(noop))


_GOK_NEUTRAL_HELPER = '''

.method public static gokApplyNeutralDefaults(Landroid/content/Context;)V
    .locals 8

    # R8: neutral per-device geometry defaults, computed from the actual
    # display instead of the developer dump (1080x1599/2352, ver 243).
    # Only called from reset/first-time paths; existing user settings are
    # never touched here.
    if-eqz p0, :r8_done

    const/16 v7, 0xc1

    :try_start_r8_ver
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget v7, v2, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_r8_ver
    .catchall {:try_start_r8_ver .. :try_end_r8_ver} :r8_ver_catch

    goto :r8_ver_done

    :r8_ver_catch
    move-exception v2

    :r8_ver_done
    :try_start_r8
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v6

    # Portrait: full short-side width, height 32% of long side, docked bottom.
    const-string v2, "V.W"

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    mul-int/lit16 v3, v6, 0x20

    const/16 v4, 0x64

    div-int/2addr v3, v4

    const-string v2, "V.H"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    sub-int v3, v6, v3

    const-string v2, "V.Y"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.X"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    # Landscape: full long-side width, height half of short side, docked bottom.
    const-string v2, "V.W.L"

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    div-int/lit8 v3, v5, 0x2

    const-string v2, "V.H.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    sub-int v3, v5, v3

    const-string v2, "V.Y.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.X.L"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    # ver: real versionCode computed above, not the dump value 243.
    const-string v2, "ver"

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_r8
    .catchall {:try_start_r8 .. :try_end_r8} :r8_catch

    :r8_done
    return-void

    :r8_catch
    move-exception v0

    return-void
.end method
'''


def patch_r8_neutral_defaults(root: pathlib.Path, log: list[str]) -> None:
    """Item 8: neutral per-device defaults instead of the developer dump.

    DefaultSettings geometry/ver tokens are neutralised in the dump itself,
    and both reset paths (ModernKit + GOKSettingsUI, which also covers
    first-time setup via ensureFirstTimeDefaults) call
    gokApplyNeutralDefaults() after importing, overwriting geometry with
    values computed from the real display and ver with the real
    versionCode. Existing installations that never reset are untouched.
    """
    defaults = find_smali(root, "kl/ime/go/DefaultSettings.smali")
    if defaults:
        src = read_text(defaults)
        orig = src
        for old, new in (
            ("__V.W.L::2352::I", "__V.W.L::0::I"),
            ("__V.H.L::540::I", "__V.H.L::0::I"),
            ("__V.Y.L::540::I", "__V.Y.L::0::I"),
            ("__V.W::1080::I", "__V.W::0::I"),
            ("__V.H::753::I", "__V.H::0::I"),
            ("__V.Y::1599::I", "__V.Y::0::I"),
            ("__ver::243::I", "__ver::193::I"),
        ):
            src = src.replace(old, new)
        if src != orig:
            write_text(defaults, src)
            log.append("[OK] R8 DefaultSettings.smali: developer geometry/ver dump neutralised")
        else:
            log.append("[NOOP] R8 DefaultSettings.smali: dump already neutralised")
    else:
        log.append("[WARN] R8 DefaultSettings.smali not found")

    modern = find_smali(root, "kl/ime/go/ModernKit.smali")
    if not modern:
        log.append("[SKIP] R8 ModernKit.smali not found")
        return
    src = read_text(modern)
    if "gokApplyNeutralDefaults" not in src:
        try:
            _, body = _method_body(src, "resetAllToDefaults(Landroid/content/Context;)V")
            anchor = "    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z\n"
            body = _sub_once(body, anchor, anchor +
                "\n    # R8: neutral per-device geometry/ver after importing defaults\n"
                "    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokApplyNeutralDefaults(Landroid/content/Context;)V\n",
                "ModernKit reset neutral defaults")
            src = _replace_method(src, "resetAllToDefaults(Landroid/content/Context;)V", body)
            src = src.rstrip() + "\n" + _GOK_NEUTRAL_HELPER
            write_text(modern, src)
            log.append("[OK] R8 ModernKit.smali: neutral defaults helper + reset hook")
        except ValueError as exc:
            log.append(f"[WARN] R8 ModernKit.smali: {exc}")
    else:
        log.append("[NOOP] R8 ModernKit.smali: neutral defaults already present")

    gok = find_smali(root, "kl/ime/go/GOKSettingsUI.smali")
    if gok:
        src = read_text(gok)
        if "gokApplyNeutralDefaults" in src:
            log.append("[NOOP] R8 GOKSettingsUI.smali: reset hook already present")
        else:
            try:
                _, body = _method_body(src, "resetAllToDefaults(Landroid/content/Context;)V")
                anchor = "    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->onSettingsImported(Landroid/content/Context;)V\n"
                body = _sub_once(body, anchor,
                    "    # R8: neutral per-device geometry/ver after importing defaults\n"
                    "    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokApplyNeutralDefaults(Landroid/content/Context;)V\n\n"
                    + anchor, "GOKSettingsUI reset neutral defaults")
                src = _replace_method(src, "resetAllToDefaults(Landroid/content/Context;)V", body)
                write_text(gok, src)
                log.append("[OK] R8 GOKSettingsUI.smali: reset hook added")
            except ValueError as exc:
                log.append(f"[WARN] R8 GOKSettingsUI.smali: {exc}")
    else:
        log.append("[WARN] R8 GOKSettingsUI.smali not found")


def patch_crash_open_guards(root: pathlib.Path, log: list[str]) -> None:
    """Crash-on-open hardening (Android 14 report, cause not proven statis).

    Static audit of the combined build found no dangling internal
    references and no unguarded new-API call on the open paths (insets
    helper returns below SDK 35, notification permission is guarded
    SDK 33+ inside try/catch, Honso signer check is guarded). One real
    bug was found: gokApplyNeutralDefaults reused v7 (the versionCode)
    as the constant 100, so `ver` was written as 100 instead of 193.
    The remaining open-path risks are uncaught exceptions in first-time
    setup: ensureFirstTimeDefaults runs on a background executor from
    GOKSettingsUI.setupHome, where any throw kills the process, and
    setupHome/onImeInitialized run unguarded in M.onCreate/I.onCreate.
    Those call sites now catch, log via the existing logError/Log.e, and
    let the keyboard/settings stay alive. Errors are logged, not hidden.
    """
    mk = find_smali(root, "kl/ime/go/ModernKit.smali")
    if mk:
        src = read_text(mk)
        orig = src
        # Fix ver=100 register overwrite in already-written helper.
        if "gokApplyNeutralDefaults" in src:
            _, body = _method_body(src, "gokApplyNeutralDefaults(Landroid/content/Context;)V")
            if "const/16 v7, 0x64" in body:
                body = body.replace("const/16 v7, 0x64", "const/16 v4, 0x64", 1)
                body = body.replace("div-int/2addr v3, v7", "div-int/2addr v3, v4", 1)
                src = _replace_method(src, "gokApplyNeutralDefaults(Landroid/content/Context;)V", body)
        # Guard first-time reset (runs on background executor + IME thread).
        if "crash-guard ensureFirstTimeDefaults" not in src:
            try:
                _, body = _method_body(src, "ensureFirstTimeDefaults(Landroid/content/Context;)V")
                anchor = "    invoke-static {p0}, Lkl/ime/go/ModernKit;->resetAllToDefaults(Landroid/content/Context;)V\n"
                body = _sub_once(body, anchor,
                    "    # crash-guard ensureFirstTimeDefaults: a throw here kills the process\n"
                    "    :try_start_cg_ensure\n"
                    + anchor +
                    "    :try_end_cg_ensure\n"
                    "    .catchall {:try_start_cg_ensure .. :try_end_cg_ensure} :cg_ensure_catch\n"
                    "    goto :cg_ensure_done\n"
                    "    :cg_ensure_catch\n"
                    "    move-exception v1\n"
                    "    const-string v2, \"CONFIG\"\n"
                    "    const-string v0, \"ensureFirstTimeDefaults error\"\n"
                    "    invoke-static {v2, v0, v1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V\n"
                    "    :cg_ensure_done\n",
                    "ensureFirstTimeDefaults guard")
                src = _replace_method(src, "ensureFirstTimeDefaults(Landroid/content/Context;)V", body)
            except ValueError as exc:
                log.append(f"[WARN] crash-guard ModernKit ensureFirstTimeDefaults: {exc}")
        # Guard settings home setup.
        if "crash-guard setupHome" not in src:
            try:
                _, body = _method_body(src, "setupModernHome(Landroid/app/Activity;)V")
                anchor = "    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->setupHome(Landroid/app/Activity;)V\n"
                body = _sub_once(body, anchor,
                    "    # crash-guard setupHome: log instead of force-close on open\n"
                    "    :try_start_cg_home\n"
                    + anchor +
                    "    :try_end_cg_home\n"
                    "    .catchall {:try_start_cg_home .. :try_end_cg_home} :cg_home_catch\n"
                    "    goto :cg_home_done\n"
                    "    :cg_home_catch\n"
                    "    move-exception v0\n"
                    "    const-string p0, \"UI\"\n"
                    "    const-string v0, \"setupHome error\"\n"
                    "    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I\n"
                    "    :cg_home_done\n",
                    "setupModernHome guard")
                src = _replace_method(src, "setupModernHome(Landroid/app/Activity;)V", body)
            except ValueError as exc:
                log.append(f"[WARN] crash-guard ModernKit setupModernHome: {exc}")
        if src != orig:
            write_text(mk, src)
            log.append("[OK] crash-guard ModernKit.smali: ver register fixed, first-time/home setup guarded")
        else:
            log.append("[NOOP] crash-guard ModernKit.smali: already guarded")

    ime = find_smali(root, "kl/ime/oh/I.smali")
    if ime:
        src = read_text(ime)
        if "crash-guard onImeInitialized" in src:
            log.append("[NOOP] crash-guard I.smali: already guarded")
        else:
            try:
                _, body = _method_body(src, "onCreate()V")
                for call, tag in (
                    ("    invoke-static {p0}, Lkl/ime/go/ModernKit;->ensureFirstTimeDefaults(Landroid/content/Context;)V\n", "ensure"),
                    ("    invoke-static {p0}, Lkl/ime/go/ModernKit;->onImeInitialized(Landroid/content/Context;)V\n", "init"),
                ):
                    body = _sub_once(body, call,
                        f"    # crash-guard onImeInitialized/{tag}: IME must survive setup errors\n"
                        f"    :try_start_cg_{tag}\n"
                        + call +
                        f"    :try_end_cg_{tag}\n"
                        f"    .catchall {{:try_start_cg_{tag} .. :try_end_cg_{tag}}} :cg_{tag}_catch\n"
                        f"    goto :cg_{tag}_done\n"
                        f"    :cg_{tag}_catch\n"
                        "    move-exception v6\n"
                        f"    :cg_{tag}_done\n",
                        f"I.onCreate {tag} guard")
                src = _replace_method(src, "onCreate()V", body)
                write_text(ime, src)
                log.append("[OK] crash-guard I.smali: ensureFirstTimeDefaults/onImeInitialized guarded in onCreate")
            except ValueError as exc:
                log.append(f"[WARN] crash-guard I.smali: {exc}")

    bd = find_smali(root, "kl/ime/oh/BinaryDictionary.smali")
    if bd:
        src = read_text(bd)
        if "r1_freq_ok" in src:
            log.append("[NOOP] crash-guard BinaryDictionary.smali: getFreq empty guard present")
        else:
            try:
                _, body = _method_body(src, "getFreq(Ljava/lang/CharSequence;)I")
                anchor = ("    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C\n\n"
                          "    move-result-object p1\n")
                body = _sub_once(body, anchor, anchor +
                    "\n    # crash-guard: empty word must not reach charArray[0]\n"
                    "    array-length v2, p1\n\n"
                    "    if-nez v2, :r1_freq_ok\n\n"
                    "    return v1\n\n"
                    "    :r1_freq_ok\n",
                    "getFreq empty guard")
                src = _replace_method(src, "getFreq(Ljava/lang/CharSequence;)I", body)
                write_text(bd, src)
                log.append("[OK] crash-guard BinaryDictionary.smali: getFreq empty-word guard added")
            except ValueError as exc:
                log.append(f"[WARN] crash-guard BinaryDictionary.smali: {exc}")


def _ime_guard_wrap(call: str, tag: str, exc_reg: str = "v6",
                    null_reg: str | None = None) -> str:
    """Wrap one smali call in catchall + logError (log itself guarded).

    null_reg: for constructor calls whose new-instance sits OUTSIDE the
    try (v1 in I.onCreate for S/LC/L/K). If <init> throws, v1 still holds
    an *uninitialized* reference; merging that with the initialized type
    at the sput-object after the guard is a VerifyError (Conflict) on
    ART -- exactly the 2026-12-23 device log: [0x52] v1 Conflict,
    expected kl.ime.oh.S. Nulling v1 first in the catch (before the log
    try, so a throwing log cannot skip it) makes the merge S+null=S.
    """
    nulling = f"    const/4 {null_reg}, 0x0\n" if null_reg else ""
    return (
        f"    # ime-crash-guard {tag}: IME default must survive init errors\n"
        f"    :try_start_ime_{tag}\n"
        + call
        + f"    :try_end_ime_{tag}\n"
        f"    .catchall {{:try_start_ime_{tag} .. :try_end_ime_{tag}}} :ime_{tag}_catch\n"
        f"    goto :ime_{tag}_done\n"
        f"    :ime_{tag}_catch\n"
        f"    move-exception {exc_reg}\n"
        + nulling +
        f"    :try_start_ime_{tag}_log\n"
        # v4 must stay int 0 for later ver/noti code; log via v5/v6 only,
        # both are reassigned before any later use in onCreate.
        f"    invoke-static {{{exc_reg}}}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;\n"
        f"    move-result-object v6\n"
        f"    const-string v5, \"ime-crash-guard {tag} error\"\n"
        f"    invoke-static {{v5, v6}}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I\n"
        f"    :try_end_ime_{tag}_log\n"
        f"    .catchall {{:try_start_ime_{tag}_log .. :try_end_ime_{tag}_log}} :ime_{tag}_done\n"
        f"    :ime_{tag}_done\n"
    )


def patch_ime_default_crash_guards(root: pathlib.Path, log: list[str]) -> None:
    """Crash after selecting G'Okeyboard as default IME (Android 14).

    Static audit: manifest service/subtype resources are valid and
    onStartInput/onStartInputView already catchall, but I.onCreate ran
    gdm/S/LC/L/K/M.init/L.ul/ld/registerReceiver unguarded, and
    onCreateInputView/onCreateCandidatesView/
    onCreateInlineSuggestionsRequest had no guard or fallback at all --
    any throw there (view construction, dictionary load, geometry parse)
    force-closes the IME the moment it becomes default, leaving the user
    unable to type. SA (the ime_method settingsActivity) was also
    non-exported, so system Settings cannot launch it. Fix: SA exported,
    every unguarded I.onCreate init call catchall+logged, input view
    falls back to a plain TextView instead of crashing, candidates/inline
    return null on error. Errors are logged via logError, not hidden.
    """
    manifest = root / "AndroidManifest.xml"
    if manifest.is_file():
        src = read_text(manifest)
        m = re.search(r'<activity\b[^>]*android:name="kl\.ime\.oh\.SA"[^>]*>', src)
        if m and 'android:exported="false"' in m.group(0):
            block = m.group(0).replace('android:exported="false"', 'android:exported="true"', 1)
            src = src[: m.start()] + block + src[m.end() :]
            write_text(manifest, src)
            log.append("[OK] ime-crash-guard AndroidManifest.xml: SA settingsActivity exported")
        elif m:
            log.append("[NOOP] ime-crash-guard AndroidManifest.xml: SA already exported")
        else:
            log.append("[WARN] ime-crash-guard AndroidManifest.xml: SA activity not found")

    ime = find_smali(root, "kl/ime/oh/I.smali")
    if not ime:
        log.append("[SKIP] ime-crash-guard I.smali not found")
        return
    src = read_text(ime)
    orig = src
    try:
        if "ime-crash-guard gdm" not in src:
            _, body = _method_body(src, "onCreate()V")
            calls = (
                ("    invoke-direct {p0}, Lkl/ime/oh/I;->gdm()V\n", "gdm"),
                ("    invoke-direct {v1, p0}, Lkl/ime/oh/S;-><init>(Landroid/content/Context;)V\n", "sctor"),
                ("    invoke-direct {v1}, Lkl/ime/oh/LC;-><init>()V\n", "lcctor"),
                ("    invoke-direct {v1}, Lkl/ime/oh/L;-><init>()V\n", "lctor"),
                ("    invoke-direct {v1}, Lkl/ime/oh/K;-><init>()V\n", "kctor"),
                ("    invoke-static {}, Lkl/ime/oh/M;->init()Landroid/view/View;\n", "minit"),
                ("    invoke-virtual {v1}, Lkl/ime/oh/L;->ul()V\n", "lul"),
                ("    invoke-virtual {p0}, Lkl/ime/oh/I;->ld()V\n", "ld"),
                ("    invoke-virtual {p0, v2, v1, v6}, Lkl/ime/oh/I;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;\n", "regrecv"),
                ("    invoke-virtual {p0, v2, v1}, Lkl/ime/oh/I;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;\n", "regrecv2"),
            )
            for call, tag in calls:
                # regrecv uses v6 as flag arg; exception must go elsewhere.
                exc = "v3" if tag.startswith("regrecv") else "v6"
                # Constructor guards: new-instance v1 is outside the try,
                # so the catch must null v1 or ART rejects the class
                # (uninitialized merge at the following sput-object).
                null_reg = "v1" if tag.endswith("ctor") else None
                body = _sub_once(body, call,
                                 _ime_guard_wrap(call, tag, exc, null_reg),
                                 f"I.onCreate {tag} guard")
            src = _replace_method(src, "onCreate()V", body)
        else:
            # Repair trees guarded by the pre-VerifyError version: insert
            # the missing v1 nulling into each constructor catch handler.
            for tag in ("sctor", "lcctor", "lctor", "kctor"):
                old = (f"    :ime_{tag}_catch\n"
                       "    move-exception v6\n"
                       f"    :try_start_ime_{tag}_log\n")
                if old in src:
                    src = src.replace(
                        old,
                        f"    :ime_{tag}_catch\n"
                        "    move-exception v6\n"
                        "    const/4 v1, 0x0\n"
                        f"    :try_start_ime_{tag}_log\n", 1)

        if "ime-crash-guard inputview" not in src:
            new_body = """.method public onCreateInputView()Landroid/view/View;
    .locals 4

    # ime-crash-guard inputview: never force-close as default IME;
    # fall back to a plain view so the user can still switch keyboards.
    :try_start_ime_inputview
    invoke-static {}, Lkl/ime/oh/M;->init()Landroid/view/View;

    move-result-object v0

    invoke-static {p0, v0}, Lkl/ime/go/ModernKit;->wrapInputView(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :ime_inputview_fallback

    return-object v0
    :try_end_ime_inputview
    .catchall {:try_start_ime_inputview .. :try_end_ime_inputview} :ime_inputview_catch

    :ime_inputview_catch
    move-exception v1

    :try_start_ime_inputview_log
    const-string v2, "IME"

    const-string v3, "ime-crash-guard inputview error"

    invoke-static {v2, v3, v1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_ime_inputview_log
    .catchall {:try_start_ime_inputview_log .. :try_end_ime_inputview_log} :ime_inputview_fallback

    :ime_inputview_fallback
    :try_start_ime_inputview_fb
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "G'Okeyboard error. Ganti keyboard di Pengaturan."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
    :try_end_ime_inputview_fb
    .catchall {:try_start_ime_inputview_fb .. :try_end_ime_inputview_fb} :ime_inputview_null

    :ime_inputview_null
    move-exception v1

    const/4 v0, 0x0

    return-object v0
.end method"""
            src = _replace_method(src, "onCreateInputView()Landroid/view/View;", new_body)

        if "ime-crash-guard candidates" not in src:
            new_body = """.method public onCreateCandidatesView()Landroid/view/View;
    .locals 4

    # ime-crash-guard candidates: null instead of force-close
    :try_start_ime_candidates
    invoke-static {}, Lkl/ime/oh/M;->dv()Landroid/view/View;

    move-result-object v0

    return-object v0
    :try_end_ime_candidates
    .catchall {:try_start_ime_candidates .. :try_end_ime_candidates} :ime_candidates_catch

    :ime_candidates_catch
    move-exception v1

    :try_start_ime_candidates_log
    const-string v2, "IME"

    const-string v3, "ime-crash-guard candidates error"

    invoke-static {v2, v3, v1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_ime_candidates_log
    .catchall {:try_start_ime_candidates_log .. :try_end_ime_candidates_log} :ime_candidates_null

    :ime_candidates_null
    const/4 v0, 0x0

    return-object v0
.end method"""
            src = _replace_method(src, "onCreateCandidatesView()Landroid/view/View;", new_body)

        if "ime-crash-guard inline" not in src:
            new_body = """.method public onCreateInlineSuggestionsRequest(Landroid/os/Bundle;)Landroid/view/inputmethod/InlineSuggestionsRequest;
    .locals 4

    # ime-crash-guard inline: null instead of force-close
    :try_start_ime_inline
    invoke-static {p0, p1}, Lkl/ime/go/ModernKit;->createInlineSuggestionsRequest(Landroid/content/Context;Landroid/os/Bundle;)Landroid/view/inputmethod/InlineSuggestionsRequest;

    move-result-object v0

    return-object v0
    :try_end_ime_inline
    .catchall {:try_start_ime_inline .. :try_end_ime_inline} :ime_inline_catch

    :ime_inline_catch
    move-exception v1

    :try_start_ime_inline_log
    const-string v2, "IME"

    const-string v3, "ime-crash-guard inline error"

    invoke-static {v2, v3, v1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_ime_inline_log
    .catchall {:try_start_ime_inline_log .. :try_end_ime_inline_log} :ime_inline_null

    :ime_inline_null
    const/4 v0, 0x0

    return-object v0
.end method"""
            src = _replace_method(
                src,
                "onCreateInlineSuggestionsRequest(Landroid/os/Bundle;)Landroid/view/inputmethod/InlineSuggestionsRequest;",
                new_body)
    except ValueError as exc:
        log.append(f"[WARN] ime-crash-guard I.smali: {exc}")
        return
    if src != orig:
        write_text(ime, src)
        log.append("[OK] ime-crash-guard I.smali: onCreate init guarded, input-view fallback, candidates/inline null-on-error")
    else:
        log.append("[NOOP] ime-crash-guard I.smali: already guarded")


def patch_missing_rowstyler(root: pathlib.Path, log: list[str]) -> None:
    """Recreate DialogThemeHelper$RowStyler, absent from the original dex.

    Whole-dex audit (2026-12-23): DialogThemeHelper.styleDialog and
    styleRowTree instantiate Lkl/ime/go/DialogThemeHelper$RowStyler;(III)
    and pass it as ViewGroup.OnHierarchyChangeListener, but no such class
    exists in build 193 -- styling any dialog/list throws
    NoClassDefFoundError (swallowed by styleDialog's catchall, so dialog
    row styling silently half-applies). Recreate the class with the only
    behaviour consistent with the call sites: style each added child row
    with the same colour triple via styleRowTree.
    """
    helper = find_smali(root, "kl/ime/go/DialogThemeHelper.smali")
    if not helper:
        log.append("[SKIP] RowStyler: DialogThemeHelper.smali not found")
        return
    target = helper.parent / "DialogThemeHelper$RowStyler.smali"
    if target.is_file():
        log.append("[NOOP] RowStyler: class already present")
        return
    write_text(target, """.class Lkl/ime/go/DialogThemeHelper$RowStyler;
.super Ljava/lang/Object;
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;

# gok-rowstyler: referenced by DialogThemeHelper but absent from the
# original 193 dex; recreated so dialog/list row styling cannot throw
# NoClassDefFoundError. Styles each added child with the colour triple.

.field private final a:I

.field private final b:I

.field private final c:I


.method public constructor <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->a:I

    iput p2, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->b:I

    iput p3, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->c:I

    return-void
.end method

.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 3

    iget v0, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->a:I

    iget v1, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->b:I

    iget v2, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->c:I

    invoke-static {p2, v0, v1, v2}, Lkl/ime/go/DialogThemeHelper;->styleRowTree(Landroid/view/View;III)V

    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    return-void
.end method
""")
    log.append("[OK] RowStyler: missing DialogThemeHelper$RowStyler class recreated")


def patch_k_te_field_type(root: pathlib.Path, log: list[str]) -> None:
    """Fix K.te field references typed as the superclass TE.

    Whole-dex audit (2026-12-23): K declares `te:Lkl/ime/oh/K$TE1;`
    (K$TE1 extends TE), but GOKSettingsUI.resetKeyboardTouchState reads
    it as `K;->te:Lkl/ime/oh/TE;`. Dex field resolution matches name
    AND type, so those iget-object sites throw NoSuchFieldError --
    swallowed by the surrounding catchall, silently skipping the touch
    reset. Point the references at the declared type; the following
    TE method/field accesses remain valid on the subclass.
    """
    smali = find_smali(root, "kl/ime/go/GOKSettingsUI.smali")
    if not smali:
        log.append("[SKIP] K.te field type: GOKSettingsUI.smali not found")
        return
    src = read_text(smali)
    old = "Lkl/ime/oh/K;->te:Lkl/ime/oh/TE;"
    n = src.count(old)
    if n == 0:
        log.append("[NOOP] K.te field type: already declared type")
        return
    write_text(smali, src.replace(old, "Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;"))
    log.append(f"[OK] K.te field type: {n} reference(s) corrected to K$TE1")


def patch_item3_weak_home_cache(root: pathlib.Path, log: list[str]) -> None:
    """Item 3: static home cache holds WeakReferences, not Activity/View.

    sCachedHomeAct/sCachedHomeRoot were strong static references (leak of a
    destroyed settings Activity + its whole view tree). Field types become
    WeakReference; the two renderMainHome cache checks dereference with
    null guards, the store wraps, and null invalidations are unchanged.
    """
    smali = find_smali(root, "kl/ime/go/GOKSettingsUI.smali")
    if not smali:
        log.append("[SKIP] item3 GOKSettingsUI.smali not found")
        return
    src = read_text(smali)
    if "sCachedHomeAct:Ljava/lang/ref/WeakReference;" in src:
        log.append("[NOOP] item3 GOKSettingsUI: weak home cache already patched")
        return
    try:
        src = _sub_once(src,
            ".field private static sCachedHomeAct:Landroid/app/Activity;\n",
            ".field private static sCachedHomeAct:Ljava/lang/ref/WeakReference;\n",
            "sCachedHomeAct field")
        src = _sub_once(src,
            ".field private static sCachedHomeRoot:Landroid/view/View;\n",
            ".field private static sCachedHomeRoot:Ljava/lang/ref/WeakReference;\n",
            "sCachedHomeRoot field")
        # Null stores (clinit + invalidations) only need the new descriptor.
        src = src.replace(
            "sput-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeAct:Landroid/app/Activity;",
            "sput-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeAct:Ljava/lang/ref/WeakReference;")
        src = src.replace(
            "sput-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Landroid/view/View;",
            "sput-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Ljava/lang/ref/WeakReference;")
        src = src.replace(
            "sput-object p2, Lkl/ime/go/GOKSettingsUI;->sCachedHomeAct:Landroid/app/Activity;",
            "sput-object p2, Lkl/ime/go/GOKSettingsUI;->sCachedHomeAct:Ljava/lang/ref/WeakReference;")
        src = src.replace(
            "sput-object p2, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Landroid/view/View;",
            "sput-object p2, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Ljava/lang/ref/WeakReference;")
        src = src.replace(
            "sput-object v1, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Landroid/view/View;",
            "sput-object v1, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Ljava/lang/ref/WeakReference;")

        _, body = _method_body(src, "renderMainHome(Landroid/app/Activity;)V")
        for miss, hit_line in ((":cond_1", 1122), (":cond_3", 1140)):
            body = _sub_once(body,
                "    sget-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeAct:Landroid/app/Activity;\n\n"
                f"    if-ne v0, v8, {miss}\n\n"
                "    sget-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Landroid/view/View;\n\n"
                f"    if-eqz v0, {miss}\n",
                "    sget-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeAct:Ljava/lang/ref/WeakReference;\n\n"
                f"    if-eqz v0, {miss}\n\n"
                "    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;\n\n"
                "    move-result-object v0\n\n"
                f"    if-ne v0, v8, {miss}\n\n"
                "    sget-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Ljava/lang/ref/WeakReference;\n\n"
                f"    if-eqz v0, {miss}\n\n"
                "    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;\n\n"
                "    move-result-object v0\n\n"
                f"    if-eqz v0, {miss}\n",
                f"renderMainHome cache check {miss}")
            # Cache-hit root use: dereference + cast + null guard to rebuild.
            body = _sub_once(body,
                f"    .line {hit_line}\n"
                "    sget-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Landroid/view/View;\n",
                f"    .line {hit_line}\n"
                "    sget-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Ljava/lang/ref/WeakReference;\n\n"
                f"    if-eqz v0, {miss}\n\n"
                "    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;\n\n"
                "    move-result-object v0\n\n"
                "    check-cast v0, Landroid/view/View;\n\n"
                f"    if-eqz v0, {miss}\n",
                f"renderMainHome cache hit {miss}")
        body = _sub_once(body,
            "    sput-object v8, Lkl/ime/go/GOKSettingsUI;->sCachedHomeAct:Landroid/app/Activity;\n",
            "    new-instance v0, Ljava/lang/ref/WeakReference;\n\n"
            "    invoke-direct {v0, v8}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V\n\n"
            "    sput-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeAct:Ljava/lang/ref/WeakReference;\n",
            "renderMainHome store act")
        body = _sub_once(body,
            "    sput-object v13, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Landroid/view/View;\n",
            "    new-instance v0, Ljava/lang/ref/WeakReference;\n\n"
            "    invoke-direct {v0, v13}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V\n\n"
            "    sput-object v0, Lkl/ime/go/GOKSettingsUI;->sCachedHomeRoot:Ljava/lang/ref/WeakReference;\n",
            "renderMainHome store root")
        src = _replace_method(src, "renderMainHome(Landroid/app/Activity;)V", body)
        if "sCachedHomeAct:Landroid/app/Activity;" in src or \
           "sCachedHomeRoot:Landroid/view/View;" in src:
            raise ValueError("strong cache reference remains")
        write_text(smali, src)
        log.append("[OK] item3 GOKSettingsUI: home cache WeakReference (no static Activity/View leak)")
    except ValueError as exc:
        log.append(f"[WARN] item3 GOKSettingsUI: {exc}")


_LOG_DIR_METHOD = '''

.method public static getLogDir(Landroid/content/Context;)Ljava/io/File;
    .locals 5

    if-eqz p0, :gok_log_ctx

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :gok_log_have

    :gok_log_ctx
    sget-object p0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    :gok_log_have
    if-nez p0, :gok_log_go

    sget-object p0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    :gok_log_go
    const/4 v0, 0x0

    if-eqz p0, :gok_log_null

    :try_start_gok_log
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :gok_log_fallback

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :gok_log_migrate

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :gok_log_fallback

    :gok_log_migrate
    new-instance v2, Ljava/io/File;

    const-string v3, "logs.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :gok_log_done

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :gok_log_done

    new-instance v4, Ljava/io/File;

    const-string v0, "logs.txt"

    invoke-direct {v4, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :gok_log_done

    invoke-virtual {v4, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :gok_log_done
    return-object v1
    :try_end_gok_log
    .catchall {:try_start_gok_log .. :try_end_gok_log} :catchall_gok_log

    :catchall_gok_log
    move-exception v1

    :gok_log_fallback
    invoke-static {p0}, Lkl/ime/go/ModernKit;->getAppStorageDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    return-object p0

    :gok_log_null
    return-object v0
.end method
'''


def patch_item12_log_internal(root: pathlib.Path, log: list[str]) -> None:
    """Item 12: logs.txt lives in internal filesDir, not external files dir.

    Only the log sites move (write/read/clear/ensure in ModernKit, view/
    clear/export in GOKSettingsUI) via a new ModernKit.getLogDir; other
    getAppStorageDir users (settings.txt import/export) keep their folder.
    getLogDir migrates a legacy external logs.txt by rename when the
    internal file does not exist yet, and falls back to the old folder
    only if internal storage is unavailable, so view/export keep working.
    """
    mk = find_smali(root, "kl/ime/go/ModernKit.smali")
    ui = find_smali(root, "kl/ime/go/GOKSettingsUI.smali")
    if not mk or not ui:
        log.append("[SKIP] item12 ModernKit/GOKSettingsUI not found")
        return
    src = read_text(mk)
    if "getLogDir(Landroid/content/Context;)Ljava/io/File;" in src:
        log.append("[NOOP] item12 ModernKit: getLogDir already patched")
        return
    try:
        _, body = _method_body(src, "getAppStorageDir(Landroid/content/Context;)Ljava/io/File;")
        src = _replace_method(
            src, "getAppStorageDir(Landroid/content/Context;)Ljava/io/File;",
            body + _LOG_DIR_METHOD)
        for header in ("clearLogsFile(Landroid/content/Context;)V",
                       "ensureStorageFiles(Landroid/content/Context;)V",
                       "readLogsText(Landroid/content/Context;)Ljava/lang/String;",
                       "writeLogLineSync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V"):
            _, body = _method_body(src, header)
            body = _sub_once(
                body,
                "Lkl/ime/go/ModernKit;->getAppStorageDir(Landroid/content/Context;)Ljava/io/File;",
                "Lkl/ime/go/ModernKit;->getLogDir(Landroid/content/Context;)Ljava/io/File;",
                f"{header} log dir")
            src = _replace_method(src, header, body)
        write_text(mk, src)

        src = read_text(ui)
        for header in ("exportLogsToDownloads(Landroid/app/Activity;)V",
                       "lambda$renderMiscPage$69(Landroid/app/Activity;)V",
                       "lambda$renderMiscPage$70(Landroid/app/Activity;Lkl/ime/go/GOKSettingsUI$Palette;ZLandroid/view/View;)V"):
            _, body = _method_body(src, header)
            body = _sub_once(
                body,
                "Lkl/ime/go/ModernKit;->getAppStorageDir(Landroid/content/Context;)Ljava/io/File;",
                "Lkl/ime/go/ModernKit;->getLogDir(Landroid/content/Context;)Ljava/io/File;",
                f"{header} log dir")
            src = _replace_method(src, header, body)
        write_text(ui, src)
        log.append("[OK] item12 logs: internal filesDir via getLogDir, legacy external log migrated, view/export unchanged")
    except ValueError as exc:
        log.append(f"[WARN] item12 logs: {exc}")


# Item 18: resources proven unreferenced (no R-field ref, no ID const, no
# @type/name XML ref, no name literal for getIdentifier) in build 193.
_DEAD_RESOURCES = [
    ("array", "d123"), ("array", "sga"),
    ("drawable", "bgla"),
    ("layout", "bqthm9"), ("layout", "d123"),
    ("string", "ad"), ("string", "ad1"), ("string", "arw"),
    ("string", "ft"), ("string", "mo"), ("string", "ms"),
    ("string", "mth"), ("string", "mtt"), ("string", "oe"),
    ("string", "pi1"), ("string", "sd"), ("string", "sfs"),
    ("string", "sm"), ("string", "ss"), ("string", "str"),
    ("string", "t9b"), ("string", "ttc_"), ("string", "ud_"),
    ("string", "vier"),
]


def patch_item18_dead_resources(root: pathlib.Path, log: list[str]) -> None:
    """Item 18: remove proven-dead resources; label/bg polish already done.

    Trailing-space labels and bg.xml were fixed by earlier patches and are
    verified clean; here the 24 resources with no reference of any kind
    (R field, ID constant, XML @ref, getIdentifier name literal) are
    removed together with their public.xml pins. Other IDs stay pinned.
    """
    res = root / "res"
    removed = 0
    for typ, name in _DEAD_RESOURCES:
        if typ in ("layout", "drawable"):
            for f in res.glob(f"{typ}*/{name}.*"):
                f.unlink()
                removed += 1
        else:
            for f in res.glob(f"values*/*.xml"):
                if f.name == "public.xml":
                    continue
                src = read_text(f)
                new = re.sub(
                    r'[ \t]*<(?:string|string-array|array) name="' + name +
                    r'">.*?</(?:string|string-array|array)>\n', "", src, flags=re.S)
                new = re.sub(
                    r'[ \t]*<string name="' + name + r'">[^<]*</string>\n', "", new)
                if new != src:
                    write_text(f, new)
                    removed += 1
    pub = res / "values" / "public.xml"
    if pub.is_file():
        src = read_text(pub)
        new = src
        for typ, name in _DEAD_RESOURCES:
            new = re.sub(r'[ \t]*<public type="' + typ + r'" name="' + name +
                         r'" id="0x[0-9a-f]+" />\n', "", new)
        if new != src:
            write_text(pub, new)
    if removed:
        log.append(f"[OK] item18 resources: {removed} dead resource(s) removed "
                   f"({len(_DEAD_RESOURCES)} names), labels/bg already polished")
    else:
        log.append("[NOOP] item18 resources: dead resources already removed")


def patch_release_version(root: pathlib.Path, log: list[str]) -> None:
    """Release versioning: versionName 0.0.1-pr, versionCode 200.

    Owner rule (2026-12-23): this release is 0.0.1-pr / versionCode 200;
    every later revision bumps versionCode by 1 (201, 202, ...). To bump,
    edit RELEASE_VERSION_CODE / RELEASE_VERSION_NAME below.
    apktool keeps the version in apktool.yml (manifest attrs are stripped
    on decode); patch both places so badging reads exactly this version.
    The `ver` update-notification logic reads the real PackageInfo
    versionCode (gokApplyNeutralDefaults), so only its hardcoded
    fallback constant and the DefaultSettings dump token are aligned.
    """
    version_code = 200
    version_name = "0.0.1-pr"
    changed = []

    yml = root / "apktool.yml"
    if yml.is_file():
        text = read_text(yml)
        new = re.sub(r"(?m)^(\s*versionCode:\s*)\S+$",
                     rf"\g<1>{version_code}", text)
        new = re.sub(r"(?m)^(\s*versionName:\s*).+$",
                     rf"\g<1>{version_name}", new)
        if new != text:
            write_text(yml, new)
            changed.append("apktool.yml")
    else:
        log.append("[WARN] release version: apktool.yml not found")

    manifest = root / "AndroidManifest.xml"
    if manifest.is_file():
        text = read_text(manifest)
        new = re.sub(r'android:versionCode="\d+"',
                     f'android:versionCode="{version_code}"', text)
        new = re.sub(r'android:versionName="[^"]*"',
                     f'android:versionName="{version_name}"', new)
        if new != text:
            write_text(manifest, new)
            changed.append("AndroidManifest.xml")

    modern = find_smali(root, "kl/ime/go/ModernKit.smali")
    if modern is not None:
        text = read_text(modern)
        # Fallback ver constant inside gokApplyNeutralDefaults only.
        new = re.sub(
            r"(\.method public static gokApplyNeutralDefaults"
            r"\(Landroid/content/Context;\)V.*?const/16 v7, )0x[0-9a-f]+",
            rf"\g<1>{version_code:#x}", text, count=1, flags=re.S)
        if new != text:
            write_text(modern, new)
            changed.append("ModernKit ver fallback")

    defaults = find_smali(root, "kl/ime/go/DefaultSettings.smali")
    if defaults is not None:
        text = read_text(defaults)
        new = re.sub(r"__ver::\d+::I", f"__ver::{version_code}::I", text)
        if new != text:
            write_text(defaults, new)
            changed.append("DefaultSettings ver token")

    if changed:
        log.append(f"[OK] release version: {version_name} / versionCode "
                   f"{version_code} ({', '.join(changed)})")
    else:
        log.append(f"[NOOP] release version: already {version_name} / "
                   f"versionCode {version_code}")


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
    patch_password_setting_respect(root, log)
    patch_p11_ime_subtype(root, log)
    patch_p12_exported_launcher(root, log)
    patch_p13_lifecycle_guards(root, log)
    patch_p14_notifications(root, log)
    patch_p15_logging(root, log)
    patch_p16_commit_to_apply(root, log)
    patch_clipboard_permanent_persistence(root, log)
    patch_p17_honso_plugin_pin(root, log)
    patch_r1_binary_dictionary(root, log)
    patch_r2_user_dictionary_import(root, log)
    patch_r5_target_sdk_35(root, log)
    patch_r8_neutral_defaults(root, log)
    patch_crash_open_guards(root, log)
    patch_ime_default_crash_guards(root, log)
    patch_missing_rowstyler(root, log)
    patch_k_te_field_type(root, log)
    patch_item3_weak_home_cache(root, log)
    patch_item12_log_internal(root, log)
    patch_item18_dead_resources(root, log)
    patch_release_version(root, log)

    print("=== G'Okeyboard Patch Report ===")
    for entry in log:
        print(entry)

    warns = [l for l in log if l.startswith("[WARN]")]
    if warns:
        print(f"\nCompleted with {len(warns)} warning(s).", file=sys.stderr)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
