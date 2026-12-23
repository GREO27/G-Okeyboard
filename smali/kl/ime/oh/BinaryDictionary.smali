.class public Lkl/ime/oh/BinaryDictionary;
.super Lkl/ime/oh/Dictionary;
.source "BinaryDictionary.java"


# static fields
.field static final MAX_WORDS:I = 0x50

.field private static f0:C

.field private static f1:C

.field private static f2:C

.field private static mFrequencies:[I

.field private static mOutputChars:[C

.field private static sbuf:Ljava/nio/ByteBuffer;

.field static nativeUnavailable:Z


# instance fields
.field private mDicTypeId:I

.field private mDictLength:I

.field private mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x1b80

    new-array v0, v0, [C

    sput-object v0, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C

    const/16 v0, 0x50

    new-array v0, v0, [I

    sput-object v0, Lkl/ime/oh/BinaryDictionary;->mFrequencies:[I

    :try_start_0
    const-string v0, "jni_ime"

    .line 73
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 75
    invoke-static {v0}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    const/4 v0, 0x1

    sput-boolean v0, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z

    :goto_0
    return-void
.end method

.method public constructor <init>(ILjava/nio/ByteBuffer;)V
    .locals 1

    .line 103
    invoke-direct {p0}, Lkl/ime/oh/Dictionary;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lkl/ime/oh/BinaryDictionary;->mDicTypeId:I

    iput-object p2, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    iput p1, p0, Lkl/ime/oh/BinaryDictionary;->mDictLength:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[IIII)V
    .locals 1

    .line 93
    invoke-direct {p0}, Lkl/ime/oh/Dictionary;-><init>()V

    .line 94
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->phw()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lkl/ime/oh/M;->hwok()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    if-eqz p2, :cond_1

    array-length v0, p2

    if-lez v0, :cond_1

    const/4 v0, 0x0

    aget v0, p2, v0

    if-eqz v0, :cond_1

    .line 97
    sget-boolean v0, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z

    if-nez v0, :cond_1

    invoke-direct {p0, p1, p2, p4, p5}, Lkl/ime/oh/BinaryDictionary;->loadDictionary(Landroid/content/Context;[III)V

    :cond_1
    iput p3, p0, Lkl/ime/oh/BinaryDictionary;->mDicTypeId:I

    return-void
.end method

.method private alc(I)Ljava/nio/ByteBuffer;
    .locals 1

    # R1: fresh direct buffer per instance (no shared static sbuf aliasing)
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method private static f2()V
    .locals 1

    const/4 v0, 0x0

    sput-char v0, Lkl/ime/oh/BinaryDictionary;->f2:C

    .line 354
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->gml()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-char v0, Lkl/ime/oh/BinaryDictionary;->f2:C

    or-int/lit8 v0, v0, 0x1

    int-to-char v0, v0

    sput-char v0, Lkl/ime/oh/BinaryDictionary;->f2:C

    .line 356
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->vo:Z

    if-eqz v0, :cond_1

    sget-char v0, Lkl/ime/oh/BinaryDictionary;->f2:C

    or-int/lit8 v0, v0, 0x2

    int-to-char v0, v0

    sput-char v0, Lkl/ime/oh/BinaryDictionary;->f2:C

    .line 358
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->aA:Z

    if-nez v0, :cond_2

    const/16 v0, 0x6c

    sput-char v0, Lkl/ime/oh/BinaryDictionary;->f1:C

    :cond_2
    return-void
.end method

.method private native getFreq(Ljava/nio/ByteBuffer;[CI)I
.end method

.method private native getSuggestionsNative(Ljava/nio/ByteBuffer;II[II[C[IIIII)I
.end method

.method private declared-synchronized getWords(I[IZLkl/ime/oh/Dictionary$WordCallback;I)I
    .locals 15

    sget-boolean v0, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z

    if-eqz v0, :p04_gw_ok

    const/4 v0, 0x0

    return v0

    :p04_gw_ok

    move-object v12, p0

    iget-object v0, v12, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    const/4 v13, 0x0

    if-nez v0, :cond_0

    return v13

    :cond_0
    sget-object v0, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C

    sget-char v1, Lkl/ime/oh/BinaryDictionary;->f0:C

    .line 368
    aput-char v1, v0, v13

    sget-char v1, Lkl/ime/oh/BinaryDictionary;->f1:C

    const/4 v14, 0x1

    .line 369
    aput-char v1, v0, v14

    .line 370
    invoke-static {}, Lkl/ime/oh/BinaryDictionary;->f2()V

    sget-object v0, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C

    const/4 v1, 0x2

    sget-char v2, Lkl/ime/oh/BinaryDictionary;->f2:C

    .line 371
    aput-char v2, v0, v1

    const/4 v1, 0x3

    .line 372
    aput-char v13, v0, v1

    sget-object v0, Lkl/ime/oh/BinaryDictionary;->mFrequencies:[I

    const/high16 v1, -0x80000000

    .line 387
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 392
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->buf()[I

    move-result-object v0

    .line 394
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object v1, v1, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    move/from16 v2, p1

    if-le v2, v1, :cond_1

    .line 395
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v4, 0x6976

    invoke-virtual {v3, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 396
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object v0, v0, Lkl/ime/oh/W;->buf2:[I

    move-object v4, v0

    goto :goto_0

    :cond_1
    move-object v4, v0

    move v1, v2

    :goto_0
    if-ne v1, v14, :cond_3

    .line 399
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->dsw()Z

    move-result v0

    if-eqz v0, :cond_3

    mul-int/lit8 v0, v1, 0xc

    .line 403
    sget-object v2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v3, 0x316865

    invoke-virtual {v2, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x30

    goto :goto_1

    :cond_2
    const/16 v2, 0x2e

    :goto_1
    aput v2, v4, v0

    add-int/lit8 v1, v1, 0x1

    :cond_3
    move v5, v1

    iget-object v1, v12, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    .line 421
    sget v2, Lkl/ime/oh/Old;->TYPED_LETTER_MULTIPLIER:I

    sget v3, Lkl/ime/oh/Old;->FULL_WORD_FREQ_MULTIPLIER:I

    sget-object v6, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C

    sget-object v7, Lkl/ime/oh/BinaryDictionary;->mFrequencies:[I

    const/16 v8, 0x58

    const/16 v9, 0x50

    const/16 v10, 0xc

    move-object v0, p0

    move/from16 v11, p5

    invoke-direct/range {v0 .. v11}, Lkl/ime/oh/BinaryDictionary;->getSuggestionsNative(Ljava/nio/ByteBuffer;II[II[C[IIIII)I

    move-result v0

    # R1: clamp native suggestion count to [0, MAX_WORDS]
    if-gez v0, :r1_clamp_hi_a

    const/4 v0, 0x0

    :r1_clamp_hi_a
    const/16 v1, 0x50

    if-le v0, v1, :r1_clamp_done_a

    move v0, v1

    :r1_clamp_done_a

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_8

    sget-object v2, Lkl/ime/oh/BinaryDictionary;->mFrequencies:[I

    .line 478
    aget v2, v2, v1

    if-ge v2, v14, :cond_4

    goto :goto_4

    :cond_4
    mul-int/lit8 v5, v1, 0x58

    const/4 v6, 0x0

    :goto_3
    add-int v2, v5, v6

    sget-object v4, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C

    .line 483
    array-length v3, v4

    if-ge v2, v3, :cond_6

    aget-char v3, v4, v2

    if-eqz v3, :cond_6

    if-eqz p3, :cond_5

    .line 486
    sget-object v7, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v7, v7, Lkl/ime/oh/LC;->ul:[I

    aget v7, v7, v13

    invoke-static {v3, v7}, Lkl/ime/oh/HKM;->decode(II)I

    move-result v3

    int-to-char v3, v3

    aput-char v3, v4, v2

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_6
    if-lez v6, :cond_7

    sget-object v2, Lkl/ime/oh/BinaryDictionary;->mFrequencies:[I

    .line 492
    aget v7, v2, v1

    iget v8, v12, Lkl/ime/oh/BinaryDictionary;->mDicTypeId:I

    sget-object v9, Lkl/ime/oh/Dictionary$DataType;->UNIGRAM:Lkl/ime/oh/Dictionary$DataType;

    move-object/from16 v3, p4

    invoke-interface/range {v3 .. v9}, Lkl/ime/oh/Dictionary$WordCallback;->addWord([CIIIILkl/ime/oh/Dictionary$DataType;)Z

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_8
    :goto_4
    return v0
.end method

.method private native isValidWordNative(Ljava/nio/ByteBuffer;[CI)Z
.end method

# Item11: basic validation of plugin dictionary data before it is handed to
# native code (libjni_ime.so Dictionary, which does no bounds checking).
# Mirrors the native header dispatch exactly: latest format iff
# data[0] >= 200 && data[1] == 2 (2-byte header, trie starts at offset 2);
# otherwise old format (trie starts at offset 0, data[0] is root count).
# Checks: size in [4, 8 MiB], root count != 0, and root-level node layout
# (char, flags, optional 22-bit child address, optional freq byte) stays
# inside the buffer, with child addresses inside the buffer. For the
# latest format only the first root node is parsed, because terminal
# nodes there carry a bigram tail whose exact layout is not replicated
# here; rejecting on a guessed layout could break working plugins.
# Any failure returns false and the caller skips the dictionary
# (null buffer; every native entry point already guards null).
# Registers: v0=len, v1=trie start, v2=pos, v3=root nodes left,
# v4/v5=scratch, v6=terminal flag. All int-typed on every path.
.method private static validDict([B)Z
    .locals 7

    if-eqz p0, :vd_bad

    array-length v0, p0

    const/16 v4, 0x4

    if-lt v0, v4, :vd_bad

    const v4, 0x800000

    if-gt v0, v4, :vd_bad

    const/4 v1, 0x0

    const/4 v4, 0x0

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0xc8

    if-lt v4, v5, :vd_have_start

    const/4 v4, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    const/4 v5, 0x2

    if-ne v4, v5, :vd_have_start

    const/4 v1, 0x2

    :vd_have_start
    add-int/lit8 v2, v1, 0x2

    if-le v0, v2, :vd_bad

    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    if-eqz v3, :vd_bad

    add-int/lit8 v2, v1, 0x1

    :vd_node_loop
    if-eqz v3, :vd_good

    if-ge v2, v0, :vd_bad

    aget-byte v4, p0, v2

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v2, v2, 0x1

    const/16 v5, 0xff

    if-ne v4, v5, :vd_char_done

    add-int/lit8 v2, v2, 0x2

    :vd_char_done
    if-ge v2, v0, :vd_bad

    aget-byte v4, p0, v2

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v2, v2, 0x1

    and-int/lit16 v6, v4, 0x80

    and-int/lit8 v5, v4, 0x40

    if-eqz v5, :vd_no_addr

    add-int/lit8 v5, v2, 0x1

    if-ge v5, v0, :vd_bad

    and-int/lit8 v5, v4, 0x3f

    shl-int/lit8 v5, v5, 0x10

    aget-byte v4, p0, v2

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v5, v4

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v5, v4

    if-ge v5, v0, :vd_bad

    add-int/lit8 v2, v2, 0x2

    :vd_no_addr
    if-eqz v6, :vd_no_freq

    if-ge v2, v0, :vd_bad

    add-int/lit8 v2, v2, 0x1

    :vd_no_freq
    const/4 v4, 0x2

    if-eq v1, v4, :vd_good

    add-int/lit8 v3, v3, -0x1

    goto :vd_node_loop

    :vd_good
    const/4 v0, 0x1

    return v0

    :vd_bad
    const/4 v0, 0x0

    return v0
.end method

.method private final loadDictionary(Landroid/content/Context;[III)V
    .locals 8

    # R1: read every raw resource fully to EOF; size the direct buffer from
    # the actual byte count, never from available() or a single read().
    :try_start_r1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v2, v1, [B

    const/4 v3, 0x0

    :r1_res_loop
    array-length v4, p2

    if-ge v3, v4, :r1_res_done

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    aget v5, p2, v3

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v4

    :r1_read_loop
    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :r1_read_done

    const/4 v6, 0x0

    invoke-virtual {v0, v2, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    # Item11: cap plugin dictionary size while streaming (8 MiB; native
    # child addresses are 22-bit, so a larger dict is unaddressable anyway).
    # Oversize data fails closed: dictionary skipped, keyboard stays alive.
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v6

    const v7, 0x800000

    if-le v6, v7, :r1_read_loop

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    goto :r1_invalid

    :r1_read_done
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    add-int/lit8 v3, v3, 0x1

    goto :r1_res_loop

    :r1_res_done
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    array-length v1, v0

    if-lez v1, :r1_empty

    # Item11: basic format validation before data reaches native code.
    invoke-static {v0}, Lkl/ime/oh/BinaryDictionary;->validDict([B)Z

    move-result v3

    if-eqz v3, :r1_invalid

    invoke-direct {p0, v1}, Lkl/ime/oh/BinaryDictionary;->alc(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iput-object v2, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    iput v1, p0, Lkl/ime/oh/BinaryDictionary;->mDictLength:I

    goto :r1_done

    :r1_empty
    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    iput v0, p0, Lkl/ime/oh/BinaryDictionary;->mDictLength:I

    :r1_invalid
    const/4 v1, 0x0

    iput-object v1, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    iput v1, p0, Lkl/ime/oh/BinaryDictionary;->mDictLength:I
    :try_end_r1
    .catchall {:try_start_r1 .. :try_end_r1} :r1_catch

    :r1_done
    return-void

    :r1_catch
    move-exception v0

    const/4 v1, 0x0

    iput-object v1, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    iput v1, p0, Lkl/ime/oh/BinaryDictionary;->mDictLength:I

    :try_start_r1_toast
    const-string v2, "No available memory for binary dictionary"

    const/4 v3, 0x1

    invoke-static {p1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :try_end_r1_toast
    .catchall {:try_start_r1_toast .. :try_end_r1_toast} :r1_toast_catch

    return-void

    :r1_toast_catch
    move-exception v0

    return-void
.end method

.method static sf()V
    .locals 1

    const/4 v0, 0x0

    sput-char v0, Lkl/ime/oh/BinaryDictionary;->f2:C

    sput-char v0, Lkl/ime/oh/BinaryDictionary;->f1:C

    sput-char v0, Lkl/ime/oh/BinaryDictionary;->f0:C

    .line 332
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-boolean v0, v0, Lkl/ime/oh/LC;->ns:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x69

    sput-char v0, Lkl/ime/oh/BinaryDictionary;->f0:C

    goto :goto_0

    .line 334
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->cyr()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x63

    sput-char v0, Lkl/ime/oh/BinaryDictionary;->f0:C

    .line 336
    invoke-static {}, Lkl/ime/oh/BinaryDictionary;->f2()V

    goto :goto_0

    .line 338
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->dsw()Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, 0x2e

    sput-char v0, Lkl/ime/oh/BinaryDictionary;->f0:C

    goto :goto_0

    .line 341
    :cond_2
    invoke-static {}, Lkl/ime/oh/BinaryDictionary;->f2()V

    :goto_0
    return-void
.end method

.method public static native toAccentLess(I)I
.end method

.method public static toAccentLessSafe(I)I
    .locals 1

    sget-boolean v0, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z

    if-nez v0, :p04_fallback

    invoke-static {p0}, Lkl/ime/oh/BinaryDictionary;->toAccentLess(I)I

    move-result p0

    :p04_fallback
    return p0
.end method


# virtual methods
.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 650
    invoke-virtual {p0}, Lkl/ime/oh/BinaryDictionary;->close()V

    .line 651
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public getFreq(Ljava/lang/CharSequence;)I
    .locals 5

    iget-object v0, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    const/4 v1, -0x1

    sget-boolean v2, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z

    if-nez v2, :cond_3

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 611
    :cond_0
    :try_start_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    # crash-guard: empty word must not reach charArray[0]
    array-length v2, p1

    if-nez v2, :r1_freq_ok

    return v1

    :r1_freq_ok

    .line 612
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v0, v0, Lkl/ime/oh/L;->ned:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 613
    :goto_0
    array-length v3, p1

    if-ge v0, v3, :cond_1

    .line 615
    aget-char v3, p1, v0

    sget-object v4, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v4, v4, Lkl/ime/oh/LC;->ul:[I

    aget v4, v4, v2

    invoke-static {v3, v4}, Lkl/ime/oh/HKM;->encode(II)I

    move-result v3

    int-to-char v3, v3

    aput-char v3, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    .line 618
    array-length v3, p1

    invoke-direct {p0, v0, p1, v3}, Lkl/ime/oh/BinaryDictionary;->getFreq(Ljava/nio/ByteBuffer;[CI)I

    move-result v0

    if-gez v0, :cond_2

    .line 623
    aget-char v0, p1, v2

    invoke-static {v0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v0

    aput-char v0, p1, v2

    iget-object v0, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    .line 624
    array-length v2, p1

    invoke-direct {p0, v0, p1, v2}, Lkl/ime/oh/BinaryDictionary;->getFreq(Ljava/nio/ByteBuffer;[CI)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return v0

    :catchall_0
    :cond_3
    :goto_1
    return v1
.end method

.method public getSize()I
    .locals 1

    iget v0, p0, Lkl/ime/oh/BinaryDictionary;->mDictLength:I

    return v0
.end method

.method public getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[IZI)I
    .locals 6

    .line 283
    invoke-virtual {p1}, Lkl/ime/oh/W;->size()I

    move-result v1

    const/16 p1, 0x57

    if-le v1, p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    move-object v0, p0

    move-object v2, p3

    move v3, p4

    move-object v4, p2

    move v5, p5

    .line 314
    invoke-direct/range {v0 .. v5}, Lkl/ime/oh/BinaryDictionary;->getWords(I[IZLkl/ime/oh/Dictionary$WordCallback;I)I

    move-result p1

    return p1
.end method

.method public getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[II)V
    .locals 7

    .line 273
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v5, v0, Lkl/ime/oh/L;->ned:Z

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v6, p4

    invoke-virtual/range {v1 .. v6}, Lkl/ime/oh/BinaryDictionary;->getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[IZI)I

    return-void
.end method

.method public declared-synchronized getWords([Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;[I)V
    .locals 20

    sget-boolean v0, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z

    if-eqz v0, :p04_gws_ok

    return-void

    :p04_gws_ok

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    iget-object v0, v12, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v14, 0x1

    const/16 v0, 0x58

    new-array v15, v0, [I

    .line 507
    array-length v11, v13

    const/4 v10, 0x0

    const/4 v9, 0x0

    :goto_0
    if-ge v9, v11, :cond_7

    aget-object v0, v13, v9

    if-nez v0, :cond_1

    move/from16 v18, v9

    move/from16 v19, v11

    const/16 v16, 0x0

    goto/16 :goto_4

    .line 513
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    # R1: skip over-long words (input buffer is int[88])
    const/16 v1, 0x58

    if-lt v5, v1, :r1_word_ok

    move/from16 v18, v9

    move/from16 v19, v11

    const/16 v16, 0x0

    goto/16 :goto_4

    :r1_word_ok
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v5, :cond_2

    .line 515
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    aput v2, v15, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    sget-object v0, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C

    .line 517
    invoke-static {v0, v10}, Ljava/util/Arrays;->fill([CC)V

    sget-object v0, Lkl/ime/oh/BinaryDictionary;->mFrequencies:[I

    const/high16 v1, -0x80000000

    .line 518
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    sget-object v0, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C

    const/16 v1, 0x69

    .line 523
    aput-char v1, v0, v10

    iget-object v1, v12, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    .line 531
    sget v2, Lkl/ime/oh/Old;->TYPED_LETTER_MULTIPLIER:I

    sget v3, Lkl/ime/oh/Old;->FULL_WORD_FREQ_MULTIPLIER:I

    sget-object v6, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C

    sget-object v7, Lkl/ime/oh/BinaryDictionary;->mFrequencies:[I

    const/16 v8, 0x58

    const/16 v16, 0x50

    const/16 v17, -0x1

    move-object/from16 v0, p0

    move-object v4, v15

    move/from16 v18, v9

    move/from16 v9, v16

    const/16 v16, 0x0

    move v10, v14

    move/from16 v19, v11

    move/from16 v11, v17

    invoke-direct/range {v0 .. v11}, Lkl/ime/oh/BinaryDictionary;->getSuggestionsNative(Ljava/nio/ByteBuffer;II[II[C[IIIII)I

    move-result v0

    # R1: clamp native suggestion count to [0, MAX_WORDS]
    if-gez v0, :r1_clamp_hi_b

    const/4 v0, 0x0

    :r1_clamp_hi_b
    const/16 v1, 0x50

    if-le v0, v1, :r1_clamp_done_b

    move v0, v1

    :r1_clamp_done_b

    const/4 v10, 0x0

    :goto_2
    if-ge v10, v0, :cond_6

    sget-object v1, Lkl/ime/oh/BinaryDictionary;->mFrequencies:[I

    .line 566
    aget v1, v1, v10

    const/4 v2, 0x1

    if-ge v1, v2, :cond_3

    goto :goto_4

    :cond_3
    mul-int/lit8 v5, v10, 0x58

    const/4 v6, 0x0

    # R1-fix: v4=[C before scan loop (VerifyError merge fix)
    sget-object v4, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C

    :goto_3
    # R1: never scan past one 88-char output slot
    const/16 v1, 0x58

    if-ge v6, v1, :cond_4

    sget-object v4, Lkl/ime/oh/BinaryDictionary;->mOutputChars:[C

    add-int v1, v5, v6

    .line 570
    aget-char v1, v4, v1

    if-eqz v1, :cond_4

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_4
    if-lez v6, :cond_5

    sget-object v1, Lkl/ime/oh/BinaryDictionary;->mFrequencies:[I

    .line 574
    aget v7, v1, v10

    iget v8, v12, Lkl/ime/oh/BinaryDictionary;->mDicTypeId:I

    sget-object v9, Lkl/ime/oh/Dictionary$DataType;->UNIGRAM:Lkl/ime/oh/Dictionary$DataType;

    move-object/from16 v3, p2

    invoke-interface/range {v3 .. v9}, Lkl/ime/oh/Dictionary$WordCallback;->addWord([CIIIILkl/ime/oh/Dictionary$DataType;)Z

    :cond_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_6
    :goto_4
    add-int/lit8 v9, v18, 0x1

    move/from16 v11, v19

    const/4 v10, 0x0

    goto/16 :goto_0

    :cond_7
    return-void
.end method

.method public isValidWord(Ljava/lang/CharSequence;)Z
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    sget-boolean v2, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z

    if-eqz v2, :p04_ivw_ok

    const/4 v0, 0x1

    return v0

    :p04_ivw_ok

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 587
    :cond_0
    :try_start_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    .line 590
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v0, v0, Lkl/ime/oh/L;->ned:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 591
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_1

    .line 593
    aget-char v2, p1, v0

    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v3, v3, Lkl/ime/oh/LC;->ul:[I

    aget v3, v3, v1

    invoke-static {v2, v3}, Lkl/ime/oh/HKM;->encode(II)I

    move-result v2

    int-to-char v2, v2

    aput-char v2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/BinaryDictionary;->mNativeDictDirectBuffer:Ljava/nio/ByteBuffer;

    .line 596
    array-length v1, p1

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/BinaryDictionary;->isValidWordNative(Ljava/nio/ByteBuffer;[CI)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_1
    return v1
.end method
