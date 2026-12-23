.class public Lkl/ime/oh/UD;
.super Ljava/lang/Object;
.source "UD.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/oh/UD$I;
    }
.end annotation


# static fields
.field static final CMT:B = 0x0t

.field static final DEL:B = 0x1t

.field static final DS:B = 0x2t

.field static final FC:B = 0x3t

.field static final IC:B = 0x4t

.field static final IT:B = 0x5t

.field static final PASTE:B = 0xdt

.field static final SCT:B = 0x9t

.field static final TTC:B = 0xat

.field static final UC:B = 0xbt


# instance fields
.field ce:I

.field cs:I

.field ns:Z

.field nse:I

.field nss:I

.field ose:I

.field oss:I

.field rd:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lkl/ime/oh/UD$I;",
            ">;"
        }
    .end annotation
.end field

.field sz:I

.field ud:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lkl/ime/oh/UD$I;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x186a0

    iput v0, p0, Lkl/ime/oh/UD;->sz:I

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/UD;->oss:I

    iput v0, p0, Lkl/ime/oh/UD;->ose:I

    iput v0, p0, Lkl/ime/oh/UD;->nss:I

    iput v0, p0, Lkl/ime/oh/UD;->nse:I

    iput v0, p0, Lkl/ime/oh/UD;->cs:I

    iput v0, p0, Lkl/ime/oh/UD;->ce:I

    iput-boolean v0, p0, Lkl/ime/oh/UD;->ns:Z

    .line 32
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/UD;->ud:Ljava/util/LinkedList;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/UD;->rd:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public cmt(Ljava/lang/CharSequence;)V
    .locals 2

    iget-boolean v0, p0, Lkl/ime/oh/UD;->ns:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    iget v0, p0, Lkl/ime/oh/UD;->cs:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 204
    invoke-virtual {p0}, Lkl/ime/oh/UD;->ds()V

    const/4 v0, 0x5

    .line 205
    invoke-virtual {p0, v0}, Lkl/ime/oh/UD;->na(B)Lkl/ime/oh/UD$I;

    move-result-object v0

    .line 206
    iput-object p1, v0, Lkl/ime/oh/UD$I;->s:Ljava/lang/CharSequence;

    iget v1, p0, Lkl/ime/oh/UD;->nss:I

    .line 207
    iput v1, v0, Lkl/ime/oh/UD$I;->p1:I

    .line 208
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    iput v1, v0, Lkl/ime/oh/UD$I;->p2:I

    iget v1, p0, Lkl/ime/oh/UD;->nss:I

    .line 209
    iget v0, v0, Lkl/ime/oh/UD$I;->p2:I

    add-int/2addr v1, v0

    iput v1, p0, Lkl/ime/oh/UD;->nss:I

    iput v1, p0, Lkl/ime/oh/UD;->nse:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 213
    invoke-virtual {p0, v0}, Lkl/ime/oh/UD;->na(B)Lkl/ime/oh/UD$I;

    move-result-object v0

    .line 214
    iput-object p1, v0, Lkl/ime/oh/UD$I;->s:Ljava/lang/CharSequence;

    iget v1, p0, Lkl/ime/oh/UD;->cs:I

    .line 215
    iput v1, v0, Lkl/ime/oh/UD$I;->p1:I

    .line 216
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    iput v1, v0, Lkl/ime/oh/UD$I;->p2:I

    iget v1, p0, Lkl/ime/oh/UD;->cs:I

    .line 217
    iget v0, v0, Lkl/ime/oh/UD$I;->p2:I

    add-int/2addr v1, v0

    iput v1, p0, Lkl/ime/oh/UD;->nss:I

    iput v1, p0, Lkl/ime/oh/UD;->nse:I

    .line 223
    :cond_1
    :goto_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0, p1}, Lkl/ime/oh/I;->cmt(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public del(Ljava/lang/CharSequence;)V
    .locals 3

    iget-boolean v0, p0, Lkl/ime/oh/UD;->ns:Z

    if-nez v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 148
    invoke-virtual {p0, v0}, Lkl/ime/oh/UD;->na(B)Lkl/ime/oh/UD$I;

    move-result-object v0

    .line 149
    iput-object p1, v0, Lkl/ime/oh/UD$I;->s:Ljava/lang/CharSequence;

    iget v1, p0, Lkl/ime/oh/UD;->nss:I

    iget v2, p0, Lkl/ime/oh/UD;->nse:I

    .line 150
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lkl/ime/oh/UD$I;->p1:I

    .line 151
    iget v1, v0, Lkl/ime/oh/UD$I;->p1:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    const/4 v1, 0x0

    .line 152
    iput v1, v0, Lkl/ime/oh/UD$I;->p1:I

    .line 153
    :cond_1
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    iput p1, v0, Lkl/ime/oh/UD$I;->p2:I

    :cond_2
    :goto_0
    return-void
.end method

.method public ds()V
    .locals 2

    iget v0, p0, Lkl/ime/oh/UD;->nss:I

    iget v1, p0, Lkl/ime/oh/UD;->nse:I

    if-eq v0, v1, :cond_0

    .line 172
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->gst()Ljava/lang/CharSequence;

    move-result-object v0

    .line 173
    invoke-virtual {p0, v0}, Lkl/ime/oh/UD;->del(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public fc()V
    .locals 3

    iget v0, p0, Lkl/ime/oh/UD;->cs:I

    iget v1, p0, Lkl/ime/oh/UD;->ce:I

    if-eq v0, v1, :cond_1

    .line 258
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0}, Lkl/ime/oh/C;->df()Ljava/lang/CharSequence;

    move-result-object v0

    iget-boolean v1, p0, Lkl/ime/oh/UD;->ns:Z

    if-nez v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 264
    invoke-virtual {p0, v1}, Lkl/ime/oh/UD;->na(B)Lkl/ime/oh/UD$I;

    move-result-object v1

    .line 265
    iput-object v0, v1, Lkl/ime/oh/UD$I;->s:Ljava/lang/CharSequence;

    iget v2, p0, Lkl/ime/oh/UD;->cs:I

    .line 266
    iput v2, v1, Lkl/ime/oh/UD$I;->p1:I

    .line 267
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    iput v0, v1, Lkl/ime/oh/UD$I;->p2:I

    iget v0, p0, Lkl/ime/oh/UD;->cs:I

    .line 268
    iget v1, v1, Lkl/ime/oh/UD$I;->p2:I

    add-int/2addr v0, v1

    iput v0, p0, Lkl/ime/oh/UD;->nss:I

    iput v0, p0, Lkl/ime/oh/UD;->nse:I

    nop

    :cond_1
    :goto_0
    return-void
.end method

.method public ic(C)V
    .locals 2

    iget-boolean v0, p0, Lkl/ime/oh/UD;->ns:Z

    if-eqz v0, :cond_0

    return-void

    .line 193
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/UD;->ds()V

    const/4 v0, 0x4

    .line 194
    invoke-virtual {p0, v0}, Lkl/ime/oh/UD;->na(B)Lkl/ime/oh/UD$I;

    move-result-object v0

    iget v1, p0, Lkl/ime/oh/UD;->nss:I

    .line 196
    iput v1, v0, Lkl/ime/oh/UD$I;->p1:I

    .line 197
    iput p1, v0, Lkl/ime/oh/UD$I;->p2:I

    return-void
.end method

.method public na(B)Lkl/ime/oh/UD$I;
    .locals 2

    .line 158
    new-instance v0, Lkl/ime/oh/UD$I;

    invoke-direct {v0, p0}, Lkl/ime/oh/UD$I;-><init>(Lkl/ime/oh/UD;)V

    .line 159
    iput-byte p1, v0, Lkl/ime/oh/UD$I;->a:B

    iget-object p1, p0, Lkl/ime/oh/UD;->ud:Ljava/util/LinkedList;

    .line 160
    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    iget-object p1, p0, Lkl/ime/oh/UD;->ud:Ljava/util/LinkedList;

    .line 161
    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    iget v1, p0, Lkl/ime/oh/UD;->sz:I

    if-le p1, v1, :cond_0

    iget-object p1, p0, Lkl/ime/oh/UD;->ud:Ljava/util/LinkedList;

    .line 162
    invoke-virtual {p1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/UD;->rd:Ljava/util/LinkedList;

    .line 163
    invoke-virtual {p1}, Ljava/util/LinkedList;->clear()V

    return-object v0
.end method

.method public ous(IIIIII)V
    .locals 0

    iput p1, p0, Lkl/ime/oh/UD;->oss:I

    iput p2, p0, Lkl/ime/oh/UD;->ose:I

    iput p3, p0, Lkl/ime/oh/UD;->nss:I

    iput p4, p0, Lkl/ime/oh/UD;->nse:I

    iput p5, p0, Lkl/ime/oh/UD;->cs:I

    iput p6, p0, Lkl/ime/oh/UD;->ce:I

    return-void
.end method

.method public paste()V
    .locals 0

    return-void
.end method

.method rd()V
    .locals 5

    const/16 v0, 0x18

    .line 99
    invoke-static {v0}, Lkl/ime/oh/Old;->api(I)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 100
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/16 v3, 0x36

    invoke-virtual {v0, v2, v2, v1, v3}, Lkl/ime/oh/I;->sdu(ZZZI)V

    return-void

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/UD;->rd:Ljava/util/LinkedList;

    .line 103
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/UD;->rd:Ljava/util/LinkedList;

    .line 105
    invoke-virtual {v0}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkl/ime/oh/UD$I;

    iget-object v3, p0, Lkl/ime/oh/UD;->ud:Ljava/util/LinkedList;

    .line 106
    invoke-virtual {v3, v0}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    .line 108
    iget-byte v3, v0, Lkl/ime/oh/UD$I;->a:B

    const-string v4, ""

    if-eqz v3, :cond_6

    if-eq v3, v2, :cond_5

    const/4 v1, 0x4

    if-eq v3, v1, :cond_4

    const/4 v1, 0x5

    if-eq v3, v1, :cond_3

    const/16 v1, 0xb

    if-eq v3, v1, :cond_2

    goto/16 :goto_0

    .line 110
    :cond_2
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-interface {v1, v4, v2}, Landroid/view/inputmethod/InputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    .line 111
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget v3, v0, Lkl/ime/oh/UD$I;->p1:I

    iget v4, v0, Lkl/ime/oh/UD$I;->p1:I

    invoke-interface {v1, v3, v4}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 112
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget-object v0, v0, Lkl/ime/oh/UD$I;->s:Ljava/lang/CharSequence;

    invoke-interface {v1, v0, v2}, Landroid/view/inputmethod/InputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    goto :goto_0

    .line 120
    :cond_3
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-interface {v1, v4, v2}, Landroid/view/inputmethod/InputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    .line 121
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget v2, v0, Lkl/ime/oh/UD$I;->p1:I

    iget v3, v0, Lkl/ime/oh/UD$I;->p1:I

    invoke-interface {v1, v2, v3}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 122
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/UD$I;->s:Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Lkl/ime/oh/I;->cmt(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 129
    :cond_4
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-interface {v1, v4, v2}, Landroid/view/inputmethod/InputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    .line 130
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget v2, v0, Lkl/ime/oh/UD$I;->p1:I

    iget v3, v0, Lkl/ime/oh/UD$I;->p1:I

    invoke-interface {v1, v2, v3}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 131
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget v0, v0, Lkl/ime/oh/UD$I;->p2:I

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Lkl/ime/oh/I;->sendKeyChar(C)V

    goto :goto_0

    .line 125
    :cond_5
    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v2, v2, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget v3, v0, Lkl/ime/oh/UD$I;->p1:I

    iget v4, v0, Lkl/ime/oh/UD$I;->p1:I

    invoke-interface {v2, v3, v4}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 126
    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v2, v2, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget v0, v0, Lkl/ime/oh/UD$I;->p2:I

    invoke-interface {v2, v1, v0}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    goto :goto_0

    .line 115
    :cond_6
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-interface {v1, v4, v2}, Landroid/view/inputmethod/InputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    .line 116
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget v2, v0, Lkl/ime/oh/UD$I;->p1:I

    iget v3, v0, Lkl/ime/oh/UD$I;->p1:I

    invoke-interface {v1, v2, v3}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 117
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/UD$I;->s:Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Lkl/ime/oh/I;->cmt(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method rs(I)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/UD;->ud:Ljava/util/LinkedList;

    .line 40
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    iget-object v0, p0, Lkl/ime/oh/UD;->rd:Ljava/util/LinkedList;

    .line 41
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    iput p1, p0, Lkl/ime/oh/UD;->sz:I

    return-void
.end method

.method public sct()V
    .locals 0

    .line 245
    invoke-virtual {p0}, Lkl/ime/oh/UD;->ds()V

    return-void
.end method

.method public ttc(Ljava/lang/CharSequence;II)V
    .locals 0

    return-void
.end method

.method public uc(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lkl/ime/oh/UD;->ns:Z

    if-nez v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xb

    .line 236
    invoke-virtual {p0, v0}, Lkl/ime/oh/UD;->na(B)Lkl/ime/oh/UD$I;

    move-result-object v0

    .line 237
    iput-object p1, v0, Lkl/ime/oh/UD$I;->s:Ljava/lang/CharSequence;

    iget v1, p0, Lkl/ime/oh/UD;->nss:I

    .line 238
    iput v1, v0, Lkl/ime/oh/UD$I;->p1:I

    .line 239
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, v0, Lkl/ime/oh/UD$I;->p2:I

    :cond_1
    :goto_0
    return-void
.end method

.method ud()V
    .locals 5

    const/16 v0, 0x18

    .line 48
    invoke-static {v0}, Lkl/ime/oh/Old;->api(I)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 49
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/16 v3, 0x36

    invoke-virtual {v0, v1, v2, v1, v3}, Lkl/ime/oh/I;->sdu(ZZZI)V

    return-void

    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lkl/ime/oh/UD;->ns:Z

    if-eqz v0, :cond_1

    .line 54
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-string v3, "Undo only supported on Android version 2.3 or above"

    invoke-static {v0, v3}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    iget v0, p0, Lkl/ime/oh/UD;->ce:I

    iget v3, p0, Lkl/ime/oh/UD;->cs:I

    if-eq v0, v3, :cond_2

    .line 57
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const-string v3, ""

    invoke-interface {v0, v3, v2}, Landroid/view/inputmethod/InputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/UD;->ud:Ljava/util/LinkedList;

    .line 59
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-nez v0, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lkl/ime/oh/UD;->ud:Ljava/util/LinkedList;

    .line 61
    invoke-virtual {v0}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkl/ime/oh/UD$I;

    iget-object v3, p0, Lkl/ime/oh/UD;->rd:Ljava/util/LinkedList;

    .line 62
    invoke-virtual {v3, v0}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    .line 64
    iget-byte v3, v0, Lkl/ime/oh/UD$I;->a:B

    if-eqz v3, :cond_8

    if-eq v3, v2, :cond_7

    const/4 v4, 0x4

    if-eq v3, v4, :cond_6

    const/4 v2, 0x5

    if-eq v3, v2, :cond_5

    const/16 v1, 0xb

    if-eq v3, v1, :cond_4

    goto :goto_0

    .line 66
    :cond_4
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget v2, v0, Lkl/ime/oh/UD$I;->p1:I

    iget v3, v0, Lkl/ime/oh/UD$I;->p1:I

    invoke-interface {v1, v2, v3}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 68
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/UD$I;->s:Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Lkl/ime/oh/I;->cmt(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 74
    :cond_5
    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v2, v0, v1}, Lkl/ime/oh/I;->uc(Lkl/ime/oh/UD$I;Z)V

    goto :goto_0

    .line 86
    :cond_6
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v3, v3, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget v4, v0, Lkl/ime/oh/UD$I;->p1:I

    iget v0, v0, Lkl/ime/oh/UD$I;->p1:I

    invoke-interface {v3, v4, v0}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 87
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    goto :goto_0

    .line 77
    :cond_7
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget v2, v0, Lkl/ime/oh/UD$I;->p1:I

    iget v3, v0, Lkl/ime/oh/UD$I;->p1:I

    invoke-interface {v1, v2, v3}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    .line 79
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/UD$I;->s:Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Lkl/ime/oh/I;->cmt(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 71
    :cond_8
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v1, v0, v2}, Lkl/ime/oh/I;->uc(Lkl/ime/oh/UD$I;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method
