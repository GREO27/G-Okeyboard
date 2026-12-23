.class Lkl/ime/oh/MT;
.super Landroid/text/method/MetaKeyKeyListener;
.source "MT.java"


# static fields
.field private static final LOCKED_SHIFT:I = 0x8

.field private static final META_ALTR_LOCKED:I = 0x800

.field private static final META_ALTR_MASK:J = 0x80808000808L

.field private static final META_ALTR_ON:I = 0x8

.field private static final META_ALTR_PRESSED:J = 0x800000000L

.field private static final META_ALTR_RELEASED:J = 0x80000000000L

.field private static final META_ALTR_USED:J = 0x8000000L

.field private static final META_ALT_MASK:J = 0x20202000202L

.field private static final META_ALT_PRESSED:J = 0x200000000L

.field private static final META_ALT_RELEASED:J = 0x20000000000L

.field private static final META_ALT_USED:J = 0x2000000L

.field private static final META_CAP_PRESSED:J = 0x100000000L

.field private static final META_CAP_RELEASED:J = 0x10000000000L

.field private static final META_CAP_USED:J = 0x1000000L

.field private static final META_SHIFT_MASK:J = 0x10101000101L

.field private static final META_SYM_MASK:J = 0x40404000404L

.field private static final META_SYM_PRESSED:J = 0x400000000L

.field private static final META_SYM_RELEASED:J = 0x40000000000L

.field private static final META_SYM_USED:J = 0x4000000L

.field private static final PRESSED_SHIFT:I = 0x20

.field private static final RELEASED_SHIFT:I = 0x28

.field private static final USED_SHIFT:I = 0x18


# instance fields
.field private ma:Z

.field st:J

.field stk:Z

.field private stky:Z


# direct methods
.method constructor <init>()V
    .locals 2

    .line 8
    invoke-direct {p0}, Landroid/text/method/MetaKeyKeyListener;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lkl/ime/oh/MT;->st:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lkl/ime/oh/MT;->stky:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lkl/ime/oh/MT;->ma:Z

    iput-boolean v0, p0, Lkl/ime/oh/MT;->stk:Z

    return-void
.end method

.method private handleKeyDown(JI)J
    .locals 7

    const/16 v0, 0x3f

    if-eq p3, v0, :cond_3

    const/16 v0, 0x4e

    if-eq p3, v0, :cond_2

    const/16 v0, 0x73

    if-eq p3, v0, :cond_0

    packed-switch p3, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const/4 v4, 0x1

    const-wide v5, 0x10101000101L

    move-object v1, p0

    move-wide v2, p1

    .line 70
    invoke-direct/range {v1 .. v6}, Lkl/ime/oh/MT;->press(JIJ)J

    move-result-wide p1

    return-wide p1

    :pswitch_1
    const-wide/16 v0, 0x8

    :goto_0
    or-long/2addr p1, v0

    goto :goto_1

    :cond_0
    const-wide/16 v0, 0x100

    and-long v2, p1, v0

    const-wide/16 v4, 0x0

    cmp-long p3, v2, v4

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    const-wide/16 v0, -0x101

    and-long/2addr p1, v0

    :goto_1
    return-wide p1

    :cond_2
    :pswitch_2
    const/4 v3, 0x2

    const-wide v4, 0x20202000202L

    move-object v0, p0

    move-wide v1, p1

    .line 74
    invoke-direct/range {v0 .. v5}, Lkl/ime/oh/MT;->press(JIJ)J

    move-result-wide p1

    return-wide p1

    :cond_3
    const/4 v3, 0x4

    const-wide v4, 0x40404000404L

    move-object v0, p0

    move-wide v1, p1

    .line 89
    invoke-direct/range {v0 .. v5}, Lkl/ime/oh/MT;->press(JIJ)J

    move-result-wide p1

    return-wide p1

    :pswitch_data_0
    .packed-switch 0x39
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private handleKeyUp(JI)J
    .locals 7

    const/16 v0, 0x3b

    if-eq p3, v0, :cond_5

    const/16 v0, 0x3c

    if-ne p3, v0, :cond_0

    goto :goto_1

    :cond_0
    const/16 v0, 0x39

    if-eq p3, v0, :cond_4

    const/16 v0, 0x4e

    if-ne p3, v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x3a

    if-ne p3, v0, :cond_2

    const-wide/16 v0, -0x9

    and-long/2addr p1, v0

    .line 110
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-virtual {p0, v0}, Lkl/ime/oh/MT;->aakp(Landroid/view/inputmethod/InputConnection;)V

    :cond_2
    move-wide v2, p1

    const/16 p1, 0x3f

    if-ne p3, p1, :cond_3

    const/4 v4, 0x4

    const-wide v5, 0x40404000404L

    move-object v1, p0

    .line 115
    invoke-direct/range {v1 .. v6}, Lkl/ime/oh/MT;->release(JIJ)J

    move-result-wide p1

    return-wide p1

    :cond_3
    return-wide v2

    :cond_4
    :goto_0
    const/4 v3, 0x2

    const-wide v4, 0x20202000202L

    move-object v0, p0

    move-wide v1, p1

    .line 103
    invoke-direct/range {v0 .. v5}, Lkl/ime/oh/MT;->release(JIJ)J

    move-result-wide p1

    return-wide p1

    :cond_5
    :goto_1
    const/4 v3, 0x1

    const-wide v4, 0x10101000101L

    move-object v0, p0

    move-wide v1, p1

    .line 97
    invoke-direct/range {v0 .. v5}, Lkl/ime/oh/MT;->release(JIJ)J

    move-result-wide p1

    return-wide p1
.end method

.method private press(JIJ)J
    .locals 15

    move/from16 v0, p3

    move-object v1, p0

    move-wide/from16 v2, p4

    iget-boolean v4, v1, Lkl/ime/oh/MT;->stk:Z

    if-eqz v4, :cond_4

    int-to-long v4, v0

    const/16 v0, 0x20

    shl-long v6, v4, v0

    and-long v8, p1, v6

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x28

    shl-long v8, v4, v0

    and-long v12, p1, v8

    const/16 v0, 0x8

    cmp-long v14, v12, v10

    if-eqz v14, :cond_1

    not-long v2, v2

    and-long v2, p1, v2

    or-long/2addr v2, v4

    shl-long/2addr v4, v0

    or-long/2addr v2, v4

    goto :goto_1

    :cond_1
    const/16 v12, 0x18

    shl-long v12, v4, v12

    and-long v12, p1, v12

    cmp-long v14, v12, v10

    if-eqz v14, :cond_2

    :goto_0
    move-wide/from16 v2, p1

    goto :goto_1

    :cond_2
    shl-long v12, v4, v0

    and-long v12, p1, v12

    cmp-long v0, v12, v10

    if-eqz v0, :cond_3

    not-long v2, v2

    and-long v2, p1, v2

    goto :goto_1

    :cond_3
    or-long v2, p1, v4

    or-long/2addr v2, v6

    not-long v4, v8

    and-long/2addr v2, v4

    goto :goto_1

    :cond_4
    int-to-long v2, v0

    or-long v2, p1, v2

    :goto_1
    return-wide v2
.end method

.method private release(JIJ)J
    .locals 6

    iget-boolean v0, p0, Lkl/ime/oh/MT;->stk:Z

    if-eqz v0, :cond_1

    int-to-long v0, p3

    const/16 p3, 0x18

    shl-long v2, v0, p3

    and-long/2addr v2, p1

    const-wide/16 v4, 0x0

    cmp-long p3, v2, v4

    if-eqz p3, :cond_0

    not-long p3, p4

    :goto_0
    and-long/2addr p1, p3

    goto :goto_1

    :cond_0
    const/16 p3, 0x20

    shl-long p3, v0, p3

    and-long v2, p1, p3

    cmp-long p5, v2, v4

    if-eqz p5, :cond_2

    or-long/2addr p1, v0

    const/16 p5, 0x28

    shl-long/2addr v0, p5

    or-long/2addr p1, v0

    not-long p3, p3

    goto :goto_0

    :cond_1
    not-int p3, p3

    int-to-long p3, p3

    and-long/2addr p1, p3

    .line 158
    sget-object p3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p3, p3, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-virtual {p0, p3}, Lkl/ime/oh/MT;->aakp(Landroid/view/inputmethod/InputConnection;)V

    :cond_2
    :goto_1
    return-wide p1
.end method


# virtual methods
.method public aakp(Landroid/view/inputmethod/InputConnection;)V
    .locals 9

    iget-boolean v0, p0, Lkl/ime/oh/MT;->stky:Z

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_2

    iget-wide v3, p0, Lkl/ime/oh/MT;->st:J

    const-wide v5, 0x800000000L

    and-long/2addr v5, v3

    const-wide v7, -0x80808000809L

    cmp-long v0, v5, v1

    if-eqz v0, :cond_0

    and-long v0, v3, v7

    const-wide/32 v2, 0x8000008

    or-long/2addr v0, v2

    iput-wide v0, p0, Lkl/ime/oh/MT;->st:J

    goto :goto_0

    :cond_0
    const-wide v5, 0x80000000000L

    and-long/2addr v5, v3

    cmp-long v0, v5, v1

    if-eqz v0, :cond_1

    and-long v0, v3, v7

    iput-wide v0, p0, Lkl/ime/oh/MT;->st:J

    :cond_1
    :goto_0
    iget-wide v0, p0, Lkl/ime/oh/MT;->st:J

    .line 206
    invoke-static {v0, v1}, Lkl/ime/oh/MT;->adjustMetaAfterKeypress(J)J

    move-result-wide v0

    iput-wide v0, p0, Lkl/ime/oh/MT;->st:J

    goto :goto_1

    :cond_2
    iput-wide v1, p0, Lkl/ime/oh/MT;->st:J

    :goto_1
    if-eqz p1, :cond_4

    iget-wide v0, p0, Lkl/ime/oh/MT;->st:J

    const/4 v2, 0x1

    .line 210
    invoke-static {v0, v1, v2}, Lkl/ime/oh/MT;->getMetaState(JI)I

    move-result v0

    if-nez v0, :cond_3

    .line 211
    invoke-interface {p1, v2}, Landroid/view/inputmethod/InputConnection;->clearMetaKeyStates(I)Z

    :cond_3
    iget-wide v0, p0, Lkl/ime/oh/MT;->st:J

    const/4 v2, 0x2

    .line 212
    invoke-static {v0, v1, v2}, Lkl/ime/oh/MT;->getMetaState(JI)I

    move-result v0

    if-nez v0, :cond_4

    .line 213
    invoke-interface {p1, v2}, Landroid/view/inputmethod/InputConnection;->clearMetaKeyStates(I)Z

    :cond_4
    return-void
.end method

.method public alt()Z
    .locals 1

    const/16 v0, 0x202

    .line 252
    invoke-virtual {p0, v0}, Lkl/ime/oh/MT;->b(I)Z

    move-result v0

    return v0
.end method

.method public altr()Z
    .locals 1

    const/16 v0, 0x8

    .line 269
    invoke-virtual {p0, v0}, Lkl/ime/oh/MT;->b(I)Z

    move-result v0

    return v0
.end method

.method public b(I)Z
    .locals 4

    iget-wide v0, p0, Lkl/ime/oh/MT;->st:J

    int-to-long v2, p1

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p1, v2, v0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public g(I)Z
    .locals 2

    iget-wide v0, p0, Lkl/ime/oh/MT;->st:J

    .line 225
    invoke-static {v0, v1, p1}, Landroid/text/method/MetaKeyKeyListener;->getMetaState(JI)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public guc(Landroid/view/KeyEvent;)C
    .locals 2

    iget-wide v0, p0, Lkl/ime/oh/MT;->st:J

    .line 220
    invoke-static {v0, v1}, Landroid/text/method/MetaKeyKeyListener;->getMetaState(J)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    move-result p1

    int-to-char p1, p1

    return p1
.end method

.method public kd(I)Z
    .locals 4

    iget-boolean v0, p0, Lkl/ime/oh/MT;->ma:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x3a

    if-ne p1, v0, :cond_0

    const/16 p1, 0x39

    :cond_0
    iget-wide v0, p0, Lkl/ime/oh/MT;->st:J

    .line 170
    invoke-direct {p0, v0, v1, p1}, Lkl/ime/oh/MT;->handleKeyDown(JI)J

    move-result-wide v2

    iput-wide v2, p0, Lkl/ime/oh/MT;->st:J

    .line 174
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p1}, Lkl/ime/oh/K;->ss()V

    iget-wide v2, p0, Lkl/ime/oh/MT;->st:J

    cmp-long p1, v2, v0

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public ku(I)Z
    .locals 4

    iget-boolean v0, p0, Lkl/ime/oh/MT;->ma:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x3a

    if-ne p1, v0, :cond_0

    const/16 p1, 0x39

    :cond_0
    iget-wide v0, p0, Lkl/ime/oh/MT;->st:J

    .line 184
    invoke-direct {p0, v0, v1, p1}, Lkl/ime/oh/MT;->handleKeyUp(JI)J

    move-result-wide v2

    iput-wide v2, p0, Lkl/ime/oh/MT;->st:J

    .line 188
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p1}, Lkl/ime/oh/K;->ss()V

    iget-wide v2, p0, Lkl/ime/oh/MT;->st:J

    cmp-long p1, v2, v0

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public uc()Z
    .locals 1

    const v0, 0x100101

    .line 244
    invoke-virtual {p0, v0}, Lkl/ime/oh/MT;->b(I)Z

    move-result v0

    return v0
.end method
