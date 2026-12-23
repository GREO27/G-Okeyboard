.class public final synthetic Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:[I

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(I[ILjava/util/List;ILandroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;->f$0:I

    iput-object p2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;->f$1:[I

    iput-object p3, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;->f$2:Ljava/util/List;

    iput p4, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;->f$3:I

    iput-object p5, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;->f$4:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 6

    .line 0
    iget v0, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;->f$0:I

    iget-object v1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;->f$1:[I

    iget-object v2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;->f$2:Ljava/util/List;

    iget v3, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;->f$3:I

    iget-object v4, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;->f$4:Landroid/content/Context;

    move-object v5, p1

    check-cast v5, Landroid/widget/inline/InlineContentView;

    invoke-static/range {v0 .. v5}, Lkl/ime/go/ModernKit;->lambda$handleInlineSuggestionsResponse$3(I[ILjava/util/List;ILandroid/content/Context;Landroid/widget/inline/InlineContentView;)V

    return-void
.end method
