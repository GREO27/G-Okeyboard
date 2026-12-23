.class public Lkl/ime/go/GOKSettingsUI$7;
.super Ljava/lang/Object;
.source "GOKSettingsUI.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/go/GOKSettingsUI;->setupModernColorPicker(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$curHSV:[F

.field final synthetic val$curRGBA:[I

.field final synthetic val$internalUpdate:[Z

.field final synthetic val$syncVisuals:Ljava/lang/Runnable;


# direct methods
.method constructor <init>([Z[I[FLjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 6136
    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$7;->val$internalUpdate:[Z

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$7;->val$curRGBA:[I

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$7;->val$curHSV:[F

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$7;->val$syncVisuals:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 5

    .line 6140
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$7;->val$internalUpdate:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-nez p1, :cond_1

    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-nez p1, :cond_0

    goto :goto_0

    .line 6141
    :cond_0
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$7;->val$curRGBA:[I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->r:I

    const/16 v2, 0xff

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, p1, v0

    .line 6142
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$7;->val$curRGBA:[I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->g1:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v3, 0x1

    aput v1, p1, v3

    .line 6143
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$7;->val$curRGBA:[I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->b:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v4, 0x2

    aput v1, p1, v4

    .line 6144
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$7;->val$curRGBA:[I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->o:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, 0x3

    aput v1, p1, v2

    .line 6145
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$7;->val$curRGBA:[I

    aget p1, p1, v0

    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$7;->val$curRGBA:[I

    aget v0, v0, v3

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$7;->val$curRGBA:[I

    aget v1, v1, v4

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$7;->val$curHSV:[F

    invoke-static {p1, v0, v1, v2}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    .line 6146
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$7;->val$syncVisuals:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 6147
    return-void

    .line 6140
    :cond_1
    :goto_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 6137
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 6138
    return-void
.end method
