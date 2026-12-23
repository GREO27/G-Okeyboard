.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda101;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Landroid/widget/Button;

.field public final synthetic f$3:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;[ZLandroid/widget/Button;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda101;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda101;->f$1:[Z

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda101;->f$2:Landroid/widget/Button;

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda101;->f$3:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 14

    .line 0
    move-object v0, p0

    iget-object v1, v0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda101;->f$0:Landroid/app/Activity;

    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda101;->f$1:[Z

    iget-object v3, v0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda101;->f$2:Landroid/widget/Button;

    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda101;->f$3:Landroid/widget/LinearLayout;

    move-object v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v11, p7

    move/from16 v12, p8

    move/from16 v13, p9

    invoke-static/range {v1 .. v13}, Lkl/ime/go/GOKSettingsUI;->lambda$renderStylePosMainPage$91(Landroid/app/Activity;[ZLandroid/widget/Button;Landroid/widget/LinearLayout;Landroid/view/View;IIIIIIII)V

    return-void
.end method
