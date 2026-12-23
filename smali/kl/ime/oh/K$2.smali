.class Lkl/ime/oh/K$2;
.super Ljava/lang/Object;
.source "K.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/K;->tr(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/K;


# direct methods
.method constructor <init>(Lkl/ime/oh/K;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/K$2;->this$0:Lkl/ime/oh/K;

    .line 4335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    const/4 p1, -0x3

    if-eq p2, p1, :cond_1

    const/4 p1, -0x1

    if-eq p2, p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/K$2;->this$0:Lkl/ime/oh/K;

    const-string v1, "For example:\n\nI\'ll be there.\nI love you.\nI love OKeyboard\nMaybe you\'re right.\nI trust you.\nGo for it.\nHow are you?\nI want to.\nPlease forgive me.\nNow or never.\nWould you please\nI miss you.\nLets get drunk.\nLet it go.\nTry something new.\nKeep it legal.\nI am sorry.\nThanks so much.\nKeep it fun.\nDon\'t drive drunk.\nLets be friends.\nWhere are you?\nWake your dreams.\nLife won\'t wait.\nBelieve in yourself.\nLet it be.\nThis will pass.\nSpeak the truth.\nToday\'s a gift.\nI am kidding.\nLove endures delay.\nForgive my sins.\nWhere\'s my head?\nOnly hope remains.\nNo strings attached.\nChange is good.\nLearn from yesterday.\nNever look back.\nLife is life.\nAgainst all odds.\nSeize the day.\nThank you so.\nMake it happen.\nAlways be yourself.\n"

    const/4 v2, 0x0

    .line 4341
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, p1, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    new-instance v4, Landroid/app/AlertDialog$Builder;

    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-direct {v4, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkl/ime/oh/K;->access$2500(Lkl/ime/oh/K;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnDismissListener;Landroid/view/View;Landroid/app/AlertDialog$Builder;Lkl/ime/oh/IESet;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/K$2;->this$0:Lkl/ime/oh/K;

    .line 4344
    invoke-virtual {p1}, Lkl/ime/oh/K;->pcd()V

    :goto_0
    return-void
.end method
