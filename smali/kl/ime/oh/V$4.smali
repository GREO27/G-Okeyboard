.class Lkl/ime/oh/V$4;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->abt(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/V;


# direct methods
.method constructor <init>(Lkl/ime/oh/V;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/V$4;->this$0:Lkl/ime/oh/V;

    .line 1231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string p1, "ms.html"

    .line 1257
    invoke-static {p1}, Lkl/ime/oh/M;->hp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    goto :goto_0

    :pswitch_1
    const-string p1, "support-honso-multiling-o-keyboard.html"

    .line 1253
    invoke-static {p1}, Lkl/ime/oh/M;->hp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    goto :goto_0

    .line 1250
    :pswitch_2
    invoke-static {}, Lkl/ime/oh/M;->cl()Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    goto :goto_0

    :pswitch_3
    const-string p1, "D\u0e51\u0e1e\u0e17\u2113\u0e51\u03b1\u2202 M\u0e1a\u2113\u0442\u00ef\u2113\u00ef\u0e17g\ud83d\udc4dOK\u03b5\u03b3\u0432\u0e51\u03b1\u044f\u2202 https://play.google.com/store/apps/details?id=kl.ime.oh \u21e6\u0505(\u02c6\u3002\u02c6\u0505) \ud83c\udd92\ud83c\udd95\u200c\ud83d\udc0c\ud83d\udc1a\ud83c\uddf4\u200c\ud83c\uddf0\u200c\ud83c\uddea\u200c\ud83c\uddfe\u200c\ud83c\udde7\u200c\ud83c\uddf4\u200c\ud83c\udde6\u200c\ud83c\uddf7\u200c\ud83c\udde9\ud83d\udc1e\ud83d\udc19\ud83c\udd93\ud83c\udd97 #Multiling #OKeyboard #Android"

    const/4 p2, 0x0

    .line 1247
    invoke-static {p1, p2}, Lkl/ime/oh/V;->sh(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1244
    :pswitch_4
    invoke-static {}, Lkl/ime/oh/M;->um()Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    goto :goto_0

    :pswitch_5
    const-string p1, "feedback.html"

    .line 1241
    invoke-static {p1}, Lkl/ime/oh/M;->hp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    goto :goto_0

    .line 1238
    :pswitch_6
    invoke-static {}, Lkl/ime/oh/M;->pp()Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
