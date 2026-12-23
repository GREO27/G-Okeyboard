.class public final synthetic Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lkl/ime/oh/IE;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I

.field public final synthetic f$5:Z

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Z


# direct methods
.method public synthetic constructor <init>(Lkl/ime/oh/IE;Ljava/lang/String;ZLjava/lang/String;IZLjava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$0:Lkl/ime/oh/IE;

    iput-object p2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$2:Z

    iput-object p4, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$3:Ljava/lang/String;

    iput p5, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$4:I

    iput-boolean p6, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$5:Z

    iput-object p7, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$6:Ljava/lang/String;

    iput-boolean p8, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$7:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 9

    .line 0
    iget-object v0, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$0:Lkl/ime/oh/IE;

    iget-object v1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$2:Z

    iget-object v3, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$3:Ljava/lang/String;

    iget v4, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$4:I

    iget-boolean v5, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$5:Z

    iget-object v6, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$6:Ljava/lang/String;

    iget-boolean v7, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;->f$7:Z

    move-object v8, p1

    invoke-static/range {v0 .. v8}, Lkl/ime/go/ModernKit;->lambda$setupIEActivity$20(Lkl/ime/oh/IE;Ljava/lang/String;ZLjava/lang/String;IZLjava/lang/String;ZLandroid/view/View;)V

    return-void
.end method
