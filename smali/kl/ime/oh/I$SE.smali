.class public Lkl/ime/oh/I$SE;
.super Ljava/lang/Object;
.source "I.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/I;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SE"
.end annotation


# instance fields
.field final audioTrack:Landroid/media/AudioTrack;

.field private final duration:I

.field private final freqOfTone:D

.field private final generatedSnd:[B

.field private final numSamples:I

.field private final sample:[D

.field private final sampleRate:I

.field t:I

.field final synthetic this$0:Lkl/ime/oh/I;


# direct methods
.method constructor <init>(Lkl/ime/oh/I;)V
    .locals 10

    iput-object p1, p0, Lkl/ime/oh/I$SE;->this$0:Lkl/ime/oh/I;

    .line 5748
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x96

    iput p1, p0, Lkl/ime/oh/I$SE;->duration:I

    const/16 p1, 0x1f40

    iput p1, p0, Lkl/ime/oh/I$SE;->sampleRate:I

    const/16 v0, 0x4b0

    iput v0, p0, Lkl/ime/oh/I$SE;->numSamples:I

    new-array v1, v0, [D

    iput-object v1, p0, Lkl/ime/oh/I$SE;->sample:[D

    const-wide v1, 0x4075400000000000L    # 340.0

    iput-wide v1, p0, Lkl/ime/oh/I$SE;->freqOfTone:D

    const/16 v1, 0x960

    new-array v1, v1, [B

    iput-object v1, p0, Lkl/ime/oh/I$SE;->generatedSnd:[B

    .line 5743
    new-instance v9, Landroid/media/AudioTrack;

    const/4 v3, 0x3

    const/16 v4, 0x1f40

    const/4 v5, 0x4

    const/4 v6, 0x2

    array-length v7, v1

    const/4 v8, 0x0

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    iput-object v9, p0, Lkl/ime/oh/I$SE;->audioTrack:Landroid/media/AudioTrack;

    iput p1, p0, Lkl/ime/oh/I$SE;->t:I

    const/4 p1, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Lkl/ime/oh/I$SE;->sample:[D

    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v5, v1

    mul-double v5, v5, v3

    const-wide v3, 0x4037878787878788L    # 23.529411764705884

    div-double/2addr v5, v3

    .line 5751
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    aput-wide v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/I$SE;->sample:[D

    .line 5757
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-wide v4, v0, v2

    const-wide v6, 0x40dfffc000000000L    # 32767.0

    mul-double v4, v4, v6

    double-to-int v4, v4

    int-to-short v4, v4

    iget-object v5, p0, Lkl/ime/oh/I$SE;->generatedSnd:[B

    add-int/lit8 v6, v3, 0x1

    and-int/lit16 v7, v4, 0xff

    int-to-byte v7, v7

    .line 5761
    aput-byte v7, v5, v3

    add-int/lit8 v3, v3, 0x2

    const v7, 0xff00

    and-int/2addr v4, v7

    ushr-int/lit8 v4, v4, 0x8

    int-to-byte v4, v4

    .line 5762
    aput-byte v4, v5, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/I$SE;->audioTrack:Landroid/media/AudioTrack;

    iget-object v1, p0, Lkl/ime/oh/I$SE;->generatedSnd:[B

    .line 5765
    array-length v2, v1

    invoke-virtual {v0, v1, p1, v2}, Landroid/media/AudioTrack;->write([BII)I

    return-void
.end method


# virtual methods
.method ps(C)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/I$SE;->audioTrack:Landroid/media/AudioTrack;

    .line 5774
    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    iget-object v0, p0, Lkl/ime/oh/I$SE;->audioTrack:Landroid/media/AudioTrack;

    .line 5775
    invoke-virtual {v0}, Landroid/media/AudioTrack;->reloadStaticData()I

    iget-object v0, p0, Lkl/ime/oh/I$SE;->audioTrack:Landroid/media/AudioTrack;

    add-int/lit8 p1, p1, -0x61

    mul-int/lit16 p1, p1, 0x3e8

    add-int/lit16 p1, p1, 0x1f40

    .line 5776
    invoke-virtual {v0, p1}, Landroid/media/AudioTrack;->setPlaybackRate(I)I

    iget-object p1, p0, Lkl/ime/oh/I$SE;->audioTrack:Landroid/media/AudioTrack;

    .line 5778
    invoke-virtual {p1}, Landroid/media/AudioTrack;->play()V

    return-void
.end method
