.class public final Lkl/ime/go/KeyAccessibility;
.super Ljava/lang/Object;
.source "KeyAccessibility.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/go/KeyAccessibility$Provider;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 2

    :try_start_0
    if-eqz p0, :cond_0

    new-instance v0, Lkl/ime/go/KeyAccessibility$Provider;

    invoke-direct {v0, p0}, Lkl/ime/go/KeyAccessibility$Provider;-><init>(Landroid/view/View;)V

    return-object v0

    :cond_0
    const/4 v1, 0x0

    return-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    return-object v1
.end method

# Reflective call into the keyboard's own (package-private/private) layout
# code in kl.ime.oh. All arguments are ints; argc is 0..3. Returns the boxed
# result, or null on any failure. Never throws.
.method public static refl(Ljava/lang/Object;Ljava/lang/String;IIII)Ljava/lang/Object;
    .locals 8

    :try_start_0
    if-eqz p0, :cond_null

    if-eqz p1, :cond_null

    if-ltz p5, :cond_null

    const/4 v5, 0x3

    if-gt p5, v5, :cond_null

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v1, p5, [Ljava/lang/Class;

    const/4 v2, 0x0

    :goto_pt
    if-ge v2, p5, :cond_pt_done

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_pt

    :cond_pt_done
    invoke-virtual {v0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v4, p5, [Ljava/lang/Object;

    if-lez p5, :cond_args_done

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v2, 0x0

    aput-object v6, v4, v2

    const/4 v5, 0x2

    if-lt p5, v5, :cond_args_done

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v2, 0x1

    aput-object v6, v4, v2

    const/4 v5, 0x3

    if-lt p5, v5, :cond_args_done

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v2, 0x2

    aput-object v6, v4, v2

    :cond_args_done
    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    return-object v7

    :cond_null
    const/4 v7, 0x0

    return-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const/4 v7, 0x0

    return-object v7
.end method

# Reflective field read on the keyboard's own classes. Null on any failure.
.method public static reflField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    :try_start_0
    if-eqz p0, :cond_null

    if-eqz p1, :cond_null

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3

    :cond_null
    const/4 v3, 0x0

    return-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const/4 v3, 0x0

    return-object v3
.end method

# Human-readable English label for one layout char.
# flags bit0: shift is on (letters are shown uppercase)
# flags bit1: suggestion-expanded bottom row ('<'/'>' page through suggestions)
# Returns null for spacer/empty cells that must not become nodes.
.method public static labelFor(CI)Ljava/lang/String;
    .locals 6

    :try_start_0
    if-eqz p0, :cond_null

    const/4 v0, 0x1

    if-eq p0, v0, :cond_null

    sparse-switch p0, :sswitch_data_0

    const/16 v0, 0x20

    if-ne p0, v0, :cond_not_space

    const-string v1, "Space"

    return-object v1

    :cond_not_space
    const/16 v0, 0xa

    if-ne p0, v0, :cond_not_enter

    const-string v1, "Enter"

    return-object v1

    :cond_not_enter
    const/16 v0, 0x9

    if-ne p0, v0, :cond_not_tab

    const-string v1, "Tab"

    return-object v1

    :cond_not_tab
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_not_moved

    const/16 v0, 0x3c

    if-ne p0, v0, :cond_not_prev

    const-string v1, "Previous suggestions"

    return-object v1

    :cond_not_prev
    const/16 v0, 0x3e

    if-ne p0, v0, :cond_not_moved

    const-string v1, "Next suggestions"

    return-object v1

    :cond_not_moved
    const/16 v0, 0x20

    if-ge p0, v0, :cond_not_control

    const-string v1, "Key"

    return-object v1

    :cond_not_control
    const v0, 0xf800

    if-lt p0, v0, :cond_not_f8

    const v0, 0xf900

    if-ge p0, v0, :cond_not_f8

    # Unmapped function key: use the layout's own name table via L.f8s,
    # unless it is a glyph TalkBack cannot read.
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    if-eqz v2, :cond_function_key

    invoke-virtual {v2, p0}, Lkl/ime/oh/L;->f8s(C)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkl/ime/go/KeyAccessibility;->readable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_function_key

    return-object v1

    :cond_function_key
    const-string v1, "Function key"

    return-object v1

    :cond_not_f8
    const v0, 0xe000

    if-lt p0, v0, :cond_plain

    # Macro/private-use key (123, Sym, AltGr, Fn, Edit ranges): the layout
    # code expands it to text via L.g / L.ts.
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    if-eqz v2, :cond_key

    invoke-virtual {v2, p0}, Lkl/ime/oh/L;->g(C)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkl/ime/go/KeyAccessibility;->readable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_try_ts

    return-object v1

    :cond_try_ts
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v2, p0}, Lkl/ime/oh/L;->ts(C)Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_key

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkl/ime/go/KeyAccessibility;->readable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_key

    return-object v1

    :cond_key
    const-string v1, "Key"

    return-object v1

    :cond_plain
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_no_shift

    invoke-static {p0}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v0

    if-eqz v0, :cond_no_shift

    invoke-static {p0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p0

    :cond_no_shift
    invoke-static {p0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_null
    const/4 v1, 0x0

    return-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const-string v1, "Key"

    return-object v1

    :sswitch_0
    const-string v1, "F10"

    return-object v1

    :sswitch_1
    const-string v1, "F11"

    return-object v1

    :sswitch_2
    const-string v1, "F12"

    return-object v1

    :sswitch_3
    const-string v1, "F1"

    return-object v1

    :sswitch_4
    const-string v1, "F2"

    return-object v1

    :sswitch_5
    const-string v1, "F3"

    return-object v1

    :sswitch_6
    const-string v1, "F4"

    return-object v1

    :sswitch_7
    const-string v1, "F5"

    return-object v1

    :sswitch_8
    const-string v1, "F6"

    return-object v1

    :sswitch_9
    const-string v1, "F7"

    return-object v1

    :sswitch_a
    const-string v1, "F8"

    return-object v1

    :sswitch_b
    const-string v1, "F9"

    return-object v1

    :sswitch_c
    const-string v1, "Control"

    return-object v1

    :sswitch_d
    const-string v1, "Alt"

    return-object v1

    :sswitch_e
    const-string v1, "Escape"

    return-object v1

    :sswitch_f
    const-string v1, "Tab"

    return-object v1

    :sswitch_10
    const-string v1, "Home"

    return-object v1

    :sswitch_11
    const-string v1, "End"

    return-object v1

    :sswitch_12
    const-string v1, "Page up"

    return-object v1

    :sswitch_13
    const-string v1, "Page down"

    return-object v1

    :sswitch_14
    const-string v1, "Insert"

    return-object v1

    :sswitch_15
    const-string v1, "Break"

    return-object v1

    :sswitch_16
    const-string v1, "Function"

    return-object v1

    :sswitch_17
    const-string v1, "Scroll lock"

    return-object v1

    :sswitch_18
    const-string v1, "Num lock"

    return-object v1

    :sswitch_19
    const-string v1, "Forward delete"

    return-object v1

    :sswitch_1a
    const-string v1, "Copy"

    return-object v1

    :sswitch_1b
    const-string v1, "Paste"

    return-object v1

    :sswitch_1c
    const-string v1, "Cut"

    return-object v1

    :sswitch_1d
    const-string v1, "Select all"

    return-object v1

    :sswitch_1e
    const-string v1, "Shift"

    return-object v1

    :sswitch_1f
    const-string v1, "Enter"

    return-object v1

    :sswitch_20
    const-string v1, "Delete word"

    return-object v1

    :sswitch_21
    const-string v1, "System request"

    return-object v1

    :sswitch_22
    const-string v1, "Space"

    return-object v1

    :sswitch_23
    const-string v1, "Caps lock"

    return-object v1

    :sswitch_24
    const-string v1, "Voice input"

    return-object v1

    :sswitch_25
    const-string v1, "Delete"

    return-object v1

    :sswitch_26
    const-string v1, "Exit"

    return-object v1

    :sswitch_27
    const-string v1, "Wide"

    return-object v1

    :sswitch_28
    const-string v1, "ABC"

    return-object v1

    :sswitch_29
    const-string v1, "Accents"

    return-object v1

    :sswitch_2a
    const-string v1, "Translate"

    return-object v1

    :sswitch_2b
    const-string v1, "Lock"

    return-object v1

    :sswitch_2c
    const-string v1, "Undo"

    return-object v1

    :sswitch_2d
    const-string v1, "Redo"

    return-object v1

    :sswitch_2e
    const-string v1, "Clipboard"

    return-object v1

    :sswitch_2f
    const-string v1, "Tools"

    return-object v1

    :sswitch_30
    const-string v1, "Search"

    return-object v1

    :sswitch_31
    const-string v1, "Move left"

    return-object v1

    :sswitch_32
    const-string v1, "Move right"

    return-object v1

    :sswitch_33
    const-string v1, "Move up"

    return-object v1

    :sswitch_34
    const-string v1, "Move down"

    return-object v1

    :sswitch_35
    const-string v1, "Hide keyboard"

    return-object v1

    :sswitch_36
    const-string v1, "Numbers"

    return-object v1

    :sswitch_37
    const-string v1, "Symbols"

    return-object v1

    :sswitch_38
    const-string v1, "AltGr"

    return-object v1

    :sswitch_39
    const-string v1, "Edit"

    return-object v1

    :sswitch_3a
    const-string v1, "Emoji"

    return-object v1

    :sswitch_3b
    const-string v1, "LB"

    return-object v1

    :sswitch_3c
    const-string v1, "RB"

    return-object v1

    :sswitch_3d
    const-string v1, "Info"

    return-object v1

    :sswitch_3e
    const-string v1, "Shift"

    return-object v1

    :sswitch_3f
    const-string v1, "Symbols"

    return-object v1

    :sswitch_40
    const-string v1, "Switch keyboard"

    return-object v1

    :sswitch_41
    const-string v1, "Languages"

    return-object v1

    :sswitch_42
    const-string v1, "Layouts"

    return-object v1

    :sswitch_43
    const-string v1, "Language"

    return-object v1

    :sswitch_44
    const-string v1, "Auto correct"

    return-object v1

    :sswitch_45
    const-string v1, "Predict"

    return-object v1

    :sswitch_46
    const-string v1, "Auto capitalize"

    return-object v1

    :sswitch_47
    const-string v1, "Punctuation"

    return-object v1

    :sswitch_48
    const-string v1, "Insert space"

    return-object v1

    :sswitch_49
    const-string v1, "Word right"

    return-object v1

    :sswitch_4a
    const-string v1, "Word left"

    return-object v1

    :sswitch_4b
    const-string v1, "Symbol color"

    return-object v1

    :sswitch_4c
    const-string v1, "Quick import"

    return-object v1

    :sswitch_4d
    const-string v1, "Select word"

    return-object v1

    :sswitch_55
    const-string v1, "Quick export"

    return-object v1

    :sswitch_56
    const-string v1, "Pause"

    return-object v1

    :sswitch_57
    const-string v1, "Save"

    return-object v1

    :sswitch_58
    const-string v1, "Cursor"

    return-object v1

    :sswitch_59
    const-string v1, "Colon"

    return-object v1

    :sswitch_5a
    const-string v1, "MT"

    return-object v1

    :sswitch_5b
    const-string v1, "T9"

    return-object v1

    :sswitch_5c
    const-string v1, "Size"

    return-object v1

    :sswitch_5d
    const-string v1, "DeepL"

    return-object v1

    :sswitch_data_0
    .sparse-switch
        0xf800 -> :sswitch_0
        0xf801 -> :sswitch_1
        0xf802 -> :sswitch_2
        0xf803 -> :sswitch_3
        0xf804 -> :sswitch_4
        0xf805 -> :sswitch_5
        0xf806 -> :sswitch_6
        0xf807 -> :sswitch_7
        0xf808 -> :sswitch_8
        0xf809 -> :sswitch_9
        0xf80a -> :sswitch_a
        0xf80b -> :sswitch_b
        0xf80c -> :sswitch_c
        0xf80d -> :sswitch_d
        0xf80e -> :sswitch_e
        0xf80f -> :sswitch_f
        0xf810 -> :sswitch_10
        0xf811 -> :sswitch_11
        0xf812 -> :sswitch_12
        0xf813 -> :sswitch_13
        0xf814 -> :sswitch_14
        0xf815 -> :sswitch_15
        0xf816 -> :sswitch_16
        0xf817 -> :sswitch_17
        0xf818 -> :sswitch_18
        0xf819 -> :sswitch_19
        0xf81a -> :sswitch_1a
        0xf81b -> :sswitch_1b
        0xf81c -> :sswitch_1c
        0xf81d -> :sswitch_1d
        0xf81e -> :sswitch_1e
        0xf81f -> :sswitch_1f
        0xf820 -> :sswitch_20
        0xf821 -> :sswitch_21
        0xf822 -> :sswitch_22
        0xf823 -> :sswitch_23
        0xf824 -> :sswitch_24
        0xf825 -> :sswitch_25
        0xf826 -> :sswitch_26
        0xf827 -> :sswitch_27
        0xf828 -> :sswitch_28
        0xf829 -> :sswitch_29
        0xf82a -> :sswitch_2a
        0xf82b -> :sswitch_2b
        0xf82c -> :sswitch_2c
        0xf82d -> :sswitch_2d
        0xf82e -> :sswitch_2e
        0xf82f -> :sswitch_2f
        0xf830 -> :sswitch_30
        0xf831 -> :sswitch_31
        0xf832 -> :sswitch_32
        0xf833 -> :sswitch_33
        0xf834 -> :sswitch_34
        0xf835 -> :sswitch_35
        0xf836 -> :sswitch_36
        0xf837 -> :sswitch_37
        0xf838 -> :sswitch_38
        0xf839 -> :sswitch_39
        0xf83a -> :sswitch_3a
        0xf83b -> :sswitch_3b
        0xf83c -> :sswitch_3c
        0xf83d -> :sswitch_3d
        0xf83e -> :sswitch_3e
        0xf83f -> :sswitch_3f
        0xf840 -> :sswitch_40
        0xf841 -> :sswitch_41
        0xf842 -> :sswitch_42
        0xf843 -> :sswitch_43
        0xf844 -> :sswitch_44
        0xf845 -> :sswitch_45
        0xf846 -> :sswitch_46
        0xf847 -> :sswitch_47
        0xf848 -> :sswitch_48
        0xf849 -> :sswitch_49
        0xf84a -> :sswitch_4a
        0xf84b -> :sswitch_4b
        0xf84c -> :sswitch_4c
        0xf84d -> :sswitch_4d
        0xf855 -> :sswitch_55
        0xf856 -> :sswitch_56
        0xf857 -> :sswitch_57
        0xf858 -> :sswitch_58
        0xf859 -> :sswitch_59
        0xf85a -> :sswitch_5a
        0xf85b -> :sswitch_5b
        0xf85c -> :sswitch_5c
        0xf85d -> :sswitch_5d
    .end sparse-switch
.end method

# Returns s trimmed if TalkBack can read it (starts with a letter/digit or
# plain ASCII), otherwise null. Rejects private-use and symbol glyphs.
.method public static readable(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    :try_start_0
    if-eqz p0, :cond_null

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_null

    const-string v1, "err"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_null

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x7f

    if-gt v0, v1, :cond_non_ascii

    return-object p0

    :cond_non_ascii
    invoke-static {v0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v0

    if-eqz v0, :cond_null

    return-object p0

    :cond_null
    const/4 v2, 0x0

    return-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const/4 v2, 0x0

    return-object v2
.end method
