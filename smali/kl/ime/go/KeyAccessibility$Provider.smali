.class public final Lkl/ime/go/KeyAccessibility$Provider;
.super Landroid/view/accessibility/AccessibilityNodeProvider;
.source "KeyAccessibility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/go/KeyAccessibility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Provider"
.end annotation


# instance fields
.field public bounds:[I

.field public count:I

.field public focused:I

.field public host:Landroid/view/View;

.field public labels:[Ljava/lang/String;

.field public rootBottom:I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    invoke-direct {p0}, Landroid/view/accessibility/AccessibilityNodeProvider;-><init>()V

    iput-object p1, p0, Lkl/ime/go/KeyAccessibility$Provider;->host:Landroid/view/View;

    const/4 v0, -0x1

    iput v0, p0, Lkl/ime/go/KeyAccessibility$Provider;->focused:I

    const/16 v0, 0x100

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lkl/ime/go/KeyAccessibility$Provider;->labels:[Ljava/lang/String;

    const/16 v0, 0x400

    new-array v1, v0, [I

    iput-object v1, p0, Lkl/ime/go/KeyAccessibility$Provider;->bounds:[I

    return-void
.end method


# virtual methods
# Layout char at (row, col) for state st, mirroring K$D1.g: the expanded
# bottom row reads K$D1.slr, everything else reads L.g(st, row, col).
.method public charAt(IIII[C)I
    .locals 7

    :try_start_0
    if-eqz p4, :cond_normal

    if-eqz p5, :cond_normal

    if-ltz p3, :cond_zero

    array-length v0, p5

    if-ge p3, v0, :cond_zero

    aget-char v0, p5, p3

    return v0

    :cond_normal
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    const-string v1, "g"

    move v2, p1

    move v3, p2

    move v4, p3

    const/4 v5, 0x3

    invoke-static/range {v0 .. v5}, Lkl/ime/go/KeyAccessibility;->refl(Ljava/lang/Object;Ljava/lang/String;IIII)Ljava/lang/Object;

    move-result-object v6

    instance-of v0, v6, Ljava/lang/Character;

    if-eqz v0, :cond_zero

    check-cast v6, Ljava/lang/Character;

    invoke-virtual {v6}, Ljava/lang/Character;->charValue()C

    move-result v0

    return v0

    :cond_zero
    const/4 v0, 0x0

    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

# Rebuild the key snapshot from the live layout, mirroring the geometry in
# K$D1.cb/r (row heights, column widths, centered short row, wide keys made
# of repeated chars) and the origin used by V.d / V.te (mX+osX, osY).
# On any failure the snapshot is empty; this never throws.
.method public refresh()V
    .locals 38
    # Register note: .locals 38 makes p0=v38, so 4-bit-operand
    # insns stage through v0 (dead after the clipboard check)
    # and v1 (M.v, dead after osY) as low scratch registers.

    const/16 v23, 0x0

    move/from16 v0, v23
    move-object/from16 v1, p0
    iput v0, v1, Lkl/ime/go/KeyAccessibility$Provider;->count:I

    move/from16 v0, v23
    move-object/from16 v1, p0
    iput v0, v1, Lkl/ime/go/KeyAccessibility$Provider;->rootBottom:I

    :try_start_0
    move-object/from16 v0, p0
    iget-object v0, v0, Lkl/ime/go/KeyAccessibility$Provider;->host:Landroid/view/View;

    if-eqz v0, :cond_done

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v4, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    if-eqz v1, :cond_done

    if-eqz v2, :cond_done

    if-eqz v3, :cond_done

    # Non-popup clipboard page covers the keys; expose no key nodes then.
    if-eqz v4, :cond_no_clipboard

    iget-object v0, v4, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-nez v0, :cond_done

    :cond_no_clipboard
    iget-byte v5, v2, Lkl/ime/oh/K;->st:B

    # nr = K.nr() (private), fallback mirrors K.nr/L.nr.
    move-object/from16 v28, v2

    const-string v29, "nr"

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    invoke-static/range {v28 .. v33}, Lkl/ime/go/KeyAccessibility;->refl(Ljava/lang/Object;Ljava/lang/String;IIII)Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v0, v22
    instance-of v0, v0, Ljava/lang/Number;
    move/from16 v23, v0

    if-eqz v23, :cond_nr_fallback

    check-cast v22, Ljava/lang/Number;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Number;->intValue()I

    move-result v6

    goto :cond_nr_done

    :cond_nr_fallback
    const/16 v23, 0xc

    move/from16 v0, v23
    if-le v5, v0, :cond_nr_layout

    const/4 v6, 0x5

    goto :cond_nr_done

    :cond_nr_layout
    invoke-virtual {v3, v5}, Lkl/ime/oh/L;->nr(B)I

    move-result v6

    :cond_nr_done
    if-lez v6, :cond_done

    const/16 v23, 0x8

    move/from16 v0, v23
    if-gt v6, v0, :cond_done

    invoke-virtual {v2}, Lkl/ime/oh/K;->kh()F

    move-result v14

    const/16 v26, 0x0

    cmpl-float v23, v14, v26

    if-lez v23, :cond_done

    iget v15, v2, Lkl/ime/oh/K;->w:F

    cmpl-float v23, v15, v26

    if-gtz v23, :cond_width_done

    iget v0, v1, Lkl/ime/oh/V;->mW:I
    move/from16 v23, v0

    move/from16 v0, v23
    int-to-float v15, v0

    cmpl-float v23, v15, v26

    if-lez v23, :cond_done

    :cond_width_done
    iget v11, v1, Lkl/ime/oh/V;->mX:I

    invoke-virtual {v1}, Lkl/ime/oh/V;->osX()I

    move-result v23

    add-int v11, v11, v23

    invoke-virtual {v1}, Lkl/ime/oh/V;->osY()I

    move-result v12

    const/4 v13, 0x0

    if-eqz v4, :cond_moved_done

    iget-boolean v13, v4, Lkl/ime/oh/C;->moved:Z

    :cond_moved_done
    iget-boolean v0, v2, Lkl/ime/oh/K;->sh:Z
    move/from16 v25, v0

    if-eqz v13, :cond_flags_done

    or-int/lit8 v25, v25, 0x2

    :cond_flags_done
    invoke-static {}, Lkl/ime/go/CalcEngine;->isActive()Z

    move-result v36

    iget v0, v2, Lkl/ime/oh/K;->th1:I
    move/from16 v37, v0

    const/16 v24, 0x0

    if-eqz v13, :cond_slr_done

    iget-object v0, v2, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;
    move-object/from16 v28, v0

    const-string v29, "slr"

    invoke-static/range {v28 .. v29}, Lkl/ime/go/KeyAccessibility;->reflField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v0, v22
    instance-of v0, v0, [C
    move/from16 v23, v0

    if-eqz v23, :cond_slr_done

    check-cast v22, [C

    move-object/from16 v24, v22

    :cond_slr_done
    move-object/from16 v0, p0
    iget-object v0, v0, Lkl/ime/go/KeyAccessibility$Provider;->labels:[Ljava/lang/String;
    move-object/from16 v35, v0

    move-object/from16 v0, p0
    iget-object v0, v0, Lkl/ime/go/KeyAccessibility$Provider;->bounds:[I
    move-object/from16 v34, v0

    int-to-float v0, v12
    move/from16 v16, v0

    const/4 v10, 0x0

    const/4 v7, 0x0

    if-eqz v13, :cond_row_start_done

    add-int/lit8 v7, v6, -0x1

    move/from16 v28, v14

    move/from16 v29, v37

    move/from16 v30, v6

    invoke-static/range {v28 .. v30}, Lkl/ime/go/GOKSettingsUI;->getExpandedBottomRowTop(FII)F

    move-result v26

    add-float v16, v16, v26

    :cond_row_start_done
    :goto_row
    if-ge v7, v6, :cond_rows_done

    # cols = K.rn(row) (private), fallback L.rn1(st, row).
    if-eqz v13, :cond_cols_normal

    if-eqz v24, :cond_cols_normal

    move-object/from16 v0, v24
    array-length v8, v0

    goto :cond_cols_done

    :cond_cols_normal
    move-object/from16 v28, v2

    const-string v29, "rn"

    move/from16 v30, v7

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x1

    invoke-static/range {v28 .. v33}, Lkl/ime/go/KeyAccessibility;->refl(Ljava/lang/Object;Ljava/lang/String;IIII)Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v0, v22
    instance-of v0, v0, Ljava/lang/Number;
    move/from16 v23, v0

    if-eqz v23, :cond_cols_fallback

    check-cast v22, Ljava/lang/Number;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Number;->intValue()I

    move-result v8

    goto :cond_cols_done

    :cond_cols_fallback
    invoke-virtual {v3, v5, v7}, Lkl/ime/oh/L;->rn1(II)I

    move-result v8

    :cond_cols_done
    # row height, mirroring K$D1.r: first row scaled by th1, last row
    # stretches to K.h.
    if-nez v13, :cond_rowh_last

    add-int/lit8 v23, v6, -0x1

    move/from16 v0, v23
    if-ne v7, v0, :cond_rowh_normal

    :cond_rowh_last

    move-object/from16 v28, v2

    const-string v29, "h"

    invoke-static/range {v28 .. v29}, Lkl/ime/go/KeyAccessibility;->reflField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v0, v22
    instance-of v0, v0, Ljava/lang/Number;
    move/from16 v23, v0

    if-eqz v23, :cond_rowh_kh

    check-cast v22, Ljava/lang/Number;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Number;->floatValue()F

    move-result v26

    int-to-float v0, v12
    move/from16 v17, v0

    add-float v26, v26, v17

    sub-float v17, v26, v16

    const/16 v26, 0x0

    cmpl-float v23, v17, v26

    if-gtz v23, :cond_rowh_done

    :cond_rowh_kh
    move/from16 v17, v14

    goto :cond_rowh_done

    :cond_rowh_normal
    if-nez v7, :cond_rowh_kh2

    add-int/lit8 v23, v37, 0xa

    move/from16 v0, v23
    int-to-float v0, v0
    move/from16 v26, v0

    mul-float v17, v14, v26

    const/high16 v26, 0x42480000    # 50.0f

    div-float v17, v17, v26

    goto :cond_rowh_done

    :cond_rowh_kh2
    move/from16 v17, v14

    :cond_rowh_done
    if-lez v8, :cond_next_row

    const/16 v23, 0x20

    move/from16 v0, v23
    if-gt v8, v0, :cond_next_row

    int-to-float v0, v8
    move/from16 v26, v0

    div-float v18, v15, v26

    int-to-float v0, v11
    move/from16 v19, v0

    # Centered short row (K.asd): narrower keys, half-key left offset.
    if-nez v13, :cond_asd_done

    move-object/from16 v28, v2

    const-string v29, "asd"

    move/from16 v30, v7

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x1

    invoke-static/range {v28 .. v33}, Lkl/ime/go/KeyAccessibility;->refl(Ljava/lang/Object;Ljava/lang/String;IIII)Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v0, v22
    instance-of v0, v0, Ljava/lang/Boolean;
    move/from16 v23, v0

    if-eqz v23, :cond_asd_done

    check-cast v22, Ljava/lang/Boolean;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v23

    if-eqz v23, :cond_asd_done

    add-int/lit8 v23, v8, 0x1

    move/from16 v0, v23
    int-to-float v0, v0
    move/from16 v26, v0

    div-float v18, v15, v26

    const/high16 v26, 0x40000000    # 2.0f

    div-float v26, v18, v26

    add-float v19, v19, v26

    :cond_asd_done
    const/4 v9, 0x0

    :goto_col
    if-ge v9, v8, :cond_next_row

    const/16 v23, 0xd

    move/from16 v0, v23
    if-eq v5, v0, :cond_tool_char

    move-object/from16 v28, p0

    move/from16 v29, v5

    move/from16 v30, v7

    move/from16 v31, v9

    move/from16 v32, v13

    move-object/from16 v33, v24

    invoke-virtual/range {v28 .. v33}, Lkl/ime/go/KeyAccessibility$Provider;->charAt(IIII[C)I

    move-result v20

    goto :cond_char_done

    :cond_tool_char
    const/16 v20, 0x0

    :cond_char_done
    const/16 v21, 0x1

    const/16 v23, 0xd

    move/from16 v0, v23
    if-eq v5, v0, :cond_span_done

    const/16 v23, 0x1

    move/from16 v0, v20
    move/from16 v1, v23
    if-le v0, v1, :cond_span_done

    :goto_span
    add-int v23, v9, v21

    move/from16 v0, v23
    if-ge v0, v8, :cond_span_done

    move-object/from16 v28, p0

    move/from16 v29, v5

    move/from16 v30, v7

    move/from16 v31, v23

    move/from16 v32, v13

    move-object/from16 v33, v24

    invoke-virtual/range {v28 .. v33}, Lkl/ime/go/KeyAccessibility$Provider;->charAt(IIII[C)I

    move-result v23

    move/from16 v0, v23
    move/from16 v1, v20
    if-ne v0, v1, :cond_span_done

    add-int/lit8 v21, v21, 0x1

    goto :goto_span

    :cond_span_done
    const/16 v23, 0xd

    move/from16 v0, v23
    if-ne v5, v0, :cond_label_normal

    # Tool page labels come from K.tt(row, col).
    move-object/from16 v28, v2

    const-string v29, "tt"

    move/from16 v30, v7

    move/from16 v31, v9

    const/16 v32, 0x0

    const/16 v33, 0x2

    invoke-static/range {v28 .. v33}, Lkl/ime/go/KeyAccessibility;->refl(Ljava/lang/Object;Ljava/lang/String;IIII)Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v0, v22
    instance-of v0, v0, Ljava/lang/String;
    move/from16 v23, v0

    if-eqz v23, :cond_label_tool_fallback

    check-cast v22, Ljava/lang/String;

    invoke-static/range {v22 .. v22}, Lkl/ime/go/KeyAccessibility;->readable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    if-nez v22, :cond_label_done

    :cond_label_tool_fallback
    const-string v22, "Tool key"

    goto :cond_label_done

    :cond_label_normal
    move/from16 v28, v20

    move/from16 v29, v25

    invoke-static/range {v28 .. v29}, Lkl/ime/go/KeyAccessibility;->labelFor(CI)Ljava/lang/String;

    move-result-object v22

    :cond_label_done
    if-eqz v22, :cond_advance

    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->length()I

    move-result v23

    if-lez v23, :cond_advance

    # Calculator replaces row 0 with its own textbox; no key nodes there.
    if-eqz v36, :cond_add

    if-eqz v7, :cond_advance

    :cond_add
    const/16 v23, 0x100

    move/from16 v0, v23
    if-ge v10, v0, :cond_advance

    aput-object v22, v35, v10

    mul-int/lit8 v23, v10, 0x4

    move/from16 v26, v19

    invoke-static/range {v26 .. v26}, Ljava/lang/Math;->round(F)I

    move-result v27

    aput v27, v34, v23

    add-int/lit8 v23, v23, 0x1

    move/from16 v26, v16

    invoke-static/range {v26 .. v26}, Ljava/lang/Math;->round(F)I

    move-result v27

    aput v27, v34, v23

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v21
    int-to-float v0, v0
    move/from16 v26, v0

    mul-float v26, v26, v18

    add-float v26, v26, v19

    invoke-static/range {v26 .. v26}, Ljava/lang/Math;->round(F)I

    move-result v27

    aput v27, v34, v23

    add-int/lit8 v23, v23, 0x1

    add-float v26, v16, v17

    invoke-static/range {v26 .. v26}, Ljava/lang/Math;->round(F)I

    move-result v27

    aput v27, v34, v23

    move-object/from16 v0, p0
    iget v0, v0, Lkl/ime/go/KeyAccessibility$Provider;->rootBottom:I
    move/from16 v23, v0

    move/from16 v0, v27
    move/from16 v1, v23
    if-le v0, v1, :cond_root_done

    move/from16 v0, v27
    move-object/from16 v1, p0
    iput v0, v1, Lkl/ime/go/KeyAccessibility$Provider;->rootBottom:I

    :cond_root_done
    add-int/lit8 v10, v10, 0x1

    :cond_advance
    move/from16 v0, v21
    int-to-float v0, v0
    move/from16 v26, v0

    mul-float v26, v26, v18

    add-float v19, v19, v26

    add-int v9, v9, v21

    goto :goto_col

    :cond_next_row
    add-float v16, v16, v17

    add-int/lit8 v7, v7, 0x1

    goto :goto_row

    :cond_rows_done
    move-object/from16 v0, p0
    iput v10, v0, Lkl/ime/go/KeyAccessibility$Provider;->count:I

    :cond_done
    return-void
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const/16 v23, 0x0

    move/from16 v0, v23
    move-object/from16 v1, p0
    iput v0, v1, Lkl/ime/go/KeyAccessibility$Provider;->count:I

    move/from16 v0, v23
    move-object/from16 v1, p0
    iput v0, v1, Lkl/ime/go/KeyAccessibility$Provider;->rootBottom:I

    return-void
.end method

.method public createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 8

    :try_start_0
    invoke-virtual {p0}, Lkl/ime/go/KeyAccessibility$Provider;->refresh()V

    iget-object v1, p0, Lkl/ime/go/KeyAccessibility$Provider;->host:Landroid/view/View;

    if-eqz v1, :cond_null

    const/4 v4, -0x1

    if-ne p1, v4, :cond_child

    invoke-static {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    const-string v5, "android.view.View"

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    const-string v5, "Keyboard"

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocusable(Z)V

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v6

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v7

    iget v2, p0, Lkl/ime/go/KeyAccessibility$Provider;->rootBottom:I

    if-le v2, v7, :cond_root_bounds

    move v7, v2

    :cond_root_bounds
    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    const/4 v2, 0x0

    :goto_child
    iget v4, p0, Lkl/ime/go/KeyAccessibility$Provider;->count:I

    if-ge v2, v4, :cond_root_done

    invoke-virtual {v0, v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_child

    :cond_root_done
    return-object v0

    :cond_child
    if-ltz p1, :cond_null

    iget v4, p0, Lkl/ime/go/KeyAccessibility$Provider;->count:I

    if-ge p1, v4, :cond_null

    invoke-static {v1, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    const-string v5, "android.widget.Button"

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    iget-object v6, p0, Lkl/ime/go/KeyAccessibility$Provider;->labels:[Ljava/lang/String;

    aget-object v5, v6, p1

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v6, p0, Lkl/ime/go/KeyAccessibility$Provider;->bounds:[I

    mul-int/lit8 v2, p1, 0x4

    aget v4, v6, v2

    add-int/lit8 v2, v2, 0x1

    aget v5, v6, v2

    add-int/lit8 v2, v2, 0x1

    aget v7, v6, v2

    add-int/lit8 v2, v2, 0x1

    aget v2, v6, v2

    # v4=left v5=top v7=right v2=bottom; keep right/bottom non-empty.
    if-gt v7, v4, :cond_right_ok

    add-int/lit8 v7, v4, 0x1

    :cond_right_ok
    if-gt v2, v5, :cond_bottom_ok

    add-int/lit8 v2, v5, 0x1

    :cond_bottom_ok
    move v6, v7

    move v7, v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocusable(Z)V

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    iget v4, p0, Lkl/ime/go/KeyAccessibility$Provider;->focused:I

    if-ne p1, v4, :cond_not_focused

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    const/16 v4, 0x80

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    goto :cond_actions_done

    :cond_not_focused
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    const/16 v4, 0x40

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :cond_actions_done
    const/16 v4, 0x10

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    return-object v0

    :cond_null
    const/4 v0, 0x0

    return-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method public performAction(IILandroid/os/Bundle;)Z
    .locals 8

    :try_start_0
    const/16 v0, 0x40

    if-ne p2, v0, :cond_not_focus

    if-ltz p1, :cond_focus_root

    iget v0, p0, Lkl/ime/go/KeyAccessibility$Provider;->count:I

    if-lt p1, v0, :cond_focus_valid

    invoke-virtual {p0}, Lkl/ime/go/KeyAccessibility$Provider;->refresh()V

    iget v0, p0, Lkl/ime/go/KeyAccessibility$Provider;->count:I

    if-ge p1, v0, :cond_false

    :cond_focus_valid
    iput p1, p0, Lkl/ime/go/KeyAccessibility$Provider;->focused:I

    const v0, 0x8000

    invoke-virtual {p0, v0, p1}, Lkl/ime/go/KeyAccessibility$Provider;->sendEvent(II)V

    const/4 v0, 0x1

    return v0

    :cond_focus_root
    const/4 v0, -0x1

    iput v0, p0, Lkl/ime/go/KeyAccessibility$Provider;->focused:I

    const/4 v0, 0x1

    return v0

    :cond_not_focus
    const/16 v0, 0x80

    if-ne p2, v0, :cond_not_clear

    iget v0, p0, Lkl/ime/go/KeyAccessibility$Provider;->focused:I

    if-ne p1, v0, :cond_clear_done

    const/4 v0, -0x1

    iput v0, p0, Lkl/ime/go/KeyAccessibility$Provider;->focused:I

    :cond_clear_done
    const v0, 0x10000

    invoke-virtual {p0, v0, p1}, Lkl/ime/go/KeyAccessibility$Provider;->sendEvent(II)V

    const/4 v0, 0x1

    return v0

    :cond_not_clear
    const/16 v0, 0x10

    if-ne p2, v0, :cond_false

    if-ltz p1, :cond_false

    iget v0, p0, Lkl/ime/go/KeyAccessibility$Provider;->count:I

    if-lt p1, v0, :cond_click_valid

    invoke-virtual {p0}, Lkl/ime/go/KeyAccessibility$Provider;->refresh()V

    iget v0, p0, Lkl/ime/go/KeyAccessibility$Provider;->count:I

    if-ge p1, v0, :cond_false

    :cond_click_valid
    iget-object v1, p0, Lkl/ime/go/KeyAccessibility$Provider;->bounds:[I

    mul-int/lit8 v2, p1, 0x4

    aget v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    aget v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    aget v5, v1, v2

    add-int/lit8 v2, v2, 0x1

    aget v6, v1, v2

    add-int/2addr v3, v5

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v4, v6

    shr-int/lit8 v4, v4, 0x1

    invoke-virtual {p0, v3, v4}, Lkl/ime/go/KeyAccessibility$Provider;->clickAt(II)Z

    move-result v0

    if-eqz v0, :cond_false

    # Layout/labels may have changed (shift, symbols, ...): ask TalkBack
    # to re-read the subtree.
    const/16 v0, 0x800

    const/4 v7, -0x1

    invoke-virtual {p0, v0, v7}, Lkl/ime/go/KeyAccessibility$Provider;->sendEvent(II)V

    const/4 v0, 0x1

    return v0

    :cond_false
    const/4 v0, 0x0

    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

# Simulate a tap at host coordinates through the existing touch path
# (V$PV.onTouchEvent -> V.te -> K.te), so typing behavior is unchanged.
.method public clickAt(II)Z
    .locals 10

    :try_start_0
    iget-object v9, p0, Lkl/ime/go/KeyAccessibility$Provider;->host:Landroid/view/View;

    if-eqz v9, :cond_false

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    move-wide v2, v0

    const/4 v4, 0x0

    int-to-float v5, p1

    int-to-float v6, p2

    const/4 v7, 0x0

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v8}, Landroid/view/MotionEvent;->recycle()V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const/4 v4, 0x1

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v8}, Landroid/view/MotionEvent;->recycle()V

    const/4 v0, 0x1

    return v0

    :cond_false
    const/4 v0, 0x0

    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

.method public sendEvent(II)V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lkl/ime/go/KeyAccessibility$Provider;->host:Landroid/view/View;

    if-eqz v0, :cond_done

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_done

    invoke-static {p1}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v2

    invoke-virtual {v2, v0, p2}, Landroid/view/accessibility/AccessibilityEvent;->setSource(Landroid/view/View;I)V

    const-string v3, "android.widget.Button"

    invoke-virtual {v2, v3}, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_send

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/accessibility/AccessibilityEvent;->setPackageName(Ljava/lang/CharSequence;)V

    :cond_send
    invoke-interface {v1, v0, v2}, Landroid/view/ViewParent;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result v4

    if-nez v4, :cond_done

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityEvent;->recycle()V

    :cond_done
    return-void
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    return-void
.end method

.method public findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 2

    :try_start_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_null

    iget v0, p0, Lkl/ime/go/KeyAccessibility$Provider;->focused:I

    if-ltz v0, :cond_null

    invoke-virtual {p0, v0}, Lkl/ime/go/KeyAccessibility$Provider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    return-object v1

    :cond_null
    const/4 v1, 0x0

    return-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    return-object v1
.end method

.method public findAccessibilityNodeInfosByText(Ljava/lang/String;I)Ljava/util/List;
    .locals 8

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_done

    invoke-virtual {p0}, Lkl/ime/go/KeyAccessibility$Provider;->refresh()V

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_loop
    iget v3, p0, Lkl/ime/go/KeyAccessibility$Provider;->count:I

    if-ge v2, v3, :cond_done

    iget-object v4, p0, Lkl/ime/go/KeyAccessibility$Provider;->labels:[Ljava/lang/String;

    aget-object v4, v4, v2

    if-eqz v4, :cond_next

    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_next

    invoke-virtual {p0, v2}, Lkl/ime/go/KeyAccessibility$Provider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    if-eqz v6, :cond_next

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_next
    add-int/lit8 v2, v2, 0x1

    goto :goto_loop

    :cond_done
    return-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method
