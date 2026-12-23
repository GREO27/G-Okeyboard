.class public Lkl/ime/go/GOKSettingsUI$1Parser;
.super Ljava/lang/Object;
.source "GOKSettingsUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/go/GOKSettingsUI;->evalCalcExpr(Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Parser"
.end annotation


# instance fields
.field final synthetic val$ch:[I

.field final synthetic val$pos:[I

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>([I[ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 6693
    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$pos:[I

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$ch:[I

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method eat(I)Z
    .locals 3

    .line 6699
    nop

    :goto_0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$ch:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/16 v2, 0x20

    if-ne v0, v2, :cond_0

    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->nextChar()V

    goto :goto_0

    .line 6700
    :cond_0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$ch:[I

    aget v0, v0, v1

    if-ne v0, p1, :cond_1

    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->nextChar()V

    const/4 p1, 0x1

    return p1

    .line 6701
    :cond_1
    return v1
.end method

.method nextChar()V
    .locals 4

    .line 6695
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$pos:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 6696
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$ch:[I

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$pos:[I

    aget v2, v2, v1

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$s:Ljava/lang/String;

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$pos:[I

    aget v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    :goto_0
    aput v2, v0, v1

    .line 6697
    return-void
.end method

.method parse()D
    .locals 4

    .line 6704
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->nextChar()V

    .line 6705
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->parseExpression()D

    move-result-wide v0

    .line 6706
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$pos:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_0

    .line 6707
    return-wide v0

    .line 6706
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unexpected"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method parseExpression()D
    .locals 4

    .line 6710
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->parseTerm()D

    move-result-wide v0

    .line 6712
    :goto_0
    const/16 v2, 0x2b

    invoke-virtual {p0, v2}, Lkl/ime/go/GOKSettingsUI$1Parser;->eat(I)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->parseTerm()D

    move-result-wide v2

    add-double/2addr v0, v2

    goto :goto_0

    .line 6713
    :cond_0
    const/16 v2, 0x2d

    invoke-virtual {p0, v2}, Lkl/ime/go/GOKSettingsUI$1Parser;->eat(I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->parseTerm()D

    move-result-wide v2

    sub-double/2addr v0, v2

    goto :goto_0

    .line 6714
    :cond_1
    return-wide v0
.end method

.method parseFactor()D
    .locals 6

    .line 6729
    const/16 v0, 0x2b

    invoke-virtual {p0, v0}, Lkl/ime/go/GOKSettingsUI$1Parser;->eat(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->parseFactor()D

    move-result-wide v0

    return-wide v0

    .line 6730
    :cond_0
    const/16 v0, 0x2d

    invoke-virtual {p0, v0}, Lkl/ime/go/GOKSettingsUI$1Parser;->eat(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->parseFactor()D

    move-result-wide v0

    neg-double v0, v0

    return-wide v0

    .line 6732
    :cond_1
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$pos:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 6733
    const/16 v2, 0x28

    invoke-virtual {p0, v2}, Lkl/ime/go/GOKSettingsUI$1Parser;->eat(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 6734
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->parseExpression()D

    move-result-wide v0

    .line 6735
    const/16 v2, 0x29

    invoke-virtual {p0, v2}, Lkl/ime/go/GOKSettingsUI$1Parser;->eat(I)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Paren"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 6736
    :cond_3
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$ch:[I

    aget v2, v2, v1

    const/16 v3, 0x39

    const/16 v4, 0x2e

    const/16 v5, 0x30

    if-lt v2, v5, :cond_4

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$ch:[I

    aget v2, v2, v1

    if-le v2, v3, :cond_5

    :cond_4
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$ch:[I

    aget v2, v2, v1

    if-ne v2, v4, :cond_9

    .line 6737
    :cond_5
    :goto_0
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$ch:[I

    aget v2, v2, v1

    if-lt v2, v5, :cond_6

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$ch:[I

    aget v2, v2, v1

    if-le v2, v3, :cond_7

    :cond_6
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$ch:[I

    aget v2, v2, v1

    if-ne v2, v4, :cond_8

    :cond_7
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->nextChar()V

    goto :goto_0

    .line 6738
    :cond_8
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$s:Ljava/lang/String;

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$1Parser;->val$pos:[I

    aget v1, v3, v1

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    .line 6742
    :goto_1
    return-wide v0

    .line 6740
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Char"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method parseTerm()D
    .locals 7

    .line 6718
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->parseFactor()D

    move-result-wide v0

    .line 6720
    :goto_0
    const/16 v2, 0x2a

    invoke-virtual {p0, v2}, Lkl/ime/go/GOKSettingsUI$1Parser;->eat(I)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->parseFactor()D

    move-result-wide v2

    mul-double v0, v0, v2

    goto :goto_0

    .line 6721
    :cond_0
    const/16 v2, 0x2f

    invoke-virtual {p0, v2}, Lkl/ime/go/GOKSettingsUI$1Parser;->eat(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 6722
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$1Parser;->parseFactor()D

    move-result-wide v2

    .line 6723
    const-wide/16 v4, 0x0

    cmpl-double v6, v2, v4

    if-eqz v6, :cond_1

    .line 6724
    div-double/2addr v0, v2

    .line 6725
    goto :goto_0

    .line 6723
    :cond_1
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Div0"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 6725
    :cond_2
    return-wide v0
.end method
