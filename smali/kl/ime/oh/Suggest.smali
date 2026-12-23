.class public Lkl/ime/oh/Suggest;
.super Ljava/lang/Object;
.source "Suggest.java"

# interfaces
.implements Lkl/ime/oh/Dictionary$WordCallback;


# static fields
.field public static final APPROX_MAX_WORD_LENGTH:I = 0x20

.field public static final CORRECTION_FULL:I = 0x2

.field public static final CORRECTION_FULL_BIGRAM:I = 0x3

.field public static final DIC_MAIN:I = 0x1

.field public static final DIC_USER:I = 0x2

.field static final LARGE_DICTIONARY_THRESHOLD:I = 0x186a0

.field private static final PREF_MAX_BIGRAMS:I = 0x1


# instance fields
.field private gl:Z

.field ivw:Z

.field private mBigramPriorities:[I

.field mBigramS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private mCorrectionMode:I

.field private mHaveCorrection:Z

.field private mNextLettersFrequencies:[I

.field private mPrefMaxSuggestions:I

.field private mPriorities:[I

.field mS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private mWC:Lkl/ime/oh/W;

.field private ow:Ljava/lang/String;

.field private owl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;[I)V
    .locals 8

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x50

    iput v0, p0, Lkl/ime/oh/Suggest;->mPrefMaxSuggestions:I

    new-array v0, v0, [I

    iput-object v0, p0, Lkl/ime/oh/Suggest;->mPriorities:[I

    const/4 v0, 0x1

    new-array v0, v0, [I

    iput-object v0, p0, Lkl/ime/oh/Suggest;->mBigramPriorities:[I

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/Suggest;->mNextLettersFrequencies:[I

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/Suggest;->mBigramS:Ljava/util/ArrayList;

    const/4 v0, 0x2

    iput v0, p0, Lkl/ime/oh/Suggest;->mCorrectionMode:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/Suggest;->ivw:Z

    .line 119
    invoke-static {}, Lkl/ime/oh/Old;->dicParam()V

    .line 120
    new-instance v7, Lkl/ime/oh/BinaryDictionary;

    const/4 v4, 0x1

    sget v5, Lkl/ime/oh/Old;->TYPED_LETTER_MULTIPLIER:I

    sget v6, Lkl/ime/oh/Old;->FULL_WORD_FREQ_MULTIPLIER:I

    move-object v1, v7

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lkl/ime/oh/BinaryDictionary;-><init>(Landroid/content/Context;[IIII)V

    sput-object v7, Lkl/ime/oh/Old;->dicM:Lkl/ime/oh/BinaryDictionary;

    .line 122
    invoke-static {v0}, Lkl/ime/oh/BinaryDictionary;->toAccentLessSafe(I)I

    return-void
.end method

.method private add(Ljava/util/ArrayList;ILjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1122
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 1123
    invoke-virtual {p1, p2, p3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-void
.end method

.method private collectGarbage(Ljava/util/ArrayList;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;I)V"
        }
    .end annotation

    .line 1778
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method private compareCaseInsensitive(Ljava/lang/String;[CII)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1311
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, p4, :cond_3

    const/4 p4, 0x0

    :goto_0
    if-ge p4, v1, :cond_2

    .line 1316
    invoke-virtual {p1, p4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int v3, p3, p4

    aget-char v3, p2, v3

    .line 1317
    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    if-eq v2, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1

    :cond_3
    return v0
.end method

.method private eq(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 768
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 770
    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private haveSufficientCommonality(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    .locals 10

    .line 220
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 221
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 222
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-gt v0, v3, :cond_0

    return v2

    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v5, v0, :cond_3

    .line 230
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 229
    invoke-static {v8}, Lkl/ime/oh/ExpandableDictionary;->toLowerCase(C)C

    move-result v8

    .line 232
    invoke-interface {p2, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    .line 231
    invoke-static {v9}, Lkl/ime/oh/ExpandableDictionary;->toLowerCase(C)C

    move-result v9

    if-ne v8, v9, :cond_1

    add-int/lit8 v6, v6, 0x1

    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v9, v5, 0x1

    if-ge v9, v1, :cond_2

    .line 237
    invoke-interface {p2, v9}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    .line 236
    invoke-static {v9}, Lkl/ime/oh/ExpandableDictionary;->toLowerCase(C)C

    move-result v9

    if-ne v8, v9, :cond_2

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 241
    :cond_3
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 p2, 0x4

    if-gt v0, p2, :cond_5

    if-lt p1, v3, :cond_4

    goto :goto_3

    :cond_4
    const/4 v2, 0x0

    :goto_3
    return v2

    .line 246
    :cond_5
    div-int/2addr v0, v3

    if-le p1, v0, :cond_6

    goto :goto_4

    :cond_6
    const/4 v2, 0x0

    :goto_4
    return v2
.end method

.method private rd(Z)V
    .locals 11

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1186
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    :goto_0
    const/4 v6, 0x0

    if-ge v5, v0, :cond_7

    iget-object v7, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1199
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    .line 1205
    sget-object v8, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    if-eqz v8, :cond_1

    sget-object v8, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    invoke-virtual {v8, v7}, Lkl/ime/oh/BinaryDictionary;->getFreq(Ljava/lang/CharSequence;)I

    move-result v8

    if-ne v8, v1, :cond_1

    .line 1212
    invoke-direct {p0, v5}, Lkl/ime/oh/Suggest;->removeFromS(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 1216
    :cond_1
    sget-object v8, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v8, v8, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    if-eqz v8, :cond_2

    if-nez v2, :cond_2

    sget-object v3, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v3, v3, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    invoke-virtual {v3, v7}, Lkl/ime/oh/NW;->h(Ljava/lang/CharSequence;)J

    move-result-wide v3

    const-wide/16 v8, 0x8

    cmp-long v10, v8, v3

    if-gez v10, :cond_2

    .line 1219
    invoke-direct {p0, v5}, Lkl/ime/oh/Suggest;->removeFromS(I)V

    add-int/lit8 v0, v0, -0x1

    move-object v2, v7

    goto :goto_0

    :cond_2
    :goto_1
    if-ge v6, v5, :cond_6

    iget-object v8, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1225
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    if-nez v6, :cond_3

    .line 1228
    sget-object v9, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v9}, Lkl/ime/oh/LC;->zt()I

    move-result v9

    invoke-static {v8, v9}, Lkl/ime/oh/Old;->to(Ljava/lang/CharSequence;I)Ljava/lang/CharSequence;

    move-result-object v8

    .line 1231
    :cond_3
    invoke-static {v7, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 1232
    invoke-direct {p0, v5}, Lkl/ime/oh/Suggest;->removeFromS(I)V

    add-int/lit8 v0, v0, -0x1

    if-nez v6, :cond_4

    if-eqz p1, :cond_4

    iput-boolean v1, p0, Lkl/ime/oh/Suggest;->ivw:Z

    :cond_4
    add-int/lit8 v5, v5, -0x1

    goto :goto_2

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_6
    :goto_2
    add-int/2addr v5, v1

    goto :goto_0

    .line 1244
    :cond_7
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->ns()Z

    move-result p1

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1245
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 1246
    sget-object v5, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    if-eqz v5, :cond_9

    sget-object v5, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    .line 1249
    invoke-virtual {v5, v0}, Lkl/ime/oh/BinaryDictionary;->getFreq(Ljava/lang/CharSequence;)I

    move-result v5

    if-ne v5, v1, :cond_9

    if-eqz p1, :cond_8

    iput-boolean v6, p0, Lkl/ime/oh/Suggest;->ivw:Z

    goto :goto_3

    :cond_8
    iget-object v5, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1259
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_9
    :goto_3
    if-eqz v2, :cond_d

    const-wide/16 v7, 0x65

    if-eqz p1, :cond_b

    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1265
    invoke-virtual {p1, v1, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iput-boolean v1, p0, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    const-wide/16 v9, 0x3e8

    cmp-long p1, v3, v9

    if-lez p1, :cond_a

    .line 1267
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object p1, p1, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    invoke-virtual {p1, v0}, Lkl/ime/oh/NW;->h(Ljava/lang/CharSequence;)J

    move-result-wide v9

    mul-long v9, v9, v7

    cmp-long p1, v3, v9

    if-lez p1, :cond_a

    const/4 v6, 0x1

    :cond_a
    iget-boolean p1, p0, Lkl/ime/oh/Suggest;->ivw:Z

    xor-int/lit8 v0, v6, 0x1

    and-int/2addr p1, v0

    iput-boolean p1, p0, Lkl/ime/oh/Suggest;->ivw:Z

    goto :goto_4

    :cond_b
    const-wide/16 v9, 0x64

    cmp-long p1, v3, v9

    if-lez p1, :cond_c

    .line 1271
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object p1, p1, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    invoke-virtual {p1, v0}, Lkl/ime/oh/NW;->h(Ljava/lang/CharSequence;)J

    move-result-wide v9

    mul-long v9, v9, v7

    cmp-long p1, v3, v9

    if-lez p1, :cond_c

    const/4 v6, 0x1

    :cond_c
    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    xor-int/lit8 v0, v6, 0x1

    .line 1272
    invoke-virtual {p1, v0, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_d
    :goto_4
    return-void
.end method

.method private removeFromS(I)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1281
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-void
.end method

.method private searchBigramSuggestion([CII)I
    .locals 7

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mBigramS:Ljava/util/ArrayList;

    .line 1724
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    iget-object v3, p0, Lkl/ime/oh/Suggest;->mBigramS:Ljava/util/ArrayList;

    .line 1728
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    .line 1730
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    sub-int/2addr v4, p3

    const/4 v5, 0x3

    if-ge v4, v5, :cond_2

    if-ltz v4, :cond_2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, p3, :cond_1

    .line 1734
    invoke-interface {v3, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v5

    add-int v6, p2, v4

    aget-char v6, p1, v6

    .line 1735
    invoke-static {v6}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    if-eq v5, v6, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    return v2

    :cond_2
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, -0x1

    return p1
.end method

.method private ss(I)Ljava/lang/CharSequence;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method private url(Ljava/lang/String;)Z
    .locals 4

    .line 780
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->ns()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    :goto_0
    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 783
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 784
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u200b\u200b\u2190"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v3, v3, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    .line 785
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 784
    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method


# virtual methods
.method protected addBigramToSuggestions(Ljava/lang/CharSequence;)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1169
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addWord(Ljava/lang/String;I)Z
    .locals 5

    .line 1504
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v0, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v1, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    iget-object p2, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1505
    invoke-virtual {p2, v2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return v3

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/Suggest;->mPriorities:[I

    iget v1, p0, Lkl/ime/oh/Suggest;->mPrefMaxSuggestions:I

    sub-int/2addr v1, v3

    .line 1509
    aget v0, v0, v1

    if-lt v0, p2, :cond_1

    return v3

    :cond_1
    :goto_0
    iget v0, p0, Lkl/ime/oh/Suggest;->mPrefMaxSuggestions:I

    if-ge v2, v0, :cond_3

    iget-object v1, p0, Lkl/ime/oh/Suggest;->mPriorities:[I

    .line 1514
    aget v1, v1, v2

    if-gt v1, p2, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-lt v2, v0, :cond_4

    return v3

    :cond_4
    iget-object v1, p0, Lkl/ime/oh/Suggest;->mPriorities:[I

    add-int/lit8 v4, v2, 0x1

    sub-int/2addr v0, v2

    sub-int/2addr v0, v3

    .line 1524
    invoke-static {v1, v2, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mPriorities:[I

    .line 1526
    aput p2, v0, v2

    iget-object p2, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1532
    invoke-virtual {p2, v2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return v3
.end method

.method public addWord([CIIIILkl/ime/oh/Dictionary$DataType;)Z
    .locals 1

    .line 1334
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->dsw()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual/range {p0 .. p6}, Lkl/ime/oh/Suggest;->addWordCJ([CIIIILkl/ime/oh/Dictionary$DataType;)Z

    move-result p1

    goto :goto_0

    .line 1335
    :cond_0
    invoke-virtual/range {p0 .. p6}, Lkl/ime/oh/Suggest;->addWordNormal([CIIIILkl/ime/oh/Dictionary$DataType;)Z

    move-result p1

    :goto_0
    return p1
.end method

.method public addWordCJ([CIIIILkl/ime/oh/Dictionary$DataType;)Z
    .locals 5

    const/4 p5, 0x0

    if-nez p3, :cond_0

    return p5

    :cond_0
    iget-object p6, p0, Lkl/ime/oh/Suggest;->mPriorities:[I

    iget v0, p0, Lkl/ime/oh/Suggest;->mPrefMaxSuggestions:I

    .line 1368
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lkl/ime/oh/Suggest;->getApproxMaxWordLength()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1369
    invoke-virtual {v1, p1, p2, p3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 1371
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 p2, 0x6f6b

    invoke-virtual {p1, p2}, Lkl/ime/oh/LC;->l(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1376
    invoke-static {v1, p3}, Lkl/ime/oh/Ko;->a2j(Ljava/lang/StringBuilder;I)V

    .line 1377
    invoke-static {v1, p3}, Lkl/ime/oh/Ko;->ime(Ljava/lang/StringBuilder;I)Ljava/lang/CharSequence;

    :cond_1
    const-string p2, "."

    .line 1385
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result p2

    const/4 v2, -0x1

    if-ne p2, v2, :cond_2

    shr-int/lit8 p4, p4, 0x1

    move p2, p3

    :cond_2
    const/4 v2, 0x1

    if-eq p2, p3, :cond_7

    add-int/lit8 p3, p2, 0x1

    .line 1392
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;

    move-result-object p3

    if-eqz p1, :cond_6

    .line 1394
    sget-boolean p1, Lkl/ime/oh/Ko;->h:Z

    if-eqz p1, :cond_5

    const-string p1, "-"

    .line 1395
    invoke-virtual {p3, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    const/16 v3, 0x29

    const/16 v4, 0x28

    if-lez p1, :cond_3

    .line 1397
    invoke-virtual {p3, p5, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    .line 1398
    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 1399
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1400
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1401
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1402
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1403
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    if-nez p1, :cond_4

    .line 1406
    invoke-virtual {p3, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1407
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1408
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1409
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1410
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1412
    :cond_4
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1413
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1414
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1415
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1417
    :goto_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    goto :goto_1

    .line 1419
    :cond_5
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_1

    .line 1427
    :cond_6
    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1428
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1441
    :cond_7
    :goto_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_8

    return p5

    .line 1444
    :cond_8
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p1}, Lkl/ime/oh/LC;->jfs()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 1446
    sget p1, Lkl/ime/oh/Zh;->hz:I

    const/4 p3, 0x2

    if-ne p1, p3, :cond_9

    .line 1447
    invoke-static {v1}, Lkl/ime/oh/Zh;->toSimp(Ljava/lang/StringBuilder;)V

    goto :goto_2

    .line 1449
    :cond_9
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget p1, p1, Lkl/ime/oh/L;->zt:I

    const/16 p3, 0x43

    if-ne p1, p3, :cond_a

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p1

    invoke-static {p1}, Lkl/ime/oh/Zh;->is(C)Z

    move-result p1

    if-eqz p1, :cond_a

    sget-boolean p1, Lkl/ime/oh/Zh;->gl:Z

    if-eqz p1, :cond_a

    return p5

    :cond_a
    :goto_2
    add-int/lit8 p1, v0, -0x1

    .line 1454
    aget p1, p6, p1

    if-lt p1, p4, :cond_b

    return p5

    :cond_b
    :goto_3
    if-ge p5, v0, :cond_d

    .line 1457
    aget p1, p6, p5

    if-lt p1, p4, :cond_d

    if-ne p1, p4, :cond_c

    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1458
    invoke-virtual {p1, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-ge p2, p1, :cond_c

    goto :goto_4

    :cond_c
    add-int/lit8 p5, p5, 0x1

    goto :goto_3

    :cond_d
    :goto_4
    if-lt p5, v0, :cond_e

    return v2

    :cond_e
    add-int/lit8 p1, p5, 0x1

    sub-int/2addr v0, p5

    sub-int/2addr v0, v2

    .line 1471
    invoke-static {p6, p5, p6, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1473
    aput p4, p6, p5

    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1483
    invoke-virtual {p1, p5, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return v2
.end method

.method public addWordNormal([CIIIILkl/ime/oh/Dictionary$DataType;)Z
    .locals 9

    .line 1545
    sget-object v0, Lkl/ime/oh/Dictionary$DataType;->BIGRAM:Lkl/ime/oh/Dictionary$DataType;

    const/4 v1, 0x1

    if-ne p6, v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mBigramS:Ljava/util/ArrayList;

    iget-object v2, p0, Lkl/ime/oh/Suggest;->mBigramPriorities:[I

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    iget-object v2, p0, Lkl/ime/oh/Suggest;->mPriorities:[I

    iget v3, p0, Lkl/ime/oh/Suggest;->mPrefMaxSuggestions:I

    .line 1558
    :goto_0
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    iget-object v5, p0, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v6, 0x0

    if-eqz v5, :cond_1

    .line 1563
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    iget-boolean v7, p0, Lkl/ime/oh/Suggest;->ivw:Z

    or-int/2addr v7, v5

    iput-boolean v7, p0, Lkl/ime/oh/Suggest;->ivw:Z

    .line 1571
    sget-object v7, Lkl/ime/oh/Dictionary$DataType;->UNIGRAM:Lkl/ime/oh/Dictionary$DataType;

    const/16 v8, 0x27

    if-ne p6, v7, :cond_5

    iget-object p6, p0, Lkl/ime/oh/Suggest;->mWC:Lkl/ime/oh/W;

    if-eqz p6, :cond_4

    .line 1576
    sget-object p6, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v7, 0x6e65

    invoke-virtual {p6, v7}, Lkl/ime/oh/LC;->l(I)Z

    move-result p6

    if-nez p6, :cond_2

    sget-object p6, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v7, 0x42476e65

    invoke-virtual {p6, v7}, Lkl/ime/oh/LC;->l(I)Z

    move-result p6

    if-eqz p6, :cond_3

    .line 1577
    :cond_2
    aget-char p6, p1, p2

    const/16 v7, 0x49

    if-ne p6, v7, :cond_3

    add-int/lit8 p6, p2, 0x1

    aget-char p6, p1, p6

    if-ne p6, v8, :cond_3

    goto :goto_2

    :cond_3
    iget-object p6, p0, Lkl/ime/oh/Suggest;->mWC:Lkl/ime/oh/W;

    .line 1578
    invoke-virtual {p6}, Lkl/ime/oh/W;->size()I

    :goto_2
    if-eqz v5, :cond_4

    .line 1581
    sget p6, Lkl/ime/oh/Old;->TYPED_LETTER_MULTIPLIER:I

    if-eq p6, v1, :cond_4

    sget-object p6, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p6}, Lkl/ime/oh/W;->ml()Z

    move-result p6

    if-nez p6, :cond_4

    add-int/lit16 p6, p4, 0x22b8

    add-int/2addr p4, p6

    .line 1592
    :cond_4
    invoke-direct {p0, p1, p2, p3}, Lkl/ime/oh/Suggest;->searchBigramSuggestion([CII)I

    move-result p1

    if-ltz p1, :cond_5

    iget-object p2, p0, Lkl/ime/oh/Suggest;->mBigramPriorities:[I

    .line 1612
    aget p1, p2, p1

    add-int/2addr p1, v1

    mul-int p4, p4, p1

    :cond_5
    add-int/lit8 p1, v3, -0x1

    .line 1619
    aget p1, v2, p1

    if-lt p1, p4, :cond_6

    return v1

    :cond_6
    const/4 p1, 0x0

    :goto_3
    if-ge p1, v3, :cond_8

    .line 1628
    aget p2, v2, p1

    if-lt p2, p4, :cond_8

    if-ne p2, p4, :cond_7

    .line 1630
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-ge p3, p2, :cond_7

    goto :goto_4

    :cond_7
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_8
    :goto_4
    if-lt p1, v3, :cond_9

    return v1

    :cond_9
    add-int/lit8 p2, p1, 0x1

    sub-int/2addr v3, p1

    sub-int/2addr v3, v1

    .line 1658
    invoke-static {v2, p1, v2, p2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1660
    aput p4, v2, p1

    if-ne p5, v1, :cond_b

    .line 1672
    sget-boolean p2, Lkl/ime/oh/AP;->seq:Z

    .line 1673
    sput-boolean v6, Lkl/ime/oh/AP;->seq:Z

    .line 1675
    sget-object p3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 p4, 0x6976

    invoke-virtual {p3, p4}, Lkl/ime/oh/LC;->l(I)Z

    move-result p3

    if-eqz p3, :cond_a

    const/16 p3, 0x20

    invoke-virtual {v4, v8, p3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    .line 1676
    :cond_a
    sput-boolean p2, Lkl/ime/oh/AP;->seq:Z

    .line 1692
    :cond_b
    sget-object p2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p2}, Lkl/ime/oh/W;->ac()Z

    move-result p2

    if-nez p2, :cond_c

    sget-object p2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean p2, p2, Lkl/ime/oh/K;->lck:Z

    if-eqz p2, :cond_d

    sget-object p2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {p2}, Lkl/ime/oh/L;->t9()Z

    move-result p2

    if-nez p2, :cond_c

    sget-object p2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p2}, Lkl/ime/oh/W;->ml()Z

    move-result p2

    if-eqz p2, :cond_d

    :cond_c
    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    .line 1701
    :cond_d
    invoke-virtual {v0, p1, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return v1
.end method

.method public changeParam()V
    .locals 0

    .line 127
    invoke-static {}, Lkl/ime/oh/Old;->dicParam()V

    return-void
.end method

.method public clearSuggestions()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    iget-object v1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    iget v2, p0, Lkl/ime/oh/Suggest;->mPrefMaxSuggestions:I

    .line 294
    invoke-direct {p0, v1, v2}, Lkl/ime/oh/Suggest;->collectGarbage(Ljava/util/ArrayList;I)V

    iget-object v1, p0, Lkl/ime/oh/Suggest;->mPriorities:[I

    .line 295
    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([II)V

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    return-object v0
.end method

.method public close()V
    .locals 1

    .line 1783
    sget-object v0, Lkl/ime/oh/Old;->dicM:Lkl/ime/oh/BinaryDictionary;

    if-eqz v0, :cond_0

    .line 1784
    sget-object v0, Lkl/ime/oh/Old;->dicM:Lkl/ime/oh/BinaryDictionary;

    invoke-virtual {v0}, Lkl/ime/oh/BinaryDictionary;->close()V

    :cond_0
    return-void
.end method

.method public getApproxMaxWordLength()I
    .locals 1

    const/16 v0, 0x20

    return v0
.end method

.method public getCorrectionMode()I
    .locals 1

    iget v0, p0, Lkl/ime/oh/Suggest;->mCorrectionMode:I

    return v0
.end method

.method public getNextLettersFrequencies()[I
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mNextLettersFrequencies:[I

    return-object v0
.end method

.method public getSuggestions(Landroid/view/View;Lkl/ime/oh/W;ZLjava/lang/CharSequence;)Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lkl/ime/oh/W;",
            "Z",
            "Ljava/lang/CharSequence;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    const-string v2, "htt"

    const-string v3, "\u339d"

    const-string v4, "\u200bhttps://www."

    const-string v5, "\u200b\u200b\u2190"

    const-string v6, "\u200bhttp://www."

    const-string v7, "."

    const-string v8, "$"

    .line 346
    invoke-virtual/range {p2 .. p2}, Lkl/ime/oh/W;->gac()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    if-nez v9, :cond_0

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    return-object v0

    .line 350
    :cond_0
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    const/16 v13, 0x1e

    const/4 v12, 0x0

    const/4 v15, 0x1

    .line 354
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/Suggest;->clearSuggestions()Ljava/util/List;

    iput-boolean v12, v1, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    iget-object v11, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    iget v14, v1, Lkl/ime/oh/Suggest;->mPrefMaxSuggestions:I

    .line 358
    invoke-direct {v1, v11, v14}, Lkl/ime/oh/Suggest;->collectGarbage(Ljava/util/ArrayList;I)V

    iget-object v11, v1, Lkl/ime/oh/Suggest;->mPriorities:[I

    .line 359
    invoke-static {v11, v12}, Ljava/util/Arrays;->fill([II)V

    .line 361
    sput-boolean v12, Lkl/ime/oh/Old;->hat:Z

    invoke-static {v0, v1}, Lkl/ime/go/UserDictAutoText;->injectIntoSuggest(Lkl/ime/oh/W;Lkl/ime/oh/Suggest;)Z

    .line 362
    invoke-virtual/range {p2 .. p2}, Lkl/ime/oh/W;->size()I

    move-result v11

    if-le v11, v15, :cond_2

    invoke-virtual/range {p2 .. p2}, Lkl/ime/oh/W;->ns()Z

    move-result v11

    if-eqz v11, :cond_2

    sget-object v11, Lkl/ime/oh/Old;->dicUt:Lkl/ime/oh/UText;

    if-eqz v11, :cond_2

    .line 366
    sget-object v11, Lkl/ime/oh/Old;->dicUt:Lkl/ime/oh/UText;

    iget-object v14, v1, Lkl/ime/oh/Suggest;->mNextLettersFrequencies:[I

    invoke-virtual {v11, v0, v1, v14}, Lkl/ime/oh/UText;->getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[I)V

    iget-object v11, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 369
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-lez v11, :cond_1

    const/4 v11, 0x1

    goto :goto_0

    :cond_1
    const/4 v11, 0x0

    :goto_0
    sput-boolean v11, Lkl/ime/oh/Old;->hat:Z

    .line 381
    :cond_2
    invoke-virtual {v9, v12}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Lkl/ime/oh/H;->IsHiragana(C)Z

    move-result v11

    .line 382
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/Suggest;->hasMainDictionary()Z

    move-result v14

    if-eqz v14, :cond_3

    if-eqz v11, :cond_33

    goto :goto_1

    :cond_3
    sget-object v11, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v11, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v14, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v11, v14, :cond_33

    .line 383
    :goto_1
    sget-object v11, Lkl/ime/oh/Old;->dicJa:Lkl/ime/oh/CC;

    if-eqz v11, :cond_33

    .line 384
    sget-object v11, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v11}, Lkl/ime/oh/W;->size()I

    move-result v11

    if-ne v11, v15, :cond_5

    sget-object v11, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object v11, v11, Lkl/ime/oh/W;->dc:[C

    aget-char v11, v11, v12

    invoke-static {v11}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v11

    const/16 v14, 0x74

    if-eq v11, v14, :cond_4

    goto :goto_2

    :cond_4
    iget-object v11, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v14, "\u30c6\u30a3\u30fc"

    .line 386
    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_2
    iget-object v11, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 393
    sget-object v14, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v14}, Lkl/ime/oh/W;->ot()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 399
    sget-object v11, Lkl/ime/oh/Old;->dicJa:Lkl/ime/oh/CC;

    iget-object v14, v1, Lkl/ime/oh/Suggest;->mNextLettersFrequencies:[I

    invoke-virtual {v11, v0, v1, v14}, Lkl/ime/oh/CC;->getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[I)V

    .line 412
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget-boolean v11, Lkl/ime/oh/Ja;->as:Z

    iput-boolean v11, v0, Lkl/ime/oh/I;->ca:Z

    iput-boolean v11, v1, Lkl/ime/oh/Suggest;->ivw:Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_12

    .line 454
    sget-object v11, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v11}, Lkl/ime/oh/W;->lc()C

    move-result v11

    .line 456
    :try_start_1
    invoke-virtual {v9, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    .line 457
    invoke-static {v14}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v12

    .line 459
    sget-object v15, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v15, v15, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v15, :cond_6

    if-ge v10, v13, :cond_6

    const/4 v13, 0x0

    .line 462
    :goto_3
    :try_start_2
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v15, v15

    if-ge v13, v15, :cond_6

    .line 463
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v15, v15, v13

    invoke-direct {v1, v15}, Lkl/ime/oh/Suggest;->url(Ljava/lang/String;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :catchall_0
    nop

    move-object/from16 v16, v0

    goto/16 :goto_18

    :cond_6
    const/4 v13, 0x4

    if-gt v10, v13, :cond_1c

    :try_start_3
    iget-object v13, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 474
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/16 v15, 0x9

    invoke-static {v13, v15}, Ljava/lang/Math;->min(II)I

    move-result v13

    const/4 v15, 0x1

    if-ne v10, v15, :cond_10

    const/16 v15, 0x40

    if-ne v14, v15, :cond_7

    .line 477
    sget-object v15, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v15, v15, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz v15, :cond_7

    const/4 v3, 0x0

    .line 480
    :goto_4
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    array-length v15, v15

    if-ge v3, v15, :cond_10

    iget-object v15, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    move-object/from16 v16, v0

    add-int/lit8 v0, v3, 0x1

    move/from16 p1, v14

    .line 481
    :try_start_4
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v17, v4

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v4, v4, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "@"

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v4, v4, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    aget-object v3, v4, v3

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v0, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move/from16 v14, p1

    move v3, v0

    move-object/from16 v0, v16

    move-object/from16 v4, v17

    goto :goto_4

    :cond_7
    move-object/from16 v16, v0

    move-object/from16 v17, v4

    move/from16 p1, v14

    .line 483
    invoke-static {v12}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v0

    if-eqz v0, :cond_11

    const/16 v0, 0x65

    if-eq v12, v0, :cond_e

    const/16 v0, 0x66

    if-eq v12, v0, :cond_d

    const/16 v0, 0x70

    if-eq v12, v0, :cond_c

    const/16 v0, 0x77

    if-eq v12, v0, :cond_b

    const/16 v0, 0x440

    if-eq v12, v0, :cond_c

    const/16 v0, 0x79

    if-eq v12, v0, :cond_a

    const/16 v0, 0x7a

    if-eq v12, v0, :cond_9

    packed-switch v12, :pswitch_data_0

    packed-switch v12, :pswitch_data_1

    packed-switch v12, :pswitch_data_2

    goto/16 :goto_5

    :pswitch_0
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2121"

    .line 495
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2122"

    .line 496
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    :pswitch_1
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2120"

    .line 487
    invoke-virtual {v0, v13, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 488
    invoke-virtual {v0, v13, v8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 489
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz v0, :cond_f

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v3, 0x6e65

    .line 490
    invoke-virtual {v0, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-nez v0, :cond_8

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v3, 0x42476e65

    invoke-virtual {v0, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_8
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 491
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v4, v4, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "\'s"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v13, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_2
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20b9"

    .line 552
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20a8"

    .line 553
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    :pswitch_3
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2116"

    .line 527
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    :pswitch_4
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339c"

    .line 542
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339f"

    .line 543
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a1"

    .line 544
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a3"

    .line 545
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    :pswitch_5
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u00a3"

    .line 548
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20ba"

    .line 549
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    :pswitch_6
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u338f"

    .line 536
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339e"

    .line 537
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a2"

    .line 538
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    :pswitch_7
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2103"

    .line 516
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u00a2"

    .line 517
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2105"

    .line 518
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2106"

    .line 519
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u3388"

    .line 520
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u3389"

    .line 521
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 522
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 523
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    :pswitch_8
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u0e3f"

    .line 531
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u3374"

    .line 532
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :pswitch_9
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2100"

    .line 499
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2101"

    .line 500
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u214d"

    .line 501
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33c2"

    .line 502
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_9
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2125"

    .line 567
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_a
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u00a5"

    .line 559
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_b
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20a9"

    .line 556
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_c
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20bd"

    .line 563
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33d8"

    .line 564
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_d
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u0192"

    .line 505
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2109"

    .line 506
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u213b"

    .line 507
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_e
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20ac"

    .line 510
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_f
    :goto_5
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x243b

    int-to-char v3, v3

    .line 571
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x246f

    int-to-char v3, v3

    .line 572
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x2455

    int-to-char v3, v3

    .line 573
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    goto :goto_6

    :cond_10
    move-object/from16 v16, v0

    move-object/from16 v17, v4

    move/from16 p1, v14

    .line 587
    :cond_11
    :goto_6
    :try_start_5
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 589
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v3}, Lkl/ime/oh/LC;->isCJ()Z

    move-result v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-ltz v0, :cond_1b

    const/16 v4, 0x32

    if-ge v0, v4, :cond_12

    :try_start_6
    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 600
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 601
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ")"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_7

    :catchall_1
    nop

    goto/16 :goto_a

    :cond_12
    :goto_7
    const/16 v4, 0x3e8

    if-ge v0, v4, :cond_13

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 603
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "%"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :cond_13
    const/4 v4, 0x4

    if-ne v10, v4, :cond_14

    .line 605
    :try_start_7
    rem-int/lit8 v4, v0, 0x64

    const/16 v5, 0x3c

    if-ge v4, v5, :cond_14

    .line 607
    div-int/lit8 v4, v0, 0x64

    const/16 v5, 0x18

    if-ge v4, v5, :cond_14

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 609
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move/from16 p2, v12

    const/4 v14, 0x2

    const/4 v15, 0x0

    :try_start_8
    invoke-virtual {v9, v15, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_8

    :cond_14
    move/from16 p2, v12

    :goto_8
    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 613
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/16 v4, 0xd

    if-ge v0, v4, :cond_16

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 615
    sget-object v5, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v5}, Lkl/ime/oh/K;->uc()Z

    move-result v5

    if-eqz v5, :cond_15

    const/16 v5, 0x2160

    goto :goto_9

    :cond_15
    const/16 v5, 0x2170

    :goto_9
    add-int/2addr v5, v0

    const/4 v8, 0x1

    sub-int/2addr v5, v8

    int-to-char v5, v5

    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_16
    const/16 v4, 0x14

    if-gt v0, v4, :cond_1d

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x245f

    int-to-char v5, v5

    .line 618
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2775

    int-to-char v5, v5

    .line 619
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2487

    int-to-char v5, v5

    .line 621
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2473

    int-to-char v5, v5

    .line 622
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x267f

    int-to-char v5, v5

    .line 623
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/16 v4, 0xa

    if-ge v0, v4, :cond_17

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2080

    int-to-char v5, v5

    .line 625
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 626
    sget-object v5, Lkl/ime/oh/M;->ss:[Ljava/lang/CharSequence;

    aget-object v5, v5, v0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_17
    if-eqz v3, :cond_1a

    .line 630
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v3, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v4, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v3, v4, :cond_18

    const/4 v3, 0x1

    .line 631
    invoke-direct {v1, v3}, Lkl/ime/oh/Suggest;->rd(Z)V

    :cond_18
    const/16 v3, 0xa

    if-gt v0, v3, :cond_19

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 635
    sget-object v4, Lkl/ime/oh/Zh;->hn:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_19
    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x321f

    int-to-char v4, v4

    .line 637
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 636
    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x32bf

    int-to-char v4, v4

    .line 639
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 638
    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x3229

    int-to-char v4, v4

    .line 640
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v0, v0, 0x3289

    int-to-char v0, v0

    .line 641
    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v13, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_b

    .line 643
    :cond_1a
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v4, 0x6f6b

    invoke-virtual {v3, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_1d

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v0, v0, 0x31ff

    int-to-char v0, v0

    .line 644
    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v13, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_b

    :cond_1b
    :goto_a
    move/from16 p2, v12

    goto :goto_b

    :catchall_2
    move/from16 p2, v12

    :catchall_3
    nop

    goto :goto_b

    :cond_1c
    move-object/from16 v16, v0

    move-object/from16 v17, v4

    move/from16 p2, v12

    move/from16 p1, v14

    :cond_1d
    :goto_b
    const/4 v3, 0x2

    if-le v10, v3, :cond_29

    const/16 v3, 0x2e

    if-eq v11, v3, :cond_28

    const/16 v3, 0x40

    if-eq v11, v3, :cond_27

    .line 675
    :try_start_9
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->nc:Z

    if-eqz v0, :cond_1e

    const/4 v0, 0x0

    :goto_c
    sget-object v3, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v3, v3, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_1e

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v4, v0, 0x1

    .line 676
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v8, v8, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v0, v8, v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move v0, v4

    goto :goto_c

    :cond_1e
    iget-object v0, v1, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    .line 678
    invoke-direct {v1, v0, v2}, Lkl/ime/oh/Suggest;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v2, "\u200bhttp://"

    const/4 v3, 0x1

    .line 679
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v2, "\u200bhttps://"

    const/4 v3, 0x2

    .line 680
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v2, 0x3

    .line 681
    invoke-virtual {v0, v2, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    move-object/from16 v4, v17

    const/4 v2, 0x4

    .line 682
    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_16

    :cond_1f
    move-object/from16 v4, v17

    iget-object v0, v1, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    const-string v2, "www"

    .line 683
    invoke-direct {v1, v0, v2}, Lkl/ime/oh/Suggest;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v2, "\u200bwww."

    const/4 v3, 0x1

    .line 684
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v2, 0x2

    .line 685
    invoke-virtual {v0, v2, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v2, 0x3

    .line 686
    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iput-boolean v3, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto/16 :goto_16

    :cond_20
    const/16 v0, 0x26

    move/from16 v2, p1

    if-ne v2, v0, :cond_22

    const/4 v2, 0x1

    .line 692
    invoke-virtual {v9, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x23

    if-ne v0, v2, :cond_22

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x2

    .line 694
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x78

    if-ne v0, v2, :cond_21

    const/4 v2, 0x3

    if-le v10, v2, :cond_21

    .line 695
    invoke-virtual {v9, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    invoke-static {v0, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_d

    :cond_21
    const/4 v2, 0x2

    .line 697
    invoke-virtual {v9, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_d
    const/4 v2, 0x0

    :goto_e
    const/16 v3, 0xa

    if-ge v2, v3, :cond_29

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int v4, v0, v2

    int-to-char v4, v4

    .line 700
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_22
    const/16 v0, 0x75

    move/from16 v2, p2

    if-ne v2, v0, :cond_25

    const/4 v3, 0x1

    .line 703
    invoke-virtual {v9, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2b

    if-ne v0, v2, :cond_23

    const/4 v0, 0x2

    goto :goto_f

    :cond_23
    const/4 v0, 0x1

    :goto_f
    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    .line 702
    invoke-static {v0, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x0

    :goto_10
    const/16 v3, 0xff

    if-ge v2, v3, :cond_29

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const v4, 0xffff

    if-le v0, v4, :cond_24

    .line 706
    new-instance v4, Ljava/lang/String;

    add-int v5, v0, v2

    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([C)V

    goto :goto_11

    :cond_24
    add-int v4, v0, v2

    int-to-char v4, v4

    .line 707
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 705
    :goto_11
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_25
    const/16 v3, 0x64

    if-ne v2, v3, :cond_29

    const/4 v2, 0x1

    .line 711
    invoke-virtual {v9, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2b

    if-ne v0, v2, :cond_26

    const/4 v0, 0x2

    goto :goto_12

    :cond_26
    const/4 v0, 0x1

    :goto_12
    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x0

    :goto_13
    const/16 v3, 0xff

    if-ge v2, v3, :cond_29

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int v4, v0, v2

    int-to-char v4, v4

    .line 714
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_27
    const/4 v0, 0x0

    .line 662
    :goto_14
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v2, v2, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_29

    iget-object v2, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, 0x1

    .line 663
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v5, v5, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    aget-object v0, v5, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move v0, v3

    goto :goto_14

    :cond_28
    const/4 v0, 0x0

    .line 670
    :goto_15
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v2, v2, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_29

    iget-object v2, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, 0x1

    .line 671
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v5, v5, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v0, v5, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    move v0, v3

    goto :goto_15

    .line 744
    :cond_29
    :goto_16
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx:Z

    if-eqz v0, :cond_2b

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 745
    invoke-virtual {v0}, Lkl/ime/oh/W;->ml()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 746
    invoke-static {v11}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-nez v0, :cond_2a

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-eqz v0, :cond_2b

    :cond_2a
    const/4 v2, 0x1

    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto :goto_17

    :cond_2b
    const/4 v2, 0x1

    .line 751
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx2:Z

    if-eqz v0, :cond_2d

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-nez v0, :cond_2c

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v2}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-eqz v0, :cond_2d

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->au:Z

    if-nez v0, :cond_2d

    :cond_2c
    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    :cond_2d
    :goto_17
    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v0, :cond_32

    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    if-eqz v0, :cond_32

    .line 753
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ac:Z

    if-eqz v0, :cond_32

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->cc:Z

    if-eqz v0, :cond_32

    goto :goto_1a

    :catchall_4
    move-object/from16 v16, v0

    :catchall_5
    nop

    .line 744
    :goto_18
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx:Z

    if-eqz v0, :cond_2f

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 745
    invoke-virtual {v0}, Lkl/ime/oh/W;->ml()Z

    move-result v0

    if-nez v0, :cond_2f

    .line 746
    invoke-static {v11}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-eqz v0, :cond_2f

    :cond_2e
    const/4 v2, 0x1

    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto :goto_19

    :cond_2f
    const/4 v2, 0x1

    .line 751
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx2:Z

    if-eqz v0, :cond_31

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-nez v0, :cond_30

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v2}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-eqz v0, :cond_31

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->au:Z

    if-nez v0, :cond_31

    :cond_30
    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    :cond_31
    :goto_19
    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v0, :cond_32

    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    if-eqz v0, :cond_32

    .line 753
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ac:Z

    if-eqz v0, :cond_32

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->cc:Z

    if-eqz v0, :cond_32

    :goto_1a
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->sctc()V

    :cond_32
    return-object v16

    .line 415
    :cond_33
    :try_start_a
    sget-object v11, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v12, 0x6f6b

    invoke-virtual {v11, v12}, Lkl/ime/oh/LC;->l(I)Z

    move-result v11

    if-eqz v11, :cond_61

    .line 416
    invoke-virtual/range {p2 .. p2}, Lkl/ime/oh/W;->gac()Ljava/lang/String;

    move-result-object v0

    .line 419
    invoke-static {v0}, Lkl/ime/oh/Ko;->kogs(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Lkl/ime/oh/Suggest;->getSuggestions([Ljava/lang/String;)Ljava/util/List;

    iget-object v11, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v12, 0x0

    .line 420
    invoke-virtual {v11, v12, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/4 v11, 0x1

    iput-boolean v11, v1, Lkl/ime/oh/Suggest;->ivw:Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_12

    .line 454
    sget-object v11, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v11}, Lkl/ime/oh/W;->lc()C

    move-result v11

    .line 456
    :try_start_b
    invoke-virtual {v9, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    .line 457
    invoke-static {v14}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v12

    .line 459
    sget-object v15, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v15, v15, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    if-eqz v15, :cond_34

    if-ge v10, v13, :cond_34

    const/4 v13, 0x0

    .line 462
    :goto_1b
    :try_start_c
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v15, v15

    if-ge v13, v15, :cond_34

    .line 463
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v15, v15, v13

    invoke-direct {v1, v15}, Lkl/ime/oh/Suggest;->url(Ljava/lang/String;)Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    add-int/lit8 v13, v13, 0x1

    goto :goto_1b

    :catchall_6
    nop

    move-object/from16 v16, v0

    goto/16 :goto_30

    :cond_34
    const/4 v13, 0x4

    if-gt v10, v13, :cond_4a

    :try_start_d
    iget-object v13, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 474
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/16 v15, 0x9

    invoke-static {v13, v15}, Ljava/lang/Math;->min(II)I

    move-result v13

    const/4 v15, 0x1

    if-ne v10, v15, :cond_3e

    const/16 v15, 0x40

    if-ne v14, v15, :cond_35

    .line 477
    sget-object v15, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v15, v15, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz v15, :cond_35

    const/4 v3, 0x0

    .line 480
    :goto_1c
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    array-length v15, v15

    if-ge v3, v15, :cond_3e

    iget-object v15, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    move-object/from16 v16, v0

    add-int/lit8 v0, v3, 0x1

    move/from16 p1, v14

    .line 481
    :try_start_e
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v17, v4

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v4, v4, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "@"

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v4, v4, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    aget-object v3, v4, v3

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v0, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move/from16 v14, p1

    move v3, v0

    move-object/from16 v0, v16

    move-object/from16 v4, v17

    goto :goto_1c

    :cond_35
    move-object/from16 v16, v0

    move-object/from16 v17, v4

    move/from16 p1, v14

    .line 483
    invoke-static {v12}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v0

    if-eqz v0, :cond_3f

    const/16 v0, 0x65

    if-eq v12, v0, :cond_3c

    const/16 v0, 0x66

    if-eq v12, v0, :cond_3b

    const/16 v0, 0x70

    if-eq v12, v0, :cond_3a

    const/16 v0, 0x77

    if-eq v12, v0, :cond_39

    const/16 v0, 0x440

    if-eq v12, v0, :cond_3a

    const/16 v0, 0x79

    if-eq v12, v0, :cond_38

    const/16 v0, 0x7a

    if-eq v12, v0, :cond_37

    packed-switch v12, :pswitch_data_3

    packed-switch v12, :pswitch_data_4

    packed-switch v12, :pswitch_data_5

    goto/16 :goto_1d

    :pswitch_a
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2121"

    .line 495
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2122"

    .line 496
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1d

    :pswitch_b
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2120"

    .line 487
    invoke-virtual {v0, v13, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 488
    invoke-virtual {v0, v13, v8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 489
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz v0, :cond_3d

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v3, 0x6e65

    .line 490
    invoke-virtual {v0, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-nez v0, :cond_36

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v3, 0x42476e65

    invoke-virtual {v0, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-eqz v0, :cond_3d

    :cond_36
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 491
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v4, v4, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "\'s"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v13, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_1d

    :pswitch_c
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20b9"

    .line 552
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20a8"

    .line 553
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1d

    :pswitch_d
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2116"

    .line 527
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1d

    :pswitch_e
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339c"

    .line 542
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339f"

    .line 543
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a1"

    .line 544
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a3"

    .line 545
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1d

    :pswitch_f
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u00a3"

    .line 548
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20ba"

    .line 549
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1d

    :pswitch_10
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u338f"

    .line 536
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339e"

    .line 537
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a2"

    .line 538
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1d

    :pswitch_11
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2103"

    .line 516
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u00a2"

    .line 517
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2105"

    .line 518
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2106"

    .line 519
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u3388"

    .line 520
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u3389"

    .line 521
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 522
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 523
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1d

    :pswitch_12
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u0e3f"

    .line 531
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u3374"

    .line 532
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :pswitch_13
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2100"

    .line 499
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2101"

    .line 500
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u214d"

    .line 501
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33c2"

    .line 502
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_37
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2125"

    .line 567
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_38
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u00a5"

    .line 559
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_39
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20a9"

    .line 556
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_3a
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20bd"

    .line 563
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33d8"

    .line 564
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_3b
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u0192"

    .line 505
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2109"

    .line 506
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u213b"

    .line 507
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_3c
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20ac"

    .line 510
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3d
    :goto_1d
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x243b

    int-to-char v3, v3

    .line 571
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x246f

    int-to-char v3, v3

    .line 572
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x2455

    int-to-char v3, v3

    .line 573
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    goto :goto_1e

    :cond_3e
    move-object/from16 v16, v0

    move-object/from16 v17, v4

    move/from16 p1, v14

    .line 587
    :cond_3f
    :goto_1e
    :try_start_f
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 589
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v3}, Lkl/ime/oh/LC;->isCJ()Z

    move-result v3
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    if-ltz v0, :cond_49

    const/16 v4, 0x32

    if-ge v0, v4, :cond_40

    :try_start_10
    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 600
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 601
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ")"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_1f

    :catchall_7
    nop

    goto/16 :goto_22

    :cond_40
    :goto_1f
    const/16 v4, 0x3e8

    if-ge v0, v4, :cond_41

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 603
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "%"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    :cond_41
    const/4 v4, 0x4

    if-ne v10, v4, :cond_42

    .line 605
    :try_start_11
    rem-int/lit8 v4, v0, 0x64

    const/16 v5, 0x3c

    if-ge v4, v5, :cond_42

    .line 607
    div-int/lit8 v4, v0, 0x64

    const/16 v5, 0x18

    if-ge v4, v5, :cond_42

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 609
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    move/from16 p2, v12

    const/4 v14, 0x2

    const/4 v15, 0x0

    :try_start_12
    invoke-virtual {v9, v15, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_20

    :cond_42
    move/from16 p2, v12

    :goto_20
    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 613
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/16 v4, 0xd

    if-ge v0, v4, :cond_44

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 615
    sget-object v5, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v5}, Lkl/ime/oh/K;->uc()Z

    move-result v5

    if-eqz v5, :cond_43

    const/16 v5, 0x2160

    goto :goto_21

    :cond_43
    const/16 v5, 0x2170

    :goto_21
    add-int/2addr v5, v0

    const/4 v8, 0x1

    sub-int/2addr v5, v8

    int-to-char v5, v5

    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_44
    const/16 v4, 0x14

    if-gt v0, v4, :cond_4b

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x245f

    int-to-char v5, v5

    .line 618
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2775

    int-to-char v5, v5

    .line 619
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2487

    int-to-char v5, v5

    .line 621
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2473

    int-to-char v5, v5

    .line 622
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x267f

    int-to-char v5, v5

    .line 623
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/16 v4, 0xa

    if-ge v0, v4, :cond_45

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2080

    int-to-char v5, v5

    .line 625
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 626
    sget-object v5, Lkl/ime/oh/M;->ss:[Ljava/lang/CharSequence;

    aget-object v5, v5, v0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_45
    if-eqz v3, :cond_48

    .line 630
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v3, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v4, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v3, v4, :cond_46

    const/4 v3, 0x1

    .line 631
    invoke-direct {v1, v3}, Lkl/ime/oh/Suggest;->rd(Z)V

    :cond_46
    const/16 v3, 0xa

    if-gt v0, v3, :cond_47

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 635
    sget-object v4, Lkl/ime/oh/Zh;->hn:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_47
    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x321f

    int-to-char v4, v4

    .line 637
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 636
    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x32bf

    int-to-char v4, v4

    .line 639
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 638
    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x3229

    int-to-char v4, v4

    .line 640
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v0, v0, 0x3289

    int-to-char v0, v0

    .line 641
    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v13, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_23

    .line 643
    :cond_48
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v4, 0x6f6b

    invoke-virtual {v3, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_4b

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v0, v0, 0x31ff

    int-to-char v0, v0

    .line 644
    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v13, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    goto :goto_23

    :cond_49
    :goto_22
    move/from16 p2, v12

    goto :goto_23

    :catchall_8
    move/from16 p2, v12

    :catchall_9
    nop

    goto :goto_23

    :cond_4a
    move-object/from16 v16, v0

    move-object/from16 v17, v4

    move/from16 p2, v12

    move/from16 p1, v14

    :cond_4b
    :goto_23
    const/4 v3, 0x2

    if-le v10, v3, :cond_57

    const/16 v3, 0x2e

    if-eq v11, v3, :cond_56

    const/16 v3, 0x40

    if-eq v11, v3, :cond_55

    .line 675
    :try_start_13
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->nc:Z

    if-eqz v0, :cond_4c

    const/4 v0, 0x0

    :goto_24
    sget-object v3, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v3, v3, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_4c

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v4, v0, 0x1

    .line 676
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v8, v8, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v0, v8, v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move v0, v4

    goto :goto_24

    :cond_4c
    iget-object v0, v1, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    .line 678
    invoke-direct {v1, v0, v2}, Lkl/ime/oh/Suggest;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v2, "\u200bhttp://"

    const/4 v3, 0x1

    .line 679
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v2, "\u200bhttps://"

    const/4 v3, 0x2

    .line 680
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v2, 0x3

    .line 681
    invoke-virtual {v0, v2, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    move-object/from16 v4, v17

    const/4 v2, 0x4

    .line 682
    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_2e

    :cond_4d
    move-object/from16 v4, v17

    iget-object v0, v1, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    const-string v2, "www"

    .line 683
    invoke-direct {v1, v0, v2}, Lkl/ime/oh/Suggest;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v2, "\u200bwww."

    const/4 v3, 0x1

    .line 684
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v2, 0x2

    .line 685
    invoke-virtual {v0, v2, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v2, 0x3

    .line 686
    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iput-boolean v3, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto/16 :goto_2e

    :cond_4e
    const/16 v0, 0x26

    move/from16 v2, p1

    if-ne v2, v0, :cond_50

    const/4 v2, 0x1

    .line 692
    invoke-virtual {v9, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x23

    if-ne v0, v2, :cond_50

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x2

    .line 694
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x78

    if-ne v0, v2, :cond_4f

    const/4 v2, 0x3

    if-le v10, v2, :cond_4f

    .line 695
    invoke-virtual {v9, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    invoke-static {v0, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_25

    :cond_4f
    const/4 v2, 0x2

    .line 697
    invoke-virtual {v9, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_25
    const/4 v2, 0x0

    :goto_26
    const/16 v3, 0xa

    if-ge v2, v3, :cond_57

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int v4, v0, v2

    int-to-char v4, v4

    .line 700
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    :cond_50
    const/16 v0, 0x75

    move/from16 v2, p2

    if-ne v2, v0, :cond_53

    const/4 v3, 0x1

    .line 703
    invoke-virtual {v9, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2b

    if-ne v0, v2, :cond_51

    const/4 v0, 0x2

    goto :goto_27

    :cond_51
    const/4 v0, 0x1

    :goto_27
    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    .line 702
    invoke-static {v0, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x0

    :goto_28
    const/16 v3, 0xff

    if-ge v2, v3, :cond_57

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const v4, 0xffff

    if-le v0, v4, :cond_52

    .line 706
    new-instance v4, Ljava/lang/String;

    add-int v5, v0, v2

    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([C)V

    goto :goto_29

    :cond_52
    add-int v4, v0, v2

    int-to-char v4, v4

    .line 707
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 705
    :goto_29
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_53
    const/16 v3, 0x64

    if-ne v2, v3, :cond_57

    const/4 v2, 0x1

    .line 711
    invoke-virtual {v9, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2b

    if-ne v0, v2, :cond_54

    const/4 v0, 0x2

    goto :goto_2a

    :cond_54
    const/4 v0, 0x1

    :goto_2a
    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x0

    :goto_2b
    const/16 v3, 0xff

    if-ge v2, v3, :cond_57

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int v4, v0, v2

    int-to-char v4, v4

    .line 714
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    :cond_55
    const/4 v0, 0x0

    .line 662
    :goto_2c
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v2, v2, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_57

    iget-object v2, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, 0x1

    .line 663
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v5, v5, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    aget-object v0, v5, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move v0, v3

    goto :goto_2c

    :cond_56
    const/4 v0, 0x0

    .line 670
    :goto_2d
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v2, v2, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_57

    iget-object v2, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, 0x1

    .line 671
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v5, v5, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v0, v5, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_b

    move v0, v3

    goto :goto_2d

    .line 744
    :cond_57
    :goto_2e
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx:Z

    if-eqz v0, :cond_59

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 745
    invoke-virtual {v0}, Lkl/ime/oh/W;->ml()Z

    move-result v0

    if-nez v0, :cond_59

    .line 746
    invoke-static {v11}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-nez v0, :cond_58

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-eqz v0, :cond_59

    :cond_58
    const/4 v2, 0x1

    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto :goto_2f

    :cond_59
    const/4 v2, 0x1

    .line 751
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx2:Z

    if-eqz v0, :cond_5b

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-nez v0, :cond_5a

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v2}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-eqz v0, :cond_5b

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->au:Z

    if-nez v0, :cond_5b

    :cond_5a
    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    :cond_5b
    :goto_2f
    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v0, :cond_60

    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    if-eqz v0, :cond_60

    .line 753
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ac:Z

    if-eqz v0, :cond_60

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->cc:Z

    if-eqz v0, :cond_60

    goto :goto_32

    :catchall_a
    move-object/from16 v16, v0

    :catchall_b
    nop

    .line 744
    :goto_30
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx:Z

    if-eqz v0, :cond_5d

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 745
    invoke-virtual {v0}, Lkl/ime/oh/W;->ml()Z

    move-result v0

    if-nez v0, :cond_5d

    .line 746
    invoke-static {v11}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-nez v0, :cond_5c

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-eqz v0, :cond_5d

    :cond_5c
    const/4 v2, 0x1

    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto :goto_31

    :cond_5d
    const/4 v2, 0x1

    .line 751
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx2:Z

    if-eqz v0, :cond_5f

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-nez v0, :cond_5e

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v2}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-eqz v0, :cond_5f

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->au:Z

    if-nez v0, :cond_5f

    :cond_5e
    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    :cond_5f
    :goto_31
    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v0, :cond_60

    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    if-eqz v0, :cond_60

    .line 753
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ac:Z

    if-eqz v0, :cond_60

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->cc:Z

    if-eqz v0, :cond_60

    :goto_32
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->sctc()V

    :cond_60
    return-object v16

    :cond_61
    :try_start_14
    iput-object v0, v1, Lkl/ime/oh/Suggest;->mWC:Lkl/ime/oh/W;

    iget-object v11, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    if-eqz v11, :cond_62

    .line 430
    invoke-virtual {v11}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    .line 432
    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v1, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    goto :goto_33

    :cond_62
    const-string v11, ""

    iput-object v11, v1, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    .line 444
    :goto_33
    sget-object v11, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v11}, Lkl/ime/oh/LC;->dsw()Z

    move-result v11

    if-nez v11, :cond_64

    invoke-static {}, Lkl/ime/oh/M;->hw()Z

    move-result v11

    if-eqz v11, :cond_63

    goto :goto_34

    .line 448
    :cond_63
    invoke-virtual/range {p0 .. p2}, Lkl/ime/oh/Suggest;->gsn(Landroid/view/View;Lkl/ime/oh/W;)Ljava/util/List;

    move-result-object v0

    goto :goto_35

    .line 444
    :cond_64
    :goto_34
    invoke-virtual/range {p0 .. p4}, Lkl/ime/oh/Suggest;->getSuggestionsCJ(Landroid/view/View;Lkl/ime/oh/W;ZLjava/lang/CharSequence;)Ljava/util/List;

    move-result-object v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_12

    .line 454
    :goto_35
    sget-object v11, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v11}, Lkl/ime/oh/W;->lc()C

    move-result v11

    const/4 v12, 0x0

    .line 456
    :try_start_15
    invoke-virtual {v9, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    .line 457
    invoke-static {v14}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v12

    .line 459
    sget-object v15, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v15, v15, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_10

    if-eqz v15, :cond_65

    if-ge v10, v13, :cond_65

    const/4 v13, 0x0

    .line 462
    :goto_36
    :try_start_16
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v15, v15

    if-ge v13, v15, :cond_65

    .line 463
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v15, v15, v13

    invoke-direct {v1, v15}, Lkl/ime/oh/Suggest;->url(Ljava/lang/String;)Z
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_c

    add-int/lit8 v13, v13, 0x1

    goto :goto_36

    :catchall_c
    nop

    move-object/from16 p1, v0

    goto/16 :goto_4b

    :cond_65
    const/4 v13, 0x4

    if-gt v10, v13, :cond_7b

    :try_start_17
    iget-object v13, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 474
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/16 v15, 0x9

    invoke-static {v13, v15}, Ljava/lang/Math;->min(II)I

    move-result v13

    const/4 v15, 0x1

    if-ne v10, v15, :cond_6f

    const/16 v15, 0x40

    if-ne v14, v15, :cond_66

    .line 477
    sget-object v15, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v15, v15, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz v15, :cond_66

    const/4 v3, 0x0

    .line 480
    :goto_37
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    array-length v15, v15

    if-ge v3, v15, :cond_6f

    iget-object v15, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_10

    move-object/from16 p1, v0

    add-int/lit8 v0, v3, 0x1

    move/from16 p2, v14

    .line 481
    :try_start_18
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v17, v4

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v4, v4, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "@"

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v4, v4, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    aget-object v3, v4, v3

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v0, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move/from16 v14, p2

    move v3, v0

    move-object/from16 v4, v17

    move-object/from16 v0, p1

    goto :goto_37

    :cond_66
    move-object/from16 p1, v0

    move-object/from16 v17, v4

    move/from16 p2, v14

    .line 483
    invoke-static {v12}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v0

    if-eqz v0, :cond_70

    const/16 v0, 0x65

    if-eq v12, v0, :cond_6d

    const/16 v0, 0x66

    if-eq v12, v0, :cond_6c

    const/16 v0, 0x70

    if-eq v12, v0, :cond_6b

    const/16 v0, 0x77

    if-eq v12, v0, :cond_6a

    const/16 v0, 0x440

    if-eq v12, v0, :cond_6b

    const/16 v0, 0x79

    if-eq v12, v0, :cond_69

    const/16 v0, 0x7a

    if-eq v12, v0, :cond_68

    packed-switch v12, :pswitch_data_6

    packed-switch v12, :pswitch_data_7

    packed-switch v12, :pswitch_data_8

    goto/16 :goto_38

    :pswitch_14
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2121"

    .line 495
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2122"

    .line 496
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_38

    :pswitch_15
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2120"

    .line 487
    invoke-virtual {v0, v13, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 488
    invoke-virtual {v0, v13, v8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 489
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz v0, :cond_6e

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v3, 0x6e65

    .line 490
    invoke-virtual {v0, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-nez v0, :cond_67

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v3, 0x42476e65

    invoke-virtual {v0, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-eqz v0, :cond_6e

    :cond_67
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 491
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v4, v4, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "\'s"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v13, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_38

    :pswitch_16
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20b9"

    .line 552
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20a8"

    .line 553
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_38

    :pswitch_17
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2116"

    .line 527
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_38

    :pswitch_18
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339c"

    .line 542
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339f"

    .line 543
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a1"

    .line 544
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a3"

    .line 545
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_38

    :pswitch_19
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u00a3"

    .line 548
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20ba"

    .line 549
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_38

    :pswitch_1a
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u338f"

    .line 536
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339e"

    .line 537
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a2"

    .line 538
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_38

    :pswitch_1b
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2103"

    .line 516
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u00a2"

    .line 517
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2105"

    .line 518
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2106"

    .line 519
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u3388"

    .line 520
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u3389"

    .line 521
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 522
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 523
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_38

    :pswitch_1c
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u0e3f"

    .line 531
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u3374"

    .line 532
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_38

    :pswitch_1d
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2100"

    .line 499
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2101"

    .line 500
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u214d"

    .line 501
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33c2"

    .line 502
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_38

    :cond_68
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2125"

    .line 567
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_38

    :cond_69
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u00a5"

    .line 559
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_38

    :cond_6a
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20a9"

    .line 556
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_38

    :cond_6b
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20bd"

    .line 563
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33d8"

    .line 564
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_38

    :cond_6c
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u0192"

    .line 505
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2109"

    .line 506
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u213b"

    .line 507
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_38

    :cond_6d
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20ac"

    .line 510
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6e
    :goto_38
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x243b

    int-to-char v3, v3

    .line 571
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x246f

    int-to-char v3, v3

    .line 572
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x2455

    int-to-char v3, v3

    .line 573
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_11

    goto :goto_39

    :cond_6f
    move-object/from16 p1, v0

    move-object/from16 v17, v4

    move/from16 p2, v14

    .line 587
    :cond_70
    :goto_39
    :try_start_19
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 589
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v3}, Lkl/ime/oh/LC;->isCJ()Z

    move-result v3
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_e

    if-ltz v0, :cond_7a

    const/16 v4, 0x32

    if-ge v0, v4, :cond_71

    :try_start_1a
    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 600
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 601
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ")"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_3a

    :catchall_d
    nop

    goto/16 :goto_3d

    :cond_71
    :goto_3a
    const/16 v4, 0x3e8

    if-ge v0, v4, :cond_72

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 603
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "%"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_d

    :cond_72
    const/4 v4, 0x4

    if-ne v10, v4, :cond_73

    .line 605
    :try_start_1b
    rem-int/lit8 v4, v0, 0x64

    const/16 v5, 0x3c

    if-ge v4, v5, :cond_73

    .line 607
    div-int/lit8 v4, v0, 0x64

    const/16 v5, 0x18

    if-ge v4, v5, :cond_73

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 609
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_e

    move/from16 p3, v12

    const/4 v14, 0x2

    const/4 v15, 0x0

    :try_start_1c
    invoke-virtual {v9, v15, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_3b

    :cond_73
    move/from16 p3, v12

    :goto_3b
    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 613
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/16 v4, 0xd

    if-ge v0, v4, :cond_75

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 615
    sget-object v5, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v5}, Lkl/ime/oh/K;->uc()Z

    move-result v5

    if-eqz v5, :cond_74

    const/16 v5, 0x2160

    goto :goto_3c

    :cond_74
    const/16 v5, 0x2170

    :goto_3c
    add-int/2addr v5, v0

    const/4 v8, 0x1

    sub-int/2addr v5, v8

    int-to-char v5, v5

    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_75
    const/16 v4, 0x14

    if-gt v0, v4, :cond_7c

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x245f

    int-to-char v5, v5

    .line 618
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2775

    int-to-char v5, v5

    .line 619
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2487

    int-to-char v5, v5

    .line 621
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2473

    int-to-char v5, v5

    .line 622
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x267f

    int-to-char v5, v5

    .line 623
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/16 v4, 0xa

    if-ge v0, v4, :cond_76

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2080

    int-to-char v5, v5

    .line 625
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 626
    sget-object v5, Lkl/ime/oh/M;->ss:[Ljava/lang/CharSequence;

    aget-object v5, v5, v0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_76
    if-eqz v3, :cond_79

    .line 630
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v3, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v4, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v3, v4, :cond_77

    const/4 v3, 0x1

    .line 631
    invoke-direct {v1, v3}, Lkl/ime/oh/Suggest;->rd(Z)V

    :cond_77
    const/16 v3, 0xa

    if-gt v0, v3, :cond_78

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 635
    sget-object v4, Lkl/ime/oh/Zh;->hn:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_78
    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x321f

    int-to-char v4, v4

    .line 637
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 636
    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x32bf

    int-to-char v4, v4

    .line 639
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 638
    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x3229

    int-to-char v4, v4

    .line 640
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v0, v0, 0x3289

    int-to-char v0, v0

    .line 641
    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v13, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_3e

    .line 643
    :cond_79
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v4, 0x6f6b

    invoke-virtual {v3, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_7c

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v0, v0, 0x31ff

    int-to-char v0, v0

    .line 644
    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v13, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_f

    goto :goto_3e

    :cond_7a
    :goto_3d
    move/from16 p3, v12

    goto :goto_3e

    :catchall_e
    move/from16 p3, v12

    :catchall_f
    nop

    goto :goto_3e

    :cond_7b
    move-object/from16 p1, v0

    move-object/from16 v17, v4

    move/from16 p3, v12

    move/from16 p2, v14

    :cond_7c
    :goto_3e
    const/4 v3, 0x2

    if-le v10, v3, :cond_88

    const/16 v3, 0x2e

    if-eq v11, v3, :cond_87

    const/16 v3, 0x40

    if-eq v11, v3, :cond_86

    .line 675
    :try_start_1d
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->nc:Z

    if-eqz v0, :cond_7d

    const/4 v0, 0x0

    :goto_3f
    sget-object v3, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v3, v3, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_7d

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v4, v0, 0x1

    .line 676
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v8, v8, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v0, v8, v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move v0, v4

    goto :goto_3f

    :cond_7d
    iget-object v0, v1, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    .line 678
    invoke-direct {v1, v0, v2}, Lkl/ime/oh/Suggest;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7e

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v2, "\u200bhttp://"

    const/4 v3, 0x1

    .line 679
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v2, "\u200bhttps://"

    const/4 v3, 0x2

    .line 680
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v2, 0x3

    .line 681
    invoke-virtual {v0, v2, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    move-object/from16 v4, v17

    const/4 v2, 0x4

    .line 682
    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_49

    :cond_7e
    move-object/from16 v4, v17

    iget-object v0, v1, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    const-string v2, "www"

    .line 683
    invoke-direct {v1, v0, v2}, Lkl/ime/oh/Suggest;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7f

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v2, "\u200bwww."

    const/4 v3, 0x1

    .line 684
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v2, 0x2

    .line 685
    invoke-virtual {v0, v2, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v2, 0x3

    .line 686
    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iput-boolean v3, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto/16 :goto_49

    :cond_7f
    const/16 v0, 0x26

    move/from16 v2, p2

    if-ne v2, v0, :cond_81

    const/4 v2, 0x1

    .line 692
    invoke-virtual {v9, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x23

    if-ne v0, v2, :cond_81

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x2

    .line 694
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x78

    if-ne v0, v2, :cond_80

    const/4 v2, 0x3

    if-le v10, v2, :cond_80

    .line 695
    invoke-virtual {v9, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    invoke-static {v0, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_40

    :cond_80
    const/4 v2, 0x2

    .line 697
    invoke-virtual {v9, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_40
    const/4 v2, 0x0

    :goto_41
    const/16 v3, 0xa

    if-ge v2, v3, :cond_88

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int v4, v0, v2

    int-to-char v4, v4

    .line 700
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_41

    :cond_81
    const/16 v0, 0x75

    move/from16 v2, p3

    if-ne v2, v0, :cond_84

    const/4 v3, 0x1

    .line 703
    invoke-virtual {v9, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2b

    if-ne v0, v2, :cond_82

    const/4 v0, 0x2

    goto :goto_42

    :cond_82
    const/4 v0, 0x1

    :goto_42
    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    .line 702
    invoke-static {v0, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x0

    :goto_43
    const/16 v3, 0xff

    if-ge v2, v3, :cond_88

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const v4, 0xffff

    if-le v0, v4, :cond_83

    .line 706
    new-instance v4, Ljava/lang/String;

    add-int v5, v0, v2

    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([C)V

    goto :goto_44

    :cond_83
    add-int v4, v0, v2

    int-to-char v4, v4

    .line 707
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 705
    :goto_44
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_43

    :cond_84
    const/16 v3, 0x64

    if-ne v2, v3, :cond_88

    const/4 v2, 0x1

    .line 711
    invoke-virtual {v9, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2b

    if-ne v0, v2, :cond_85

    const/4 v0, 0x2

    goto :goto_45

    :cond_85
    const/4 v0, 0x1

    :goto_45
    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x0

    :goto_46
    const/16 v3, 0xff

    if-ge v2, v3, :cond_88

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int v4, v0, v2

    int-to-char v4, v4

    .line 714
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_46

    :cond_86
    const/4 v0, 0x0

    .line 662
    :goto_47
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v2, v2, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_88

    iget-object v2, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, 0x1

    .line 663
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v5, v5, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    aget-object v0, v5, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move v0, v3

    goto :goto_47

    :cond_87
    const/4 v0, 0x0

    .line 670
    :goto_48
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v2, v2, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_88

    iget-object v2, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, 0x1

    .line 671
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v5, v5, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v0, v5, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_11

    move v0, v3

    goto :goto_48

    .line 744
    :cond_88
    :goto_49
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx:Z

    if-eqz v0, :cond_8a

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 745
    invoke-virtual {v0}, Lkl/ime/oh/W;->ml()Z

    move-result v0

    if-nez v0, :cond_8a

    .line 746
    invoke-static {v11}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-nez v0, :cond_89

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-eqz v0, :cond_8a

    :cond_89
    const/4 v2, 0x1

    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto :goto_4a

    :cond_8a
    const/4 v2, 0x1

    .line 751
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx2:Z

    if-eqz v0, :cond_8c

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-nez v0, :cond_8b

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v2}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-eqz v0, :cond_8c

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->au:Z

    if-nez v0, :cond_8c

    :cond_8b
    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    :cond_8c
    :goto_4a
    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v0, :cond_91

    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    if-eqz v0, :cond_91

    .line 753
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ac:Z

    if-eqz v0, :cond_91

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->cc:Z

    if-eqz v0, :cond_91

    goto :goto_4d

    :catchall_10
    move-object/from16 p1, v0

    :catchall_11
    nop

    .line 744
    :goto_4b
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx:Z

    if-eqz v0, :cond_8e

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 745
    invoke-virtual {v0}, Lkl/ime/oh/W;->ml()Z

    move-result v0

    if-nez v0, :cond_8e

    .line 746
    invoke-static {v11}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-nez v0, :cond_8d

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-eqz v0, :cond_8e

    :cond_8d
    const/4 v2, 0x1

    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto :goto_4c

    :cond_8e
    const/4 v2, 0x1

    .line 751
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx2:Z

    if-eqz v0, :cond_90

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-nez v0, :cond_8f

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v2}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-eqz v0, :cond_90

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->au:Z

    if-nez v0, :cond_90

    :cond_8f
    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    :cond_90
    :goto_4c
    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v0, :cond_91

    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    if-eqz v0, :cond_91

    .line 753
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ac:Z

    if-eqz v0, :cond_91

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->cc:Z

    if-eqz v0, :cond_91

    :goto_4d
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->sctc()V

    :cond_91
    return-object p1

    :catchall_12
    move-exception v0

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {v0}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 454
    sget-object v11, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v11}, Lkl/ime/oh/W;->lc()C

    move-result v11

    const/4 v12, 0x0

    .line 456
    :try_start_1e
    invoke-virtual {v9, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    .line 457
    invoke-static {v14}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v12

    .line 459
    sget-object v15, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v15, v15, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_17

    if-eqz v15, :cond_92

    if-ge v10, v13, :cond_92

    const/4 v13, 0x0

    .line 462
    :goto_4e
    :try_start_1f
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v15, v15

    if-ge v13, v15, :cond_92

    .line 463
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v15, v15, v13

    invoke-direct {v1, v15}, Lkl/ime/oh/Suggest;->url(Ljava/lang/String;)Z
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_13

    add-int/lit8 v13, v13, 0x1

    goto :goto_4e

    :catchall_13
    nop

    move-object/from16 p1, v0

    goto/16 :goto_63

    :cond_92
    const/4 v13, 0x4

    if-gt v10, v13, :cond_a8

    :try_start_20
    iget-object v13, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 474
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/16 v15, 0x9

    invoke-static {v13, v15}, Ljava/lang/Math;->min(II)I

    move-result v13

    const/4 v15, 0x1

    if-ne v10, v15, :cond_9c

    const/16 v15, 0x40

    if-ne v14, v15, :cond_93

    .line 477
    sget-object v15, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v15, v15, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz v15, :cond_93

    const/4 v3, 0x0

    .line 480
    :goto_4f
    sget-object v15, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v15, v15, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    array-length v15, v15

    if-ge v3, v15, :cond_9c

    iget-object v15, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_17

    move-object/from16 p1, v0

    add-int/lit8 v0, v3, 0x1

    move/from16 p2, v14

    .line 481
    :try_start_21
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v17, v4

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v4, v4, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "@"

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v4, v4, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    aget-object v3, v4, v3

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v0, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move/from16 v14, p2

    move v3, v0

    move-object/from16 v4, v17

    move-object/from16 v0, p1

    goto :goto_4f

    :cond_93
    move-object/from16 p1, v0

    move-object/from16 v17, v4

    move/from16 p2, v14

    .line 483
    invoke-static {v12}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v0

    if-eqz v0, :cond_9d

    const/16 v0, 0x65

    if-eq v12, v0, :cond_9a

    const/16 v0, 0x66

    if-eq v12, v0, :cond_99

    const/16 v0, 0x70

    if-eq v12, v0, :cond_98

    const/16 v0, 0x77

    if-eq v12, v0, :cond_97

    const/16 v0, 0x440

    if-eq v12, v0, :cond_98

    const/16 v0, 0x79

    if-eq v12, v0, :cond_96

    const/16 v0, 0x7a

    if-eq v12, v0, :cond_95

    packed-switch v12, :pswitch_data_9

    packed-switch v12, :pswitch_data_a

    packed-switch v12, :pswitch_data_b

    goto/16 :goto_50

    :pswitch_1e
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2121"

    .line 495
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2122"

    .line 496
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_50

    :pswitch_1f
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2120"

    .line 487
    invoke-virtual {v0, v13, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 488
    invoke-virtual {v0, v13, v8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 489
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz v0, :cond_9b

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v3, 0x6e65

    .line 490
    invoke-virtual {v0, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-nez v0, :cond_94

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v3, 0x42476e65

    invoke-virtual {v0, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-eqz v0, :cond_9b

    :cond_94
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 491
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v4, v4, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "\'s"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v13, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_50

    :pswitch_20
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20b9"

    .line 552
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20a8"

    .line 553
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_50

    :pswitch_21
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2116"

    .line 527
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_50

    :pswitch_22
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339c"

    .line 542
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339f"

    .line 543
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a1"

    .line 544
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a3"

    .line 545
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_50

    :pswitch_23
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u00a3"

    .line 548
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20ba"

    .line 549
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_50

    :pswitch_24
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u338f"

    .line 536
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u339e"

    .line 537
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33a2"

    .line 538
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_50

    :pswitch_25
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2103"

    .line 516
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u00a2"

    .line 517
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2105"

    .line 518
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u2106"

    .line 519
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u3388"

    .line 520
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v4, "\u3389"

    .line 521
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 522
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 523
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_50

    :pswitch_26
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u0e3f"

    .line 531
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u3374"

    .line 532
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_50

    :pswitch_27
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2100"

    .line 499
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2101"

    .line 500
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u214d"

    .line 501
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33c2"

    .line 502
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_50

    :cond_95
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2125"

    .line 567
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_50

    :cond_96
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u00a5"

    .line 559
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_50

    :cond_97
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20a9"

    .line 556
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_50

    :cond_98
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20bd"

    .line 563
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u33d8"

    .line 564
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_50

    :cond_99
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u0192"

    .line 505
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u2109"

    .line 506
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u213b"

    .line 507
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_50

    :cond_9a
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u20ac"

    .line 510
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9b
    :goto_50
    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x243b

    int-to-char v3, v3

    .line 571
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x246f

    int-to-char v3, v3

    .line 572
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v3, v12, 0x2455

    int-to-char v3, v3

    .line 573
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_18

    goto :goto_51

    :cond_9c
    move-object/from16 p1, v0

    move-object/from16 v17, v4

    move/from16 p2, v14

    .line 587
    :cond_9d
    :goto_51
    :try_start_22
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 589
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v3}, Lkl/ime/oh/LC;->isCJ()Z

    move-result v3
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_15

    if-ltz v0, :cond_a7

    const/16 v4, 0x32

    if-ge v0, v4, :cond_9e

    :try_start_23
    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 600
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 601
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ")"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_52

    :catchall_14
    nop

    goto/16 :goto_55

    :cond_9e
    :goto_52
    const/16 v4, 0x3e8

    if-ge v0, v4, :cond_9f

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 603
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "%"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_14

    :cond_9f
    const/4 v4, 0x4

    if-ne v10, v4, :cond_a0

    .line 605
    :try_start_24
    rem-int/lit8 v4, v0, 0x64

    const/16 v5, 0x3c

    if-ge v4, v5, :cond_a0

    .line 607
    div-int/lit8 v4, v0, 0x64

    const/16 v5, 0x18

    if-ge v4, v5, :cond_a0

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 609
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_15

    move/from16 p3, v12

    const/4 v14, 0x2

    const/4 v15, 0x0

    :try_start_25
    invoke-virtual {v9, v15, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_53

    :cond_a0
    move/from16 p3, v12

    :goto_53
    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 613
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/16 v4, 0xd

    if-ge v0, v4, :cond_a2

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 615
    sget-object v5, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v5}, Lkl/ime/oh/K;->uc()Z

    move-result v5

    if-eqz v5, :cond_a1

    const/16 v5, 0x2160

    goto :goto_54

    :cond_a1
    const/16 v5, 0x2170

    :goto_54
    add-int/2addr v5, v0

    const/4 v8, 0x1

    sub-int/2addr v5, v8

    int-to-char v5, v5

    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_a2
    const/16 v4, 0x14

    if-gt v0, v4, :cond_a9

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x245f

    int-to-char v5, v5

    .line 618
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2775

    int-to-char v5, v5

    .line 619
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2487

    int-to-char v5, v5

    .line 621
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2473

    int-to-char v5, v5

    .line 622
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x267f

    int-to-char v5, v5

    .line 623
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/16 v4, 0xa

    if-ge v0, v4, :cond_a3

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v5, v0, 0x2080

    int-to-char v5, v5

    .line 625
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 626
    sget-object v5, Lkl/ime/oh/M;->ss:[Ljava/lang/CharSequence;

    aget-object v5, v5, v0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a3
    if-eqz v3, :cond_a6

    .line 630
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v3, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v4, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v3, v4, :cond_a4

    const/4 v3, 0x1

    .line 631
    invoke-direct {v1, v3}, Lkl/ime/oh/Suggest;->rd(Z)V

    :cond_a4
    const/16 v3, 0xa

    if-gt v0, v3, :cond_a5

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 635
    sget-object v4, Lkl/ime/oh/Zh;->hn:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_a5
    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x321f

    int-to-char v4, v4

    .line 637
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 636
    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x32bf

    int-to-char v4, v4

    .line 639
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 638
    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v4, v0, 0x3229

    int-to-char v4, v4

    .line 640
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v0, v0, 0x3289

    int-to-char v0, v0

    .line 641
    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v13, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_56

    .line 643
    :cond_a6
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v4, 0x6f6b

    invoke-virtual {v3, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_a9

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit16 v0, v0, 0x31ff

    int-to-char v0, v0

    .line 644
    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v13, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_16

    goto :goto_56

    :cond_a7
    :goto_55
    move/from16 p3, v12

    goto :goto_56

    :catchall_15
    move/from16 p3, v12

    :catchall_16
    nop

    goto :goto_56

    :cond_a8
    move-object/from16 p1, v0

    move-object/from16 v17, v4

    move/from16 p3, v12

    move/from16 p2, v14

    :cond_a9
    :goto_56
    const/4 v3, 0x2

    if-le v10, v3, :cond_b5

    const/16 v3, 0x2e

    if-eq v11, v3, :cond_b4

    const/16 v3, 0x40

    if-eq v11, v3, :cond_b3

    .line 675
    :try_start_26
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->nc:Z

    if-eqz v0, :cond_aa

    const/4 v0, 0x0

    :goto_57
    sget-object v3, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v3, v3, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_aa

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v4, v0, 0x1

    .line 676
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v8, v8, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v0, v8, v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move v0, v4

    goto :goto_57

    :cond_aa
    iget-object v0, v1, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    .line 678
    invoke-direct {v1, v0, v2}, Lkl/ime/oh/Suggest;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ab

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v2, "\u200bhttp://"

    const/4 v3, 0x1

    .line 679
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v2, "\u200bhttps://"

    const/4 v3, 0x2

    .line 680
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v2, 0x3

    .line 681
    invoke-virtual {v0, v2, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    move-object/from16 v2, v17

    const/4 v3, 0x4

    .line 682
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_61

    :cond_ab
    move-object/from16 v2, v17

    iget-object v0, v1, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    const-string v3, "www"

    .line 683
    invoke-direct {v1, v0, v3}, Lkl/ime/oh/Suggest;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ac

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const-string v3, "\u200bwww."

    const/4 v4, 0x1

    .line 684
    invoke-virtual {v0, v4, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v3, 0x2

    .line 685
    invoke-virtual {v0, v3, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const/4 v3, 0x3

    .line 686
    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iput-boolean v4, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto/16 :goto_61

    :cond_ac
    const/16 v0, 0x26

    move/from16 v2, p2

    if-ne v2, v0, :cond_ae

    const/4 v2, 0x1

    .line 692
    invoke-virtual {v9, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x23

    if-ne v0, v2, :cond_ae

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x2

    .line 694
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x78

    if-ne v0, v2, :cond_ad

    const/4 v2, 0x3

    if-le v10, v2, :cond_ad

    .line 695
    invoke-virtual {v9, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    invoke-static {v0, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_58

    :cond_ad
    const/4 v2, 0x2

    .line 697
    invoke-virtual {v9, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_58
    const/4 v2, 0x0

    const/16 v3, 0xa

    :goto_59
    if-ge v2, v3, :cond_b5

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int v5, v0, v2

    int-to-char v5, v5

    .line 700
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_59

    :cond_ae
    const/16 v0, 0x75

    move/from16 v2, p3

    if-ne v2, v0, :cond_b1

    const/4 v3, 0x1

    .line 703
    invoke-virtual {v9, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2b

    if-ne v0, v2, :cond_af

    const/4 v0, 0x2

    goto :goto_5a

    :cond_af
    const/4 v0, 0x1

    :goto_5a
    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    .line 702
    invoke-static {v0, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x0

    :goto_5b
    const/16 v3, 0xff

    if-ge v2, v3, :cond_b5

    iget-object v3, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    const v4, 0xffff

    if-le v0, v4, :cond_b0

    .line 706
    new-instance v4, Ljava/lang/String;

    add-int v5, v0, v2

    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([C)V

    goto :goto_5c

    :cond_b0
    add-int v4, v0, v2

    int-to-char v4, v4

    .line 707
    invoke-static {v4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v4

    .line 705
    :goto_5c
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_5b

    :cond_b1
    const/16 v3, 0x64

    if-ne v2, v3, :cond_b5

    const/4 v2, 0x1

    .line 711
    invoke-virtual {v9, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2b

    if-ne v0, v2, :cond_b2

    const/4 v0, 0x2

    goto :goto_5d

    :cond_b2
    const/4 v0, 0x1

    :goto_5d
    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x0

    const/16 v3, 0xff

    :goto_5e
    if-ge v2, v3, :cond_b5

    iget-object v4, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int v5, v0, v2

    int-to-char v5, v5

    .line 714
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_5e

    :cond_b3
    const/4 v0, 0x0

    .line 662
    :goto_5f
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v2, v2, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_b5

    iget-object v2, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, 0x1

    .line 663
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v5, v5, Lkl/ime/oh/S;->at:[Ljava/lang/String;

    aget-object v0, v5, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move v0, v3

    goto :goto_5f

    :cond_b4
    const/4 v0, 0x0

    .line 670
    :goto_60
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v2, v2, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_b5

    iget-object v2, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, 0x1

    .line 671
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v5, v5, Lkl/ime/oh/S;->dm:[Ljava/lang/String;

    aget-object v0, v5, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_18

    move v0, v3

    goto :goto_60

    .line 744
    :cond_b5
    :goto_61
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx:Z

    if-eqz v0, :cond_b7

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 745
    invoke-virtual {v0}, Lkl/ime/oh/W;->ml()Z

    move-result v0

    if-nez v0, :cond_b7

    .line 746
    invoke-static {v11}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-nez v0, :cond_b6

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-eqz v0, :cond_b7

    :cond_b6
    const/4 v2, 0x1

    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto :goto_62

    :cond_b7
    const/4 v2, 0x1

    .line 751
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx2:Z

    if-eqz v0, :cond_b9

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-nez v0, :cond_b8

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v2}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-eqz v0, :cond_b9

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->au:Z

    if-nez v0, :cond_b9

    :cond_b8
    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    :cond_b9
    :goto_62
    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v0, :cond_be

    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    if-eqz v0, :cond_be

    .line 753
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ac:Z

    if-eqz v0, :cond_be

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->cc:Z

    if-eqz v0, :cond_be

    goto :goto_65

    :catchall_17
    move-object/from16 p1, v0

    :catchall_18
    nop

    .line 744
    :goto_63
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx:Z

    if-eqz v0, :cond_bb

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 745
    invoke-virtual {v0}, Lkl/ime/oh/W;->ml()Z

    move-result v0

    if-nez v0, :cond_bb

    .line 746
    invoke-static {v11}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-nez v0, :cond_ba

    iget-object v0, v1, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-eqz v0, :cond_bb

    :cond_ba
    const/4 v2, 0x1

    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    goto :goto_64

    :cond_bb
    const/4 v2, 0x1

    .line 751
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->acx2:Z

    if-eqz v0, :cond_bd

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-nez v0, :cond_bc

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v2}, Lkl/ime/oh/W;->hc(I)Z

    move-result v0

    if-eqz v0, :cond_bd

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->au:Z

    if-nez v0, :cond_bd

    :cond_bc
    iput-boolean v2, v1, Lkl/ime/oh/Suggest;->ivw:Z

    :cond_bd
    :goto_64
    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v0, :cond_be

    iget-boolean v0, v1, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    if-eqz v0, :cond_be

    .line 753
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ac:Z

    if-eqz v0, :cond_be

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->cc:Z

    if-eqz v0, :cond_be

    :goto_65
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->sctc()V

    .line 756
    :cond_be
    throw p1

    :pswitch_data_0
    .packed-switch 0x61
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x6b
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x72
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x61
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x6b
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x72
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x61
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x6b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x72
        :pswitch_16
        :pswitch_15
        :pswitch_14
    .end packed-switch

    :pswitch_data_9
    .packed-switch 0x61
        :pswitch_27
        :pswitch_26
        :pswitch_25
    .end packed-switch

    :pswitch_data_a
    .packed-switch 0x6b
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
    .end packed-switch

    :pswitch_data_b
    .packed-switch 0x72
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
    .end packed-switch
.end method

.method public getSuggestions([Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 267
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v0, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v1, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v0, v1, :cond_1

    .line 268
    sget-object v0, Lkl/ime/oh/Old;->dicJa:Lkl/ime/oh/CC;

    iget-object v1, p0, Lkl/ime/oh/Suggest;->mNextLettersFrequencies:[I

    invoke-virtual {v0, p1, p0, v1}, Lkl/ime/oh/CC;->getWords([Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;[I)V

    goto :goto_0

    .line 276
    :cond_1
    sget-object v0, Lkl/ime/oh/Old;->dicM:Lkl/ime/oh/BinaryDictionary;

    iget-object v1, p0, Lkl/ime/oh/Suggest;->mNextLettersFrequencies:[I

    invoke-virtual {v0, p1, p0, v1}, Lkl/ime/oh/BinaryDictionary;->getWords([Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;[I)V

    :goto_0
    iget p1, p0, Lkl/ime/oh/Suggest;->mCorrectionMode:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    :cond_2
    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 278
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_3

    const/4 p1, 0x1

    iput-boolean p1, p0, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    :cond_3
    const/4 p1, 0x0

    .line 286
    invoke-direct {p0, p1}, Lkl/ime/oh/Suggest;->rd(Z)V

    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    return-object p1
.end method

.method public getSuggestionsCJ(Landroid/view/View;Lkl/ime/oh/W;ZLjava/lang/CharSequence;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lkl/ime/oh/W;",
            "Z",
            "Ljava/lang/CharSequence;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x1

    iput-boolean p1, p0, Lkl/ime/oh/Suggest;->ivw:Z

    .line 802
    invoke-virtual {p2}, Lkl/ime/oh/W;->size()I

    move-result p3

    .line 817
    sget-object p4, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget p4, p4, Lkl/ime/oh/L;->zt:I

    const/16 v0, 0x42

    if-ne p4, v0, :cond_0

    .line 818
    sget-object p4, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p4}, Lkl/ime/oh/W;->bh()V

    .line 829
    :cond_0
    sget-object p4, Lkl/ime/oh/Old;->dicM:Lkl/ime/oh/BinaryDictionary;

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mNextLettersFrequencies:[I

    const/4 v1, -0x1

    invoke-virtual {p4, p2, p0, v0, v1}, Lkl/ime/oh/BinaryDictionary;->getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[II)V

    iget-object p2, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 835
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_1

    iput-boolean p1, p0, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    :cond_1
    const/4 p2, 0x0

    if-le p3, p1, :cond_2

    const/4 p3, 0x1

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    .line 843
    :goto_0
    invoke-direct {p0, p3}, Lkl/ime/oh/Suggest;->rd(Z)V

    .line 844
    sget-object p3, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p3}, Lkl/ime/oh/W;->ns()Z

    move-result p3

    if-nez p3, :cond_4

    iput-boolean p1, p0, Lkl/ime/oh/Suggest;->ivw:Z

    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 847
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_3

    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 848
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 849
    sget-object p3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p3, p1}, Lkl/ime/oh/I;->sct(Ljava/lang/CharSequence;)V

    .line 850
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/16 p3, 0x20

    iput-char p3, p1, Lkl/ime/oh/I;->pc:C

    goto :goto_1

    .line 855
    :cond_3
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-string p3, ""

    invoke-virtual {p1, p3}, Lkl/ime/oh/I;->sct(Ljava/lang/CharSequence;)V

    :cond_4
    :goto_1
    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 859
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Lkl/ime/oh/UR;->n(I)Z

    move-result p1

    if-eqz p1, :cond_6

    :cond_5
    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    iget-object p3, p0, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    .line 860
    invoke-virtual {p1, p2, p3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_6
    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    return-object p1
.end method

.method public gsn(Landroid/view/View;Lkl/ime/oh/W;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lkl/ime/oh/W;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x0

    iput-boolean p1, p0, Lkl/ime/oh/Suggest;->ivw:Z

    iget v0, p0, Lkl/ime/oh/Suggest;->mCorrectionMode:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 880
    :goto_1
    invoke-virtual {p2}, Lkl/ime/oh/W;->size()I

    move-result v4

    if-le v4, v2, :cond_5

    .line 882
    sget-object v5, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    const/4 v6, -0x1

    if-eqz v5, :cond_2

    .line 884
    sget-object v5, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    iget-object v7, p0, Lkl/ime/oh/Suggest;->mNextLettersFrequencies:[I

    invoke-virtual {v5, p2, p0, v7, v6}, Lkl/ime/oh/BinaryDictionary;->getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[II)V

    goto :goto_2

    .line 885
    :cond_2
    sget-object v5, Lkl/ime/oh/Old;->dicU:Lkl/ime/oh/UserDictionary;

    if-eqz v5, :cond_3

    .line 886
    sget-object v5, Lkl/ime/oh/Old;->dicU:Lkl/ime/oh/UserDictionary;

    iget-object v7, p0, Lkl/ime/oh/Suggest;->mNextLettersFrequencies:[I

    invoke-virtual {v5, p2, p0, v7}, Lkl/ime/oh/UserDictionary;->getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[I)V

    .line 894
    :cond_3
    :goto_2
    invoke-static {p2, p0}, Lkl/ime/go/UserDictAutoText;->injectIntoSuggest(Lkl/ime/oh/W;Lkl/ime/oh/Suggest;)Z

    sget-object v5, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v5, v5, Lkl/ime/oh/L;->pp:Z

    if-eqz v5, :cond_4

    .line 895
    sget-object v5, Lkl/ime/oh/Old;->dicM:Lkl/ime/oh/BinaryDictionary;

    iget-object v7, p0, Lkl/ime/oh/Suggest;->mNextLettersFrequencies:[I

    const/4 v8, -0x2

    invoke-virtual {v5, p2, p0, v7, v8}, Lkl/ime/oh/BinaryDictionary;->getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[II)V

    .line 896
    :cond_4
    sget-object v5, Lkl/ime/oh/Old;->dicM:Lkl/ime/oh/BinaryDictionary;

    iget-object v7, p0, Lkl/ime/oh/Suggest;->mNextLettersFrequencies:[I

    invoke-virtual {v5, p2, p0, v7, v6}, Lkl/ime/oh/BinaryDictionary;->getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[II)V

    if-eqz v0, :cond_5

    iget-object v5, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 897
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lez v5, :cond_5

    iput-boolean v2, p0, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    .line 908
    :cond_5
    sget-object v5, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v5}, Lkl/ime/oh/W;->ns()Z

    move-result v5

    if-eqz v5, :cond_18

    iget-object v5, p0, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    if-eqz v5, :cond_7

    iget-boolean v6, p0, Lkl/ime/oh/Suggest;->ivw:Z

    if-eqz v6, :cond_6

    .line 920
    sget-boolean v6, Lkl/ime/oh/Old;->hat:Z

    if-nez v6, :cond_6

    iget-object v6, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-eqz v6, :cond_6

    sget-object v6, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-byte v6, v6, Lkl/ime/oh/W;->t9:B

    if-ne v6, v1, :cond_7

    :cond_6
    iget-object v1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 929
    invoke-virtual {v1, p1, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_7
    if-le v4, v2, :cond_8

    const/4 v1, 0x1

    goto :goto_3

    :cond_8
    const/4 v1, 0x0

    .line 938
    :goto_3
    invoke-direct {p0, v1}, Lkl/ime/oh/Suggest;->rd(Z)V

    .line 942
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-boolean v1, v1, Lkl/ime/oh/LC;->ncmd:Z

    if-nez v1, :cond_20

    iget-boolean v1, p0, Lkl/ime/oh/Suggest;->ivw:Z

    if-eqz v1, :cond_9

    .line 947
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v1, v1, Lkl/ime/oh/LC;->ul:[I

    aget v1, v1, p1

    const/16 v5, 0x6976

    if-eq v1, v5, :cond_9

    const/16 v5, 0x6c65

    if-eq v1, v5, :cond_9

    .line 962
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    .line 963
    invoke-static {v1, v5}, Lkl/ime/oh/TT;->ra(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 964
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v2, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_9
    iget-object v1, p0, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    .line 978
    invoke-virtual {v1, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 979
    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v5

    .line 983
    sget-object v6, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v6}, Lkl/ime/oh/K;->uc()Z

    move-result v6

    if-eqz v6, :cond_c

    if-ne v4, v3, :cond_a

    .line 985
    invoke-static {v5}, Lkl/ime/oh/UR;->ABC(C)Z

    move-result v6

    if-eqz v6, :cond_a

    iget-object v6, p0, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v6, v3, :cond_a

    .line 986
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\ud83c"

    .line 987
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v8, 0xdda5

    add-int/2addr v8, v5

    int-to-char v8, v8

    .line 989
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    .line 990
    invoke-virtual {v8, v2}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 991
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v7, 0xdd85

    add-int/2addr v8, v7

    int-to-char v7, v8

    .line 993
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 995
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v7, v3, v6}, Lkl/ime/oh/Suggest;->add(Ljava/util/ArrayList;ILjava/lang/String;)V

    :cond_a
    iget-object v6, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    iget-object v7, p0, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    .line 999
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v2, v7}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    if-eq v1, v5, :cond_b

    iget-object v6, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1002
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1006
    :cond_b
    invoke-direct {p0, p1}, Lkl/ime/oh/Suggest;->rd(Z)V

    goto :goto_4

    :cond_c
    iget-boolean v6, p0, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v6, :cond_d

    iget-object v6, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1010
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ne v6, v2, :cond_e

    :cond_d
    iget-object v6, p0, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    .line 1011
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-le v6, v2, :cond_e

    if-ne v5, v1, :cond_e

    .line 1013
    invoke-static {v1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v5

    iget-object v6, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1014
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_e
    :goto_4
    if-ne v4, v2, :cond_14

    .line 1026
    sget-object v5, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v5, v5, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    if-eqz v5, :cond_f

    .line 1027
    sget-object v5, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v5, v5, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    invoke-virtual {v5}, Lkl/ime/oh/NW;->g()V

    .line 1033
    :cond_f
    invoke-static {v1}, Lkl/ime/oh/Old;->ivw(C)C

    move-result v5

    if-eq v5, v1, :cond_12

    const/16 v1, 0x7f

    if-le v5, v1, :cond_10

    .line 1036
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v5, 0x6e6e

    .line 1037
    invoke-virtual {v1, v5}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-nez v1, :cond_10

    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v5, 0x626e

    invoke-virtual {v1, v5}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_12

    :cond_10
    iget-object v1, p0, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    .line 1038
    invoke-virtual {p0, v1}, Lkl/ime/oh/Suggest;->isValidWord(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    iget-object v1, p0, Lkl/ime/oh/Suggest;->owl:Ljava/lang/String;

    .line 1039
    invoke-virtual {p0, v1}, Lkl/ime/oh/Suggest;->isValidWord(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_5

    :cond_11
    const/4 v1, 0x0

    goto :goto_6

    :cond_12
    :goto_5
    const/4 v1, 0x1

    :goto_6
    iput-boolean v1, p0, Lkl/ime/oh/Suggest;->ivw:Z

    iget-boolean v1, p0, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    iget-object v5, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1044
    iget-object v6, p2, Lkl/ime/oh/W;->buf:[I

    invoke-static {v5, v6}, Lkl/ime/oh/Old;->sslw(Ljava/util/ArrayList;[I)Z

    move-result v5

    if-eqz v5, :cond_13

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    goto :goto_7

    :cond_13
    const/4 v0, 0x0

    :goto_7
    or-int/2addr v0, v1

    iput-boolean v0, p0, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    .line 1051
    :cond_14
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->t9a:Z

    if-eqz v0, :cond_20

    invoke-virtual {p2}, Lkl/ime/oh/W;->ml()Z

    move-result p2

    if-eqz p2, :cond_20

    iget-object p2, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    iget-boolean v0, p0, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v0, :cond_15

    .line 1052
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v0, v3, :cond_15

    iget-boolean v0, p0, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    if-nez v0, :cond_16

    :cond_15
    const/4 v2, 0x0

    :cond_16
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1056
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v1, v1, Lkl/ime/oh/I;->t9t:Z

    if-eqz v1, :cond_17

    invoke-virtual {p2, p1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    :cond_17
    invoke-virtual {v0, p2}, Lkl/ime/oh/I;->sct(Ljava/lang/CharSequence;)V

    goto/16 :goto_a

    :cond_18
    if-le v4, v2, :cond_19

    const/4 p2, 0x1

    goto :goto_8

    :cond_19
    const/4 p2, 0x0

    .line 1061
    :goto_8
    invoke-direct {p0, p2}, Lkl/ime/oh/Suggest;->rd(Z)V

    iput-boolean v2, p0, Lkl/ime/oh/Suggest;->ivw:Z

    iget-object p2, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1064
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_1f

    iget-object p2, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1065
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1066
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-boolean v0, v0, Lkl/ime/oh/LC;->ncmd:Z

    if-nez v0, :cond_1a

    .line 1068
    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1069
    invoke-static {v0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    .line 1070
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v3}, Lkl/ime/oh/K;->uc()Z

    move-result v3

    if-eqz v3, :cond_1a

    iget-object v3, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1071
    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    if-eq v0, v1, :cond_1a

    iget-object v0, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    .line 1073
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1077
    :cond_1a
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v0, v0, Lkl/ime/oh/L;->pp:Z

    if-eqz v0, :cond_1b

    invoke-static {p2, p1}, Lkl/ime/oh/AP;->ime(Ljava/lang/CharSequence;Z)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_9

    .line 1078
    :cond_1b
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean p1, p1, Lkl/ime/oh/L;->am1:Z

    if-eqz p1, :cond_1c

    invoke-static {p2}, Lkl/ime/oh/AP;->amIme(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    .line 1079
    :cond_1c
    :goto_9
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean p1, p1, Lkl/ime/oh/I;->isas:Z

    if-eqz p1, :cond_1e

    .line 1080
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p1}, Lkl/ime/oh/LC;->nsp()Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 1081
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1, p2}, Lkl/ime/oh/I;->sct(Ljava/lang/CharSequence;)V

    .line 1082
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/16 p2, 0x20

    iput-char p2, p1, Lkl/ime/oh/I;->pc:C

    goto :goto_a

    .line 1084
    :cond_1d
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1085
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    .line 1086
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1087
    sget-object p2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p2, p1}, Lkl/ime/oh/I;->sct(Ljava/lang/CharSequence;)V

    goto :goto_a

    .line 1090
    :cond_1e
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1, p2}, Lkl/ime/oh/I;->sct(Ljava/lang/CharSequence;)V

    goto :goto_a

    .line 1093
    :cond_1f
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->rs()V

    .line 1094
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-string p2, ""

    invoke-virtual {p1, p2}, Lkl/ime/oh/I;->sct(Ljava/lang/CharSequence;)V

    :cond_20
    :goto_a
    iget-object p1, p0, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    return-object p1
.end method

.method public hasMainDictionary()Z
    .locals 2

    .line 157
    sget-object v0, Lkl/ime/oh/Old;->dicM:Lkl/ime/oh/BinaryDictionary;

    invoke-virtual {v0}, Lkl/ime/oh/BinaryDictionary;->getSize()I

    move-result v0

    const v1, 0x186a0

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasMinimalCorrection()Z
    .locals 4

    .line 1294
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    .line 1296
    invoke-virtual {v0}, Lkl/ime/oh/L;->t9()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->ml()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1299
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/Suggest;->ow:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lkl/ime/oh/Suggest;->mHaveCorrection:Z

    if-eqz v0, :cond_1

    sget v0, Lkl/ime/oh/Old;->zt:I

    const/16 v3, 0x43

    if-ne v0, v3, :cond_2

    :cond_1
    sget-boolean v0, Lkl/ime/oh/Old;->hat:Z

    if-eqz v0, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public isValidWord(Ljava/lang/CharSequence;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 1749
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1754
    :cond_0
    sget-object v1, Lkl/ime/oh/Old;->dicM:Lkl/ime/oh/BinaryDictionary;

    invoke-virtual {v1, p1}, Lkl/ime/oh/BinaryDictionary;->isValidWord(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    if-eqz v1, :cond_2

    sget-object v1, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    .line 1756
    invoke-virtual {v1, p1}, Lkl/ime/oh/BinaryDictionary;->isValidWord(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method

.method public setCorrectionMode(I)V
    .locals 0

    iput p1, p0, Lkl/ime/oh/Suggest;->mCorrectionMode:I

    return-void
.end method

.method public ttl()Z
    .locals 2

    .line 165
    sget-object v0, Lkl/ime/oh/Old;->dicM:Lkl/ime/oh/BinaryDictionary;

    invoke-virtual {v0}, Lkl/ime/oh/BinaryDictionary;->getSize()I

    move-result v0

    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
