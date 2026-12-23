.class public final Lkl/ime/go/CalcEngine$Parser;
.super Ljava/lang/Object;
.source "CalcEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/go/CalcEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Parser"
.end annotation


# instance fields
.field pos:I

.field final s:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 473
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 471
    iput v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    .line 474
    iput-object p1, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method parseExpression()D
    .locals 4

    .line 478
    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parseTerm()D

    move-result-wide v0

    .line 479
    :goto_0
    iget v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    iget-object v3, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 480
    iget-object v2, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    iget v3, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2b

    if-ne v2, v3, :cond_0

    .line 481
    iget v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parseTerm()D

    move-result-wide v2

    add-double/2addr v0, v2

    goto :goto_0

    :cond_0
    const/16 v3, 0x2d

    if-ne v2, v3, :cond_1

    .line 482
    iget v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parseTerm()D

    move-result-wide v2

    sub-double/2addr v0, v2

    goto :goto_0

    :cond_1
    return-wide v0
.end method

.method parsePostfix()D
    .locals 4

    .line 518
    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parsePrimary()D

    move-result-wide v0

    .line 519
    :goto_0
    iget v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    iget-object v3, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    iget-object v2, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    iget v3, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x25

    if-ne v2, v3, :cond_0

    .line 520
    iget v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method parsePrimary()D
    .locals 5

    .line 527
    iget v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    iget-object v1, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    if-lt v0, v1, :cond_0

    return-wide v2

    .line 528
    :cond_0
    iget-object v0, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    iget v1, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x28

    if-ne v0, v1, :cond_2

    .line 530
    iget v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    .line 531
    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parseExpression()D

    move-result-wide v0

    .line 532
    iget v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    iget-object v3, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    iget-object v2, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    iget v3, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x29

    if-ne v2, v3, :cond_1

    iget v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    :cond_1
    return-wide v0

    .line 535
    :cond_2
    iget v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    .line 536
    :goto_0
    iget v1, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    iget-object v4, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_4

    iget-object v1, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    iget v4, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    iget v4, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v4, 0x2e

    if-ne v1, v4, :cond_4

    .line 537
    :cond_3
    iget v1, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    goto :goto_0

    .line 539
    :cond_4
    iget v1, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    if-ne v0, v1, :cond_5

    return-wide v2

    .line 540
    :cond_5
    iget-object v2, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0
.end method

.method parseTerm()D
    .locals 7

    .line 489
    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parseUnary()D

    move-result-wide v0

    .line 490
    :goto_0
    iget v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    iget-object v3, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 491
    iget-object v2, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    iget v3, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2a

    if-ne v2, v3, :cond_0

    .line 492
    iget v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parseUnary()D

    move-result-wide v2

    mul-double v0, v0, v2

    goto :goto_0

    :cond_0
    const/16 v3, 0x2f

    if-ne v2, v3, :cond_2

    .line 494
    iget v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    .line 495
    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parseUnary()D

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmpl-double v6, v2, v4

    if-nez v6, :cond_1

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    :cond_1
    div-double/2addr v0, v2

    goto :goto_0

    :cond_2
    return-wide v0
.end method

.method parseUnary()D
    .locals 5

    .line 504
    iget v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    iget-object v1, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 505
    iget-object v0, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    iget v1, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2b

    if-ne v0, v1, :cond_0

    .line 506
    iget v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parseUnary()D

    move-result-wide v0

    return-wide v0

    :cond_0
    const/16 v1, 0x2d

    if-ne v0, v1, :cond_1

    .line 507
    iget v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parseUnary()D

    move-result-wide v0

    neg-double v0, v0

    return-wide v0

    :cond_1
    const/16 v1, 0x221a

    if-ne v0, v1, :cond_3

    .line 509
    iget v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    .line 510
    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parseUnary()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_2

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto :goto_0

    .line 511
    :cond_2
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    :goto_0
    return-wide v0

    .line 514
    :cond_3
    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parsePostfix()D

    move-result-wide v0

    return-wide v0
.end method
