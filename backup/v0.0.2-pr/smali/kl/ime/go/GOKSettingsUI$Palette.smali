.class public Lkl/ime/go/GOKSettingsUI$Palette;
.super Ljava/lang/Object;
.source "GOKSettingsUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/go/GOKSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Palette"
.end annotation


# instance fields
.field final accent:I

.field final bgCard:I

.field final bgPage:I

.field final dark:Z

.field final divider:I

.field final iconTint:I

.field final inputBg:I

.field final onAccent:I

.field final pillBg:I

.field final pillFg:I

.field final ripple:I

.field final switchOffStroke:I

.field final switchOffThumb:I

.field final switchOffTrack:I

.field final switchOnThumb:I

.field final switchOnTrack:I

.field final txtDisabled:I

.field final txtPrimary:I

.field final txtSecondary:I


# direct methods
.method private constructor <init>(Landroid/content/Context;Z)V
    .locals 3

    .line 4449
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4450
    iput-boolean p2, p0, Lkl/ime/go/GOKSettingsUI$Palette;->dark:Z

    .line 4451
    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->getAppBgPage(Landroid/content/Context;Z)I

    move-result v0

    iput v0, p0, Lkl/ime/go/GOKSettingsUI$Palette;->bgPage:I

    .line 4465
    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->getAppBgCard(Landroid/content/Context;Z)I

    move-result v0

    iput v0, p0, Lkl/ime/go/GOKSettingsUI$Palette;->bgCard:I

    .line 4466
    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->getAppInputBg(Landroid/content/Context;Z)I

    move-result v0

    iput v0, p0, Lkl/ime/go/GOKSettingsUI$Palette;->inputBg:I

    .line 4467
    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->getAppDivider(Landroid/content/Context;Z)I

    move-result v0

    iput v0, p0, Lkl/ime/go/GOKSettingsUI$Palette;->divider:I

    .line 4468
    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->getAppTxtPrimary(Landroid/content/Context;Z)I

    move-result v0

    iput v0, p0, Lkl/ime/go/GOKSettingsUI$Palette;->txtPrimary:I

    .line 4469
    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->getAppTxtSecondary(Landroid/content/Context;Z)I

    move-result v0

    iput v0, p0, Lkl/ime/go/GOKSettingsUI$Palette;->txtSecondary:I

    .line 4470
    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->getAppAccent(Landroid/content/Context;Z)I

    move-result v0

    iput v0, p0, Lkl/ime/go/GOKSettingsUI$Palette;->accent:I

    .line 4471
    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->getAppAccentText(Landroid/content/Context;Z)I

    move-result v0

    iput v0, p0, Lkl/ime/go/GOKSettingsUI$Palette;->onAccent:I

    .line 4472
    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->getAppPillBg(Landroid/content/Context;Z)I

    move-result v0

    iput v0, p0, Lkl/ime/go/GOKSettingsUI$Palette;->pillBg:I

    .line 4473
    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->getAppPillFg(Landroid/content/Context;Z)I

    move-result p1

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->pillFg:I

    .line 4476
    iget p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->txtSecondary:I

    const v0, 0xffffff

    and-int/2addr p1, v0

    const/high16 v0, 0x70000000

    or-int/2addr p1, v0

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->txtDisabled:I

    .line 4477
    iget p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->txtSecondary:I

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->iconTint:I

    .line 4478
    if-eqz p2, :cond_0

    const p1, 0x26ffffff

    goto :goto_0

    :cond_0
    const/high16 p1, 0x1a000000

    :goto_0
    iput p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->ripple:I

    .line 4480
    iget p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->inputBg:I

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->switchOffTrack:I

    .line 4481
    iget p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->txtSecondary:I

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->switchOffStroke:I

    .line 4482
    iget p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->txtSecondary:I

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->switchOffThumb:I

    .line 4483
    iget p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->accent:I

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->switchOnTrack:I

    .line 4484
    iget p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->onAccent:I

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$Palette;->switchOnThumb:I

    .line 4485
    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;ZLkl/ime/go/GOKSettingsUI$Palette-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lkl/ime/go/GOKSettingsUI$Palette;-><init>(Landroid/content/Context;Z)V

    return-void
.end method

.method static of(Landroid/content/Context;Z)Lkl/ime/go/GOKSettingsUI$Palette;
    .locals 1

    .line 4488
    new-instance v0, Lkl/ime/go/GOKSettingsUI$Palette;

    invoke-direct {v0, p0, p1}, Lkl/ime/go/GOKSettingsUI$Palette;-><init>(Landroid/content/Context;Z)V

    return-object v0
.end method
