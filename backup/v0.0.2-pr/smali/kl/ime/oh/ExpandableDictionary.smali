.class public Lkl/ime/oh/ExpandableDictionary;
.super Lkl/ime/oh/Dictionary;
.source "ExpandableDictionary.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/oh/ExpandableDictionary$LoadDictionaryTask;,
        Lkl/ime/oh/ExpandableDictionary$NodeArray;,
        Lkl/ime/oh/ExpandableDictionary$Node;,
        Lkl/ime/oh/ExpandableDictionary$NextWord;
    }
.end annotation


# static fields
.field private static final ADDRESS_MASK:I = 0x3fffff

.field static final ADDR_WIDTH:I = 0x17

.field static final CHAR_WIDTH:I = 0x8

.field static final COUNT_WIDTH_BYTES:I = 0x1

.field static final FLAGS_WIDTH:I = 0x1

.field private static final FLAG_ADDRESS_MASK:I = 0x400000

.field private static final FLAG_TERMINAL_MASK:I = 0x800000

.field static final FREQ_WIDTH_BYTES:I = 0x1

.field protected static final MAX_WORD_LENGTH:I = 0x20

.field private static final QUOTE:C = '\''

.field private static mWordBuilder:[C


# instance fields
.field bb:Ljava/nio/ByteBuffer;

.field dictSize:I

.field private mContext:Landroid/content/Context;

.field private mDicTypeId:I

.field private mInputLength:I

.field private final mLookedUpString:[C

.field private mMaxDepth:I

.field private mNextLettersFrequencies:[I

.field private mRequiresReload:Z

.field private mRoots:Lkl/ime/oh/ExpandableDictionary$NodeArray;

.field private volatile mUpdatingDictionary:Z

.field private mUpdatingLock:Ljava/lang/Object;

.field notTerminalCount:I

.field nullChildrenCount:I

.field protected ratio1:I

.field protected ratio2:I

.field private sb:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x20

    new-array v0, v0, [C

    sput-object v0, Lkl/ime/oh/ExpandableDictionary;->mWordBuilder:[C

    return-void
.end method

.method constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 83
    invoke-direct {p0}, Lkl/ime/oh/Dictionary;-><init>()V

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->sb:Ljava/lang/StringBuilder;

    .line 34
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingLock:Ljava/lang/Object;

    const/16 v0, 0xa

    iput v0, p0, Lkl/ime/oh/ExpandableDictionary;->ratio2:I

    const/16 v0, 0x3e8

    iput v0, p0, Lkl/ime/oh/ExpandableDictionary;->ratio1:I

    new-array v0, v1, [C

    iput-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mLookedUpString:[C

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/ExpandableDictionary;->nullChildrenCount:I

    iput v0, p0, Lkl/ime/oh/ExpandableDictionary;->notTerminalCount:I

    iput-object p1, p0, Lkl/ime/oh/ExpandableDictionary;->mContext:Landroid/content/Context;

    .line 85
    invoke-virtual {p0}, Lkl/ime/oh/ExpandableDictionary;->clearDictionary()V

    iput p2, p0, Lkl/ime/oh/ExpandableDictionary;->mDicTypeId:I

    return-void
.end method

.method static synthetic access$100(Lkl/ime/oh/ExpandableDictionary;)Ljava/lang/Object;
    .locals 0

    .line 12
    iget-object p0, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$202(Lkl/ime/oh/ExpandableDictionary;Z)Z
    .locals 0

    .line 12
    iput-boolean p1, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingDictionary:Z

    return p1
.end method

.method private addCount(I)V
    .locals 2

    iget v0, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 688
    invoke-direct {p0, v0, p1}, Lkl/ime/oh/ExpandableDictionary;->put(IB)V

    return-void
.end method

.method private addNode(Lkl/ime/oh/ExpandableDictionary$Node;)V
    .locals 4

    .line 692
    iget-char v0, p1, Lkl/ime/oh/ExpandableDictionary$Node;->code:C

    const v1, 0xffff

    and-int/2addr v1, v0

    const/16 v2, 0xfe

    if-le v1, v2, :cond_0

    iget v2, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    const/4 v3, -0x1

    .line 694
    invoke-direct {p0, v2, v3}, Lkl/ime/oh/ExpandableDictionary;->put(IB)V

    iget v2, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    shr-int/lit8 v1, v1, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 695
    invoke-direct {p0, v2, v1}, Lkl/ime/oh/ExpandableDictionary;->put(IB)V

    iget v1, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 696
    invoke-direct {p0, v1, v0}, Lkl/ime/oh/ExpandableDictionary;->put(IB)V

    goto :goto_0

    :cond_0
    iget v1, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 701
    invoke-direct {p0, v1, v0}, Lkl/ime/oh/ExpandableDictionary;->put(IB)V

    .line 704
    :goto_0
    iget-object v0, p1, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget v0, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    add-int/lit8 v0, v0, 0x3

    iput v0, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    goto :goto_1

    :cond_1
    iget v0, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    add-int/2addr v0, v1

    iput v0, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    .line 712
    :goto_1
    iget v0, p1, Lkl/ime/oh/ExpandableDictionary$Node;->frequency:I

    if-le v0, v1, :cond_2

    iget v0, p1, Lkl/ime/oh/ExpandableDictionary$Node;->frequency:I

    const/16 v1, 0x64

    if-ge v0, v1, :cond_2

    iput v1, p1, Lkl/ime/oh/ExpandableDictionary$Node;->frequency:I

    .line 713
    :cond_2
    iget-boolean v0, p1, Lkl/ime/oh/ExpandableDictionary$Node;->terminal:Z

    if-eqz v0, :cond_3

    .line 714
    iget p1, p1, Lkl/ime/oh/ExpandableDictionary$Node;->frequency:I

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    iget v0, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    .line 716
    invoke-direct {p0, v0, p1}, Lkl/ime/oh/ExpandableDictionary;->put(IB)V

    :cond_3
    return-void
.end method

.method private addOrSetBigram(Ljava/lang/String;Ljava/lang/String;IZ)I
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lkl/ime/oh/ExpandableDictionary;->mRoots:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    const/4 v2, 0x0

    .line 394
    invoke-direct {p0, v1, p1, v0, v2}, Lkl/ime/oh/ExpandableDictionary;->searchWord(Lkl/ime/oh/ExpandableDictionary$NodeArray;Ljava/lang/String;ILkl/ime/oh/ExpandableDictionary$Node;)Lkl/ime/oh/ExpandableDictionary$Node;

    move-result-object p1

    iget-object v1, p0, Lkl/ime/oh/ExpandableDictionary;->mRoots:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    .line 397
    invoke-direct {p0, v1, p2, v0, v2}, Lkl/ime/oh/ExpandableDictionary;->searchWord(Lkl/ime/oh/ExpandableDictionary$NodeArray;Ljava/lang/String;ILkl/ime/oh/ExpandableDictionary$Node;)Lkl/ime/oh/ExpandableDictionary$Node;

    move-result-object p2

    .line 398
    iget-object v1, p1, Lkl/ime/oh/ExpandableDictionary$Node;->ngrams:Ljava/util/LinkedList;

    if-eqz v1, :cond_3

    .line 399
    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 404
    :cond_0
    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkl/ime/oh/ExpandableDictionary$NextWord;

    .line 405
    iget-object v3, v2, Lkl/ime/oh/ExpandableDictionary$NextWord;->word:Lkl/ime/oh/ExpandableDictionary$Node;

    if-ne v3, p2, :cond_1

    if-eqz p4, :cond_2

    .line 407
    iget p1, v2, Lkl/ime/oh/ExpandableDictionary$NextWord;->frequency:I

    add-int/2addr p1, p3

    iput p1, v2, Lkl/ime/oh/ExpandableDictionary$NextWord;->frequency:I

    goto :goto_0

    .line 409
    :cond_2
    iput p3, v2, Lkl/ime/oh/ExpandableDictionary$NextWord;->frequency:I

    .line 412
    :goto_0
    iget p1, v2, Lkl/ime/oh/ExpandableDictionary$NextWord;->frequency:I

    return p1

    .line 401
    :cond_3
    :goto_1
    new-instance p4, Ljava/util/LinkedList;

    invoke-direct {p4}, Ljava/util/LinkedList;-><init>()V

    iput-object p4, p1, Lkl/ime/oh/ExpandableDictionary$Node;->ngrams:Ljava/util/LinkedList;

    .line 402
    iget-object p4, p1, Lkl/ime/oh/ExpandableDictionary$Node;->ngrams:Ljava/util/LinkedList;

    .line 416
    :cond_4
    new-instance p4, Lkl/ime/oh/ExpandableDictionary$NextWord;

    invoke-direct {p4, p2, p3}, Lkl/ime/oh/ExpandableDictionary$NextWord;-><init>(Lkl/ime/oh/ExpandableDictionary$Node;I)V

    .line 417
    iget-object p1, p1, Lkl/ime/oh/ExpandableDictionary$Node;->ngrams:Ljava/util/LinkedList;

    invoke-virtual {p1, p4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p3

    :catchall_0
    return v0
.end method

.method private addWordRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;Ljava/lang/String;IILkl/ime/oh/ExpandableDictionary$Node;)V
    .locals 14

    move-object v0, p1

    .line 138
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v1

    .line 139
    invoke-virtual/range {p2 .. p3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v3, v3, Lkl/ime/oh/LC;->ul:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    invoke-static {v2, v3}, Lkl/ime/oh/HKM;->encode(II)I

    move-result v2

    int-to-char v2, v2

    .line 143
    iget v3, v0, Lkl/ime/oh/ExpandableDictionary$NodeArray;->length:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    const/4 v7, 0x1

    if-ge v6, v3, :cond_1

    .line 147
    iget-object v5, v0, Lkl/ime/oh/ExpandableDictionary$NodeArray;->data:[Lkl/ime/oh/ExpandableDictionary$Node;

    aget-object v5, v5, v6

    .line 148
    iget-char v8, v5, Lkl/ime/oh/ExpandableDictionary$Node;->code:C

    if-ne v8, v2, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-nez v4, :cond_2

    .line 154
    new-instance v5, Lkl/ime/oh/ExpandableDictionary$Node;

    invoke-direct {v5}, Lkl/ime/oh/ExpandableDictionary$Node;-><init>()V

    .line 155
    iput-char v2, v5, Lkl/ime/oh/ExpandableDictionary$Node;->code:C

    move-object/from16 v2, p5

    .line 156
    iput-object v2, v5, Lkl/ime/oh/ExpandableDictionary$Node;->parent:Lkl/ime/oh/ExpandableDictionary$Node;

    .line 157
    invoke-virtual {p1, v5}, Lkl/ime/oh/ExpandableDictionary$NodeArray;->add(Lkl/ime/oh/ExpandableDictionary$Node;)V

    :cond_2
    move-object v13, v5

    add-int/lit8 v11, p3, 0x1

    if-ne v1, v11, :cond_3

    .line 179
    iput-boolean v7, v13, Lkl/ime/oh/ExpandableDictionary$Node;->terminal:Z

    .line 180
    iget v0, v13, Lkl/ime/oh/ExpandableDictionary$Node;->frequency:I

    move/from16 v1, p4

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v13, Lkl/ime/oh/ExpandableDictionary$Node;->frequency:I

    return-void

    :cond_3
    move/from16 v1, p4

    .line 186
    iget-object v0, v13, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    if-nez v0, :cond_4

    .line 187
    new-instance v0, Lkl/ime/oh/ExpandableDictionary$NodeArray;

    invoke-direct {v0}, Lkl/ime/oh/ExpandableDictionary$NodeArray;-><init>()V

    iput-object v0, v13, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    .line 190
    :cond_4
    iget-object v9, v13, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    move-object v8, p0

    move-object/from16 v10, p2

    move/from16 v12, p4

    invoke-direct/range {v8 .. v13}, Lkl/ime/oh/ExpandableDictionary;->addWordRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;Ljava/lang/String;IILkl/ime/oh/ExpandableDictionary$Node;)V

    return-void
.end method

.method private put(IB)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->bb:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_0

    .line 721
    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    :cond_0
    return-void
.end method

.method private reverseLookUp(Ljava/util/LinkedList;Lkl/ime/oh/Dictionary$WordCallback;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lkl/ime/oh/ExpandableDictionary$NextWord;",
            ">;",
            "Lkl/ime/oh/Dictionary$WordCallback;",
            ")V"
        }
    .end annotation

    .line 560
    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkl/ime/oh/ExpandableDictionary$NextWord;

    .line 561
    iget-object v1, v0, Lkl/ime/oh/ExpandableDictionary$NextWord;->word:Lkl/ime/oh/ExpandableDictionary$Node;

    .line 562
    iget v6, v0, Lkl/ime/oh/ExpandableDictionary$NextWord;->frequency:I

    const/16 v0, 0x20

    :cond_0
    add-int/lit8 v0, v0, -0x1

    iget-object v2, p0, Lkl/ime/oh/ExpandableDictionary;->mLookedUpString:[C

    .line 566
    iget-char v3, v1, Lkl/ime/oh/ExpandableDictionary$Node;->code:C

    aput-char v3, v2, v0

    .line 567
    iget-object v1, v1, Lkl/ime/oh/ExpandableDictionary$Node;->parent:Lkl/ime/oh/ExpandableDictionary$Node;

    if-nez v1, :cond_0

    iget-object v3, p0, Lkl/ime/oh/ExpandableDictionary;->mLookedUpString:[C

    rsub-int/lit8 v5, v0, 0x20

    iget v7, p0, Lkl/ime/oh/ExpandableDictionary;->mDicTypeId:I

    .line 570
    sget-object v8, Lkl/ime/oh/Dictionary$DataType;->BIGRAM:Lkl/ime/oh/Dictionary$DataType;

    move-object v2, p2

    move v4, v0

    invoke-interface/range {v2 .. v8}, Lkl/ime/oh/Dictionary$WordCallback;->addWord([CIIIILkl/ime/oh/Dictionary$DataType;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method private runReverseLookUp(Ljava/lang/CharSequence;Lkl/ime/oh/Dictionary$WordCallback;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mRoots:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    .line 505
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v0, p1, v1, v2}, Lkl/ime/oh/ExpandableDictionary;->searchWord(Lkl/ime/oh/ExpandableDictionary$NodeArray;Ljava/lang/String;ILkl/ime/oh/ExpandableDictionary$Node;)Lkl/ime/oh/ExpandableDictionary$Node;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 510
    iget-object v0, p1, Lkl/ime/oh/ExpandableDictionary$Node;->ngrams:Ljava/util/LinkedList;

    if-eqz v0, :cond_0

    .line 511
    iget-object p1, p1, Lkl/ime/oh/ExpandableDictionary$Node;->ngrams:Ljava/util/LinkedList;

    invoke-direct {p0, p1, p2}, Lkl/ime/oh/ExpandableDictionary;->reverseLookUp(Ljava/util/LinkedList;Lkl/ime/oh/Dictionary$WordCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private searchNode(Lkl/ime/oh/ExpandableDictionary$NodeArray;Ljava/lang/CharSequence;II)Lkl/ime/oh/ExpandableDictionary$Node;
    .locals 5

    .line 602
    iget v0, p1, Lkl/ime/oh/ExpandableDictionary$NodeArray;->length:I

    .line 603
    invoke-interface {p2, p3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 605
    iget-object v3, p1, Lkl/ime/oh/ExpandableDictionary$NodeArray;->data:[Lkl/ime/oh/ExpandableDictionary$Node;

    aget-object v3, v3, v2

    .line 606
    iget-char v4, v3, Lkl/ime/oh/ExpandableDictionary$Node;->code:C

    if-ne v4, v1, :cond_1

    add-int/lit8 v4, p4, -0x1

    if-ne p3, v4, :cond_0

    .line 608
    iget-boolean v4, v3, Lkl/ime/oh/ExpandableDictionary$Node;->terminal:Z

    if-eqz v4, :cond_1

    return-object v3

    .line 612
    :cond_0
    iget-object v4, v3, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    if-eqz v4, :cond_1

    .line 613
    iget-object v3, v3, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    add-int/lit8 v4, p3, 0x1

    invoke-direct {p0, v3, p2, v4, p4}, Lkl/ime/oh/ExpandableDictionary;->searchNode(Lkl/ime/oh/ExpandableDictionary$NodeArray;Ljava/lang/CharSequence;II)Lkl/ime/oh/ExpandableDictionary$Node;

    move-result-object v3

    if-eqz v3, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private searchWord(Lkl/ime/oh/ExpandableDictionary$NodeArray;Ljava/lang/String;ILkl/ime/oh/ExpandableDictionary$Node;)Lkl/ime/oh/ExpandableDictionary$Node;
    .locals 6

    .line 432
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    .line 433
    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 436
    iget v2, p1, Lkl/ime/oh/ExpandableDictionary$NodeArray;->length:I

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    .line 439
    iget-object v4, p1, Lkl/ime/oh/ExpandableDictionary$NodeArray;->data:[Lkl/ime/oh/ExpandableDictionary$Node;

    aget-object v4, v4, v3

    .line 440
    iget-char v5, v4, Lkl/ime/oh/ExpandableDictionary$Node;->code:C

    if-ne v5, v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_1
    if-nez v4, :cond_2

    .line 446
    new-instance v4, Lkl/ime/oh/ExpandableDictionary$Node;

    invoke-direct {v4}, Lkl/ime/oh/ExpandableDictionary$Node;-><init>()V

    .line 447
    iput-char v1, v4, Lkl/ime/oh/ExpandableDictionary$Node;->code:C

    .line 448
    iput-object p4, v4, Lkl/ime/oh/ExpandableDictionary$Node;->parent:Lkl/ime/oh/ExpandableDictionary$Node;

    .line 449
    invoke-virtual {p1, v4}, Lkl/ime/oh/ExpandableDictionary$NodeArray;->add(Lkl/ime/oh/ExpandableDictionary$Node;)V

    :cond_2
    const/4 p1, 0x1

    add-int/2addr p3, p1

    if-ne v0, p3, :cond_3

    .line 453
    iput-boolean p1, v4, Lkl/ime/oh/ExpandableDictionary$Node;->terminal:Z

    return-object v4

    .line 456
    :cond_3
    iget-object p1, v4, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    if-nez p1, :cond_4

    .line 457
    new-instance p1, Lkl/ime/oh/ExpandableDictionary$NodeArray;

    invoke-direct {p1}, Lkl/ime/oh/ExpandableDictionary$NodeArray;-><init>()V

    iput-object p1, v4, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    .line 459
    :cond_4
    iget-object p1, v4, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    invoke-direct {p0, p1, p2, p3, v4}, Lkl/ime/oh/ExpandableDictionary;->searchWord(Lkl/ime/oh/ExpandableDictionary$NodeArray;Ljava/lang/String;ILkl/ime/oh/ExpandableDictionary$Node;)Lkl/ime/oh/ExpandableDictionary$Node;

    move-result-object p1

    return-object p1
.end method

.method static toLowerCase(C)C
    .locals 1

    .line 644
    invoke-static {p0}, Lkl/ime/oh/BinaryDictionary;->toAccentLessSafe(I)I

    move-result p0

    int-to-char p0, p0

    const/16 v0, 0x41

    if-lt p0, v0, :cond_0

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_0

    or-int/lit8 p0, p0, 0x20

    int-to-char p0, p0

    goto :goto_0

    :cond_0
    const/16 v0, 0x7f

    if-le p0, v0, :cond_1

    .line 648
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    :cond_1
    :goto_0
    return p0
.end method

.method private updateNodeAddress(ILkl/ime/oh/ExpandableDictionary$Node;I)V
    .locals 2

    iget v0, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    .line 732
    iget-char v1, p2, Lkl/ime/oh/ExpandableDictionary$Node;->code:C

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/ExpandableDictionary;->put(IB)V

    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->bb:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_0

    return-void

    .line 734
    :cond_0
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    add-int/lit8 p1, p1, 0x2

    :cond_1
    const v0, 0x3fffff

    and-int/2addr p3, v0

    const/high16 v0, 0x400000

    if-nez p3, :cond_2

    iget v1, p0, Lkl/ime/oh/ExpandableDictionary;->nullChildrenCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lkl/ime/oh/ExpandableDictionary;->nullChildrenCount:I

    goto :goto_0

    :cond_2
    or-int/2addr p3, v0

    .line 744
    :goto_0
    iget-boolean p2, p2, Lkl/ime/oh/ExpandableDictionary$Node;->terminal:Z

    if-eqz p2, :cond_3

    const/high16 p2, 0x800000

    or-int/2addr p3, p2

    goto :goto_1

    :cond_3
    iget p2, p0, Lkl/ime/oh/ExpandableDictionary;->notTerminalCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lkl/ime/oh/ExpandableDictionary;->notTerminalCount:I

    :goto_1
    add-int/lit8 p2, p1, 0x1

    shr-int/lit8 v1, p3, 0x10

    int-to-byte v1, v1

    .line 749
    invoke-direct {p0, p2, v1}, Lkl/ime/oh/ExpandableDictionary;->put(IB)V

    and-int p2, p3, v0

    if-eqz p2, :cond_4

    add-int/lit8 p2, p1, 0x2

    const v0, 0xff00

    and-int/2addr v0, p3

    shr-int/lit8 v0, v0, 0x8

    int-to-byte v0, v0

    .line 752
    invoke-direct {p0, p2, v0}, Lkl/ime/oh/ExpandableDictionary;->put(IB)V

    add-int/lit8 p1, p1, 0x3

    and-int/lit16 p2, p3, 0xff

    int-to-byte p2, p2

    .line 753
    invoke-direct {p0, p1, p2}, Lkl/ime/oh/ExpandableDictionary;->put(IB)V

    :cond_4
    return-void
.end method


# virtual methods
.method protected addBigram(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 1

    const/4 v0, 0x1

    .line 377
    invoke-direct {p0, p1, p2, p3, v0}, Lkl/ime/oh/ExpandableDictionary;->addOrSetBigram(Ljava/lang/String;Ljava/lang/String;IZ)I

    move-result p1

    return p1
.end method

.method public addWord(Ljava/lang/String;I)V
    .locals 6

    .line 128
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x20

    if-le v0, v1, :cond_0

    const/4 v0, 0x0

    .line 129
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    move-object v2, p1

    iget-object v1, p0, Lkl/ime/oh/ExpandableDictionary;->mRoots:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v4, p2

    .line 130
    invoke-direct/range {v0 .. v5}, Lkl/ime/oh/ExpandableDictionary;->addWordRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;Ljava/lang/String;IILkl/ime/oh/ExpandableDictionary$Node;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method protected clearDictionary()V
    .locals 1

    .line 625
    new-instance v0, Lkl/ime/oh/ExpandableDictionary$NodeArray;

    invoke-direct {v0}, Lkl/ime/oh/ExpandableDictionary$NodeArray;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mRoots:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    return-void
.end method

.method public getBigrams(Lkl/ime/oh/W;Ljava/lang/CharSequence;Lkl/ime/oh/Dictionary$WordCallback;[I)V
    .locals 0

    .line 521
    invoke-virtual {p0}, Lkl/ime/oh/ExpandableDictionary;->reloadDictionaryIfRequired()Z

    move-result p1

    if-nez p1, :cond_0

    .line 522
    invoke-direct {p0, p2, p3}, Lkl/ime/oh/ExpandableDictionary;->runReverseLookUp(Ljava/lang/CharSequence;Lkl/ime/oh/Dictionary$WordCallback;)V

    :cond_0
    return-void
.end method

.method getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getRequiresReload()Z
    .locals 1

    iget-boolean v0, p0, Lkl/ime/oh/ExpandableDictionary;->mRequiresReload:Z

    return v0
.end method

.method public getWordFrequency(Ljava/lang/CharSequence;)I
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mRoots:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    const/4 v1, 0x0

    .line 237
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    invoke-direct {p0, v0, p1, v1, v2}, Lkl/ime/oh/ExpandableDictionary;->searchNode(Lkl/ime/oh/ExpandableDictionary$NodeArray;Ljava/lang/CharSequence;II)Lkl/ime/oh/ExpandableDictionary$Node;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    .line 238
    :cond_0
    iget p1, p1, Lkl/ime/oh/ExpandableDictionary$Node;->frequency:I

    :goto_0
    return p1
.end method

.method public getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[I)V
    .locals 11

    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingLock:Ljava/lang/Object;

    .line 196
    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lkl/ime/oh/ExpandableDictionary;->mRequiresReload:Z

    if-eqz v1, :cond_0

    .line 199
    invoke-virtual {p0}, Lkl/ime/oh/ExpandableDictionary;->startDictionaryLoadingTaskLocked()V

    :cond_0
    iget-boolean v1, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingDictionary:Z

    if-eqz v1, :cond_1

    .line 202
    monitor-exit v0

    return-void

    .line 203
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    invoke-virtual {p1}, Lkl/ime/oh/W;->size()I

    move-result v0

    iput v0, p0, Lkl/ime/oh/ExpandableDictionary;->mInputLength:I

    iput-object p3, p0, Lkl/ime/oh/ExpandableDictionary;->mNextLettersFrequencies:[I

    mul-int/lit8 v0, v0, 0x3

    iput v0, p0, Lkl/ime/oh/ExpandableDictionary;->mMaxDepth:I

    iget-object v2, p0, Lkl/ime/oh/ExpandableDictionary;->mRoots:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    sget-object v4, Lkl/ime/oh/ExpandableDictionary;->mWordBuilder:[C

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, -0x1

    move-object v1, p0

    move-object v3, p1

    move-object v10, p2

    .line 213
    invoke-virtual/range {v1 .. v10}, Lkl/ime/oh/ExpandableDictionary;->getWordsRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;Lkl/ime/oh/W;[CIZIIILkl/ime/oh/Dictionary$WordCallback;)V

    const/4 p3, 0x0

    :goto_0
    iget v0, p0, Lkl/ime/oh/ExpandableDictionary;->mInputLength:I

    if-ge p3, v0, :cond_2

    iget-object v1, p0, Lkl/ime/oh/ExpandableDictionary;->mRoots:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    sget-object v3, Lkl/ime/oh/ExpandableDictionary;->mWordBuilder:[C

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v2, p1

    move v8, p3

    move-object v9, p2

    .line 215
    invoke-virtual/range {v0 .. v9}, Lkl/ime/oh/ExpandableDictionary;->getWordsRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;Lkl/ime/oh/W;[CIZIIILkl/ime/oh/Dictionary$WordCallback;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_2
    return-void

    :catchall_0
    move-exception p1

    .line 203
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected getWordsRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;Lkl/ime/oh/W;[CIZIIILkl/ime/oh/Dictionary$WordCallback;)V
    .locals 27

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move/from16 v12, p4

    move/from16 v13, p7

    move/from16 v14, p8

    .line 276
    iget v15, v11, Lkl/ime/oh/ExpandableDictionary$NodeArray;->length:I

    iget v9, v10, Lkl/ime/oh/ExpandableDictionary;->mInputLength:I

    iget v0, v10, Lkl/ime/oh/ExpandableDictionary;->mMaxDepth:I

    if-le v12, v0, :cond_0

    return-void

    :cond_0
    const/16 v16, 0x1

    if-gt v9, v13, :cond_1

    const/16 v17, 0x1

    goto :goto_0

    :cond_1
    move/from16 v17, p5

    :goto_0
    const/4 v8, 0x0

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v15, :cond_15

    .line 291
    iget-object v0, v11, Lkl/ime/oh/ExpandableDictionary$NodeArray;->data:[Lkl/ime/oh/ExpandableDictionary$Node;

    aget-object v0, v0, v7

    .line 292
    iget-char v6, v0, Lkl/ime/oh/ExpandableDictionary$Node;->code:C

    .line 293
    invoke-static {v6}, Lkl/ime/oh/ExpandableDictionary;->toLowerCase(C)C

    move-result v5

    .line 294
    iget-boolean v4, v0, Lkl/ime/oh/ExpandableDictionary$Node;->terminal:Z

    .line 295
    iget-object v3, v0, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    .line 296
    iget v2, v0, Lkl/ime/oh/ExpandableDictionary$Node;->frequency:I

    if-eqz v17, :cond_6

    .line 298
    aput-char v6, p3, v12

    if-eqz v4, :cond_3

    const/4 v4, 0x0

    add-int/lit8 v5, v12, 0x1

    mul-int v2, v2, p6

    iget v0, v10, Lkl/ime/oh/ExpandableDictionary;->ratio1:I

    mul-int v2, v2, v0

    iget v0, v10, Lkl/ime/oh/ExpandableDictionary;->ratio2:I

    .line 302
    div-int v6, v2, v0

    iget v2, v10, Lkl/ime/oh/ExpandableDictionary;->mDicTypeId:I

    sget-object v18, Lkl/ime/oh/Dictionary$DataType;->UNIGRAM:Lkl/ime/oh/Dictionary$DataType;

    move-object/from16 v0, p9

    move-object/from16 v1, p3

    move/from16 v19, v2

    move v2, v4

    move-object/from16 v20, v3

    move v3, v5

    move v4, v6

    move/from16 v5, v19

    move-object/from16 v6, v18

    invoke-interface/range {v0 .. v6}, Lkl/ime/oh/Dictionary$WordCallback;->addWord([CIIIILkl/ime/oh/Dictionary$DataType;)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    iget-object v0, v10, Lkl/ime/oh/ExpandableDictionary;->mNextLettersFrequencies:[I

    if-eqz v0, :cond_4

    if-lt v12, v13, :cond_4

    if-gez v14, :cond_4

    .line 308
    array-length v1, v0

    aget-char v2, p3, v13

    if-le v1, v2, :cond_4

    .line 312
    aget v1, v0, v2

    add-int/lit8 v1, v1, 0x1

    aput v1, v0, v2

    goto :goto_2

    :cond_3
    move-object/from16 v20, v3

    :cond_4
    :goto_2
    if-eqz v20, :cond_5

    add-int/lit8 v4, v12, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v5, v17

    move/from16 v6, p6

    move/from16 v18, v7

    move/from16 v7, p7

    const/4 v11, 0x0

    move/from16 v8, p8

    move/from16 v21, v9

    move-object/from16 v9, p9

    .line 316
    invoke-virtual/range {v0 .. v9}, Lkl/ime/oh/ExpandableDictionary;->getWordsRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;Lkl/ime/oh/W;[CIZIIILkl/ime/oh/Dictionary$WordCallback;)V

    goto :goto_3

    :cond_5
    move/from16 v18, v7

    move/from16 v24, v9

    goto/16 :goto_a

    :cond_6
    move-object/from16 v20, v3

    move/from16 v18, v7

    move/from16 v21, v9

    const/4 v11, 0x0

    const/16 v0, 0x27

    if-ne v6, v0, :cond_7

    .line 321
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1, v13, v11}, Lkl/ime/oh/W;->c(II)C

    move-result v1

    if-ne v1, v0, :cond_8

    :cond_7
    if-ne v12, v14, :cond_a

    .line 324
    :cond_8
    aput-char v6, p3, v12

    if-eqz v20, :cond_9

    add-int/lit8 v4, v12, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v5, v17

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move-object/from16 v9, p9

    .line 326
    invoke-virtual/range {v0 .. v9}, Lkl/ime/oh/ExpandableDictionary;->getWordsRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;Lkl/ime/oh/W;[CIZIIILkl/ime/oh/Dictionary$WordCallback;)V

    :cond_9
    :goto_3
    move/from16 v24, v21

    goto/16 :goto_a

    :cond_a
    if-ltz v14, :cond_b

    const/4 v9, 0x1

    goto :goto_4

    :cond_b
    const/16 v0, 0xc

    const/16 v9, 0xc

    :goto_4
    const/4 v8, 0x0

    :goto_5
    if-ge v8, v9, :cond_9

    if-lez v8, :cond_c

    const/4 v7, 0x1

    goto :goto_6

    :cond_c
    const/4 v0, 0x2

    const/4 v7, 0x2

    .line 336
    :goto_6
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v13, v8}, Lkl/ime/oh/W;->c(II)C

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_d

    goto :goto_3

    :cond_d
    if-eq v0, v5, :cond_f

    if-ne v0, v6, :cond_e

    goto :goto_7

    :cond_e
    move/from16 v25, v2

    move v11, v5

    move/from16 v23, v6

    move/from16 v22, v8

    move/from16 v26, v9

    move/from16 v24, v21

    move/from16 v21, v4

    goto/16 :goto_9

    .line 341
    :cond_f
    :goto_7
    aput-char v6, p3, v12

    add-int/lit8 v3, v13, 0x1

    move/from16 v1, v21

    if-ne v1, v3, :cond_13

    if-eqz v4, :cond_11

    mul-int v0, v2, p6

    mul-int v0, v0, v7

    if-gez v14, :cond_10

    mul-int/lit8 v0, v0, 0x2

    :cond_10
    const/16 v19, 0x0

    add-int/lit8 v21, v12, 0x1

    iget v11, v10, Lkl/ime/oh/ExpandableDictionary;->ratio1:I

    mul-int v0, v0, v11

    iget v11, v10, Lkl/ime/oh/ExpandableDictionary;->ratio2:I

    .line 351
    div-int v11, v0, v11

    iget v0, v10, Lkl/ime/oh/ExpandableDictionary;->mDicTypeId:I

    sget-object v22, Lkl/ime/oh/Dictionary$DataType;->UNIGRAM:Lkl/ime/oh/Dictionary$DataType;

    move/from16 v23, v0

    move-object/from16 v0, p9

    move/from16 v24, v1

    move-object/from16 v1, p3

    move/from16 v25, v2

    move/from16 v2, v19

    move/from16 v19, v3

    move/from16 v3, v21

    move/from16 v21, v4

    move v4, v11

    move v11, v5

    move/from16 v5, v23

    move/from16 v23, v6

    move-object/from16 v6, v22

    invoke-interface/range {v0 .. v6}, Lkl/ime/oh/Dictionary$WordCallback;->addWord([CIIIILkl/ime/oh/Dictionary$DataType;)Z

    goto :goto_8

    :cond_11
    move/from16 v24, v1

    move/from16 v25, v2

    move/from16 v19, v3

    move/from16 v21, v4

    move v11, v5

    move/from16 v23, v6

    :goto_8
    if-eqz v20, :cond_12

    add-int/lit8 v4, v12, 0x1

    const/4 v5, 0x1

    mul-int v6, p6, v7

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v7, v19

    move/from16 v22, v8

    move/from16 v8, p8

    move/from16 v26, v9

    move-object/from16 v9, p9

    .line 357
    invoke-virtual/range {v0 .. v9}, Lkl/ime/oh/ExpandableDictionary;->getWordsRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;Lkl/ime/oh/W;[CIZIIILkl/ime/oh/Dictionary$WordCallback;)V

    goto :goto_9

    :cond_12
    move/from16 v22, v8

    move/from16 v26, v9

    goto :goto_9

    :cond_13
    move/from16 v24, v1

    move/from16 v25, v2

    move/from16 v19, v3

    move/from16 v21, v4

    move v11, v5

    move/from16 v23, v6

    move/from16 v22, v8

    move/from16 v26, v9

    if-eqz v20, :cond_14

    add-int/lit8 v4, v12, 0x1

    const/4 v5, 0x0

    mul-int v6, p6, v7

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v7, v19

    move/from16 v8, p8

    move-object/from16 v9, p9

    .line 362
    invoke-virtual/range {v0 .. v9}, Lkl/ime/oh/ExpandableDictionary;->getWordsRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;Lkl/ime/oh/W;[CIZIIILkl/ime/oh/Dictionary$WordCallback;)V

    :cond_14
    :goto_9
    add-int/lit8 v8, v22, 0x1

    move v5, v11

    move/from16 v4, v21

    move/from16 v6, v23

    move/from16 v21, v24

    move/from16 v2, v25

    move/from16 v9, v26

    const/4 v11, 0x0

    goto/16 :goto_5

    :goto_a
    add-int/lit8 v7, v18, 0x1

    move-object/from16 v11, p1

    move/from16 v9, v24

    const/4 v8, 0x0

    goto/16 :goto_1

    :cond_15
    return-void
.end method

.method public declared-synchronized isValidWord(Ljava/lang/CharSequence;)Z
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingLock:Ljava/lang/Object;

    .line 222
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-boolean v1, p0, Lkl/ime/oh/ExpandableDictionary;->mRequiresReload:Z

    if-eqz v1, :cond_0

    .line 225
    invoke-virtual {p0}, Lkl/ime/oh/ExpandableDictionary;->startDictionaryLoadingTaskLocked()V

    :cond_0
    iget-boolean v1, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingDictionary:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 227
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v2

    .line 228
    :cond_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 229
    :try_start_3
    invoke-virtual {p0, p1}, Lkl/ime/oh/ExpandableDictionary;->getWordFrequency(Ljava/lang/CharSequence;)I

    move-result p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v0, -0x1

    if-le p1, v0, :cond_2

    const/4 v2, 0x1

    .line 230
    :cond_2
    monitor-exit p0

    return v2

    :catchall_0
    move-exception p1

    .line 228
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public loadDictionary()V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingLock:Ljava/lang/Object;

    .line 91
    monitor-enter v0

    .line 92
    :try_start_0
    invoke-virtual {p0}, Lkl/ime/oh/ExpandableDictionary;->startDictionaryLoadingTaskLocked()V

    .line 93
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public loadDictionaryAsync()V
    .locals 0

    return-void
.end method

.method public mb()I
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mRoots:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    .line 764
    invoke-virtual {p0, v0}, Lkl/ime/oh/ExpandableDictionary;->writeWordsRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;)V

    iget v0, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    return v0
.end method

.method reloadDictionaryIfRequired()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingLock:Ljava/lang/Object;

    .line 492
    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lkl/ime/oh/ExpandableDictionary;->mRequiresReload:Z

    if-eqz v1, :cond_0

    .line 495
    invoke-virtual {p0}, Lkl/ime/oh/ExpandableDictionary;->startDictionaryLoadingTaskLocked()V

    :cond_0
    iget-boolean v1, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingDictionary:Z

    .line 497
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 498
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method protected setBigram(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 1

    const/4 v0, 0x0

    .line 373
    invoke-direct {p0, p1, p2, p3, v0}, Lkl/ime/oh/ExpandableDictionary;->addOrSetBigram(Ljava/lang/String;Ljava/lang/String;IZ)I

    move-result p1

    return p1
.end method

.method public setRequiresReload(Z)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingLock:Ljava/lang/Object;

    .line 105
    monitor-enter v0

    :try_start_0
    iput-boolean p1, p0, Lkl/ime/oh/ExpandableDictionary;->mRequiresReload:Z

    .line 107
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public startDictionaryLoadingTaskLocked()V
    .locals 3

    iget-boolean v0, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingDictionary:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingDictionary:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/ExpandableDictionary;->mRequiresReload:Z

    .line 100
    new-instance v1, Lkl/ime/oh/ExpandableDictionary$LoadDictionaryTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lkl/ime/oh/ExpandableDictionary$LoadDictionaryTask;-><init>(Lkl/ime/oh/ExpandableDictionary;Lkl/ime/oh/ExpandableDictionary$1;)V

    new-array v0, v0, [Ljava/lang/Void;

    invoke-virtual {v1, v0}, Lkl/ime/oh/ExpandableDictionary$LoadDictionaryTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_0
    return-void
.end method

.method waitForDictionaryLoading()V
    .locals 2

    :goto_0
    iget-boolean v0, p0, Lkl/ime/oh/ExpandableDictionary;->mUpdatingDictionary:Z

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x64

    .line 540
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :cond_0
    return-void
.end method

.method writeWordsRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;)V
    .locals 8

    if-eqz p1, :cond_3

    .line 664
    iget v0, p1, Lkl/ime/oh/ExpandableDictionary$NodeArray;->length:I

    if-nez v0, :cond_0

    goto :goto_3

    .line 667
    :cond_0
    iget v0, p1, Lkl/ime/oh/ExpandableDictionary$NodeArray;->length:I

    .line 668
    invoke-direct {p0, v0}, Lkl/ime/oh/ExpandableDictionary;->addCount(I)V

    .line 670
    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    .line 672
    iget-object v4, p1, Lkl/ime/oh/ExpandableDictionary$NodeArray;->data:[Lkl/ime/oh/ExpandableDictionary$Node;

    aget-object v4, v4, v3

    iget v5, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    .line 673
    aput v5, v1, v3

    .line 674
    invoke-direct {p0, v4}, Lkl/ime/oh/ExpandableDictionary;->addNode(Lkl/ime/oh/ExpandableDictionary$Node;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-ge v3, v0, :cond_3

    .line 677
    iget-object v4, p1, Lkl/ime/oh/ExpandableDictionary$NodeArray;->data:[Lkl/ime/oh/ExpandableDictionary$Node;

    aget-object v4, v4, v3

    .line 678
    aget v5, v1, v3

    iget v6, p0, Lkl/ime/oh/ExpandableDictionary;->dictSize:I

    .line 680
    iget-object v7, v4, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    invoke-virtual {p0, v7}, Lkl/ime/oh/ExpandableDictionary;->writeWordsRec(Lkl/ime/oh/ExpandableDictionary$NodeArray;)V

    .line 682
    iget-object v7, v4, Lkl/ime/oh/ExpandableDictionary$Node;->children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

    if-eqz v7, :cond_2

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    .line 681
    :goto_2
    invoke-direct {p0, v5, v4, v6}, Lkl/ime/oh/ExpandableDictionary;->updateNodeAddress(ILkl/ime/oh/ExpandableDictionary$Node;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    :goto_3
    return-void
.end method
