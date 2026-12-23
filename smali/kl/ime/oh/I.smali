.class public Lkl/ime/oh/I;
.super Landroid/inputmethodservice/InputMethodService;
.source "I.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/oh/I$T;,
        Lkl/ime/oh/I$MyInputMethodImpl;,
        Lkl/ime/oh/I$SE;
    }
.end annotation


# static fields
.field private static final HO:Ljava/lang/String; = "com.google.android.talk"

.field static final LSC:Ljava/lang/String; = ".L"

.field static final MA:Ljava/lang/String; = "kl.myscript"

.field public static final MY:Ljava/lang/String; = "klye.plugin.my"

.field private static final ZW:Ljava/lang/String; = "org.firstmm.browser"

.field public static crc:Z = true

.field private static final emj:Ljava/lang/String; = "kl.emjdec"

.field private static okd:Z = false

.field static slp:J = 0x7L

.field static final slp_:J = 0x7L

.field private static final spRed:Landroid/text/style/CharacterStyle;

.field private static final spul:Landroid/text/style/CharacterStyle;


# instance fields
.field public aA:Z

.field public ac:Z

.field public acx:Z

.field public acx2:Z

.field ap:Z

.field apfr:Z

.field as:Z

.field public asw:Z

.field awd:I

.field public bk:[Ljava/lang/String;

.field ca:Z

.field private calc:[Ljava/lang/String;

.field public cc:Z

.field cl:Ljava/lang/CharSequence;

.field protected clc:Z

.field public cm:Lkl/ime/oh/CM;

.field private ct:Ljava/lang/CharSequence;

.field public ec:Landroid/content/res/AssetManager;

.field em:Z

.field public es:Z

.field etr:Landroid/view/inputmethod/ExtractedTextRequest;

.field fs:Z

.field public gml:Z

.field hk:Lkl/ime/oh/HK;

.field hko:Z

.field public ho:Z

.field hs:Z

.field hwk:Z

.field public hyp:C

.field ic:Landroid/view/inputmethod/InputConnection;

.field ihk:Z

.field im:Z

.field imm:Landroid/view/inputmethod/InputMethodManager;

.field public isas:Z

.field public isbs:Z

.field private isp:Z

.field public lc:Ljava/lang/String;

.field public m:Lkl/ime/oh/MT;

.field private mAudioManager:Landroid/media/AudioManager;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private mSilentMode:Z

.field mToken:Landroid/os/IBinder;

.field nm:Z

.field npc:I

.field public nwp:Z

.field obc:Z

.field ous:I

.field p:Z

.field p1:Z

.field pc:C

.field private pcb:I

.field public pn:Ljava/lang/String;

.field ppc:C

.field public pr:Z

.field prw:Ljava/lang/CharSequence;

.field prw1:Ljava/lang/CharSequence;

.field prw2:Ljava/lang/CharSequence;

.field ps:Z

.field pw:Z

.field npl:Z

.field pwn:Z

.field pw1:Z

.field pwlm:B

.field pwp:Z

.field sb:I

.field sc:Z

.field scv:Z

.field se:I

.field se1:Lkl/ime/oh/I$SE;

.field seb:I

.field see:I

.field shk:I

.field shs:J

.field sp2_:Ljava/lang/String;

.field sps:Landroid/text/SpannableStringBuilder;

.field private ss:Landroid/hardware/SensorEventListener;

.field private ssg:Z

.field sud:Z

.field t:Lkl/ime/oh/I$T;

.field public t9a:Z

.field public t9t:Z

.field tf:Lkl/ime/oh/TF;

.field th:I

.field ttc:Z

.field ud:Lkl/ime/oh/UD;

.field ul:Ljava/lang/String;

.field ul2:Ljava/lang/String;

.field vd:B

.field vdd:Z

.field public vo:Z

.field vud:Z

.field wb:Z

.field zw:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 2961
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    const/high16 v1, -0x230000

    invoke-direct {v0, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    sput-object v0, Lkl/ime/oh/I;->spRed:Landroid/text/style/CharacterStyle;

    .line 2965
    new-instance v0, Landroid/text/style/UnderlineSpan;

    invoke-direct {v0}, Landroid/text/style/UnderlineSpan;-><init>()V

    sput-object v0, Lkl/ime/oh/I;->spul:Landroid/text/style/CharacterStyle;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 65
    invoke-direct {p0}, Landroid/inputmethodservice/InputMethodService;-><init>()V

    .line 87
    new-instance v0, Lkl/ime/oh/MT;

    invoke-direct {v0}, Lkl/ime/oh/MT;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/I;->m:Lkl/ime/oh/MT;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/I;->zw:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->p1:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->asw:Z

    .line 133
    new-instance v1, Lkl/ime/oh/UD;

    invoke-direct {v1}, Lkl/ime/oh/UD;-><init>()V

    iput-object v1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lkl/ime/oh/I;->aA:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->pr:Z

    iput-boolean v1, p0, Lkl/ime/oh/I;->p:Z

    iput-boolean v1, p0, Lkl/ime/oh/I;->ttc:Z

    iput-boolean v1, p0, Lkl/ime/oh/I;->as:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->pwp:Z

    const/4 v2, 0x3

    iput-byte v2, p0, Lkl/ime/oh/I;->pwlm:B

    iput-boolean v1, p0, Lkl/ime/oh/I;->sc:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->em:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->nm:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->wb:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->pw:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->pw1:Z

    iput-boolean v1, p0, Lkl/ime/oh/I;->ac:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->acx:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->acx2:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->cc:Z

    .line 217
    new-instance v2, Lkl/ime/oh/HK;

    invoke-direct {v2}, Lkl/ime/oh/HK;-><init>()V

    iput-object v2, p0, Lkl/ime/oh/I;->hk:Lkl/ime/oh/HK;

    iput-boolean v0, p0, Lkl/ime/oh/I;->ca:Z

    iput-boolean v1, p0, Lkl/ime/oh/I;->ps:Z

    iput-boolean v1, p0, Lkl/ime/oh/I;->hko:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->ihk:Z

    iput v1, p0, Lkl/ime/oh/I;->npc:I

    iput-boolean v1, p0, Lkl/ime/oh/I;->sud:Z

    iput v0, p0, Lkl/ime/oh/I;->sb:I

    .line 305
    new-instance v2, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v2}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    iput-object v2, p0, Lkl/ime/oh/I;->etr:Landroid/view/inputmethod/ExtractedTextRequest;

    iput-boolean v0, p0, Lkl/ime/oh/I;->scv:Z

    const/16 v2, 0xa

    iput v2, p0, Lkl/ime/oh/I;->awd:I

    const/16 v2, 0x12c

    iput v2, p0, Lkl/ime/oh/I;->th:I

    .line 322
    new-instance v2, Lkl/ime/oh/I$T;

    invoke-direct {v2, p0}, Lkl/ime/oh/I$T;-><init>(Lkl/ime/oh/I;)V

    iput-object v2, p0, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;

    iput-boolean v0, p0, Lkl/ime/oh/I;->fs:Z

    iput v0, p0, Lkl/ime/oh/I;->ous:I

    const/4 v2, 0x0

    .line 373
    filled-new-array {v2, v2, v2}, [Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lkl/ime/oh/I;->calc:[Ljava/lang/String;

    .line 377
    new-instance v2, Lkl/ime/oh/I$1;

    invoke-direct {v2, p0}, Lkl/ime/oh/I$1;-><init>(Lkl/ime/oh/I;)V

    iput-object v2, p0, Lkl/ime/oh/I;->mReceiver:Landroid/content/BroadcastReceiver;

    const-string v2, ""

    iput-object v2, p0, Lkl/ime/oh/I;->ct:Ljava/lang/CharSequence;

    const/16 v2, 0x32

    iput v2, p0, Lkl/ime/oh/I;->pcb:I

    iput-boolean v0, p0, Lkl/ime/oh/I;->t9a:Z

    iput-boolean v1, p0, Lkl/ime/oh/I;->t9t:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->isp:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->isbs:Z

    iput-boolean v1, p0, Lkl/ime/oh/I;->isas:Z

    iput-byte v0, p0, Lkl/ime/oh/I;->vd:B

    iput-boolean v0, p0, Lkl/ime/oh/I;->vud:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->vdd:Z

    .line 2960
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/I;->sps:Landroid/text/SpannableStringBuilder;

    return-void
.end method

.method static synthetic access$000(Lkl/ime/oh/I;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lkl/ime/oh/I;->updateRingerMode()V

    return-void
.end method

.method static synthetic access$100(Lkl/ime/oh/I;Z)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lkl/ime/oh/I;->osi(Z)V

    return-void
.end method

.method private bc(Ljava/lang/String;)V
    .locals 2

    .line 1949
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "kl.ime.oh.STATE"

    .line 1950
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "state"

    .line 1951
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1952
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private bk(I)Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/I;->bk:[Ljava/lang/String;

    .line 2138
    aget-object v0, v0, p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/I;->bk:[Ljava/lang/String;

    aget-object p1, v0, p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x20

    if-eq p1, v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private calc(C)V
    .locals 13

    :try_start_0
    iget-boolean v0, p0, Lkl/ime/oh/I;->clc:Z

    if-eqz v0, :cond_a

    .line 4277
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-boolean v0, v0, Lkl/ime/oh/LC;->nsp:Z

    const/4 v1, 0x1

    if-nez v0, :cond_9

    const/16 v0, 0x42

    const-wide v2, 0x4001a30fcf80dc33L    # 2.20462

    const/4 v4, 0x2

    if-eq p1, v0, :cond_8

    const/16 v0, 0x47

    if-eq p1, v0, :cond_7

    const/16 v0, 0x4d

    if-eq p1, v0, :cond_5

    const/16 v0, 0x62

    if-eq p1, v0, :cond_8

    const/16 v0, 0x67

    if-eq p1, v0, :cond_7

    const/16 v0, 0x6d

    if-eq p1, v0, :cond_5

    const/16 v0, 0x2103

    const-wide/high16 v2, 0x4040000000000000L    # 32.0

    const-wide v5, 0x3ffccccccccccccdL    # 1.8

    if-eq p1, v0, :cond_3

    const/16 v0, 0x2109

    if-eq p1, v0, :cond_1

    const/16 v0, 0x21d7

    if-eq p1, v0, :cond_0

    goto/16 :goto_1

    .line 4281
    :cond_0
    invoke-direct {p0, v1}, Lkl/ime/oh/I;->gpw(I)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_9

    iput-object v0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    .line 4285
    invoke-direct {p0, v0}, Lkl/ime/oh/I;->test(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lkl/ime/oh/I;->scr(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    :cond_1
    iget-char v0, p0, Lkl/ime/oh/I;->pc:C

    const/16 v7, 0x20

    if-ne v0, v7, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x1

    .line 4399
    :goto_0
    invoke-direct {p0, v4}, Lkl/ime/oh/I;->gpw(I)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 4402
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    sub-double/2addr v7, v2

    div-double/2addr v7, v5

    iput-object v0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    .line 4405
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v7, v8}, Lkl/ime/oh/I;->nf(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u2103"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4406
    invoke-direct {p0, v0}, Lkl/ime/oh/I;->scr(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    .line 4377
    :cond_3
    invoke-direct {p0, v1}, Lkl/ime/oh/I;->gpw(I)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 4380
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_4

    invoke-direct {p0, v4}, Lkl/ime/oh/I;->gpw(I)Ljava/lang/CharSequence;

    move-result-object v0

    :cond_4
    if-eqz v0, :cond_9

    .line 4382
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    mul-double v7, v7, v5

    add-double/2addr v7, v2

    .line 4385
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v7, v8}, Lkl/ime/oh/I;->nf(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u2109"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4386
    invoke-direct {p0, v0}, Lkl/ime/oh/I;->scr(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    :cond_5
    iget-char v0, p0, Lkl/ime/oh/I;->ppc:C

    .line 4319
    invoke-static {v0}, Lkl/ime/oh/UR;->n(I)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "\""

    const-string v3, "\'"

    const-wide v5, 0x400a3f290abb44e5L    # 3.28084

    const-wide/high16 v7, 0x4028000000000000L    # 12.0

    if-eqz v0, :cond_6

    .line 4320
    :try_start_1
    invoke-direct {p0, v1}, Lkl/ime/oh/I;->gpw(I)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 4323
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v9

    mul-double v9, v9, v7

    mul-double v9, v9, v5

    iput-object v0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    double-to-int v0, v9

    .line 4327
    div-int/lit8 v0, v0, 0xc

    rem-double/2addr v9, v7

    .line 4329
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9, v10}, Lkl/ime/oh/I;->nf(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4330
    invoke-direct {p0, v0}, Lkl/ime/oh/I;->scr(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    :cond_6
    iget-char v0, p0, Lkl/ime/oh/I;->ppc:C

    const/16 v9, 0x63

    if-ne v0, v9, :cond_9

    .line 4333
    invoke-direct {p0, v4}, Lkl/ime/oh/I;->gpw(I)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 4336
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v9

    const-wide v11, 0x3fbeb851eb851eb8L    # 0.12

    mul-double v9, v9, v11

    mul-double v9, v9, v5

    iput-object v0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    double-to-int v0, v9

    .line 4340
    div-int/lit8 v0, v0, 0xc

    rem-double/2addr v9, v7

    .line 4342
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9, v10}, Lkl/ime/oh/I;->nf(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4343
    invoke-direct {p0, v0}, Lkl/ime/oh/I;->scr(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_7
    iget-char v0, p0, Lkl/ime/oh/I;->ppc:C

    .line 4305
    invoke-static {v0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v0

    const/16 v5, 0x6b

    if-ne v0, v5, :cond_9

    .line 4306
    invoke-direct {p0, v4}, Lkl/ime/oh/I;->gpw(I)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 4309
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    mul-double v4, v4, v2

    iput-object v0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    .line 4312
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4, v5}, Lkl/ime/oh/I;->nf(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "lb"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4313
    invoke-direct {p0, v0}, Lkl/ime/oh/I;->scr(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_8
    iget-char v0, p0, Lkl/ime/oh/I;->ppc:C

    .line 4291
    invoke-static {v0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v0

    const/16 v5, 0x6c

    if-ne v0, v5, :cond_9

    .line 4292
    invoke-direct {p0, v4}, Lkl/ime/oh/I;->gpw(I)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 4295
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    div-double/2addr v4, v2

    iput-object v0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    .line 4298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4, v5}, Lkl/ime/oh/I;->nf(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "kg"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4299
    invoke-direct {p0, v0}, Lkl/ime/oh/I;->scr(Ljava/lang/CharSequence;)V

    .line 4410
    :cond_9
    :goto_1
    invoke-static {p1}, Lkl/ime/oh/UR;->m(I)Z

    move-result p1

    if-eqz p1, :cond_a

    iget-char p1, p0, Lkl/ime/oh/I;->pc:C

    invoke-static {p1}, Lkl/ime/oh/UR;->m(I)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 4412
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->rct(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_a
    return-void
.end method

.method private cm1(Ljava/lang/CharSequence;I)V
    .locals 7

    .line 3838
    invoke-static {p1}, Lkl/ime/oh/I;->dtr(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 3839
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    const/4 v0, 0x0

    .line 3840
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/4 v2, 0x1

    const/16 v3, 0x200b

    if-ne v1, v3, :cond_5

    const/4 v1, 0x2

    if-le p2, v1, :cond_4

    .line 3846
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v5, 0x2190

    if-ne v4, v5, :cond_4

    .line 3847
    sget-object v4, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v4}, Lkl/ime/oh/W;->size()I

    move-result v4

    add-int/2addr v4, v1

    iget-object v5, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3848
    invoke-interface {v5, v4, v0}, Landroid/view/inputmethod/InputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object v5

    .line 3851
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    if-ne v6, v3, :cond_1

    if-eqz v5, :cond_1

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-ne v3, v4, :cond_1

    .line 3852
    invoke-interface {v5, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lkl/ime/oh/UR;->isWordSep(C)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 3855
    :cond_0
    invoke-interface {v5, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lkl/ime/oh/UR;->isWordSep(C)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iget-object v3, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz v3, :cond_2

    iget-object v4, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3867
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    add-int/2addr v3, v1

    invoke-interface {v4, v3, v0}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    goto :goto_1

    .line 3869
    :cond_2
    invoke-direct {p0, v0}, Lkl/ime/oh/I;->gpw(I)Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz v1, :cond_3

    iget-object v3, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3871
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-interface {v3, v1, v0}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    :cond_3
    :goto_1
    const/4 v0, 0x3

    .line 3878
    invoke-interface {p1, v0, p2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_2

    .line 3880
    :cond_4
    invoke-interface {p1, v2, p2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    :goto_2
    iget-object p2, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 3883
    invoke-virtual {p2, p1}, Lkl/ime/oh/UD;->cmt(Ljava/lang/CharSequence;)V

    .line 3884
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    goto :goto_3

    :cond_5
    iget-object p2, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 3887
    invoke-virtual {p2, p1}, Lkl/ime/oh/UD;->cmt(Ljava/lang/CharSequence;)V

    .line 3900
    :goto_3
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->prw(Ljava/lang/CharSequence;)V

    iput-object p1, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    iget-char p2, p0, Lkl/ime/oh/I;->pc:C

    iput-char p2, p0, Lkl/ime/oh/I;->ppc:C

    .line 3904
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    sub-int/2addr p2, v2

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    iput-char p1, p0, Lkl/ime/oh/I;->pc:C

    return-void
.end method

.method static cpc(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;
    .locals 1

    const/4 v0, 0x0

    .line 445
    :try_start_0
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private cr()V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    const/16 v1, 0xa

    .line 4701
    invoke-virtual {v0, v1}, Lkl/ime/oh/UD;->ic(C)V

    iget-boolean v0, p0, Lkl/ime/oh/I;->im:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lkl/ime/oh/I;->es:Z

    if-eqz v0, :cond_2

    .line 4702
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-byte v0, v0, Lkl/ime/oh/K;->st:B

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-byte v0, v0, Lkl/ime/oh/K;->st:B

    const/4 v2, 0x5

    if-ne v0, v2, :cond_1

    goto :goto_0

    .line 4706
    :cond_1
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->skc(C)V

    goto :goto_1

    :cond_2
    :goto_0
    const-string v0, "\n"

    .line 4704
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->cmt(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method private ddd(Ljava/lang/CharSequence;I)Z
    .locals 5

    const/16 v0, 0x14

    const/4 v1, 0x0

    if-gt p2, v0, :cond_8

    const/4 v0, 0x3

    if-ge p2, v0, :cond_0

    goto :goto_6

    :cond_0
    add-int/lit8 v0, p2, -0x2

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    if-lez v0, :cond_3

    .line 3617
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v4, 0x2026

    if-ne v2, v4, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    :goto_2
    if-nez v2, :cond_4

    return v1

    :cond_4
    const/4 v2, 0x0

    iput-object v2, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    iput-char v1, p0, Lkl/ime/oh/I;->pc:C

    iput-char v1, p0, Lkl/ime/oh/I;->ppc:C

    :goto_3
    if-ge v1, v0, :cond_5

    .line 3626
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-direct {p0, v2}, Lkl/ime/oh/I;->fw(C)C

    move-result v2

    invoke-virtual {p0, v2}, Lkl/ime/oh/I;->skc(C)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_5
    add-int/2addr v1, v3

    :goto_4
    if-ge v1, p2, :cond_6

    .line 3629
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-direct {p0, v2}, Lkl/ime/oh/I;->fw(C)C

    move-result v2

    invoke-virtual {p0, v2}, Lkl/ime/oh/I;->skc(C)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_6
    :goto_5
    add-int/lit8 v1, v1, -0x1

    if-le v1, v0, :cond_7

    const/16 p1, 0x15

    .line 3632
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->sdu(I)V

    goto :goto_5

    :cond_7
    return v3

    :cond_8
    :goto_6
    return v1
.end method

.method static dtr(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 9

    .line 3914
    :try_start_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 3915
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "{{"

    .line 3916
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2

    const-string v4, "}}"

    .line 3919
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v3, :cond_0

    move v5, v0

    goto :goto_0

    :cond_0
    add-int/lit8 v5, v4, 0x2

    .line 3921
    :goto_0
    invoke-virtual {v1, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 3923
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 3924
    new-instance v8, Ljava/text/SimpleDateFormat;

    add-int/lit8 v2, v2, 0x2

    if-ne v4, v3, :cond_1

    goto :goto_1

    :cond_1
    move v0, v4

    .line 3925
    :goto_1
    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 3926
    new-instance v0, Ljava/sql/Date;

    invoke-direct {v0, v6, v7}, Ljava/sql/Date;-><init>(J)V

    .line 3927
    invoke-virtual {v8, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-object p0
.end method

.method private fcc()V
    .locals 1

    .line 2577
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->rs()V

    .line 2578
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->fg()V

    .line 2579
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0}, Lkl/ime/oh/C;->rs()V

    const/4 v0, 0x0

    iput-char v0, p0, Lkl/ime/oh/I;->pc:C

    iput-char v0, p0, Lkl/ime/oh/I;->ppc:C

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    return-void
.end method

.method private static fpm(Ljava/lang/String;I)I
    .locals 2

    :goto_0
    if-ltz p1, :cond_1

    .line 1731
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2a

    if-eq v0, v1, :cond_0

    const/16 v1, 0x2b

    if-eq v0, v1, :cond_0

    const/16 v1, 0x2f

    if-eq v0, v1, :cond_0

    const v1, 0xff0d

    if-eq v0, v1, :cond_0

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    return p1

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private fw(C)C
    .locals 4

    .line 3280
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->isCJ()Z

    move-result v0

    if-nez v0, :cond_0

    return p1

    .line 3282
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0}, Lkl/ime/oh/K;->uc()Z

    move-result v0

    .line 3283
    sget-boolean v1, Lkl/ime/oh/Zh;->fw:Z

    if-nez v1, :cond_2

    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v1, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v2, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_3

    const/16 v2, 0x20

    if-ne p1, v2, :cond_3

    .line 3284
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v2, v2, Lkl/ime/oh/L;->zt:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    .line 3285
    sget-boolean v1, Lkl/ime/oh/Zh;->fws:Z

    :cond_3
    iget-boolean v2, p0, Lkl/ime/oh/I;->hwk:Z

    if-eqz v2, :cond_4

    if-nez v1, :cond_6

    :cond_4
    if-nez v0, :cond_5

    if-nez v1, :cond_6

    :cond_5
    if-eqz v0, :cond_7

    if-nez v1, :cond_7

    .line 3287
    :cond_6
    invoke-static {p1}, Lkl/ime/oh/Zh;->toPuncCJK(C)C

    move-result p1

    :cond_7
    return p1
.end method

.method private gcp()I
    .locals 2

    .line 1746
    invoke-direct {p0}, Lkl/ime/oh/I;->gxt()Landroid/view/inputmethod/ExtractedText;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 1751
    :cond_0
    iget v1, v0, Landroid/view/inputmethod/ExtractedText;->startOffset:I

    iget v0, v0, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    add-int/2addr v1, v0

    return v1
.end method

.method private gdm()V
    .locals 2

    .line 565
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 566
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    sput-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    .line 567
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v0, v1, :cond_0

    const-string v0, ".L"

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    sput-object v0, Lkl/ime/oh/V;->m:Ljava/lang/String;

    return-void
.end method

.method private gpw(I)Ljava/lang/CharSequence;
    .locals 4

    .line 4467
    invoke-direct {p0}, Lkl/ime/oh/I;->gxt()Landroid/view/inputmethod/ExtractedText;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 4469
    :cond_0
    iget-object v2, v0, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 4470
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 4472
    iget v0, v0, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    sub-int/2addr v0, p1

    add-int/lit8 p1, v0, -0x1

    :goto_0
    if-ltz p1, :cond_1

    .line 4474
    invoke-interface {v2, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lkl/ime/oh/UR;->isWordSep(C)Z

    move-result v3

    if-nez v3, :cond_1

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_1
    if-ltz v0, :cond_3

    if-ne p1, v0, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    .line 4478
    invoke-interface {v2, p1, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    :cond_3
    :goto_1
    return-object v1
.end method

.method private gxt()Landroid/view/inputmethod/ExtractedText;
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-nez v0, :p13_gxt_ok

    const/4 v0, 0x0

    return-object v0

    :p13_gxt_ok
    iget-object v0, p0, Lkl/ime/oh/I;->etr:Landroid/view/inputmethod/ExtractedTextRequest;

    if-nez v0, :p13_gxt_ok2

    const/4 v0, 0x0

    return-object v0

    :p13_gxt_ok2

    iget-object v0, p0, Lkl/ime/oh/I;->etr:Landroid/view/inputmethod/ExtractedTextRequest;

    const/4 v1, 0x0

    .line 1148
    iput v1, v0, Landroid/view/inputmethod/ExtractedTextRequest;->token:I

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget-object v2, p0, Lkl/ime/oh/I;->etr:Landroid/view/inputmethod/ExtractedTextRequest;

    .line 1149
    invoke-interface {v0, v2, v1}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v0

    return-object v0
.end method

.method private hyv(Ljava/lang/CharSequence;I)I
    .locals 6

    add-int/lit8 v0, p2, -0x1

    .line 3240
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0x565

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x0

    if-ne v1, v2, :cond_1

    if-le p2, v3, :cond_0

    add-int/lit8 v0, p2, -0x2

    .line 3243
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x581

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p2, -0x3

    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x582

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p2, -0x4

    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x578

    if-ne v0, v1, :cond_0

    add-int/lit8 p2, p2, -0x5

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    const/16 p2, 0x563

    if-ne p1, p2, :cond_0

    return v4

    :cond_0
    return v5

    .line 3247
    :cond_1
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x567

    if-ne v0, v1, :cond_3

    if-le p2, v4, :cond_2

    add-int/lit8 v0, p2, -0x2

    .line 3248
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x569

    if-ne v0, v1, :cond_2

    add-int/lit8 v0, p2, -0x3

    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x56b

    if-ne v0, v1, :cond_2

    sub-int/2addr p2, v3

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    const/16 p2, 0x574

    if-ne p1, p2, :cond_2

    const/4 p1, 0x2

    return p1

    :cond_2
    return v5

    :cond_3
    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v1, p2, -0x1

    if-lez p2, :cond_7

    .line 3255
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p2

    invoke-static {p2}, Lkl/ime/oh/UR;->hyv(C)Z

    move-result p2

    if-eqz p2, :cond_4

    return v0

    .line 3256
    :cond_4
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p2

    const/16 v2, 0x568

    if-ne p2, v2, :cond_5

    if-nez v5, :cond_5

    move v5, v0

    goto :goto_1

    .line 3257
    :cond_5
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p2

    const/16 v2, 0x20

    if-ne p2, v2, :cond_6

    const/4 p2, 0x1

    if-le v0, p2, :cond_6

    return v5

    :cond_6
    :goto_1
    add-int/lit8 v0, v0, 0x1

    move p2, v1

    goto :goto_0

    :cond_7
    return v5
.end method

.method private lis()V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lkl/ime/oh/I;->sc:Z

    .line 734
    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v2, "I.ps"

    invoke-virtual {v1, v2, v0}, Lkl/ime/oh/S;->g(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lkl/ime/oh/I;->ps:Z

    .line 735
    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v2, "I.AP"

    invoke-virtual {v1, v2, v0}, Lkl/ime/oh/S;->g(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lkl/ime/oh/I;->ap:Z

    .line 736
    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v2, "I.ac"

    invoke-virtual {v1, v2, v0}, Lkl/ime/oh/S;->g(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lkl/ime/oh/I;->ac:Z

    return-void
.end method

.method public static na(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x1

    .line 479
    aget-object v1, p1, v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_2

    .line 480
    array-length v3, p1

    if-lt v2, v3, :cond_1

    goto :goto_2

    :cond_1
    move v1, v2

    goto :goto_0

    :cond_2
    :goto_2
    return v1
.end method

.method private nc()C
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 3640
    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->getTextAfterCursor(II)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3641
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    :cond_0
    return v2
.end method

.method private static nf(D)Ljava/lang/String;
    .locals 3

    .line 1697
    new-instance v0, Ljava/util/Locale;

    const-string v1, "en"

    const-string v2, "US"

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Ljava/text/NumberFormat;->getInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v0

    const/4 v1, 0x3

    .line 1698
    invoke-virtual {v0, v1}, Ljava/text/NumberFormat;->setMaximumFractionDigits(I)V

    const/4 v1, 0x1

    .line 1699
    invoke-virtual {v0, v1}, Ljava/text/NumberFormat;->setMinimumFractionDigits(I)V

    const/4 v1, 0x0

    .line 1700
    invoke-virtual {v0, v1}, Ljava/text/NumberFormat;->setGroupingUsed(Z)V

    .line 1701
    invoke-virtual {v0, p0, p1}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private okd(ILandroid/view/KeyEvent;)Z
    .locals 10

    const/16 v0, 0x8f

    const/4 v1, 0x0

    if-le p1, v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    .line 2151
    invoke-direct {p0, p1, v0}, Lkl/ime/oh/I;->vk(IZ)Z

    move-result v2

    if-nez v2, :cond_1e

    const/4 v2, 0x4

    if-ne p1, v2, :cond_1

    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    .line 2152
    invoke-virtual {v2}, Lkl/ime/oh/V;->hb()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_6

    .line 2162
    :cond_1
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-boolean v2, v2, Lkl/ime/oh/S;->pk:Z

    if-eqz v2, :cond_3

    invoke-super {p0, p1, p2}, Landroid/inputmethodservice/InputMethodService;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v2, 0x1

    :goto_1
    if-nez v2, :cond_1d

    iget-object v3, p0, Lkl/ime/oh/I;->m:Lkl/ime/oh/MT;

    .line 2165
    invoke-virtual {v3, p1}, Lkl/ime/oh/MT;->kd(I)Z

    move-result v3

    if-eqz v3, :cond_4

    return v2

    .line 2168
    :cond_4
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v2

    .line 2178
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v3

    const/16 v4, 0x42

    const/16 v5, 0x16

    const/16 v6, 0x3e

    const/4 v7, 0x2

    const/16 v8, 0x43

    if-eqz v3, :cond_c

    const/4 v3, 0x7

    const/16 v9, 0x10

    .line 2179
    invoke-static {p1, v3, v9}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v3

    if-eqz v3, :cond_6

    add-int/lit8 p1, p1, -0x8

    if-gez p1, :cond_5

    const/16 p1, 0x9

    .line 2183
    :cond_5
    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object p2, p2, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    invoke-virtual {p2, p1}, Lkl/ime/oh/C$TE1;->mau(I)V

    return v0

    :cond_6
    const/16 v3, 0x15

    if-eq p1, v3, :cond_b

    if-eq p1, v5, :cond_a

    if-eq p1, v6, :cond_9

    const/16 v3, 0x45

    if-eq p1, v3, :cond_b

    const/16 v3, 0x51

    if-eq p1, v3, :cond_a

    if-eq p1, v4, :cond_8

    if-eq p1, v8, :cond_7

    goto :goto_2

    :cond_7
    const/4 v3, 0x3

    .line 2203
    invoke-direct {p0, v3}, Lkl/ime/oh/I;->bk(I)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 2204
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p2, p0, Lkl/ime/oh/I;->bk:[Ljava/lang/String;

    aget-object p2, p2, v3

    invoke-virtual {p1, p2}, Lkl/ime/oh/K;->gs(Ljava/lang/String;)V

    return v0

    .line 2196
    :cond_8
    invoke-direct {p0, v7}, Lkl/ime/oh/I;->bk(I)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 2197
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p2, p0, Lkl/ime/oh/I;->bk:[Ljava/lang/String;

    aget-object p2, p2, v7

    invoke-virtual {p1, p2}, Lkl/ime/oh/K;->gs(Ljava/lang/String;)V

    return v0

    .line 2189
    :cond_9
    invoke-direct {p0, v0}, Lkl/ime/oh/I;->bk(I)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 2190
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p2, p0, Lkl/ime/oh/I;->bk:[Ljava/lang/String;

    aget-object p2, p2, v0

    invoke-virtual {p1, p2}, Lkl/ime/oh/K;->gs(Ljava/lang/String;)V

    return v0

    .line 2214
    :cond_a
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    const/16 p2, -0xa

    invoke-virtual {p1, p2}, Lkl/ime/oh/C;->scr(I)V

    return v0

    .line 2210
    :cond_b
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Lkl/ime/oh/C;->scr(I)V

    return v0

    :cond_c
    :goto_2
    const/4 v3, 0x0

    if-eqz v2, :cond_11

    if-eq p1, v6, :cond_f

    if-eq p1, v8, :cond_d

    goto :goto_3

    .line 2233
    :cond_d
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-boolean v2, v2, Lkl/ime/oh/S;->tl:Z

    if-nez v2, :cond_e

    goto :goto_3

    .line 2238
    :cond_e
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p1, v0}, Lkl/ime/oh/LC;->s(I)V

    .line 2239
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p1}, Lkl/ime/oh/LC;->dn()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v3, v1}, Lkl/ime/oh/M;->noti(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Z)V

    return v0

    .line 2221
    :cond_f
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-boolean v2, v2, Lkl/ime/oh/S;->tk:Z

    if-nez v2, :cond_10

    goto :goto_3

    .line 2229
    :cond_10
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->t()V

    return v0

    .line 2243
    :cond_11
    :goto_3
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget v2, v2, Lkl/ime/oh/S;->lk:I

    if-ne p1, v2, :cond_12

    .line 2245
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p1, v0}, Lkl/ime/oh/LC;->s(I)V

    .line 2246
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p1}, Lkl/ime/oh/LC;->dn()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v3, v1}, Lkl/ime/oh/M;->noti(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Z)V

    return v0

    :cond_12
    const/16 v2, 0x3b

    if-eq p1, v2, :cond_1c

    const/16 v2, 0x3c

    if-eq p1, v2, :cond_1c

    if-eq p1, v4, :cond_1b

    if-eq p1, v8, :cond_1a

    packed-switch p1, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    iget-boolean p1, p0, Lkl/ime/oh/I;->p:Z

    if-eqz p1, :cond_13

    .line 2277
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p1, p1, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-virtual {p1}, Lkl/ime/oh/V$PV;->isShown()Z

    move-result p1

    if-eqz p1, :cond_13

    return v0

    :cond_13
    return v1

    :pswitch_1
    iget-boolean v2, p0, Lkl/ime/oh/I;->p:Z

    if-eqz v2, :cond_14

    .line 2293
    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v2, v2, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-virtual {v2}, Lkl/ime/oh/V$PV;->isShown()Z

    :cond_14
    :pswitch_2
    iget-boolean v2, p0, Lkl/ime/oh/I;->p:Z

    if-eqz v2, :cond_17

    .line 2302
    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v2, v2, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-virtual {v2}, Lkl/ime/oh/V$PV;->isShown()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 2304
    sget-object p2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p2, p2, Lkl/ime/oh/K;->ks:Lkl/ime/oh/K$KS;

    if-ne p1, v5, :cond_15

    const/4 v1, 0x1

    :cond_15
    invoke-virtual {p2, v1}, Lkl/ime/oh/K$KS;->mh(Z)Z

    move-result p2

    if-eqz p2, :cond_16

    return v0

    .line 2305
    :cond_16
    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p2, p1}, Lkl/ime/oh/C;->sc(I)V

    return v0

    .line 2312
    :cond_17
    :goto_4
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p1}, Lkl/ime/oh/K;->ss()V

    iget-object p1, p0, Lkl/ime/oh/I;->m:Lkl/ime/oh/MT;

    .line 2316
    invoke-virtual {p1, p2}, Lkl/ime/oh/MT;->guc(Landroid/view/KeyEvent;)C

    move-result p1

    iget-object v2, p0, Lkl/ime/oh/I;->m:Lkl/ime/oh/MT;

    .line 2318
    invoke-virtual {v2}, Lkl/ime/oh/MT;->alt()Z

    move-result v2

    if-nez v2, :cond_19

    const/16 v2, 0xff

    if-gt p1, v2, :cond_19

    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v2, v2, Lkl/ime/oh/L;->rk:Z

    if-nez v2, :cond_18

    goto :goto_5

    :cond_18
    :try_start_0
    iget-object v2, p0, Lkl/ime/oh/I;->hk:Lkl/ime/oh/HK;

    .line 2323
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getScanCode()I

    move-result p2

    iput p2, v2, Lkl/ime/oh/HK;->sc:I

    iget-object p2, p0, Lkl/ime/oh/I;->hk:Lkl/ime/oh/HK;

    .line 2324
    invoke-virtual {p2}, Lkl/ime/oh/HK;->g()C

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_19

    move p1, p2

    goto :goto_5

    :catchall_0
    move-exception p2

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p2}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 2328
    invoke-static {p2}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :cond_19
    :goto_5
    if-eqz p1, :cond_1d

    .line 2333
    sget-object p2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p2, p1}, Lkl/ime/oh/W;->ac(I)V

    .line 2334
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->n()V

    .line 2347
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->scv(Z)V

    .line 2348
    invoke-virtual {p0, p0}, Lkl/ime/oh/I;->p(Ljava/lang/Object;)V

    return v0

    .line 2266
    :cond_1a
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1, v7}, Lkl/ime/oh/W;->ac(I)V

    .line 2267
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->n()V

    .line 2268
    invoke-virtual {p0}, Lkl/ime/oh/I;->del()V

    return v0

    .line 2272
    :cond_1b
    invoke-virtual {p0}, Lkl/ime/oh/I;->etr()V

    :cond_1c
    return v0

    .line 2361
    :cond_1d
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc()V

    return v1

    .line 2155
    :cond_1e
    :goto_6
    invoke-direct {p0}, Lkl/ime/oh/I;->updateRingerMode()V

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method private osi(Landroid/view/inputmethod/EditorInfo;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/I;->pw:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->pw1:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->npl:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->pwn:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->nm:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->wb:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->im:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->em:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lkl/ime/oh/I;->sc:Z

    iget v2, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const v3, 0x1000000

    and-int/2addr v2, v3

    if-eqz v2, :p05_npl_done

    iput-boolean v1, p0, Lkl/ime/oh/I;->npl:Z

    :p05_npl_done
    iget v2, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit16 v2, v2, 0xfff

    const/16 v3, 0x12

    if-ne v2, v3, :p05_num_done

    iput-boolean v1, p0, Lkl/ime/oh/I;->pw1:Z

    iput-boolean v1, p0, Lkl/ime/oh/I;->pwn:Z

    iget-boolean v2, p0, Lkl/ime/oh/I;->pwp:Z

    if-nez v2, :p05_num_done

    iput-boolean v1, p0, Lkl/ime/oh/I;->pw:Z

    :p05_num_done

    .line 835
    iget v2, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit8 v2, v2, 0xf

    if-eq v2, v1, :cond_2

    const/4 p1, 0x2

    if-eq v2, p1, :cond_1

    const/4 p1, 0x3

    if-eq v2, p1, :cond_1

    const/4 p1, 0x4

    if-eq v2, p1, :cond_1

    iput-boolean v0, p0, Lkl/ime/oh/I;->sc:Z

    goto/16 :goto_1

    :cond_1
    iput-boolean v1, p0, Lkl/ime/oh/I;->nm:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->sc:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->ttc:Z

    .line 846
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Lkl/ime/oh/K;->gk(I)V

    goto/16 :goto_1

    .line 852
    :cond_2
    iget v2, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit16 v2, v2, 0xff0

    .line 853
    iget v3, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v3, 0x10

    if-eq v2, v3, :cond_8

    const/16 v3, 0x20

    if-eq v2, v3, :cond_7

    const/16 v3, 0x40

    if-eq v2, v3, :cond_6

    const/16 v3, 0x60

    if-eq v2, v3, :cond_8

    const/16 v3, 0x80

    if-eq v2, v3, :cond_4

    const/16 v3, 0x90

    if-eq v2, v3, :cond_4

    const/16 v3, 0xa0

    if-eq v2, v3, :cond_3

    const/16 v3, 0xe0

    if-eq v2, v3, :cond_4

    goto :goto_0

    :cond_3
    iput-boolean v1, p0, Lkl/ime/oh/I;->wb:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->ttc:Z

    goto :goto_0

    :cond_4
    iput-boolean v1, p0, Lkl/ime/oh/I;->pw1:Z

    iget-boolean v2, p0, Lkl/ime/oh/I;->pwp:Z

    if-eqz v2, :cond_5

    iput-boolean v0, p0, Lkl/ime/oh/I;->ap:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->ps:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->ac:Z

    goto :goto_0

    :cond_5
    iput-boolean v1, p0, Lkl/ime/oh/I;->pw:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->ap:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->ps:Z

    iput-boolean v0, p0, Lkl/ime/oh/I;->sc:Z

    .line 874
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0}, Lkl/ime/oh/K;->ulck()V

    goto :goto_0

    :cond_6
    iput-boolean v1, p0, Lkl/ime/oh/I;->im:Z

    goto :goto_0

    :cond_7
    iput-boolean v1, p0, Lkl/ime/oh/I;->em:Z

    :cond_8
    iput-boolean v0, p0, Lkl/ime/oh/I;->ap:Z

    .line 912
    :goto_0
    iget p1, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/high16 v0, 0x80000

    and-int/2addr p1, v0

    if-eqz p1, :cond_9

    .line 916
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean p1, p1, Lkl/ime/oh/L;->ml:Z

    if-nez p1, :cond_9

    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p1}, Lkl/ime/oh/LC;->as()Z

    move-result p1

    if-nez p1, :cond_9

    iget-boolean p1, p0, Lkl/ime/oh/I;->sc:Z

    iget-boolean v0, p0, Lkl/ime/oh/I;->as:Z

    and-int/2addr p1, v0

    iput-boolean p1, p0, Lkl/ime/oh/I;->sc:Z

    :cond_9
    :goto_1
    iget-boolean v2, p0, Lkl/ime/oh/I;->pwn:Z

    if-eqz v2, :pwpw_apply

    iget-boolean v2, p0, Lkl/ime/oh/I;->pwp:Z

    if-eqz v2, :pwpw_apply

    iget-boolean v2, p0, Lkl/ime/oh/I;->npl:Z

    if-nez v2, :pwpw_apply

    const/4 v2, 0x0

    iput-boolean v2, p0, Lkl/ime/oh/I;->ap:Z

    iput-boolean v2, p0, Lkl/ime/oh/I;->ps:Z

    iput-boolean v2, p0, Lkl/ime/oh/I;->ac:Z

    const/4 v2, 0x1

    iput-boolean v2, p0, Lkl/ime/oh/I;->sc:Z

    goto :p05_apply_done

    :pwpw_apply
    iget-boolean v2, p0, Lkl/ime/oh/I;->npl:Z

    iget-boolean v3, p0, Lkl/ime/oh/I;->pw:Z

    or-int/2addr v2, v3

    if-eqz v2, :p05_apply_done

    const/4 v2, 0x0

    iput-boolean v2, p0, Lkl/ime/oh/I;->ap:Z

    iput-boolean v2, p0, Lkl/ime/oh/I;->ps:Z

    iput-boolean v2, p0, Lkl/ime/oh/I;->sc:Z

    :p05_apply_done
    iget-boolean p1, p0, Lkl/ime/oh/I;->ttc:Z

    iget-boolean v0, p0, Lkl/ime/oh/I;->sc:Z

    and-int/2addr p1, v0

    iput-boolean p1, p0, Lkl/ime/oh/I;->ttc:Z

    return-void
.end method

.method private osi(Z)V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    .line 751
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0}, Lkl/ime/oh/C;->mrs1()V

    .line 752
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->ds()V

    .line 755
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->fg()V

    .line 757
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v1, 0x796d

    invoke-virtual {v0, v1}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "kl.myscript"

    .line 760
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->cpc(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lkl/ime/oh/TF;->xfc:Landroid/content/Context;

    .line 762
    :goto_0
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 768
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    .line 769
    invoke-direct {p0}, Lkl/ime/oh/I;->gdm()V

    .line 776
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->rs()V

    .line 777
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0}, Lkl/ime/oh/K;->ulck2()V

    .line 781
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->ls()V

    .line 782
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v0}, Lkl/ime/oh/L;->ls()V

    iget-boolean v0, p0, Lkl/ime/oh/I;->hko:Z

    if-nez v0, :cond_1

    .line 786
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v0

    .line 787
    invoke-direct {p0, v0}, Lkl/ime/oh/I;->osi(Landroid/view/inputmethod/EditorInfo;)V

    .line 788
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->ool(Landroid/view/inputmethod/EditorInfo;)V

    :cond_1
    iget-boolean v0, p0, Lkl/ime/oh/I;->hko:Z

    if-eqz v0, :cond_2

    .line 795
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->s()V

    .line 796
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    goto :goto_1

    .line 800
    :cond_2
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-boolean v0, v0, Lkl/ime/oh/S;->pk:Z

    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->scv(Z)V

    :goto_1
    if-nez p1, :cond_3

    goto :goto_2

    .line 802
    :cond_3
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {p1}, Lkl/ime/oh/L;->ul()V

    .line 803
    :goto_2
    invoke-virtual {p0}, Lkl/ime/oh/I;->us()V

    .line 808
    sget-object p1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    if-eqz p1, :cond_4

    sget-object p1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    invoke-virtual {p1}, Lkl/ime/oh/Suggest;->ttl()Z

    move-result p1

    if-nez p1, :cond_4

    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object p1, p1, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    if-eqz p1, :cond_5

    iget-boolean p1, p0, Lkl/ime/oh/I;->sud:Z

    if-eqz p1, :cond_5

    .line 810
    :cond_4
    invoke-virtual {p0}, Lkl/ime/oh/I;->ld()V

    .line 814
    :cond_5
    sget-object p1, Lkl/ime/oh/Old;->dicUt:Lkl/ime/oh/UText;

    invoke-virtual {p1, p0}, Lkl/ime/oh/UText;->init(Landroid/content/Context;)V

    .line 815
    invoke-virtual {p0}, Lkl/ime/oh/I;->ec()V

    return-void
.end method

.method private ous(IIIIII)V
    .locals 2

    const/4 p1, 0x1

    const/4 p3, 0x0

    const/4 v0, -0x1

    if-eq p6, v0, :cond_0

    if-gt p4, p6, :cond_0

    if-gt p5, p4, :cond_0

    const/4 p5, 0x1

    goto :goto_0

    :cond_0
    const/4 p5, 0x0

    :goto_0
    if-eqz p4, :cond_5

    if-nez p5, :cond_5

    iget-boolean p5, p0, Lkl/ime/oh/I;->ttc:Z

    if-nez p5, :cond_1

    goto :goto_1

    :cond_1
    iget-boolean v1, p0, Lkl/ime/oh/I;->p:Z

    if-eqz v1, :cond_4

    sub-int/2addr p2, p4

    if-eq p4, p6, :cond_3

    if-lt p2, v0, :cond_2

    if-le p2, p1, :cond_3

    .line 1470
    :cond_2
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->fg()V

    .line 1472
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 p2, 0x0

    iput-object p2, p1, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    iget-boolean p1, p0, Lkl/ime/oh/I;->ttc:Z

    if-eqz p1, :cond_6

    .line 1474
    invoke-virtual {p0, p3}, Lkl/ime/oh/I;->rct(Z)V

    goto :goto_2

    :cond_3
    if-eqz p5, :cond_6

    .line 1483
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc()V

    goto :goto_2

    .line 1503
    :cond_4
    invoke-direct {p0}, Lkl/ime/oh/I;->sp()Z

    move-result p1

    if-nez p1, :cond_6

    .line 1504
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc()V

    goto :goto_2

    .line 1439
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc()V

    :cond_6
    :goto_2
    return-void
.end method

.method private pd()Z
    .locals 1

    .line 4017
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 4019
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->isCJ()Z

    move-result v0

    if-nez v0, :cond_2

    sget-boolean v0, Lkl/ime/oh/Zh;->ty:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-boolean v0, Lkl/ime/oh/I;->crc:Z

    if-eqz v0, :cond_1

    .line 4026
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0}, Lkl/ime/oh/C;->df()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->cm(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 4028
    :cond_1
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc1()V

    goto :goto_1

    .line 4022
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc1()V

    const/4 v0, 0x1

    return v0

    :cond_3
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method private pdk()V
    .locals 9

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 2784
    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 2787
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lt v3, v1, :cond_5

    add-int/lit8 v4, v3, -0x2

    .line 2789
    invoke-interface {v0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v3, v5

    .line 2790
    invoke-interface {v0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    .line 2791
    sget-object v3, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v3, v3, Lkl/ime/oh/S;->mdr:Lkl/ime/oh/Mdr;

    invoke-virtual {v3, v4, v0}, Lkl/ime/oh/Mdr;->lkp(CC)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x3

    const/16 v7, 0x27

    if-eqz v3, :cond_1

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-ne v4, v7, :cond_0

    const/4 v1, 0x3

    .line 2794
    :cond_0
    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2795
    invoke-interface {v0, v3, v5}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    goto :goto_0

    .line 2798
    :cond_1
    invoke-static {v4, v0}, Lkl/ime/oh/AP;->pdk(CC)C

    move-result v3

    if-eqz v3, :cond_5

    iget-object v8, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-ne v4, v7, :cond_2

    const/4 v1, 0x3

    .line 2800
    :cond_2
    invoke-interface {v8, v1, v2}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    const/16 v1, 0x304

    const/16 v2, 0x306

    .line 2801
    invoke-static {v3, v1, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2802
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->skc(C)V

    .line 2803
    invoke-virtual {p0, v3}, Lkl/ime/oh/I;->skc(C)V

    goto :goto_0

    :cond_3
    if-ne v3, v5, :cond_4

    .line 2805
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->skc(C)V

    .line 2806
    invoke-virtual {p0, v4}, Lkl/ime/oh/I;->skc(C)V

    goto :goto_0

    .line 2808
    :cond_4
    invoke-virtual {p0, v3}, Lkl/ime/oh/I;->skc(C)V

    :cond_5
    :goto_0
    return-void
.end method

.method private performEditorAction(I)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 4009
    invoke-interface {v0, p1}, Landroid/view/inputmethod/InputConnection;->performEditorAction(I)Z

    return-void
.end method

.method private ppc()C
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 3267
    invoke-interface {v0, v2, v1}, Landroid/view/inputmethod/InputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3269
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_0

    add-int/lit8 v3, v1, -0x1

    .line 3271
    invoke-interface {v0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    iput-char v3, p0, Lkl/ime/oh/I;->pc:C

    sub-int/2addr v1, v2

    .line 3272
    invoke-interface {v0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    iput-char v0, p0, Lkl/ime/oh/I;->ppc:C

    :cond_0
    iget-char v0, p0, Lkl/ime/oh/I;->ppc:C

    return v0
.end method

.method private prwC(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    .line 3712
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;

    if-eqz v1, :cond_0

    .line 3714
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 3716
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method private static rp(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const/16 v0, 0x25

    .line 1708
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 1710
    invoke-static {p0, v0}, Lkl/ime/oh/I;->fpm(Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v1, :cond_1

    add-int/lit8 v1, v0, -0x1

    if-ge v2, v1, :cond_1

    .line 1712
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x2b

    if-eq v1, v3, :cond_0

    const v3, 0xff0d

    if-eq v1, v3, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v3, v0, 0x1

    .line 1716
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    .line 1718
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1719
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "*(100"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")/100"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1721
    invoke-static {p0}, Lkl/ime/oh/I;->rp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const-string v0, "%"

    const-string v1, "/100"

    .line 1725
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private scr(Ljava/lang/CharSequence;)V
    .locals 3

    .line 4453
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc()V

    .line 4454
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v1, p0, Lkl/ime/oh/I;->calc:[Ljava/lang/String;

    iput-object v1, v0, Lkl/ime/oh/C;->zhnw:[Ljava/lang/String;

    iget-object v0, p0, Lkl/ime/oh/I;->calc:[Ljava/lang/String;

    .line 4455
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v0, p0, Lkl/ime/oh/I;->calc:[Ljava/lang/String;

    .line 4456
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u200b\u200c\u2190"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    iget-object p1, p0, Lkl/ime/oh/I;->calc:[Ljava/lang/String;

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 4457
    aput-object v1, p1, v0

    return-void
.end method

.method private sct()V
    .locals 3

    .line 2923
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->ns()Z

    move-result v0

    .line 2924
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1}, Lkl/ime/oh/LC;->as()Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->ml()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    iget-boolean v2, p0, Lkl/ime/oh/I;->sc:Z

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lkl/ime/oh/I;->p:Z

    if-nez v2, :cond_3

    :cond_2
    if-eqz v1, :cond_4

    :cond_3
    if-eqz v0, :cond_4

    .line 2929
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->gac()Ljava/lang/String;

    move-result-object v0

    .line 2931
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->sct(Ljava/lang/CharSequence;)V

    :cond_4
    iget-boolean v0, p0, Lkl/ime/oh/I;->p:Z

    if-nez v0, :cond_6

    if-eqz v1, :cond_5

    goto :goto_2

    .line 2942
    :cond_5
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0}, Lkl/ime/oh/C;->rs()V

    goto :goto_3

    :cond_6
    :goto_2
    iget-object v0, p0, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;

    .line 2940
    invoke-virtual {v0}, Lkl/ime/oh/I$T;->p1()V

    :goto_3
    return-void
.end method

.method static slp()V
    .locals 2

    sget-wide v0, Lkl/ime/oh/I;->slp:J

    .line 453
    invoke-static {v0, v1}, Lkl/ime/oh/I;->slp(J)V

    return-void
.end method

.method static slp(J)V
    .locals 0

    .line 459
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private sp()Z
    .locals 4

    .line 4539
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->ns()Z

    move-result v0

    .line 4540
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1}, Lkl/ime/oh/LC;->as()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lkl/ime/oh/I;->nm:Z

    if-eqz v1, :cond_1

    :cond_0
    if-nez v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iget-boolean v1, p0, Lkl/ime/oh/I;->sc:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lkl/ime/oh/I;->p:Z

    if-nez v1, :cond_4

    :cond_3
    if-eqz v0, :cond_5

    :cond_4
    const/4 v2, 0x1

    :cond_5
    return v2
.end method

.method private ss0()V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/I;->ss:Landroid/hardware/SensorEventListener;

    if-eqz v0, :cond_0

    .line 5379
    move-object v0, p0

    const-string v1, "sensor"

    .line 5380
    invoke-virtual {v0, v1}, Lkl/ime/oh/I;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lkl/ime/oh/I;->ss:Landroid/hardware/SensorEventListener;

    .line 5381
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/I;->ss:Landroid/hardware/SensorEventListener;

    :cond_0
    return-void
.end method

.method private ss1()V
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/I;->ss:Landroid/hardware/SensorEventListener;

    if-eqz v0, :cond_0

    return-void

    .line 5389
    :cond_0
    new-instance v0, Lkl/ime/oh/I$3;

    invoke-direct {v0, p0}, Lkl/ime/oh/I$3;-><init>(Lkl/ime/oh/I;)V

    iput-object v0, p0, Lkl/ime/oh/I;->ss:Landroid/hardware/SensorEventListener;

    .line 5428
    move-object v0, p0

    const-string v1, "sensor"

    .line 5429
    invoke-virtual {v0, v1}, Lkl/ime/oh/I;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lkl/ime/oh/I;->ss:Landroid/hardware/SensorEventListener;

    const/4 v2, 0x1

    .line 5430
    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method

.method private test(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 6

    .line 4430
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4431
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 4433
    :goto_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ge v2, v4, :cond_1

    .line 4434
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v4

    add-int/lit8 v4, v4, -0x60

    const-string v5, ","

    if-lez v2, :cond_0

    sub-int v3, v4, v3

    .line 4438
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 4439
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4442
    :cond_0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 4443
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    move v3, v4

    goto :goto_0

    :cond_1
    const-string p1, " | "

    .line 4447
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4448
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    return-object v0
.end method

.method private trf(Ljava/lang/String;Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_7

    .line 1220
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v0, 0x0

    .line 1223
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x20

    const-string v3, ""

    if-ne v1, v2, :cond_1

    const-string v1, " "

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    if-ne v1, v3, :cond_2

    goto :goto_1

    .line 1226
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1227
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    return-void

    :cond_3
    :goto_1
    const/4 v2, 0x5

    .line 1233
    invoke-direct {p0, v2}, Lkl/ime/oh/I;->bk(I)Z

    move-result v4

    if-eqz v4, :cond_6

    iget-object v4, p0, Lkl/ime/oh/I;->bk:[Ljava/lang/String;

    .line 1234
    aget-object v2, v4, v2

    const-string v4, "\u0000"

    .line 1235
    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    .line 1236
    :goto_2
    array-length v5, v2

    if-ge v4, v5, :cond_6

    .line 1237
    aget-object v5, v2, v4

    .line 1238
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_5

    .line 1239
    invoke-virtual {v5, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    shr-int/lit8 v6, v5, 0x8

    const/16 v7, 0xe3

    if-ne v6, v7, :cond_4

    .line 1242
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1243
    invoke-static {v5, p1, v6}, Lkl/ime/oh/TT;->tt(CLjava/lang/CharSequence;Ljava/lang/StringBuilder;)V

    .line 1244
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1246
    :cond_4
    invoke-static {v5}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 1279
    :cond_6
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p1, p2}, Lkl/ime/oh/C;->s(Ljava/util/List;)V

    :cond_7
    :goto_4
    return-void
.end method

.method private updateRingerMode()V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/I;->mAudioManager:Landroid/media/AudioManager;

    if-nez v0, :cond_0

    const-string v0, "audio"

    .line 1970
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lkl/ime/oh/I;->mAudioManager:Landroid/media/AudioManager;

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/I;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v0, :cond_2

    .line 1973
    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lkl/ime/oh/I;->mSilentMode:Z

    :cond_2
    return-void
.end method

.method private vk(IZ)Z
    .locals 2

    const/16 v0, 0x18

    const/4 v1, 0x0

    if-eq p1, v0, :cond_1

    const/16 v0, 0x19

    if-eq p1, v0, :cond_0

    return v1

    :cond_0
    iput-boolean p2, p0, Lkl/ime/oh/I;->vdd:Z

    goto :goto_0

    :cond_1
    iput-boolean p2, p0, Lkl/ime/oh/I;->vud:Z

    :goto_0
    iget-boolean p1, p0, Lkl/ime/oh/I;->vud:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lkl/ime/oh/I;->vdd:Z

    if-eqz p1, :cond_3

    const/4 p1, 0x4

    .line 2408
    invoke-direct {p0, p1}, Lkl/ime/oh/I;->bk(I)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 2409
    sget-object p2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v1, p0, Lkl/ime/oh/I;->bk:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-virtual {p2, p1}, Lkl/ime/oh/K;->gs(Ljava/lang/String;)V

    :cond_2
    return v0

    :cond_3
    if-eqz p2, :cond_5

    .line 2414
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-boolean p1, p1, Lkl/ime/oh/S;->vk:Z

    if-eqz p1, :cond_5

    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz p1, :cond_5

    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->is()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-boolean p1, p0, Lkl/ime/oh/I;->vud:Z

    if-eqz p1, :cond_4

    const/16 p1, 0x15

    goto :goto_1

    :cond_4
    const/16 p1, 0x16

    .line 2417
    :goto_1
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->sdu(I)V

    return v0

    :cond_5
    return v1
.end method


# virtual methods
.method public addWordToDictionary(Ljava/lang/CharSequence;Z)V
    .locals 3

    iget-boolean v0, p0, Lkl/ime/oh/I;->npl:Z

    if-nez v0, :p05_no_learn

    iget-boolean v0, p0, Lkl/ime/oh/I;->pw1:Z

    if-eqz v0, :p05_learn_ok

    :p05_no_learn
    return-void

    :p05_learn_ok

    if-eqz p1, :cond_7

    const/4 v0, 0x0

    .line 3737
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x200b

    if-ne v0, v1, :cond_0

    goto :goto_2

    .line 3742
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 3745
    sget-object v0, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    .line 3746
    sget-object v0, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    invoke-virtual {v0, p1}, Lkl/ime/oh/BinaryDictionary;->getFreq(Ljava/lang/CharSequence;)I

    move-result v0

    if-gt v0, v1, :cond_2

    .line 3748
    sget-object v0, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lkl/ime/oh/BinaryDictionary;->getFreq(Ljava/lang/CharSequence;)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :cond_2
    :goto_0
    const/4 v2, 0x1

    if-eqz p2, :cond_5

    if-ne v0, v2, :cond_3

    const/16 v1, 0x63

    goto :goto_1

    :cond_3
    if-gt v0, v1, :cond_4

    const/16 v1, 0x64

    goto :goto_1

    :cond_4
    add-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, v0, 0x1

    goto :goto_1

    :cond_5
    if-lt v0, v2, :cond_6

    goto :goto_2

    :cond_6
    const/4 v1, 0x1

    .line 3791
    :goto_1
    sget-object p2, Lkl/ime/oh/Old;->dicU:Lkl/ime/oh/UserDictionary;

    if-eqz p2, :cond_7

    invoke-virtual {p2, p1, v1}, Lkl/ime/oh/UserDictionary;->addWord(Ljava/lang/String;I)V

    iget-object p1, p0, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;

    .line 3792
    invoke-virtual {p1}, Lkl/ime/oh/I$T;->p1()V

    :cond_7
    :goto_2
    return-void
.end method

.method cf(Z)V
    .locals 7

    iget-object v0, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    const-string v1, "klye.hanwriting"

    .line 4794
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4795
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v1, 0x5950687a

    invoke-virtual {v0, v1}, Lkl/ime/oh/LC;->snl(I)V

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    const-string v1, "klye.plugin."

    .line 4797
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    .line 4810
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->lf(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    .line 4811
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 4812
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "len="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    .line 4813
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "12="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    const/16 v3, 0xc

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    .line 4814
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "13="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    const/16 v5, 0xd

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    .line 4815
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    add-int/lit8 v6, v0, -0x2

    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    .line 4816
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    iget-object v1, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    .line 4817
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    iget-object v2, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    sput v1, Lkl/ime/oh/TF;->pn:I

    iget-object v1, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    .line 4818
    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    iget-object v2, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    .line 4819
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    const/16 v3, 0xe

    if-le v0, v3, :cond_1

    .line 4821
    sget v0, Lkl/ime/oh/TF;->pn:I

    shl-int/lit8 v3, v1, 0x10

    shl-int/lit8 v2, v2, 0x18

    or-int/2addr v2, v3

    or-int/2addr v0, v2

    sput v0, Lkl/ime/oh/TF;->pn:I

    :cond_1
    if-eqz p1, :cond_2

    .line 4823
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p1}, Lkl/ime/oh/LC;->me()I

    move-result p1

    sget v0, Lkl/ime/oh/TF;->pn:I

    if-eq p1, v0, :cond_2

    const/16 p1, 0x39

    if-eq v1, p1, :cond_2

    .line 4824
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    sget v0, Lkl/ime/oh/TF;->pn:I

    invoke-virtual {p1, v0}, Lkl/ime/oh/LC;->snl(I)V

    :cond_2
    return-void
.end method

.method public cic()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 5463
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method cm(Ljava/lang/CharSequence;)V
    .locals 1

    if-nez p1, :cond_0

    iget-object p1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 3819
    invoke-virtual {p1}, Lkl/ime/oh/UD;->fc()V

    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3822
    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->finishComposingText()Z

    goto :goto_0

    .line 3825
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 3826
    invoke-direct {p0, p1, v0}, Lkl/ime/oh/I;->cm1(Ljava/lang/CharSequence;I)V

    .line 3828
    :cond_1
    :goto_0
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p1}, Lkl/ime/oh/C;->rs1()V

    const/4 p1, 0x1

    .line 3829
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->ous(I)V

    .line 3832
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->rs()V

    return-void
.end method

.method public cm()Z
    .locals 4

    const-string v0, "k.mk.m.s"

    const-string v1, "k.mk.m.b"

    const-string v2, "k.mk.m.p"

    const-string v3, "k.mk.m.g"

    .line 5249
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    .line 5250
    aget-object v3, v0, v2

    .line 5251
    invoke-virtual {p0, v3}, Lkl/ime/oh/I;->cpc(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method cm2(Ljava/lang/CharSequence;)V
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 3961
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 3963
    invoke-virtual {v1, p1}, Lkl/ime/oh/UD;->cmt(Ljava/lang/CharSequence;)V

    .line 3965
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v1}, Lkl/ime/oh/C;->rs()V

    iget-char v1, p0, Lkl/ime/oh/I;->pc:C

    iput-char v1, p0, Lkl/ime/oh/I;->ppc:C

    .line 3967
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    iput-char p1, p0, Lkl/ime/oh/I;->pc:C

    .line 3971
    :cond_0
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->ous(I)V

    .line 3973
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->rs()V

    return-void
.end method

.method public cmt(Ljava/lang/CharSequence;)V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/4 v1, 0x1

    .line 5693
    invoke-interface {v0, p1, v1}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    return-void
.end method

.method cmw(C)V
    .locals 10

    .line 3047
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->ns()Z

    .line 3062
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0}, Lkl/ime/oh/C;->pe()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0}, Lkl/ime/oh/C;->df()Ljava/lang/CharSequence;

    move-result-object v0

    .line 3064
    :goto_0
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v2, v2, Lkl/ime/oh/L;->zt:I

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_1

    if-eqz v0, :cond_1

    .line 3072
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-interface {v0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lkl/ime/oh/H;->isH(C)Z

    move-result v1

    invoke-virtual {p0, v0, p1, v1}, Lkl/ime/oh/I;->zhps(Ljava/lang/CharSequence;IZ)Z

    return-void

    .line 3076
    :cond_1
    sget-object v2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v2, v2, Lkl/ime/oh/C;->zhnw:[Ljava/lang/String;

    const/4 v5, 0x1

    const/16 v6, 0x20

    if-eqz v2, :cond_3

    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v2}, Lkl/ime/oh/K;->uc()Z

    move-result v2

    if-nez v2, :cond_3

    .line 3077
    sget-object v2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v2, v2, Lkl/ime/oh/C;->zhnw:[Ljava/lang/String;

    iget-object v7, p0, Lkl/ime/oh/I;->calc:[Ljava/lang/String;

    if-eq v2, v7, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 3078
    sget-object v7, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iput-object v1, v7, Lkl/ime/oh/C;->zhnw:[Ljava/lang/String;

    .line 3079
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    if-ne p1, v6, :cond_3

    .line 3080
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    .line 3093
    :cond_3
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v2, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v7, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v2, v7, :cond_7

    if-ne p1, v6, :cond_4

    .line 3094
    sget-boolean v2, Lkl/ime/oh/Ja;->as:Z

    if-eqz v2, :cond_4

    if-eqz v0, :cond_4

    .line 3095
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->cm(Ljava/lang/CharSequence;)V

    .line 3096
    sget-object p1, Lkl/ime/oh/Old;->dicJa:Lkl/ime/oh/CC;

    invoke-virtual {p1, v0}, Lkl/ime/oh/CC;->learnWord(Ljava/lang/CharSequence;)V

    return-void

    :cond_4
    if-ne p1, v6, :cond_6

    .line 3100
    sget-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v2}, Lkl/ime/oh/W;->size()I

    move-result v2

    if-eqz v2, :cond_6

    sget-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 3102
    invoke-virtual {v2}, Lkl/ime/oh/W;->c1()C

    move-result v2

    const/16 v7, 0xa

    if-ge v2, v7, :cond_5

    goto :goto_2

    .line 3104
    :cond_5
    sget-boolean v2, Lkl/ime/oh/Ja;->as:Z

    if-nez v2, :cond_7

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->gac()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_6
    :goto_2
    move-object v0, v1

    .line 3116
    :cond_7
    :goto_3
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->cm(Ljava/lang/CharSequence;)V

    if-eq p1, v6, :cond_8

    .line 3119
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    .line 3123
    :cond_8
    sget-object v2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v2}, Lkl/ime/oh/LC;->nsp()Z

    move-result v2

    if-eqz v2, :cond_9

    iget-boolean v2, p0, Lkl/ime/oh/I;->ac:Z

    if-eqz v2, :cond_9

    const/4 v2, 0x1

    goto :goto_4

    :cond_9
    const/4 v2, 0x0

    :goto_4
    if-ne p1, v6, :cond_a

    if-eqz v2, :cond_a

    if-nez v0, :cond_16

    .line 3134
    :cond_a
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v0, v0, Lkl/ime/oh/K;->eMC:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lkl/ime/oh/I;->sp2_:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b

    if-ne p1, v6, :cond_b

    const/4 v0, 0x1

    goto :goto_5

    :cond_b
    const/4 v0, 0x0

    :goto_5
    iget-boolean v7, p0, Lkl/ime/oh/I;->ap:Z

    if-eqz v7, :cond_c

    if-ne p1, v6, :cond_d

    :cond_c
    if-eqz v0, :cond_e

    :cond_d
    const/4 v7, 0x1

    goto :goto_6

    :cond_e
    const/4 v7, 0x0

    .line 3142
    :goto_6
    invoke-direct {p0, p1}, Lkl/ime/oh/I;->fw(C)C

    move-result p1

    .line 3146
    invoke-direct {p0}, Lkl/ime/oh/I;->ppc()C

    move-result v8

    iget-char v9, p0, Lkl/ime/oh/I;->hyp:C

    if-eqz v9, :cond_10

    iput-char v4, p0, Lkl/ime/oh/I;->hyp:C

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/16 v2, 0x64

    .line 3151
    invoke-interface {v0, v2, v4}, Landroid/view/inputmethod/InputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3153
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_14

    .line 3155
    invoke-direct {p0, v0, v2}, Lkl/ime/oh/I;->hyv(Ljava/lang/CharSequence;I)I

    move-result v3

    if-lez v3, :cond_14

    iget-object v5, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3157
    invoke-interface {v5, v3, v4}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    .line 3160
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->sendKeyChar(C)V

    sub-int v3, v2, v3

    .line 3161
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 3163
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->cmt(Ljava/lang/CharSequence;)V

    .line 3164
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->fg()V

    iget-char v0, p0, Lkl/ime/oh/I;->pc:C

    if-eq v0, v6, :cond_f

    .line 3168
    invoke-virtual {p0, v6}, Lkl/ime/oh/I;->skc(C)V

    goto :goto_7

    :cond_f
    move v6, p1

    :goto_7
    iput-object v1, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    iget-char p1, p0, Lkl/ime/oh/I;->pc:C

    iput-char p1, p0, Lkl/ime/oh/I;->ppc:C

    iput-char v6, p0, Lkl/ime/oh/I;->pc:C

    .line 3174
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p1}, Lkl/ime/oh/C;->rs()V

    return-void

    :cond_10
    if-eqz v7, :cond_14

    .line 3181
    invoke-static {p1}, Lkl/ime/oh/UR;->ias(C)Z

    move-result v1

    if-eqz v1, :cond_14

    if-nez v2, :cond_14

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    .line 3182
    invoke-virtual {v1}, Lkl/ime/oh/K;->num()Z

    move-result v1

    if-nez v1, :cond_14

    iget-char v1, p0, Lkl/ime/oh/I;->pc:C

    .line 3183
    invoke-static {v1}, Lkl/ime/oh/UR;->n(I)Z

    move-result v1

    if-nez v1, :cond_14

    .line 3186
    invoke-static {p1}, Lkl/ime/oh/UR;->ss(I)Z

    move-result v1

    if-nez v1, :cond_14

    iget-char v1, p0, Lkl/ime/oh/I;->pc:C

    if-ne v1, v6, :cond_13

    if-eqz v0, :cond_12

    iget-object p1, p0, Lkl/ime/oh/I;->sp2_:Ljava/lang/String;

    .line 3193
    invoke-virtual {p1, v8}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-eq p1, v3, :cond_11

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3196
    invoke-interface {v0, v5, v4}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    :cond_11
    add-int/2addr p1, v5

    iget-object v0, p0, Lkl/ime/oh/I;->sp2_:Ljava/lang/String;

    .line 3201
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/2addr p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    :cond_12
    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3210
    invoke-interface {v0, v5, v4}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    :cond_13
    if-eq p1, v6, :cond_15

    .line 3215
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->skc(C)V

    goto :goto_8

    :cond_14
    move v6, p1

    .line 3224
    :cond_15
    :goto_8
    invoke-virtual {p0, v6}, Lkl/ime/oh/I;->skc(C)V

    .line 3225
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p1}, Lkl/ime/oh/C;->rs()V

    .line 3227
    invoke-virtual {p0}, Lkl/ime/oh/I;->us()V

    :cond_16
    return-void
.end method

.method public cp()V
    .locals 1

    .line 5492
    invoke-virtual {p0}, Lkl/ime/oh/I;->gst()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 5493
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x1020021

    .line 5498
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->pcma(I)V

    goto :goto_1

    :cond_1
    :goto_0
    const v0, 0x102001f

    .line 5494
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->pcma(I)V

    iget-object v0, p0, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;

    .line 5496
    invoke-virtual {v0}, Lkl/ime/oh/I$T;->ca1()V

    :goto_1
    return-void
.end method

.method public cpc(Ljava/lang/String;)Landroid/content/Context;
    .locals 0

    .line 699
    invoke-static {p0, p1}, Lkl/ime/oh/I;->cpc(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;

    move-result-object p1

    return-object p1
.end method

.method public cut()V
    .locals 1

    .line 5481
    invoke-virtual {p0}, Lkl/ime/oh/I;->gst()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 5482
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 5486
    invoke-virtual {v0}, Lkl/ime/oh/UD;->ds()V

    const v0, 0x1020020

    .line 5487
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->pcma(I)V

    goto :goto_1

    :cond_1
    :goto_0
    const v0, 0x102001f

    .line 5483
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->pcma(I)V

    :goto_1
    return-void
.end method

.method public del()V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 4600
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/I;->ous:I

    .line 4605
    :try_start_0
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->cs()V

    .line 4606
    invoke-static {}, Lkl/ime/oh/M;->hw()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    invoke-virtual {v1}, Lkl/ime/oh/H;->del()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 4653
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    return-void

    .line 4611
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lkl/ime/oh/I;->sp()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean v1, v1, Lkl/ime/oh/C;->emj:Z

    if-nez v1, :cond_3

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-byte v1, v1, Lkl/ime/oh/K$TE1;->d:B

    if-nez v1, :cond_3

    .line 4612
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->ns()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4616
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->size()I

    move-result v0

    if-ge v0, v2, :cond_1

    .line 4617
    invoke-virtual {p0}, Lkl/ime/oh/I;->rd()V

    iget-char v0, p0, Lkl/ime/oh/I;->ppc:C

    iput-char v0, p0, Lkl/ime/oh/I;->pc:C

    goto :goto_0

    .line 4622
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->cs()V

    .line 4623
    invoke-direct {p0}, Lkl/ime/oh/I;->sct()V

    goto :goto_0

    .line 4631
    :cond_2
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->rs()V

    .line 4632
    invoke-direct {p0}, Lkl/ime/oh/I;->sct()V

    goto :goto_0

    :cond_3
    iget-boolean v1, p0, Lkl/ime/oh/I;->pw:Z

    if-nez v1, :cond_4

    .line 4642
    invoke-virtual {p0}, Lkl/ime/oh/I;->sdel()V

    goto :goto_0

    :cond_4
    iget-object v1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 4648
    invoke-interface {v1, v2, v0}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 4653
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 4658
    throw v0
.end method

.method public del2()V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 4549
    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    iget-object v0, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;

    iput-object v0, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;

    return-void
.end method

.method public dw()V
    .locals 2

    .line 5184
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc()V

    .line 5185
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->nsp()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->rctd(Z)B

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_1

    .line 5187
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/I;->sdel()V

    :cond_1
    return-void
.end method

.method ec()V
    .locals 1

    .line 4969
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean v0, v0, Lkl/ime/oh/C;->ios:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/I;->ec:Landroid/content/res/AssetManager;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/I;->ec:Landroid/content/res/AssetManager;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/I;->ec:Landroid/content/res/AssetManager;

    if-nez v0, :cond_1

    const-string v0, "kl.emjdec"

    .line 4971
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->cpc(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4976
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/I;->ec:Landroid/content/res/AssetManager;

    :cond_1
    :goto_0
    return-void
.end method

.method public ela()Z
    .locals 1

    .line 5654
    sget-boolean v0, Lkl/ime/oh/AP;->seq:Z

    if-eqz v0, :cond_0

    iget-char v0, p0, Lkl/ime/oh/I;->pc:C

    invoke-static {v0}, Lkl/ime/oh/AP;->ela(C)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-char v0, p0, Lkl/ime/oh/I;->pc:C

    if-nez v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method etr()V
    .locals 4

    const/4 v0, 0x0

    .line 3982
    :try_start_0
    invoke-static {}, Lkl/ime/oh/M;->hwok()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    invoke-virtual {v1}, Lkl/ime/oh/H;->isw()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3983
    sget-object v1, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    invoke-virtual {v1}, Lkl/ime/oh/H;->process()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4002
    :goto_0
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    iput-boolean v0, p0, Lkl/ime/oh/I;->isp:Z

    return-void

    .line 3986
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v1

    .line 3987
    iget v2, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v3, 0x40000000    # 2.0f

    and-int/2addr v2, v3

    if-eqz v2, :cond_2

    .line 3989
    invoke-direct {p0}, Lkl/ime/oh/I;->pd()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iput-char v0, p0, Lkl/ime/oh/I;->pc:C

    iput-char v0, p0, Lkl/ime/oh/I;->ppc:C

    .line 3993
    invoke-direct {p0}, Lkl/ime/oh/I;->cr()V

    goto :goto_1

    .line 3994
    :cond_2
    iget-object v2, v1, Landroid/view/inputmethod/EditorInfo;->actionLabel:Ljava/lang/CharSequence;

    if-eqz v2, :cond_3

    .line 3995
    iget v1, v1, Landroid/view/inputmethod/EditorInfo;->actionId:I

    invoke-direct {p0, v1}, Lkl/ime/oh/I;->performEditorAction(I)V

    goto :goto_1

    .line 3997
    :cond_3
    invoke-direct {p0}, Lkl/ime/oh/I;->pd()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_0

    .line 3998
    :cond_4
    iget v1, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    and-int/lit16 v1, v1, 0xff

    invoke-direct {p0, v1}, Lkl/ime/oh/I;->performEditorAction(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 4002
    :goto_1
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    iput-boolean v0, p0, Lkl/ime/oh/I;->isp:Z

    return-void

    :catchall_0
    move-exception v1

    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    iput-boolean v0, p0, Lkl/ime/oh/I;->isp:Z

    .line 4005
    throw v1
.end method

.method fc()V
    .locals 1

    const/4 v0, 0x1

    .line 2567
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->ous(I)V

    iget-object v0, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 2568
    invoke-virtual {v0}, Lkl/ime/oh/UD;->fc()V

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-eqz v0, :cond_0

    .line 2570
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->finishComposingText()Z

    .line 2572
    :cond_0
    invoke-direct {p0}, Lkl/ime/oh/I;->fcc()V

    .line 2573
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    return-void
.end method

.method fc1()V
    .locals 1

    iget-boolean v0, p0, Lkl/ime/oh/I;->isas:Z

    if-nez v0, :cond_0

    .line 2532
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->nsp()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    .line 2533
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->ous(I)V

    .line 2534
    :cond_1
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc()V

    return-void
.end method

.method fc2()V
    .locals 1

    iget-boolean v0, p0, Lkl/ime/oh/I;->isas:Z

    if-nez v0, :cond_0

    .line 2543
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->nsp()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    .line 2544
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->ous(I)V

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 2545
    invoke-virtual {v0}, Lkl/ime/oh/UD;->fc()V

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-eqz v0, :cond_2

    .line 2547
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->finishComposingText()Z

    .line 2549
    :cond_2
    invoke-direct {p0}, Lkl/ime/oh/I;->fcc()V

    return-void
.end method

.method fctest()V
    .locals 1

    const/4 v0, 0x1

    .line 2592
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->ous(I)V

    const/16 v0, 0x20

    .line 2594
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->cmw(C)V

    .line 2595
    invoke-direct {p0}, Lkl/ime/oh/I;->fcc()V

    return-void
.end method

.method public fs()V
    .locals 3

    .line 5447
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v0

    iget-boolean v1, p0, Lkl/ime/oh/I;->wb:Z

    if-nez v1, :cond_1

    if-eqz v0, :cond_0

    .line 5449
    iget v0, v0, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v1, 0x10000000

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lkl/ime/oh/I;->fs:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lkl/ime/oh/I;->fs:Z

    .line 5451
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v1}, Lkl/ime/oh/V;->fsk()Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, p0, Lkl/ime/oh/I;->fs:Z

    invoke-virtual {v0, v1, v2}, Lkl/ime/oh/S;->s(Ljava/lang/String;Z)V

    .line 5452
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->updateFullscreenMode()V

    :cond_1
    return-void
.end method

.method public gml()Z
    .locals 1

    iget-boolean v0, p0, Lkl/ime/oh/I;->gml:Z

    if-eqz v0, :cond_0

    .line 5697
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->ns()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public gs(I)Ljava/lang/String;
    .locals 1

    .line 5099
    invoke-virtual {p0}, Lkl/ime/oh/I;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method gst()Ljava/lang/CharSequence;
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-nez v0, :p13_gst_ok

    const/4 v0, 0x0

    return-object v0

    :p13_gst_ok
    const/4 v1, 0x0

    .line 1175
    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->getSelectedText(I)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public ld()V
    .locals 8

    const-string v0, "raw"

    .line 580
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    .line 581
    invoke-direct {p0}, Lkl/ime/oh/I;->sp()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v1, v1, Lkl/ime/oh/K;->sm:Z

    if-nez v1, :cond_0

    return-void

    .line 584
    :cond_0
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1}, Lkl/ime/oh/LC;->ts0()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lkl/ime/oh/I;->ul:Ljava/lang/String;

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 590
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lkl/ime/oh/I;->ul2:Ljava/lang/String;

    const/4 v1, 0x0

    .line 592
    sput-object v1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    .line 593
    sget-object v2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v4, 0x7069

    invoke-virtual {v2, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 597
    :cond_1
    :try_start_0
    sget-object v2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v2}, Lkl/ime/oh/LC;->pn()Ljava/lang/String;

    move-result-object v2

    .line 598
    sget-object v4, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v4, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v5, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    const/4 v6, -0x1

    if-ne v4, v5, :cond_2

    .line 599
    invoke-static {p0}, Lkl/ime/oh/Old;->dicJa(Landroid/content/Context;)V

    goto :goto_1

    .line 603
    :cond_2
    sput-object v1, Lkl/ime/oh/Old;->dicJa:Lkl/ime/oh/CC;

    .line 604
    sget-object v4, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v4}, Lkl/ime/oh/LC;->zt()I

    move-result v4

    if-eq v4, v6, :cond_6

    .line 605
    sget-object v4, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    if-nez v4, :cond_3

    .line 606
    new-instance v4, Lkl/ime/oh/H;

    invoke-direct {v4}, Lkl/ime/oh/H;-><init>()V

    sput-object v4, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    .line 607
    :cond_3
    sget-object v4, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v4}, Lkl/ime/oh/LC;->phw()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 608
    sget-object v2, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    invoke-virtual {v2}, Lkl/ime/oh/H;->setV()V

    move-object v2, v1

    goto :goto_0

    :cond_4
    iget-boolean v4, p0, Lkl/ime/oh/I;->pr:Z

    if-eqz v4, :cond_5

    .line 613
    sget-object v4, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    invoke-virtual {v4}, Lkl/ime/oh/H;->loadHW()Z

    .line 615
    :cond_5
    :goto_0
    sget-object v4, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    invoke-virtual {v4}, Lkl/ime/oh/H;->zhFlag()V

    :cond_6
    :goto_1
    if-eqz v2, :cond_d

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    aput-object v2, v5, v3

    invoke-static {p0, v5}, Lkl/ime/go/GOKSettingsUI;->resolvePluginContext(Lkl/ime/oh/I;[Ljava/lang/String;)Landroid/content/Context;

    move-result-object v4

    aget-object v2, v5, v3

    filled-new-array {v3}, [I

    move-result-object v5

    if-eqz v4, :cond_8

    .line 624
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const-string v7, "m2"

    .line 625
    invoke-virtual {v6, v7, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    aput v7, v5, v3

    if-nez v7, :cond_a

    .line 627
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->trl:Z

    if-eqz v7, :cond_7

    const-string v7, "t"

    goto :goto_2

    :cond_7
    const-string v7, "main"

    :goto_2
    invoke-virtual {v6, v7, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    aput v0, v5, v3

    goto :goto_4

    :cond_8
    iget-boolean v0, p0, Lkl/ime/oh/I;->pr:Z

    if-eqz v0, :cond_a

    .line 629
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->dr()Z

    move-result v0

    if-eqz v0, :cond_a

    iget v0, p0, Lkl/ime/oh/I;->npc:I

    if-gtz v0, :cond_9

    .line 642
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    sget-object v7, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v7}, Lkl/ime/oh/LC;->dn()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Lkl/ime/oh/K;->ds(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    const/16 v0, 0x14

    iput v0, p0, Lkl/ime/oh/I;->npc:I

    goto :goto_3

    :cond_9
    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lkl/ime/oh/I;->npc:I

    .line 648
    :goto_3
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v0, v0, Lkl/ime/oh/L;->zt:I

    if-eq v0, v6, :cond_a

    return-void

    :cond_a
    :goto_4
    const/16 v0, 0xc

    .line 651
    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 652
    sget-object v2, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    if-eqz v2, :cond_b

    .line 653
    sget-object v2, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    invoke-virtual {v2}, Lkl/ime/oh/BinaryDictionary;->close()V

    .line 654
    sput-object v1, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;

    .line 656
    :cond_b
    sget-object v1, Lkl/ime/oh/Old;->dicU:Lkl/ime/oh/UserDictionary;

    if-eqz v1, :cond_c

    .line 657
    sget-object v1, Lkl/ime/oh/Old;->dicU:Lkl/ime/oh/UserDictionary;

    invoke-virtual {v1}, Lkl/ime/oh/UserDictionary;->close()V

    .line 658
    :cond_c
    new-instance v1, Lkl/ime/oh/UserDictionary;

    invoke-direct {v1, p0, v0}, Lkl/ime/oh/UserDictionary;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v1, Lkl/ime/oh/Old;->dicU:Lkl/ime/oh/UserDictionary;

    .line 659
    new-instance v0, Lkl/ime/oh/Suggest;

    invoke-direct {v0, v4, v5}, Lkl/ime/oh/Suggest;-><init>(Landroid/content/Context;[I)V

    sput-object v0, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    goto :goto_5

    .line 675
    :cond_d
    new-instance v0, Lkl/ime/oh/Suggest;

    invoke-direct {v0, p0, v1}, Lkl/ime/oh/Suggest;-><init>(Landroid/content/Context;[I)V

    sput-object v0, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_5
    return-void
.end method

.method lf()Z
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    if-nez v0, :cond_0

    .line 4857
    new-instance v0, Lkl/ime/oh/TF;

    invoke-direct {v0}, Lkl/ime/oh/TF;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method lf(Ljava/lang/String;)Z
    .locals 4

    .line 4910
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->cpc(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 4913
    :cond_0
    new-instance v2, Lkl/ime/oh/TF;

    invoke-direct {v2, v0}, Lkl/ime/oh/TF;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    .line 4914
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v2, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    const/4 v3, 0x1

    .line 4915
    iput-boolean v3, v2, Lkl/ime/oh/TF;->asc:Z

    iget-object v2, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    sub-int/2addr v0, v3

    .line 4916
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x39

    if-ne p1, v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    iput-boolean v1, v2, Lkl/ime/oh/TF;->sf:Z

    return v3
.end method

.method public lp(Ljava/lang/CharSequence;)B
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 3295
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0x200b

    if-eq v1, v2, :cond_0

    .line 3298
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v2}, Lkl/ime/oh/I;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lkl/ime/oh/R$array;->sr:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lkl/ime/oh/I$2;

    invoke-direct {v3, p0, p1}, Lkl/ime/oh/I$2;-><init>(Lkl/ime/oh/I;Ljava/lang/CharSequence;)V

    invoke-virtual {v1, p1, v2, v3}, Lkl/ime/oh/V;->md(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    :cond_0
    return v0
.end method

.method lz()Z
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lkl/ime/oh/I;->zw:Z

    iget-object v1, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    if-nez v1, :cond_1

    const-string v1, "org.firstmm.browser"

    .line 4896
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->cpc(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 4899
    :cond_0
    new-instance v2, Lkl/ime/oh/TF;

    invoke-direct {v2, v1}, Lkl/ime/oh/TF;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    :cond_1
    return v0
.end method

.method public m(I)V
    .locals 0

    .line 5023
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->m(Ljava/lang/String;)V

    return-void
.end method

.method public m(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 4999
    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public mcw(I)V
    .locals 8

    .line 5198
    invoke-direct {p0}, Lkl/ime/oh/I;->gxt()Landroid/view/inputmethod/ExtractedText;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 5200
    :cond_0
    iget-object v1, v0, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 5201
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    iget-object v3, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 5203
    invoke-interface {v3}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    const-wide/16 v3, 0x0

    sput-wide v3, Lkl/ime/oh/I;->slp:J

    const-wide/16 v3, 0x7

    if-lez v2, :cond_3

    .line 5207
    :try_start_0
    iget v0, v0, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    const/4 v5, 0x0

    :cond_1
    add-int/2addr v0, p1

    const/4 v6, 0x1

    add-int/2addr v5, v6

    .line 5219
    sget-object v7, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v7}, Lkl/ime/oh/K;->s1()Z

    move-result v7

    if-ne p1, v6, :cond_2

    const/16 v6, 0x16

    goto :goto_0

    :cond_2
    const/16 v6, 0x15

    :goto_0
    invoke-virtual {p0, v7, v6}, Lkl/ime/oh/I;->ssdu(ZI)V

    if-le v2, v0, :cond_3

    if-lez v0, :cond_3

    .line 5224
    invoke-interface {v1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    invoke-static {v6}, Lkl/ime/oh/UR;->rcs(C)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_1

    const/4 v6, 0x2

    if-lt v5, v6, :cond_1

    goto :goto_1

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 5239
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    sput-wide v3, Lkl/ime/oh/I;->slp:J

    .line 5241
    throw p1

    :cond_3
    :goto_1
    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 5239
    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    sput-wide v3, Lkl/ime/oh/I;->slp:J

    return-void
.end method

.method protected nwc()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    iput-object v0, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;

    .line 3943
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0}, Lkl/ime/oh/C;->nwc()V

    return-void
.end method

.method protected nwc1()V
    .locals 1

    .line 3950
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    .line 3951
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0}, Lkl/ime/oh/C;->rs()V

    return-void
.end method

.method public nwp()V
    .locals 5

    iget-boolean v0, p0, Lkl/ime/oh/I;->nwp:Z

    if-eqz v0, :cond_1

    .line 5576
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    if-nez v0, :cond_2

    .line 5577
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-string v1, "klye.usertext"

    invoke-virtual {v0, v1}, Lkl/ime/oh/I;->cpc(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    .line 5579
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u200b"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget v4, Lkl/ime/oh/R$string;->nwr:I

    invoke-virtual {v3, v4}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lkl/ime/oh/K;->hlnw:Ljava/lang/String;

    iput-object v2, v0, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    goto :goto_0

    .line 5583
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    new-instance v1, Lkl/ime/oh/NW;

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-direct {v1, v2}, Lkl/ime/oh/NW;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    goto :goto_0

    .line 5589
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    const/4 v1, 0x0

    iput-object v1, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    .line 5590
    :cond_2
    :goto_0
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    return-void
.end method

.method ofv()V
    .locals 5

    :try_start_0
    iget v0, p0, Lkl/ime/oh/I;->sb:I

    const/4 v1, 0x1

    if-lez v0, :cond_0

    sub-int/2addr v0, v1

    iput v0, p0, Lkl/ime/oh/I;->sb:I

    goto :goto_1

    .line 1058
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->dbw()Z

    const-string v0, "off"

    .line 1062
    invoke-direct {p0, v0}, Lkl/ime/oh/I;->bc(Ljava/lang/String;)V

    .line 1066
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-char v0, v0, Lkl/ime/oh/LC;->gc:C

    if-nez v0, :cond_4

    .line 1068
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1069
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v3, v3, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 1070
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v3, v3, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x3

    if-le v3, v4, :cond_1

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v2, v2, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    :cond_1
    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/16 v1, 0x6e65

    if-eq v0, v1, :cond_2

    goto :goto_0

    :cond_2
    const/16 v1, 0x47

    if-ne v2, v1, :cond_3

    const v0, 0x42476e65

    .line 1077
    :cond_3
    :goto_0
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1, v0}, Lkl/ime/oh/LC;->snl(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {v0}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 1081
    invoke-static {v0}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public oi()V
    .locals 1

    .line 1760
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->d()V

    iget-object v0, p0, Lkl/ime/oh/I;->imm:Landroid/view/inputmethod/InputMethodManager;

    .line 1762
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->showInputMethodPicker()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 2604
    invoke-super {p0, p1}, Landroid/inputmethodservice/InputMethodService;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 2607
    iget-object p1, p1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2609
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->hb()Z

    :cond_0
    return-void
.end method

.method public onCreate()V
    .locals 7

    const-string v0, "ver"

    .line 517
    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;->onCreate()V

    const-string v1, "audio"

    .line 518
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    iput-object v1, p0, Lkl/ime/oh/I;->mAudioManager:Landroid/media/AudioManager;

    .line 522
    invoke-virtual {p0}, Lkl/ime/oh/I;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v1, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    const-string v2, "CN"

    .line 523
    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    sput-boolean v2, Lkl/ime/oh/M;->cn:Z

    .line 524
    invoke-virtual {v1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    .line 526
    sput-object p0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 527
    # ime-crash-guard gdm: IME default must survive init errors
    :try_start_ime_gdm
    invoke-direct {p0}, Lkl/ime/oh/I;->gdm()V
    :try_end_ime_gdm
    .catchall {:try_start_ime_gdm .. :try_end_ime_gdm} :ime_gdm_catch
    goto :ime_gdm_done
    :ime_gdm_catch
    move-exception v6
    :try_start_ime_gdm_log
    invoke-static {v6}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "ime-crash-guard gdm error"
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ime_gdm_log
    .catchall {:try_start_ime_gdm_log .. :try_end_ime_gdm_log} :ime_gdm_done
    :ime_gdm_done

    .line 528
    new-instance v1, Lkl/ime/oh/S;

    # ime-crash-guard sctor: IME default must survive init errors
    :try_start_ime_sctor
    invoke-direct {v1, p0}, Lkl/ime/oh/S;-><init>(Landroid/content/Context;)V
    :try_end_ime_sctor
    .catchall {:try_start_ime_sctor .. :try_end_ime_sctor} :ime_sctor_catch
    goto :ime_sctor_done
    :ime_sctor_catch
    move-exception v6
    const/4 v1, 0x0
    :try_start_ime_sctor_log
    invoke-static {v6}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "ime-crash-guard sctor error"
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ime_sctor_log
    .catchall {:try_start_ime_sctor_log .. :try_end_ime_sctor_log} :ime_sctor_done
    :ime_sctor_done

    sput-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    # crash-guard onImeInitialized/ensure: IME must survive setup errors
    :try_start_cg_ensure
    invoke-static {p0}, Lkl/ime/go/ModernKit;->ensureFirstTimeDefaults(Landroid/content/Context;)V
    :try_end_cg_ensure
    .catchall {:try_start_cg_ensure .. :try_end_cg_ensure} :cg_ensure_catch
    goto :cg_ensure_done
    :cg_ensure_catch
    move-exception v6
    :cg_ensure_done

    .line 529
    new-instance v1, Lkl/ime/oh/LC;

    # ime-crash-guard lcctor: IME default must survive init errors
    :try_start_ime_lcctor
    invoke-direct {v1}, Lkl/ime/oh/LC;-><init>()V
    :try_end_ime_lcctor
    .catchall {:try_start_ime_lcctor .. :try_end_ime_lcctor} :ime_lcctor_catch
    goto :ime_lcctor_done
    :ime_lcctor_catch
    move-exception v6
    const/4 v1, 0x0
    :try_start_ime_lcctor_log
    invoke-static {v6}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "ime-crash-guard lcctor error"
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ime_lcctor_log
    .catchall {:try_start_ime_lcctor_log .. :try_end_ime_lcctor_log} :ime_lcctor_done
    :ime_lcctor_done

    sput-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    .line 530
    new-instance v1, Lkl/ime/oh/L;

    # ime-crash-guard lctor: IME default must survive init errors
    :try_start_ime_lctor
    invoke-direct {v1}, Lkl/ime/oh/L;-><init>()V
    :try_end_ime_lctor
    .catchall {:try_start_ime_lctor .. :try_end_ime_lctor} :ime_lctor_catch
    goto :ime_lctor_done
    :ime_lctor_catch
    move-exception v6
    const/4 v1, 0x0
    :try_start_ime_lctor_log
    invoke-static {v6}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "ime-crash-guard lctor error"
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ime_lctor_log
    .catchall {:try_start_ime_lctor_log .. :try_end_ime_lctor_log} :ime_lctor_done
    :ime_lctor_done

    sput-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    const-string v1, "input_method"

    .line 532
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    iput-object v1, p0, Lkl/ime/oh/I;->imm:Landroid/view/inputmethod/InputMethodManager;

    .line 533
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    iput-object v1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 534
    new-instance v1, Lkl/ime/oh/K;

    # ime-crash-guard kctor: IME default must survive init errors
    :try_start_ime_kctor
    invoke-direct {v1}, Lkl/ime/oh/K;-><init>()V
    :try_end_ime_kctor
    .catchall {:try_start_ime_kctor .. :try_end_ime_kctor} :ime_kctor_catch
    goto :ime_kctor_done
    :ime_kctor_catch
    move-exception v6
    const/4 v1, 0x0
    :try_start_ime_kctor_log
    invoke-static {v6}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "ime-crash-guard kctor error"
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ime_kctor_log
    .catchall {:try_start_ime_kctor_log .. :try_end_ime_kctor_log} :ime_kctor_done
    :ime_kctor_done

    sput-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    .line 535
    # ime-crash-guard minit: IME default must survive init errors
    :try_start_ime_minit
    invoke-static {}, Lkl/ime/oh/M;->init()Landroid/view/View;
    :try_end_ime_minit
    .catchall {:try_start_ime_minit .. :try_end_ime_minit} :ime_minit_catch
    goto :ime_minit_done
    :ime_minit_catch
    move-exception v6
    :try_start_ime_minit_log
    invoke-static {v6}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "ime-crash-guard minit error"
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ime_minit_log
    .catchall {:try_start_ime_minit_log .. :try_end_ime_minit_log} :ime_minit_done
    :ime_minit_done

    .line 536
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    # ime-crash-guard lul: IME default must survive init errors
    :try_start_ime_lul
    invoke-virtual {v1}, Lkl/ime/oh/L;->ul()V
    :try_end_ime_lul
    .catchall {:try_start_ime_lul .. :try_end_ime_lul} :ime_lul_catch
    goto :ime_lul_done
    :ime_lul_catch
    move-exception v6
    :try_start_ime_lul_log
    invoke-static {v6}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "ime-crash-guard lul error"
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ime_lul_log
    .catchall {:try_start_ime_lul_log .. :try_end_ime_lul_log} :ime_lul_done
    :ime_lul_done

    # crash-guard onImeInitialized/init: IME must survive setup errors
    :try_start_cg_init
    invoke-static {p0}, Lkl/ime/go/ModernKit;->onImeInitialized(Landroid/content/Context;)V
    :try_end_cg_init
    .catchall {:try_start_cg_init .. :try_end_cg_init} :cg_init_catch
    goto :cg_init_done
    :cg_init_catch
    move-exception v6
    :cg_init_done

    .line 537
    # ime-crash-guard ld: IME default must survive init errors
    :try_start_ime_ld
    invoke-virtual {p0}, Lkl/ime/oh/I;->ld()V
    :try_end_ime_ld
    .catchall {:try_start_ime_ld .. :try_end_ime_ld} :ime_ld_catch
    goto :ime_ld_done
    :ime_ld_catch
    move-exception v6
    :try_start_ime_ld_log
    invoke-static {v6}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "ime-crash-guard ld error"
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ime_ld_log
    .catchall {:try_start_ime_ld_log .. :try_end_ime_ld_log} :ime_ld_done
    :ime_ld_done

    .line 539
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.media.RINGER_MODE_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lkl/ime/oh/I;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 541
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x21

    if-lt v5, v6, :cond_gok_i_legacy_reg

    const/4 v6, 0x2

    # ime-crash-guard regrecv: IME default must survive init errors
    :try_start_ime_regrecv
    invoke-virtual {p0, v2, v1, v6}, Lkl/ime/oh/I;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_ime_regrecv
    .catchall {:try_start_ime_regrecv .. :try_end_ime_regrecv} :ime_regrecv_catch
    goto :ime_regrecv_done
    :ime_regrecv_catch
    move-exception v3
    :try_start_ime_regrecv_log
    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "ime-crash-guard regrecv error"
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ime_regrecv_log
    .catchall {:try_start_ime_regrecv_log .. :try_end_ime_regrecv_log} :ime_regrecv_done
    :ime_regrecv_done

    goto :goto_gok_i_reg_done

    :cond_gok_i_legacy_reg
    # ime-crash-guard regrecv2: IME default must survive init errors
    :try_start_ime_regrecv2
    invoke-virtual {p0, v2, v1}, Lkl/ime/oh/I;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_ime_regrecv2
    .catchall {:try_start_ime_regrecv2 .. :try_end_ime_regrecv2} :ime_regrecv2_catch
    goto :ime_regrecv2_done
    :ime_regrecv2_catch
    move-exception v3
    :try_start_ime_regrecv2_log
    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "ime-crash-guard regrecv2 error"
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ime_regrecv2_log
    .catchall {:try_start_ime_regrecv2_log .. :try_end_ime_regrecv2_log} :ime_regrecv2_done
    :ime_regrecv2_done

    :goto_gok_i_reg_done

    .line 545
    :try_start_0
    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v1, v1, Lkl/ime/oh/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 547
    invoke-virtual {p0}, Lkl/ime/oh/I;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Lkl/ime/oh/I;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 548
    sget-object v3, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v3, v3, Lkl/ime/oh/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 549
    iget v2, v2, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 550
    invoke-interface {v3, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 551
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    if-ge v1, v2, :cond_1

    const-string v0, "Updated! Please check out the change log"

    .line 553
    invoke-static {}, Lkl/ime/oh/M;->cl()Landroid/content/Intent;

    move-result-object v1

    invoke-static {p0, v0, v1, v4}, Lkl/ime/oh/M;->noti(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Z)V

    .line 554
    :cond_1
    invoke-static {}, Lkl/ime/oh/Old;->g233()Z

    move-result v0

    if-nez v0, :cond_2

    .line 555
    new-instance v0, Lkl/ime/oh/CM;

    invoke-direct {v0}, Lkl/ime/oh/CM;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/I;->cm:Lkl/ime/oh/CM;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public onCreateCandidatesView()Landroid/view/View;
    .locals 4

    # ime-crash-guard candidates: null instead of force-close
    :try_start_ime_candidates
    invoke-static {}, Lkl/ime/oh/M;->dv()Landroid/view/View;

    move-result-object v0

    return-object v0
    :try_end_ime_candidates
    .catchall {:try_start_ime_candidates .. :try_end_ime_candidates} :ime_candidates_catch

    :ime_candidates_catch
    move-exception v1

    :try_start_ime_candidates_log
    const-string v2, "IME"

    const-string v3, "ime-crash-guard candidates error"

    invoke-static {v2, v3, v1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_ime_candidates_log
    .catchall {:try_start_ime_candidates_log .. :try_end_ime_candidates_log} :ime_candidates_null

    :ime_candidates_null
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreateInlineSuggestionsRequest(Landroid/os/Bundle;)Landroid/view/inputmethod/InlineSuggestionsRequest;
    .locals 4

    # ime-crash-guard inline: null instead of force-close
    :try_start_ime_inline
    invoke-static {p0, p1}, Lkl/ime/go/ModernKit;->createInlineSuggestionsRequest(Landroid/content/Context;Landroid/os/Bundle;)Landroid/view/inputmethod/InlineSuggestionsRequest;

    move-result-object v0

    return-object v0
    :try_end_ime_inline
    .catchall {:try_start_ime_inline .. :try_end_ime_inline} :ime_inline_catch

    :ime_inline_catch
    move-exception v1

    :try_start_ime_inline_log
    const-string v2, "IME"

    const-string v3, "ime-crash-guard inline error"

    invoke-static {v2, v3, v1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_ime_inline_log
    .catchall {:try_start_ime_inline_log .. :try_end_ime_inline_log} :ime_inline_null

    :ime_inline_null
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreateInputMethodInterface()Landroid/inputmethodservice/AbstractInputMethodService$AbstractInputMethodImpl;
    .locals 1

    .line 510
    new-instance v0, Lkl/ime/oh/I$MyInputMethodImpl;

    invoke-direct {v0, p0}, Lkl/ime/oh/I$MyInputMethodImpl;-><init>(Lkl/ime/oh/I;)V

    return-object v0
.end method

.method public onCreateInputView()Landroid/view/View;
    .locals 4

    # ime-crash-guard inputview: never force-close as default IME;
    # fall back to a plain view so the user can still switch keyboards.
    :try_start_ime_inputview
    invoke-static {}, Lkl/ime/oh/M;->init()Landroid/view/View;

    move-result-object v0

    invoke-static {p0, v0}, Lkl/ime/go/ModernKit;->wrapInputView(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :ime_inputview_fallback

    return-object v0
    :try_end_ime_inputview
    .catchall {:try_start_ime_inputview .. :try_end_ime_inputview} :ime_inputview_catch

    :ime_inputview_catch
    move-exception v1

    :try_start_ime_inputview_log
    const-string v2, "IME"

    const-string v3, "ime-crash-guard inputview error"

    invoke-static {v2, v3, v1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_ime_inputview_log
    .catchall {:try_start_ime_inputview_log .. :try_end_ime_inputview_log} :ime_inputview_fallback

    :ime_inputview_fallback
    :try_start_ime_inputview_fb
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "G'Okeyboard error. Ganti keyboard di Pengaturan."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
    :try_end_ime_inputview_fb
    .catchall {:try_start_ime_inputview_fb .. :try_end_ime_inputview_fb} :ime_inputview_null

    :ime_inputview_null
    move-exception v1

    const/4 v0, 0x0

    return-object v0
.end method

.method public onDestroy()V
    .locals 2

    const-string v0, "IME"

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    # P1-3: release shake sensor + null-guard static state
    :try_start_p13_ss
    invoke-direct {p0}, Lkl/ime/oh/I;->ss0()V
    :try_end_p13_ss
    .catchall {:try_start_p13_ss .. :try_end_p13_ss} :catch_p13_ss

    goto :goto_p13_ss

    :catch_p13_ss
    move-exception v0

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {v0}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    :goto_p13_ss

    iget-object v0, p0, Lkl/ime/oh/I;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 1958
    :try_start_gok_unreg
    if-eqz v0, :cond_gok_skip_unreg

    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :cond_gok_skip_unreg
    :try_end_gok_unreg
    .catch Ljava/lang/IllegalArgumentException; {:try_start_gok_unreg .. :try_end_gok_unreg} :catch_gok_unreg

    goto :goto_gok_after_unreg

    :catch_gok_unreg
    move-exception v0

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {v0}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    :goto_gok_after_unreg

    .line 1959
    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;->onDestroy()V

    .line 1960
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    if-eqz v0, :cond_p13_s

    invoke-virtual {v0}, Lkl/ime/oh/S;->s()V

    :cond_p13_s

    iget-object v0, p0, Lkl/ime/oh/I;->cm:Lkl/ime/oh/CM;

    if-eqz v0, :cond_0

    .line 1962
    invoke-virtual {v0}, Lkl/ime/oh/CM;->d()V

    :cond_0
    return-void
.end method

.method public onDisplayCompletions([Landroid/view/inputmethod/CompletionInfo;)V
    .locals 1

    :try_start_0
    iget-boolean v0, p0, Lkl/ime/oh/I;->fs:Z

    if-eqz v0, :cond_1

    .line 1090
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iput-object p1, v0, Lkl/ime/oh/C;->ci2:[Landroid/view/inputmethod/CompletionInfo;

    if-eqz p1, :cond_0

    .line 1093
    sget-object p1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    if-eqz p1, :cond_0

    sget-object p1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lkl/ime/oh/Suggest;->ivw:Z

    .line 1098
    :cond_0
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    goto :goto_0

    .line 1100
    :cond_1
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    const/4 v0, 0x0

    iput-object v0, p1, Lkl/ime/oh/C;->ci2:[Landroid/view/inputmethod/CompletionInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 1103
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public onEvaluateFullscreenMode()Z
    .locals 1

    iget-boolean v0, p0, Lkl/ime/oh/I;->fs:Z

    return v0
.end method

.method public onEvaluateInputViewShown()Z
    .locals 1

    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;->onEvaluateInputViewShown()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lkl/ime/oh/I;->hko:Z

    :cond_0
    return v0
.end method

.method public onExtractTextContextMenuItem(I)Z
    .locals 1

    .line 1912
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->d()V

    .line 1913
    invoke-super {p0, p1}, Landroid/inputmethodservice/InputMethodService;->onExtractTextContextMenuItem(I)Z

    move-result p1

    return p1
.end method

.method public onFinishInput()V
    .locals 8

    const-string v0, "IME"

    const-string v1, "onFinishInput"

    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 1109
    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;->onFinishInput()V

    .line 1114
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    if-eqz v0, :cond_0

    .line 1116
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1118
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v3, "NW.mt"

    invoke-virtual {v2, v3, v0, v1}, Lkl/ime/oh/S;->g(Ljava/lang/String;J)J

    move-result-wide v4

    const-wide v6, 0x269fb2000L

    add-long/2addr v4, v6

    cmp-long v2, v0, v4

    if-lez v2, :cond_0

    .line 1133
    sget-object v2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v2, v2, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    invoke-virtual {v2}, Lkl/ime/oh/NW;->tdb()V

    .line 1134
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v2, v3, v0, v1}, Lkl/ime/oh/S;->s(Ljava/lang/String;J)V

    :cond_0
    return-void
.end method

.method public onFinishInputView(Z)V
    .locals 1

    # Item 14 (0.0.3-pr): release shake sensor while keyboard hidden
    invoke-direct {p0}, Lkl/ime/oh/I;->ss0()V

    .line 1031
    invoke-super {p0, p1}, Landroid/inputmethodservice/InputMethodService;->onFinishInputView(Z)V

    invoke-static {}, Lkl/ime/go/CalcEngine;->close()V

    const/4 p1, 0x2

    .line 1033
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->ous(I)V

    .line 1034
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lkl/ime/oh/K;->ulck1()V

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;

    if-eqz p1, :cond_1

    .line 1035
    invoke-virtual {p1}, Lkl/ime/oh/I$T;->ofv1()V

    .line 1036
    :cond_1
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    iput-boolean v0, p1, Lkl/ime/oh/C;->moved:Z

    .line 1039
    :cond_2
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lkl/ime/oh/W;->rs()V

    .line 1042
    :cond_3
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->d()V

    return-void
.end method

.method public onInlineSuggestionsResponse(Landroid/view/inputmethod/InlineSuggestionsResponse;)Z
    .locals 1

    invoke-static {p0, p1}, Lkl/ime/go/ModernKit;->handleInlineSuggestionsResponse(Landroid/content/Context;Landroid/view/inputmethod/InlineSuggestionsResponse;)Z

    move-result v0

    return v0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/16 v0, 0xb

    .line 2080
    invoke-static {v0}, Lkl/ime/oh/Old;->api(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x2

    .line 2083
    :try_start_0
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->ous(I)V

    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 2089
    invoke-direct {p0, v1}, Lkl/ime/oh/I;->bk(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2091
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2092
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p2, p0, Lkl/ime/oh/I;->bk:[Ljava/lang/String;

    aget-object p2, p2, v1

    invoke-virtual {p1, p2}, Lkl/ime/oh/K;->gs(Ljava/lang/String;)V

    const/4 p1, 0x1

    sput-boolean p1, Lkl/ime/oh/I;->okd:Z

    return p1

    :cond_1
    sput-boolean v1, Lkl/ime/oh/I;->okd:Z

    .line 2097
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-boolean p1, p1, Lkl/ime/oh/V;->v:Z

    return p1

    .line 2125
    :cond_2
    invoke-direct {p0, p1, p2}, Lkl/ime/oh/I;->okd(ILandroid/view/KeyEvent;)Z

    move-result p1

    sput-boolean p1, Lkl/ime/oh/I;->okd:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 2127
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    sput-boolean v1, Lkl/ime/oh/I;->okd:Z

    :goto_0
    sget-boolean p1, Lkl/ime/oh/I;->okd:Z

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 3

    const/16 v0, 0xb

    .line 1994
    invoke-static {v0}, Lkl/ime/oh/Old;->api(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 1997
    :cond_0
    invoke-direct {p0, p1, v1}, Lkl/ime/oh/I;->vk(IZ)Z

    const/16 v0, 0x8f

    if-le p1, v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x4

    const/4 v2, 0x1

    if-ne p1, v0, :cond_3

    .line 2014
    invoke-direct {p0, v1}, Lkl/ime/oh/I;->bk(I)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-boolean v0, Lkl/ime/oh/I;->okd:Z

    if-eqz v0, :cond_2

    sput-boolean v1, Lkl/ime/oh/I;->okd:Z

    .line 2020
    invoke-super {p0, p1, p2}, Landroid/inputmethodservice/InputMethodService;->onKeyUp(ILandroid/view/KeyEvent;)Z

    return v2

    .line 2023
    :cond_2
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->hb()Z

    move-result v0

    if-eqz v0, :cond_4

    return v2

    :cond_3
    const/16 v0, 0xe

    .line 2033
    invoke-static {v0}, Lkl/ime/oh/Old;->api(I)Z

    move-result v0

    if-nez v0, :cond_4

    iput v1, p0, Lkl/ime/oh/I;->ous:I

    :cond_4
    sget-boolean v0, Lkl/ime/oh/I;->okd:Z

    if-nez v0, :cond_6

    .line 2039
    invoke-super {p0, p1, p2}, Landroid/inputmethodservice/InputMethodService;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :cond_6
    :goto_0
    sput-boolean v1, Lkl/ime/oh/I;->okd:Z

    iget-object p2, p0, Lkl/ime/oh/I;->m:Lkl/ime/oh/MT;

    .line 2044
    invoke-virtual {p2, p1}, Lkl/ime/oh/MT;->ku(I)Z

    move-result p1

    if-eqz p1, :cond_7

    return v2

    :cond_7
    iget-object p1, p0, Lkl/ime/oh/I;->m:Lkl/ime/oh/MT;

    iget-object p2, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2046
    invoke-virtual {p1, p2}, Lkl/ime/oh/MT;->aakp(Landroid/view/inputmethod/InputConnection;)V

    return v2
.end method

.method public onLowMemory()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    iput-object v0, p0, Lkl/ime/oh/I;->ec:Landroid/content/res/AssetManager;

    .line 4989
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lkl/ime/oh/K$D1;->rs()V

    :cond_0
    return-void
.end method

.method public onStartInput(Landroid/view/inputmethod/EditorInfo;Z)V
    .locals 1

    .line 708
    :try_start_0
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 p1, 0x0

    :try_start_1
    iget-boolean v0, p0, Lkl/ime/oh/I;->ihk:Z

    if-nez v0, :cond_1

    .line 713
    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;->onEvaluateInputViewShown()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iput-boolean v0, p0, Lkl/ime/oh/I;->hko:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 717
    :catchall_0
    :try_start_2
    if-nez p2, :cond_2

    invoke-static {}, Lkl/ime/go/ModernKit;->scheduleClearAutofillBar()V

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iput-boolean p1, v0, Lkl/ime/oh/V;->v:Z

    .line 720
    :cond_2
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-boolean p1, p1, Lkl/ime/oh/S;->pk:Z

    if-nez p1, :cond_3

    if-nez p2, :cond_3

    iget-boolean p1, p0, Lkl/ime/oh/I;->hko:Z

    if-nez p1, :cond_4

    :cond_3
    invoke-direct {p0, p2}, Lkl/ime/oh/I;->osi(Z)V

    :cond_4
    const/4 p1, 0x2

    .line 721
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->ous(I)V

    .line 722
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p1}, Lkl/ime/oh/C;->up()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 725
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_2
    return-void
.end method

.method public onStartInputView(Landroid/view/inputmethod/EditorInfo;Z)V
    .locals 4

    # Item 14 (0.0.3-pr): re-register shake sensor only when shown+enabled
    iget v1, p0, Lkl/ime/oh/I;->shk:I

    if-eqz v1, :gok_shk_skip

    invoke-direct {p0}, Lkl/ime/oh/I;->ss1()V

    :gok_shk_skip
    const/4 v0, 0x0

    .line 959
    :try_start_0
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    iput-object v1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 960
    invoke-direct {p0}, Lkl/ime/oh/I;->lis()V

    .line 961
    iget-object v1, p1, Landroid/view/inputmethod/EditorInfo;->actionLabel:Ljava/lang/CharSequence;

    iput-object v1, p0, Lkl/ime/oh/I;->cl:Ljava/lang/CharSequence;

    .line 962
    iget-object v1, p1, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;

    iget-object v2, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    const/4 v3, 0x1

    if-eq v1, v2, :cond_1

    if-nez v2, :cond_0

    .line 965
    invoke-direct {p0, v3}, Lkl/ime/oh/I;->osi(Z)V

    .line 966
    :cond_0
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->ool(Landroid/view/inputmethod/EditorInfo;)V

    .line 969
    :cond_1
    invoke-direct {p0, p1}, Lkl/ime/oh/I;->osi(Landroid/view/inputmethod/EditorInfo;)V

    .line 971
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iput-boolean v3, p1, Lkl/ime/oh/V;->v:Z

    .line 975
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p1}, Lkl/ime/oh/C;->rs()V

    if-nez p2, :cond_5

    .line 992
    invoke-virtual {p0}, Lkl/ime/oh/I;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    sput-object p1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v1, v2, :cond_2

    const-string v1, ".L"

    goto :goto_0

    :cond_2
    const-string v1, ""

    :goto_0
    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-nez v2, :cond_3

    sput-object v1, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {p1}, Lkl/ime/oh/V;->ls()V

    invoke-virtual {p1}, Lkl/ime/oh/V;->us()V

    :cond_3
    invoke-virtual {p1}, Lkl/ime/oh/V;->snap()V

    invoke-static {p1}, Lkl/ime/go/ImeNavColor;->forceSync(Lkl/ime/oh/V;)V

    .line 993
    invoke-virtual {p0}, Lkl/ime/oh/I;->us()V

    iput-boolean v0, p0, Lkl/ime/oh/I;->ca:Z

    iget-boolean p1, p0, Lkl/ime/oh/I;->isbs:Z

    if-eqz p1, :cond_4

    const/16 p1, 0x20

    iput-char p1, p0, Lkl/ime/oh/I;->pc:C

    :cond_4
    iget-boolean p1, p0, Lkl/ime/oh/I;->wb:Z

    if-nez p1, :cond_5

    iget-boolean p1, p0, Lkl/ime/oh/I;->p:Z

    if-eqz p1, :cond_5

    iget-boolean p1, p0, Lkl/ime/oh/I;->ttc:Z

    if-eqz p1, :cond_5

    .line 1006
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->rct(Z)V

    :cond_5
    const-string p1, "on"

    .line 1017
    invoke-direct {p0, p1}, Lkl/ime/oh/I;->bc(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 1019
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    .line 1022
    :goto_1
    sget-object p1, Lkl/ime/oh/VO;->r:[Ljava/lang/String;

    if-eqz p1, :cond_6

    array-length p1, p1

    if-eqz p1, :cond_6

    sget-object p1, Lkl/ime/oh/VO;->pn:Ljava/lang/String;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    if-eqz p1, :cond_6

    sget-object p2, Lkl/ime/oh/VO;->pn:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_6

    .line 1023
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    sget-object p2, Lkl/ime/oh/VO;->r:[Ljava/lang/String;

    invoke-virtual {p1, p2}, Lkl/ime/oh/C;->s([Ljava/lang/CharSequence;)V

    .line 1024
    sget-object p1, Lkl/ime/oh/VO;->r:[Ljava/lang/String;

    aget-object p1, p1, v0

    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->sct(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 1025
    sput-object p1, Lkl/ime/oh/VO;->r:[Ljava/lang/String;

    :cond_6
    return-void
.end method

.method public onUpdateSelection(IIIIII)V
    .locals 8

    .line 1294
    :try_start_0
    invoke-super/range {p0 .. p6}, Landroid/inputmethodservice/InputMethodService;->onUpdateSelection(IIIIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    if-nez p4, :cond_0

    .line 1300
    :try_start_1
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->rs()V

    goto :goto_1

    :catchall_1
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_0
    :goto_1
    const/4 v0, -0x1

    if-ne p5, v0, :cond_1

    iget-object v1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 1303
    iget v1, v1, Lkl/ime/oh/UD;->cs:I

    if-eq v1, v0, :cond_1

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-byte v1, v1, Lkl/ime/oh/K$TE1;->d:B

    if-nez v1, :cond_1

    sget-object v1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    if-eqz v1, :cond_1

    .line 1304
    sget-object v1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    iget-object v1, v1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 1311
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->rs()V

    :cond_1
    iget-object v1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    .line 1314
    invoke-virtual/range {v1 .. v7}, Lkl/ime/oh/UD;->ous(IIIIII)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p4, p3, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    iput-boolean v3, p0, Lkl/ime/oh/I;->hs:Z

    .line 1324
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v3, v3, Lkl/ime/oh/L;->zt:I

    if-ne v3, v0, :cond_b

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v3, v3, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-byte v3, v3, Lkl/ime/oh/K$TE1;->d:B

    if-gtz v3, :cond_b

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v3, v3, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v3, v3, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v3, v3, Lkl/ime/oh/TE$T;->dr:Z

    if-eqz v3, :cond_3

    goto :goto_4

    :cond_3
    sub-int v3, p2, p4

    if-eq p4, p6, :cond_5

    const/4 v4, -0x3

    if-lt v3, v4, :cond_4

    const/4 v4, 0x3

    if-le v3, v4, :cond_5

    .line 1336
    :cond_4
    sget-object v3, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v3}, Lkl/ime/oh/W;->fg()V

    const/4 v3, 0x0

    iput-object v3, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    :cond_5
    if-eq p6, v0, :cond_6

    if-eq p6, p4, :cond_6

    iput v1, p0, Lkl/ime/oh/I;->ous:I

    :cond_6
    iget-boolean v0, p0, Lkl/ime/oh/I;->hs:Z

    if-eqz v0, :cond_8

    .line 1353
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc()V

    sub-int/2addr p4, p3

    .line 1354
    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/16 p2, 0xfa0

    if-ge p1, p2, :cond_7

    .line 1356
    invoke-virtual {p0}, Lkl/ime/oh/I;->trf()Z

    :cond_7
    return-void

    :cond_8
    if-eq p2, p1, :cond_9

    const/16 v0, 0xa

    iput v0, p0, Lkl/ime/oh/I;->se:I

    iput p2, p0, Lkl/ime/oh/I;->see:I

    iput p1, p0, Lkl/ime/oh/I;->seb:I

    goto :goto_3

    :cond_9
    iget v0, p0, Lkl/ime/oh/I;->se:I

    sub-int/2addr v0, v2

    iput v0, p0, Lkl/ime/oh/I;->se:I

    :goto_3
    iget v0, p0, Lkl/ime/oh/I;->ous:I

    if-lez v0, :cond_a

    sub-int/2addr v0, v2

    iput v0, p0, Lkl/ime/oh/I;->ous:I

    return-void

    .line 1383
    :cond_a
    invoke-virtual {p0}, Lkl/ime/oh/I;->us()V

    .line 1389
    invoke-direct/range {p0 .. p6}, Lkl/ime/oh/I;->ous(IIIIII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_6

    :cond_b
    :goto_4
    return-void

    .line 1392
    :goto_5
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_6
    return-void
.end method

.method public onViewClicked(Z)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/I;->ous:I

    .line 1873
    invoke-super {p0, p1}, Landroid/inputmethodservice/InputMethodService;->onViewClicked(Z)V

    iget-boolean p1, p0, Lkl/ime/oh/I;->ttc:Z

    if-eqz p1, :cond_0

    return-void

    .line 1876
    :cond_0
    :try_start_0
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->s()V

    .line 1877
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 1879
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public ool(Landroid/view/inputmethod/EditorInfo;)V
    .locals 5

    .line 4744
    iget-object p1, p1, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;

    iput-object p1, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/I;->ho:Z

    if-nez p1, :cond_0

    return-void

    .line 4750
    :cond_0
    sget-object p1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v1, "samsung"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq p1, v2, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lkl/ime/oh/I;->ssg:Z

    const-string p1, "com.android.email"

    const-string v3, "com.android.mms"

    .line 4751
    filled-new-array {p1, v3}, [Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    .line 4752
    invoke-static {v3, p1}, Lkl/ime/oh/I;->na(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lkl/ime/oh/I;->ssg:Z

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    const-string v3, "com.whatsapp"

    const-string v4, "com.jb.gosms"

    .line 4753
    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    .line 4754
    invoke-static {v4, v3}, Lkl/ime/oh/I;->na(Ljava/lang/String;[Ljava/lang/String;)Z

    iget-object v3, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    if-eqz v3, :cond_3

    .line 4757
    iget-boolean v3, v3, Lkl/ime/oh/TF;->asc:Z

    if-eqz v3, :cond_3

    const/4 v3, 0x0

    iput-object v3, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    :cond_3
    if-nez p1, :cond_9

    iget-object p1, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    const-string v3, "kl.myscript"

    .line 4761
    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    const-string v3, "com.geekycorp.TifnaghDictionary"

    .line 4762
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-eq p1, v2, :cond_4

    goto :goto_2

    :cond_4
    iget-object p1, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    const-string v3, "com.google.android.talk"

    .line 4765
    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    iput-boolean v1, p0, Lkl/ime/oh/I;->ho:Z

    goto :goto_3

    :cond_5
    iget-object p1, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    const-string v3, "org.firstmm.browser"

    .line 4767
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-eq p1, v2, :cond_6

    .line 4768
    invoke-virtual {p0}, Lkl/ime/oh/I;->lz()Z

    goto :goto_3

    :cond_6
    iget-object p1, p0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    const-string v3, "kl.kbd.tool"

    .line 4769
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-eq p1, v2, :cond_7

    .line 4770
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iput-boolean v0, p1, Lkl/ime/oh/S;->pk:Z

    goto :goto_3

    .line 4781
    :cond_7
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->cf(Z)V

    goto :goto_3

    .line 4763
    :cond_8
    :goto_2
    invoke-virtual {p0}, Lkl/ime/oh/I;->lf()Z

    goto :goto_3

    :cond_9
    iput-boolean v0, p0, Lkl/ime/oh/I;->obc:Z

    :goto_3
    return-void
.end method

.method osi1()V
    .locals 1

    .line 824
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lkl/ime/oh/I;->osi(Landroid/view/inputmethod/EditorInfo;)V

    return-void
.end method

.method public ous(I)V
    .locals 1

    iget v0, p0, Lkl/ime/oh/I;->ous:I

    if-ge v0, p1, :cond_0

    iput p1, p0, Lkl/ime/oh/I;->ous:I

    :cond_0
    return-void
.end method

.method p()V
    .locals 11

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 4043
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lkl/ime/oh/I;->ca:Z

    .line 4047
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->size()I

    move-result v1

    const/16 v2, 0x56

    const/16 v3, 0x6f6b

    const/4 v4, 0x3

    if-le v1, v2, :cond_1

    .line 4054
    sget-object v2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v2, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 4055
    sget-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v2}, Lkl/ime/oh/W;->gac()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 4057
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v4, :cond_1

    add-int/lit8 v5, v1, -0x2

    .line 4084
    invoke-virtual {v2, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lkl/ime/oh/I;->cm(Ljava/lang/CharSequence;)V

    .line 4087
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v6

    :goto_0
    if-ge v5, v1, :cond_0

    .line 4089
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7, v6}, Lkl/ime/oh/Ko;->h2j(CLjava/lang/StringBuilder;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 4092
    :cond_0
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1, v6}, Lkl/ime/oh/W;->set(Ljava/lang/CharSequence;)V

    .line 4093
    invoke-direct {p0}, Lkl/ime/oh/I;->sct()V

    const/4 v1, 0x0

    :cond_1
    const/4 v2, 0x1

    if-ge v1, v2, :cond_3

    .line 4101
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0}, Lkl/ime/oh/C;->rs()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_1
    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 4262
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 4263
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    return-void

    .line 4104
    :cond_3
    :try_start_1
    sget-object v5, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v6, 0x7069

    invoke-virtual {v5, v6}, Lkl/ime/oh/LC;->l(I)Z

    move-result v5

    const/4 v6, 0x5

    const/4 v7, 0x2

    if-eqz v5, :cond_6

    .line 4106
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->lc()C

    move-result v1

    const/16 v3, 0x294

    const/4 v5, 0x7

    const/4 v8, 0x6

    const/4 v9, 0x4

    const/16 v10, 0x8

    if-eq v1, v3, :cond_5

    const/16 v3, 0x2d0

    if-eq v1, v3, :cond_4

    .line 4122
    invoke-static {v1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v0

    add-int/lit8 v0, v0, -0x61

    if-ltz v0, :cond_2

    .line 4123
    sget-object v1, Lkl/ime/oh/E;->ipa:[[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 4124
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    sget-object v2, Lkl/ime/oh/E;->ipa:[[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Lkl/ime/oh/C;->s([Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_4
    const/16 v1, 0x11

    new-array v1, v1, [Ljava/lang/String;

    const-string v3, "\u02d0"

    aput-object v3, v1, v0

    const-string v0, "|"

    aput-object v0, v1, v2

    const-string v0, "\u2016"

    aput-object v0, v1, v7

    const-string v0, "\u02d1"

    aput-object v0, v1, v4

    const-string v0, "\u0361"

    aput-object v0, v1, v9

    const-string v0, "\u035c"

    aput-object v0, v1, v6

    const-string v0, "\u203f"

    aput-object v0, v1, v8

    const-string v0, "\u02c8"

    aput-object v0, v1, v5

    const-string v0, "\u02cc"

    aput-object v0, v1, v10

    const-string v0, "\u0306"

    const/16 v2, 0x9

    aput-object v0, v1, v2

    const-string v0, "\u032c"

    const/16 v2, 0xa

    aput-object v0, v1, v2

    const-string v0, "\u0329"

    const/16 v2, 0xb

    aput-object v0, v1, v2

    const-string v0, "\u032f"

    const/16 v2, 0xc

    aput-object v0, v1, v2

    const-string v0, "\u031d"

    const/16 v2, 0xd

    aput-object v0, v1, v2

    const-string v0, "\u031e"

    const/16 v2, 0xe

    aput-object v0, v1, v2

    const-string v0, "\u031f"

    const/16 v2, 0xf

    aput-object v0, v1, v2

    const-string v0, "\u0320"

    const/16 v2, 0x10

    aput-object v0, v1, v2

    .line 4114
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0, v1}, Lkl/ime/oh/C;->s([Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    :cond_5
    new-array v1, v10, [Ljava/lang/String;

    const-string v3, "\u0241"

    aput-object v3, v1, v0

    const-string v0, "\u0295"

    aput-object v0, v1, v2

    const-string v0, "\u02a1"

    aput-object v0, v1, v7

    const-string v0, "\u02a2"

    aput-object v0, v1, v4

    const-string v0, "\u0296"

    aput-object v0, v1, v9

    const-string v0, "\u01be"

    aput-object v0, v1, v6

    const-string v0, "\u02c0"

    aput-object v0, v1, v8

    const-string v0, "\u0242"

    aput-object v0, v1, v5

    .line 4119
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0, v1}, Lkl/ime/oh/C;->s([Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    :cond_6
    if-ne v1, v7, :cond_7

    .line 4129
    sget-object v4, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v4}, Lkl/ime/oh/W;->c1()C

    move-result v4

    invoke-static {v4}, Lkl/ime/oh/UR;->m1(I)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 4130
    sget-object v4, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v4}, Lkl/ime/oh/W;->lc()C

    move-result v4

    .line 4131
    invoke-static {v4}, Lkl/ime/oh/UR;->m(I)Z

    move-result v4

    if-nez v4, :cond_7

    iget-object v0, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 4133
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->c1()C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkl/ime/oh/UD;->cmt(Ljava/lang/CharSequence;)V

    .line 4134
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v2}, Lkl/ime/oh/W;->eat(I)V

    .line 4135
    invoke-direct {p0}, Lkl/ime/oh/I;->sct()V

    goto/16 :goto_1

    .line 4143
    :cond_7
    sget-object v4, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v4}, Lkl/ime/oh/W;->c1()C

    move-result v4

    if-lez v1, :cond_8

    .line 4144
    invoke-static {v4}, Lkl/ime/oh/H;->isH(C)Z

    move-result v4

    .line 4149
    :cond_8
    sget-object v4, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    const/4 v5, 0x0

    if-nez v4, :cond_9

    sget-object v6, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-static {v6, v5}, Lkl/ime/go/UserDictAutoText;->injectIntoList(Lkl/ime/oh/W;Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    goto :goto_4

    .line 4150
    :cond_9
    invoke-static {}, Lkl/ime/oh/Old;->dicParam()V

    .line 4151
    sget-object v4, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v4}, Lkl/ime/oh/W;->ns()Z

    move-result v4

    if-eqz v4, :cond_a

    iget v4, p0, Lkl/ime/oh/I;->th:I

    const/16 v8, 0x1f4

    if-ge v4, v8, :cond_a

    add-int/2addr v4, v6

    iput v4, p0, Lkl/ime/oh/I;->th:I

    goto :goto_2

    :cond_a
    const/16 v4, 0x64

    iput v4, p0, Lkl/ime/oh/I;->th:I

    .line 4155
    :goto_2
    sget-object v4, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    sget-object v6, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object v8, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    invoke-virtual {v4, v5, v6, v0, v8}, Lkl/ime/oh/Suggest;->getSuggestions(Landroid/view/View;Lkl/ime/oh/W;ZLjava/lang/CharSequence;)Ljava/util/List;

    move-result-object v5

    invoke-static {v6, v5}, Lkl/ime/go/UserDictAutoText;->injectIntoList(Lkl/ime/oh/W;Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    .line 4158
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_b

    const-string v4, "PZY"

    sget-object v6, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v6, v6, Lkl/ime/oh/L;->zt:I

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v6, -0x1

    if-ne v4, v6, :cond_b

    .line 4160
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    invoke-virtual {v4}, Lkl/ime/oh/K$ST;->rs()V

    .line 4161
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    invoke-virtual {v4}, Lkl/ime/oh/K$TE1;->rs()V

    :cond_b
    iget-boolean v4, p0, Lkl/ime/oh/I;->ca:Z

    .line 4177
    sget-object v6, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-boolean v6, v6, Lkl/ime/oh/S;->ac:Z

    if-eqz v6, :cond_c

    sget-object v6, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    if-eqz v6, :cond_c

    invoke-virtual {v6}, Lkl/ime/oh/Suggest;->hasMinimalCorrection()Z

    move-result v6

    if-eqz v6, :cond_c

    const/4 v6, 0x1

    goto :goto_3

    :cond_c
    const/4 v6, 0x0

    :goto_3
    or-int/2addr v4, v6

    iput-boolean v4, p0, Lkl/ime/oh/I;->ca:Z

    .line 4188
    :goto_4
    sget-object v4, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    .line 4189
    invoke-virtual {v4}, Lkl/ime/oh/LC;->phw()Z

    move-result v4

    if-eqz v4, :cond_f

    .line 4203
    sget-object v4, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v4}, Lkl/ime/oh/W;->lc()C

    move-result v4

    .line 4215
    sget-object v6, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    invoke-virtual {v6, v4, v1}, Lkl/ime/oh/H;->suggest(CI)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_e

    iput-boolean v2, p0, Lkl/ime/oh/I;->ca:Z

    if-eqz v5, :cond_f

    .line 4237
    aget-object v4, v1, v0

    .line 4238
    sget-object v6, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v6}, Lkl/ime/oh/W;->ns()Z

    move-result v6

    if-nez v6, :cond_d

    if-eqz v4, :cond_d

    .line 4239
    sget-object v6, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v2

    invoke-virtual {v4, v0, v8}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v6, v2}, Lkl/ime/oh/I;->sct(Ljava/lang/CharSequence;)V

    .line 4243
    :cond_d
    invoke-static {v5, v1, v0}, Lkl/ime/oh/Old;->add(Ljava/util/List;[Ljava/lang/String;I)V

    goto :goto_5

    .line 4247
    :cond_e
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->ns()Z

    move-result v1

    if-nez v1, :cond_f

    .line 4248
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->rs()V

    :cond_f
    :goto_5
    if-eqz v5, :cond_10

    .line 4252
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    :cond_10
    if-ge v0, v7, :cond_11

    .line 4253
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_11

    goto/16 :goto_1

    .line 4254
    :cond_11
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v1, v5}, Lkl/ime/oh/C;->s(Ljava/util/List;)V

    if-eqz v5, :cond_12

    const/16 v1, 0x32

    if-ge v0, v1, :cond_12

    .line 4255
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->ns()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 4259
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->ot()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v5}, Lkl/ime/oh/I;->trf(Ljava/lang/String;Ljava/util/List;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_12
    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 4262
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 4263
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 4262
    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 4263
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v1}, Lkl/ime/oh/V;->iv()V

    .line 4265
    throw v0
.end method

.method p(Ljava/lang/Object;)V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, p0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, p0, Lkl/ime/oh/I;->hwk:Z

    .line 2627
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v2

    iput-object v2, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-nez v2, :cond_1

    return-void

    .line 2630
    :cond_1
    invoke-interface {v2}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    .line 2631
    sget-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v2}, Lkl/ime/oh/W;->lc()C

    move-result v2

    invoke-static {v2}, Lkl/ime/go/CalcEngine;->interceptChar(C)Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lkl/ime/oh/W;->rs()V

    :cond_2
    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    :cond_3
    return-void

    .line 2634
    :cond_4
    :try_start_0
    invoke-direct {p0}, Lkl/ime/oh/I;->sp()Z

    move-result v3

    const/4 v4, 0x7

    const/4 v5, 0x2

    const/16 v6, 0x20

    if-eqz v3, :cond_c

    if-eq v2, v5, :cond_b

    if-eq v2, v4, :cond_a

    const p1, 0xf822

    if-eq v2, p1, :cond_5

    const p1, 0xf825

    if-eq v2, p1, :cond_b

    goto :goto_1

    :cond_5
    const/16 v2, 0x20

    :goto_1
    if-eq v2, v6, :cond_8

    .line 2666
    invoke-static {v2}, Lkl/ime/oh/UR;->isWordSep(C)Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean p1, p1, Lkl/ime/oh/W;->nc:Z

    if-nez p1, :cond_6

    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte p1, p1, Lkl/ime/oh/K$MT;->c:B

    if-gtz p1, :cond_6

    goto :goto_2

    .line 2695
    :cond_6
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->lcb()C

    move-result p1

    iget-boolean v0, p0, Lkl/ime/oh/I;->isbs:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lkl/ime/oh/I;->isp:Z

    if-eqz v0, :cond_7

    iget-char v0, p0, Lkl/ime/oh/I;->pc:C

    .line 2696
    invoke-static {v0}, Lkl/ime/oh/UR;->isp(C)Z

    move-result v0

    if-eqz v0, :cond_7

    if-eqz p1, :cond_7

    invoke-virtual {p0, v6}, Lkl/ime/oh/I;->skc(C)V

    :cond_7
    iget-object p1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 2697
    invoke-virtual {p1}, Lkl/ime/oh/UD;->sct()V

    .line 2698
    invoke-direct {p0}, Lkl/ime/oh/I;->sct()V

    .line 2699
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->ns()Z

    move-result p1

    xor-int/2addr p1, v1

    iput-boolean p1, p0, Lkl/ime/oh/I;->isp:Z

    iget-boolean p1, p0, Lkl/ime/oh/I;->pw:Z

    if-eqz p1, :cond_13

    .line 2703
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc()V

    goto/16 :goto_4

    :cond_8
    :goto_2
    if-ne v2, v6, :cond_9

    .line 2674
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {p1}, Lkl/ime/oh/L;->zy()Z

    move-result p1

    if-eqz p1, :cond_9

    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->size()I

    move-result p1

    if-le p1, v1, :cond_9

    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 2676
    invoke-virtual {p1, v5}, Lkl/ime/oh/W;->lc(I)C

    move-result p1

    invoke-static {p1}, Lkl/ime/oh/H;->IsBopomofoAll(C)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 2677
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->cs()V

    .line 2678
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/16 v0, 0xaf

    invoke-virtual {p1, v0}, Lkl/ime/oh/W;->ac(I)V

    .line 2679
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->n()V

    iget-object p1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 2680
    invoke-virtual {p1}, Lkl/ime/oh/UD;->sct()V

    .line 2681
    invoke-direct {p0}, Lkl/ime/oh/I;->sct()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2772
    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 2773
    invoke-direct {p0, v2}, Lkl/ime/oh/I;->calc(C)V

    return-void

    .line 2686
    :cond_9
    :try_start_1
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->cs()V

    iget-object p1, p0, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;

    .line 2687
    invoke-virtual {p1, v2}, Lkl/ime/oh/I$T;->cmw1(C)V

    .line 2688
    invoke-direct {p0}, Lkl/ime/oh/I;->pdk()V

    goto/16 :goto_4

    .line 2656
    :cond_a
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->cs()V

    .line 2657
    invoke-virtual {p0}, Lkl/ime/oh/I;->etr()V

    goto/16 :goto_4

    .line 2650
    :cond_b
    invoke-virtual {p0}, Lkl/ime/oh/I;->del()V

    iput-boolean v0, p0, Lkl/ime/oh/I;->isp:Z

    goto/16 :goto_4

    :cond_c
    if-eq v2, v5, :cond_12

    if-eq v2, v4, :cond_11

    if-ne p1, p0, :cond_d

    iget-object p1, p0, Lkl/ime/oh/I;->m:Lkl/ime/oh/MT;

    .line 2733
    invoke-virtual {p1}, Lkl/ime/oh/MT;->uc()Z

    move-result p1

    if-eqz p1, :cond_d

    .line 2734
    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    :cond_d
    iget-boolean p1, p0, Lkl/ime/oh/I;->sc:Z

    if-eqz p1, :cond_f

    iget-boolean p1, p0, Lkl/ime/oh/I;->p:Z

    if-eqz p1, :cond_f

    iget-object p1, p0, Lkl/ime/oh/I;->sp2_:Ljava/lang/String;

    .line 2738
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_f

    if-ne v2, v6, :cond_f

    .line 2740
    invoke-direct {p0}, Lkl/ime/oh/I;->ppc()C

    move-result p1

    iget-char v3, p0, Lkl/ime/oh/I;->pc:C

    if-ne v3, v6, :cond_f

    iget-object v3, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2743
    invoke-interface {v3, v1, v0}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    iget-object v3, p0, Lkl/ime/oh/I;->sp2_:Ljava/lang/String;

    .line 2745
    invoke-virtual {v3, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    const/4 v3, -0x1

    if-eq p1, v3, :cond_e

    iget-object v3, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2747
    invoke-interface {v3, v1, v0}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    :cond_e
    add-int/2addr p1, v1

    iget-object v0, p0, Lkl/ime/oh/I;->sp2_:Ljava/lang/String;

    .line 2750
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/2addr p1, v3

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    move v2, p1

    .line 2755
    :cond_f
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->size()I

    move-result p1

    if-le p1, v1, :cond_10

    .line 2756
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1, v5}, Lkl/ime/oh/W;->lc(I)C

    move-result p1

    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->skc(C)V

    .line 2758
    :cond_10
    invoke-virtual {p0, v2}, Lkl/ime/oh/I;->skc(C)V

    .line 2761
    invoke-direct {p0}, Lkl/ime/oh/I;->pdk()V

    .line 2762
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    goto :goto_3

    .line 2727
    :cond_11
    invoke-direct {p0}, Lkl/ime/oh/I;->cr()V

    goto :goto_3

    .line 2721
    :cond_12
    invoke-virtual {p0}, Lkl/ime/oh/I;->del()V

    .line 2766
    :goto_3
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->rs()V

    .line 2767
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc1()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_13
    :goto_4
    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2772
    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 2773
    invoke-direct {p0, v2}, Lkl/ime/oh/I;->calc(C)V

    return-void
.end method

.method public paste()V
    .locals 1

    const/4 v0, 0x1

    .line 5474
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->ous(I)V

    iget-object v0, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 5475
    invoke-virtual {v0}, Lkl/ime/oh/UD;->ds()V

    const v0, 0x1020022

    .line 5476
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->pcma(I)V

    iget-object v0, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 5477
    invoke-virtual {v0}, Lkl/ime/oh/UD;->paste()V

    return-void
.end method

.method public pcb(I)V
    .locals 1

    if-ltz p1, :cond_1

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/I;->cm:Lkl/ime/oh/CM;

    .line 5664
    invoke-virtual {v0, p1}, Lkl/ime/oh/CM;->p(I)Landroid/content/ClipData;

    move-result-object p1

    const/16 v0, 0xb

    .line 5665
    invoke-static {v0}, Lkl/ime/oh/Old;->api(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 5666
    invoke-virtual {p1, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->cm2(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 5667
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/I;->paste()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method public pcma(I)V
    .locals 1

    .line 5080
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 5083
    :cond_0
    invoke-interface {v0, p1}, Landroid/view/inputmethod/InputConnection;->performContextMenuAction(I)Z

    return-void
.end method

.method public prw(Ljava/lang/CharSequence;)V
    .locals 8

    iget-boolean v0, p0, Lkl/ime/oh/I;->npl:Z

    if-nez v0, :p05_prw_block

    iget-boolean v0, p0, Lkl/ime/oh/I;->pw1:Z

    if-eqz v0, :p05_prw_ok

    :p05_prw_block
    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    iput-object v0, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;

    return-void

    :p05_prw_ok

    .line 5265
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    const/4 v1, 0x0

    iput-object v1, v0, Lkl/ime/oh/C;->zhnw:[Ljava/lang/String;

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 5268
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lkl/ime/oh/UR;->rcs1(C)Z

    move-result v1

    if-nez v1, :cond_b

    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v1, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v2, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v1, v2, :cond_1

    goto/16 :goto_4

    .line 5273
    :cond_1
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v1, v1, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    const/4 v2, 0x1

    const-string v3, " "

    if-eqz v1, :cond_6

    .line 5274
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v1, v1, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    sget-object v1, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    if-eqz v1, :cond_3

    .line 5276
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v1, v1, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    sget-object v4, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-boolean v4, v4, Lkl/ime/oh/LC;->nsp:Z

    if-eqz v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lkl/ime/oh/NW;->get(Ljava/lang/CharSequence;)I

    move-result v1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    const/4 v4, 0x5

    if-ge v1, v4, :cond_4

    .line 5278
    sget-object v4, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v4, v4, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    invoke-virtual {v4, p1}, Lkl/ime/oh/NW;->get(Ljava/lang/CharSequence;)I

    move-result v4

    add-int/2addr v1, v4

    :cond_4
    if-nez v1, :cond_6

    .line 5280
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 5281
    array-length v4, v1

    const/4 v5, 0x2

    if-le v4, v5, :cond_5

    .line 5284
    sget-object v4, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v4, v4, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    array-length v7, v1

    sub-int/2addr v7, v5

    aget-object v5, v1, v7

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v5, v1

    sub-int/2addr v5, v2

    aget-object v1, v1, v5

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5285
    invoke-virtual {v4, v1}, Lkl/ime/oh/NW;->get(Ljava/lang/CharSequence;)I

    :cond_5
    iget-object v1, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    if-eqz v1, :cond_6

    .line 5292
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 5293
    array-length v4, v1

    if-le v4, v2, :cond_6

    .line 5295
    sget-object v4, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v4, v4, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    array-length v6, v1

    sub-int/2addr v6, v2

    aget-object v1, v1, v6

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lkl/ime/oh/NW;->get(Ljava/lang/CharSequence;)I

    .line 5302
    :cond_6
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v1, v1, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    if-eqz v1, :cond_a

    iget-object v1, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    if-eqz v1, :cond_a

    iget-object v1, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;

    if-eqz v1, :cond_9

    .line 5305
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v1, v1, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    sget-object v4, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-boolean v4, v4, Lkl/ime/oh/LC;->nsp:Z

    if-eqz v4, :cond_7

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    .line 5306
    :cond_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5305
    :goto_2
    invoke-virtual {v1, v3, p1}, Lkl/ime/oh/NW;->put(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 5307
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v1, v1, Lkl/ime/oh/L;->zt:I

    const/4 v3, -0x1

    if-ne v1, v3, :cond_8

    iget-object v1, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    invoke-interface {v1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 5308
    :cond_8
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    iget-object v1, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, p1}, Lkl/ime/oh/NW;->put(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 5310
    :cond_9
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    iget-object v1, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, p1}, Lkl/ime/oh/NW;->put(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    :cond_a
    :goto_3
    iget-object v0, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    iput-object v0, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;

    iput-object p1, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    .line 5317
    invoke-virtual {p0, v2}, Lkl/ime/oh/I;->ous(I)V

    return-void

    .line 5269
    :cond_b
    :goto_4
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    return-void
.end method

.method ps(Ljava/lang/CharSequence;IZ)V
    .locals 9

    .line 3338
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    invoke-virtual {v0}, Lkl/ime/oh/K$ST;->rs()V

    .line 3339
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    invoke-virtual {v0}, Lkl/ime/oh/K$TE1;->rs()V

    .line 3346
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->ci2:[Landroid/view/inputmethod/CompletionInfo;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    if-lez p2, :cond_0

    .line 3347
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->ci2:[Landroid/view/inputmethod/CompletionInfo;

    array-length v0, v0

    add-int/2addr v0, v1

    if-ge p2, v0, :cond_0

    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3348
    sget-object p3, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object p3, p3, Lkl/ime/oh/C;->ci2:[Landroid/view/inputmethod/CompletionInfo;

    sub-int/2addr p2, v1

    aget-object p2, p3, p2

    invoke-interface {p1, p2}, Landroid/view/inputmethod/InputConnection;->commitCompletion(Landroid/view/inputmethod/CompletionInfo;)Z

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 3356
    :cond_1
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v0}, Lkl/ime/oh/S;->vb()V

    .line 3357
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget v0, v0, Lkl/ime/oh/S;->snd:F

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    .line 3358
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget v2, v2, Lkl/ime/oh/S;->snd:F

    const/4 v3, 0x6

    invoke-virtual {v0, v3, v2}, Lkl/ime/oh/I;->sef(IF)V

    .line 3362
    :cond_2
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge v0, v1, :cond_3

    return-void

    :cond_3
    const/4 v2, 0x0

    .line 3375
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/4 v4, -0x1

    if-ne v0, v1, :cond_6

    .line 3392
    sget-object v5, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v5, v3}, Lkl/ime/oh/K;->ll(C)Z

    move-result v5

    if-eqz v5, :cond_4

    return-void

    .line 3395
    :cond_4
    invoke-static {v3}, Lkl/ime/oh/UR;->f8(C)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 3397
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p1, v2, v3, v4}, Lkl/ime/oh/K;->ed(ZCI)Z

    return-void

    .line 3405
    :cond_5
    invoke-static {v3}, Lkl/ime/oh/UR;->isWordSep(C)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 3406
    invoke-direct {p0, v3}, Lkl/ime/oh/I;->fw(C)C

    move-result p1

    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->cmw(C)V

    return-void

    .line 3418
    :cond_6
    sget-object v5, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v5, p2}, Lkl/ime/oh/C;->ip(I)Z

    move-result v5

    const/16 v6, 0x20

    if-eqz v5, :cond_9

    .line 3427
    invoke-direct {p0, p1, v0}, Lkl/ime/oh/I;->ddd(Ljava/lang/CharSequence;I)Z

    move-result v7

    if-eqz v7, :cond_7

    return-void

    :cond_7
    const/4 v7, 0x2

    if-le v0, v7, :cond_9

    .line 3438
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    const/16 v8, 0x2e

    if-eq v7, v8, :cond_8

    const/16 v8, 0x40

    if-eq v7, v8, :cond_8

    goto :goto_0

    :cond_8
    iget-char v7, p0, Lkl/ime/oh/I;->pc:C

    if-ne v7, v6, :cond_9

    iget-object v7, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3443
    invoke-interface {v7, v1, v2}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    :cond_9
    :goto_0
    iget-object v7, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3454
    invoke-interface {v7}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    const/16 v7, 0x200b

    if-nez v5, :cond_c

    if-eqz p3, :cond_c

    .line 3456
    :try_start_0
    sget-object p3, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean p3, p3, Lkl/ime/oh/C;->emj:Z

    if-nez p3, :cond_c

    .line 3457
    invoke-static {v3}, Lkl/ime/oh/H;->isH(C)Z

    move-result p3

    .line 3458
    sget-object v5, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v5, v5, Lkl/ime/oh/L;->zt:I

    if-eq v5, v4, :cond_c

    const/16 v5, 0x3d

    if-eq v3, v5, :cond_c

    const/16 v5, 0xab

    if-eq v3, v5, :cond_a

    const/16 v5, 0x2039

    if-eq v3, v5, :cond_b

    if-eq v3, v7, :cond_c

    .line 3473
    invoke-static {v3}, Lkl/ime/oh/H;->IsCJKPunct(C)Z

    move-result v5

    if-nez v5, :cond_c

    .line 3474
    invoke-static {v3}, Lkl/ime/oh/UR;->enclosed(C)Z

    move-result v3

    if-nez v3, :cond_c

    .line 3475
    invoke-virtual {p0, p1, v0, p3}, Lkl/ime/oh/I;->zhps(Ljava/lang/CharSequence;IZ)Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p3, :cond_c

    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3590
    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    return-void

    .line 3464
    :cond_a
    :try_start_1
    sget-object p3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p3}, Lkl/ime/oh/I;->del2()V

    .line 3466
    :cond_b
    sget-object p3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p3}, Lkl/ime/oh/I;->del2()V

    .line 3467
    invoke-interface {p1, v1, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    sub-int/2addr v0, v1

    .line 3468
    invoke-virtual {p0, p1, v0, v1}, Lkl/ime/oh/I;->zhps(Ljava/lang/CharSequence;IZ)Z

    move-result p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p3, :cond_c

    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3590
    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    return-void

    :cond_c
    :try_start_2
    iget-boolean p3, p0, Lkl/ime/oh/I;->asw:Z

    if-eqz p3, :cond_f

    .line 3515
    sget-object p3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p3}, Lkl/ime/oh/LC;->udx()Z

    move-result p3

    if-nez p3, :cond_f

    sget-object p3, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object p3, p3, Lkl/ime/oh/C;->s:Ljava/util/List;

    if-eqz p3, :cond_f

    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p3

    const/16 v0, 0x41

    if-lt p3, v0, :cond_f

    sget-object p3, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    if-eqz p3, :cond_f

    if-nez p2, :cond_d

    sget-object p2, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    iget-boolean p2, p2, Lkl/ime/oh/Suggest;->ivw:Z

    if-eqz p2, :cond_e

    :cond_d
    sget-object p2, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    .line 3520
    invoke-virtual {p2}, Lkl/ime/oh/Suggest;->hasMinimalCorrection()Z

    move-result p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez p2, :cond_f

    .line 3526
    :cond_e
    :try_start_3
    invoke-virtual {p0, p1, v1}, Lkl/ime/oh/I;->addWordToDictionary(Ljava/lang/CharSequence;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catchall_0
    :try_start_4
    nop

    .line 3543
    :cond_f
    :goto_1
    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean p2, p2, Lkl/ime/oh/C;->emj:Z

    if-eqz p2, :cond_10

    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean p2, p2, Lkl/ime/oh/C;->moved:Z

    if-eqz p2, :cond_10

    .line 3544
    invoke-direct {p0}, Lkl/ime/oh/I;->pd()Z

    .line 3545
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->cm(Ljava/lang/CharSequence;)V

    .line 3547
    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean p2, p2, Lkl/ime/oh/C;->emj1:Z

    if-eqz p2, :cond_13

    .line 3548
    invoke-static {p1}, Lkl/ime/oh/E;->rmb(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 3550
    :cond_10
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->cm(Ljava/lang/CharSequence;)V

    iget-boolean p2, p0, Lkl/ime/oh/I;->ps:Z

    if-eqz p2, :cond_12

    .line 3551
    sget-object p2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p2}, Lkl/ime/oh/LC;->nsp()Z

    move-result p2

    if-nez p2, :cond_12

    const-string p2, "./"

    .line 3555
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p3

    sub-int/2addr p3, v1

    invoke-interface {p1, p3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-eq p2, v4, :cond_11

    .line 3556
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p2

    if-eq p2, v7, :cond_12

    :cond_11
    iget-char p2, p0, Lkl/ime/oh/I;->pc:C

    iput-char p2, p0, Lkl/ime/oh/I;->ppc:C

    iput-char v6, p0, Lkl/ime/oh/I;->pc:C

    .line 3560
    invoke-virtual {p0, v6}, Lkl/ime/oh/I;->skc(C)V

    .line 3561
    invoke-direct {p0}, Lkl/ime/oh/I;->nc()C

    move-result p2

    if-ne p2, v6, :cond_12

    iget-object p2, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3562
    invoke-interface {p2, v2, v1}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    .line 3566
    :cond_12
    sget-object p2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object p2, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object p3, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne p2, p3, :cond_13

    .line 3567
    sget-object p2, Lkl/ime/oh/Old;->dicJa:Lkl/ime/oh/CC;

    invoke-virtual {p2, p1}, Lkl/ime/oh/CC;->learnWord(Ljava/lang/CharSequence;)V

    .line 3568
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    sget-object p2, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    new-array p3, v1, [Ljava/lang/String;

    const-string v0, ""

    aput-object v0, p3, v2

    invoke-virtual {p2, p3}, Lkl/ime/oh/Suggest;->getSuggestions([Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lkl/ime/oh/C;->s(Ljava/util/List;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_13
    :goto_2
    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3590
    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 3596
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p1}, Lkl/ime/oh/K;->ulck3()V

    .line 3597
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean p1, p1, Lkl/ime/oh/L;->am1:Z

    if-eqz p1, :cond_14

    .line 3598
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    :cond_14
    return-void

    :catchall_1
    move-exception p1

    iget-object p2, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3590
    invoke-interface {p2}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 3594
    throw p1
.end method

.method rct(Z)V
    .locals 11

    .line 1518
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-nez v0, :cond_0

    return-void

    .line 1526
    :cond_0
    invoke-direct {p0}, Lkl/ime/oh/I;->gcp()I

    move-result v0

    if-gtz v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 1528
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    if-nez p1, :cond_2

    .line 1530
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc()V

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/16 v1, 0x58

    const/4 v2, 0x0

    .line 1544
    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_4

    :cond_3
    :goto_0
    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 1685
    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    return-void

    .line 1550
    :cond_4
    :try_start_1
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_3

    iget-char v4, p0, Lkl/ime/oh/I;->pc:C

    iput-char v4, p0, Lkl/ime/oh/I;->ppc:C

    add-int/lit8 v4, v3, -0x1

    .line 1553
    invoke-interface {v0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    iput-char v4, p0, Lkl/ime/oh/I;->pc:C

    const/4 v4, 0x0

    :goto_1
    const/4 v5, 0x1

    if-ge v4, v3, :cond_7

    sub-int v6, v3, v4

    sub-int/2addr v6, v5

    .line 1557
    invoke-interface {v0, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    if-eqz p1, :cond_5

    .line 1558
    invoke-static {v6}, Lkl/ime/oh/UR;->m(I)Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_2

    :cond_5
    invoke-static {v6}, Lkl/ime/oh/UR;->rcs(C)Z

    move-result v6

    if-eqz v6, :cond_6

    goto :goto_2

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_7
    :goto_2
    if-eqz v4, :cond_3

    .line 1562
    sget-object v6, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v6}, Lkl/ime/oh/LC;->nbc()Z

    move-result v6

    if-eqz v6, :cond_8

    if-nez p1, :cond_8

    goto :goto_0

    :cond_8
    iget-object v6, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 1565
    invoke-interface {v6, v1, v2}, Landroid/view/inputmethod/InputConnection;->getTextAfterCursor(II)Ljava/lang/CharSequence;

    move-result-object v6

    if-nez v6, :cond_9

    goto :goto_0

    .line 1569
    :cond_9
    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v7

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v7, :cond_c

    .line 1571
    invoke-interface {v6, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    if-eqz p1, :cond_a

    .line 1572
    invoke-static {v9}, Lkl/ime/oh/UR;->m(I)Z

    move-result v9

    if-nez v9, :cond_b

    goto :goto_4

    :cond_a
    invoke-static {v9}, Lkl/ime/oh/UR;->rcs(C)Z

    move-result v9

    if-eqz v9, :cond_b

    goto :goto_4

    :cond_b
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_c
    :goto_4
    add-int v7, v8, v4

    if-lez v7, :cond_11

    sub-int v9, v3, v4

    .line 1589
    invoke-interface {v0, v9}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v10

    invoke-static {v10}, Lkl/ime/oh/UR;->emj(I)Z

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v10, :cond_11

    if-ge v7, v1, :cond_11

    const/4 v1, 0x0

    if-eqz p1, :cond_10

    .line 1596
    :try_start_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1597
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1602
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->isCJ()Z

    move-result v0

    const/16 v3, 0x2a

    const/16 v4, 0x2f

    if-eqz v0, :cond_d

    const v0, 0xff0b

    const/16 v6, 0x2b

    .line 1603
    invoke-virtual {p1, v0, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const v6, 0xff08

    const/16 v7, 0x28

    .line 1604
    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const v6, 0xff09

    const/16 v7, 0x29

    .line 1605
    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const v6, 0xff0f

    .line 1606
    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const v6, 0xff0a

    .line 1607
    invoke-virtual {v0, v6, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const v6, 0xff05

    const/16 v7, 0x25

    .line 1608
    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_d
    move-object v0, p1

    :goto_5
    const/16 v6, 0x23

    .line 1612
    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v6, 0xf7

    .line 1613
    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0xd7

    .line 1614
    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x2d

    const v4, 0xff0d

    .line 1615
    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 1618
    invoke-static {v0}, Lkl/ime/oh/I;->rp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "[\\+/\u00f7\uff0d*]"

    .line 1626
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v3, v3

    if-le v3, v5, :cond_11

    .line 1627
    invoke-static {v0}, Lkl/ime/oh/UR;->calc(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v3, v4}, Lkl/ime/oh/I;->nf(D)Ljava/lang/String;

    move-result-object v3

    .line 1628
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v5, v4, -0x1

    .line 1629
    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x30

    const/4 v7, 0x2

    if-ne v5, v6, :cond_e

    sub-int/2addr v4, v7

    .line 1630
    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x2e

    if-ne v5, v6, :cond_e

    .line 1631
    invoke-virtual {v3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 1633
    :cond_e
    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1634
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iput-object v1, p1, Lkl/ime/oh/C;->zhnw:[Ljava/lang/String;

    goto :goto_6

    .line 1636
    :cond_f
    invoke-virtual {p0, v7}, Lkl/ime/oh/I;->ous(I)V

    .line 1637
    invoke-direct {p0, v3}, Lkl/ime/oh/I;->scr(Ljava/lang/CharSequence;)V

    iput-object p1, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_6

    .line 1654
    :cond_10
    :try_start_3
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iput-object v1, p1, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    .line 1655
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->rs()V

    .line 1656
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1, v0, v9, v3}, Lkl/ime/oh/W;->ap(Ljava/lang/CharSequence;II)V

    .line 1657
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1, v6, v2, v8}, Lkl/ime/oh/W;->ap(Ljava/lang/CharSequence;II)V

    .line 1664
    invoke-direct {p0}, Lkl/ime/oh/I;->gcp()I

    move-result p1

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    add-int v1, p1, v8

    .line 1665
    invoke-interface {v0, v1, v1}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    sub-int/2addr p1, v4

    .line 1666
    invoke-interface {v0, p1, v1}, Landroid/view/inputmethod/InputConnection;->setComposingRegion(II)Z

    .line 1668
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->gac()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/I;->ct:Ljava/lang/CharSequence;

    .line 1669
    invoke-virtual {p0}, Lkl/ime/oh/I;->p()V

    iget-object p1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 1674
    invoke-virtual {p1, v6, v4, v8}, Lkl/ime/oh/UD;->ttc(Ljava/lang/CharSequence;II)V

    .line 1675
    invoke-virtual {p0, v5}, Lkl/ime/oh/I;->ous(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception p1

    .line 1681
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_1
    :cond_11
    :goto_6
    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 1685
    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    return-void

    :catchall_2
    move-exception p1

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 1686
    throw p1
.end method

.method rctd(Z)B
    .locals 8

    .line 1773
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    const/4 v1, 0x2

    iput-byte v1, v0, Lkl/ime/oh/C;->tdf:B

    const/4 v0, 0x0

    .line 1778
    :try_start_0
    invoke-direct {p0}, Lkl/ime/oh/I;->gxt()Landroid/view/inputmethod/ExtractedText;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_c

    .line 1779
    iget v4, v2, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    iget v5, v2, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    if-eq v4, v5, :cond_0

    goto/16 :goto_4

    .line 1782
    :cond_0
    iget-object v4, v2, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    if-eqz v4, :cond_c

    .line 1783
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_3

    .line 1785
    iget v2, v2, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    const/16 v5, 0x20

    if-le v2, v3, :cond_1

    add-int/lit8 v6, v2, -0x1

    .line 1786
    invoke-interface {v4, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    goto :goto_0

    :cond_1
    const/16 v6, 0x20

    :goto_0
    iput-char v6, p0, Lkl/ime/oh/I;->pc:C

    if-le v2, v1, :cond_2

    sub-int/2addr v2, v1

    .line 1787
    invoke-interface {v4, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    :cond_2
    iput-char v5, p0, Lkl/ime/oh/I;->ppc:C

    :cond_3
    iget-object v2, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/16 v4, 0x58

    .line 1793
    invoke-interface {v2, v4, v0}, Landroid/view/inputmethod/InputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_d

    .line 1794
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_d

    iget-char v5, p0, Lkl/ime/oh/I;->pc:C

    .line 1799
    invoke-static {v5}, Lkl/ime/oh/UR;->n(I)Z

    move-result v5

    if-eqz v5, :cond_4

    return v0

    :cond_4
    const/4 v5, 0x0

    if-nez p1, :cond_6

    :goto_1
    if-le v4, v5, :cond_5

    sub-int v6, v4, v5

    sub-int/2addr v6, v3

    .line 1807
    invoke-interface {v2, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    invoke-static {v6}, Lkl/ime/oh/UR;->dw(C)Z

    move-result v6

    if-eqz v6, :cond_5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    if-le v4, v5, :cond_6

    :goto_2
    add-int/lit8 v5, v5, 0x1

    :cond_6
    sub-int v6, v4, v5

    if-lez v6, :cond_7

    add-int/lit8 v6, v6, -0x1

    .line 1813
    invoke-interface {v2, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    invoke-static {v6}, Lkl/ime/oh/UR;->rcs(C)Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_2

    :cond_7
    if-eqz p1, :cond_8

    iget-object v6, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz v6, :cond_8

    .line 1818
    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v5, :cond_8

    const/4 v5, 0x0

    iput-object v5, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    move v5, v6

    :cond_8
    if-lez v5, :cond_d

    sub-int v6, v4, v5

    if-ltz v6, :cond_9

    .line 1833
    invoke-interface {v2, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    invoke-static {v7}, Lkl/ime/oh/UR;->emj(I)Z

    move-result v7

    if-eqz v7, :cond_9

    return v3

    :cond_9
    iget-object v7, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 1837
    invoke-interface {v7}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v7, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 1840
    invoke-interface {v7, v5, v0}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    .line 1841
    invoke-interface {v2, v6, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz p1, :cond_b

    iget-object p1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 1843
    invoke-virtual {p1, v2}, Lkl/ime/oh/UD;->uc(Ljava/lang/String;)V

    .line 1845
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->res()V

    .line 1847
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object p1, p1, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    if-nez p1, :cond_a

    .line 1848
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1, v2}, Lkl/ime/oh/W;->set(Ljava/lang/CharSequence;)V

    .line 1850
    :cond_a
    invoke-virtual {p0, v3}, Lkl/ime/oh/I;->ous(I)V

    .line 1852
    invoke-direct {p0}, Lkl/ime/oh/I;->sct()V

    goto :goto_3

    :cond_b
    iget-object p1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 1854
    invoke-virtual {p1, v2}, Lkl/ime/oh/UD;->del(Ljava/lang/CharSequence;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_3
    :try_start_2
    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 1857
    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    return v1

    :catchall_0
    move-exception p1

    iget-object v1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 1858
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_c
    :goto_4
    return v3

    :catchall_1
    move-exception p1

    .line 1863
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_d
    return v0
.end method

.method rd()V
    .locals 3

    .line 4667
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc1()V

    .line 4669
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->nsp()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lkl/ime/oh/I;->obc:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->rctd(Z)B

    move-result v0

    const/4 v2, 0x2

    if-le v2, v0, :cond_2

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iget-boolean v2, p0, Lkl/ime/oh/I;->obc:Z

    if-eqz v2, :cond_1

    if-nez v0, :cond_1

    .line 4670
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->hb()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/4 v2, 0x0

    .line 4672
    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    iget-object v0, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    const-string v2, " "

    .line 4676
    invoke-virtual {v0, v2}, Lkl/ime/oh/UD;->del(Ljava/lang/CharSequence;)V

    .line 4677
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->rctd(Z)B

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    goto :goto_1

    .line 4684
    :cond_1
    invoke-virtual {p0}, Lkl/ime/oh/I;->sdel()V

    iget-object v0, p0, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;

    .line 4685
    invoke-virtual {v0}, Lkl/ime/oh/I$T;->c1()V

    :cond_2
    :goto_1
    return-void
.end method

.method sa()Z
    .locals 2

    .line 5506
    invoke-virtual {p0}, Lkl/ime/oh/I;->gst()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 5507
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return v1

    .line 5508
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lkl/ime/oh/I;->sa1()V

    .line 5509
    invoke-virtual {p0}, Lkl/ime/oh/I;->gst()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 5510
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method sa1()V
    .locals 1

    .line 5519
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc1()V

    const v0, 0x102001f

    .line 5523
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->pcma(I)V

    iget-object v0, p0, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;

    .line 5524
    invoke-virtual {v0}, Lkl/ime/oh/I$T;->sa1()V

    return-void
.end method

.method sa2()V
    .locals 1

    .line 5531
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc1()V

    const v0, 0x102001f

    .line 5532
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->pcma(I)V

    return-void
.end method

.method sct(Ljava/lang/CharSequence;)V
    .locals 3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    .line 2984
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    sub-int/2addr v1, v0

    if-ltz v1, :cond_1

    iget-char v2, p0, Lkl/ime/oh/I;->pc:C

    iput-char v2, p0, Lkl/ime/oh/I;->ppc:C

    .line 2987
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    iput-char v1, p0, Lkl/ime/oh/I;->pc:C

    :cond_1
    iget v1, p0, Lkl/ime/oh/I;->pcb:I

    .line 2990
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->ous(I)V

    :goto_0
    iput-object p1, p0, Lkl/ime/oh/I;->ct:Ljava/lang/CharSequence;

    iget-object v1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 3019
    invoke-interface {v1, p1, v0}, Landroid/view/inputmethod/InputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    return-void
.end method

.method sctc()V
    .locals 6

    iget-object v0, p0, Lkl/ime/oh/I;->ct:Ljava/lang/CharSequence;

    .line 3028
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    iget-object v2, p0, Lkl/ime/oh/I;->sps:Landroid/text/SpannableStringBuilder;

    .line 3030
    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->clear()V

    iget-object v2, p0, Lkl/ime/oh/I;->sps:Landroid/text/SpannableStringBuilder;

    iget-object v3, p0, Lkl/ime/oh/I;->ct:Ljava/lang/CharSequence;

    .line 3032
    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    iget-object v2, p0, Lkl/ime/oh/I;->sps:Landroid/text/SpannableStringBuilder;

    sget-object v3, Lkl/ime/oh/I;->spRed:Landroid/text/style/CharacterStyle;

    const/4 v4, 0x0

    const/16 v5, 0x100

    .line 3034
    invoke-virtual {v2, v3, v4, v0, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    iget-object v2, p0, Lkl/ime/oh/I;->sps:Landroid/text/SpannableStringBuilder;

    sget-object v3, Lkl/ime/oh/I;->spul:Landroid/text/style/CharacterStyle;

    .line 3035
    invoke-virtual {v2, v3, v4, v0, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget-object v2, p0, Lkl/ime/oh/I;->sps:Landroid/text/SpannableStringBuilder;

    .line 3036
    invoke-interface {v0, v2, v1}, Landroid/view/inputmethod/InputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const-string v2, ""

    .line 3038
    invoke-interface {v0, v2, v1}, Landroid/view/inputmethod/InputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    :goto_0
    return-void
.end method

.method scv(Z)V
    .locals 2

    iget-boolean v0, p0, Lkl/ime/oh/I;->p:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lkl/ime/oh/I;->sc:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    and-int/2addr p1, v0

    .line 2373
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->setCandidatesViewShown(Z)V

    iput-boolean p1, p0, Lkl/ime/oh/I;->scv:Z

    return-void
.end method

.method public sdel()V
    .locals 4

    .line 4561
    invoke-virtual {p0}, Lkl/ime/oh/I;->gst()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 4563
    invoke-interface {v0, v2, v1}, Landroid/view/inputmethod/InputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 4564
    iget v3, v1, Lkl/ime/oh/UD;->nss:I

    sub-int/2addr v3, v2

    iput v3, v1, Lkl/ime/oh/UD;->nss:I

    iput v3, v1, Lkl/ime/oh/UD;->nse:I

    :cond_0
    const/16 v1, 0x43

    .line 4566
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->sendDownUpKeyEvents(I)V

    iget-object v1, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 4567
    invoke-virtual {v1, v0}, Lkl/ime/oh/UD;->del(Ljava/lang/CharSequence;)V

    .line 4568
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->fg()V

    return-void
.end method

.method sdu(I)V
    .locals 3

    .line 2434
    invoke-virtual {p0}, Lkl/ime/oh/I;->fc1()V

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2436
    new-instance v1, Landroid/view/KeyEvent;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p1}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 2437
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v1, 0x786c

    invoke-virtual {v0, v1}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2438
    invoke-static {}, Lkl/ime/oh/I;->slp()V

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2439
    new-instance v1, Landroid/view/KeyEvent;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    return-void
.end method

.method sdu(ZZZI)V
    .locals 21

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v14, p4

    iget-boolean v2, v0, Lkl/ime/oh/I;->wb:Z

    const/16 v15, 0x3b

    const/4 v13, 0x1

    const/4 v3, 0x0

    if-nez v2, :cond_6

    if-nez p2, :cond_6

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    iget-object v2, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2500
    new-instance v4, Landroid/view/KeyEvent;

    invoke-direct {v4, v3, v15}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v2, v4}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    :cond_1
    const/16 v2, 0x71

    if-eqz p2, :cond_2

    iget-object v4, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2503
    new-instance v5, Landroid/view/KeyEvent;

    invoke-direct {v5, v3, v2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v4, v5}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    :cond_2
    const/16 v4, 0x39

    if-eqz p3, :cond_3

    iget-object v5, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2506
    new-instance v6, Landroid/view/KeyEvent;

    invoke-direct {v6, v3, v4}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v5, v6}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    :cond_3
    iget-object v5, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2508
    new-instance v6, Landroid/view/KeyEvent;

    invoke-direct {v6, v3, v14}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v5, v6}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 2509
    invoke-static {}, Lkl/ime/oh/I;->slp()V

    iget-object v3, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2510
    new-instance v5, Landroid/view/KeyEvent;

    invoke-direct {v5, v13, v14}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v3, v5}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    if-eqz p3, :cond_4

    iget-object v3, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2512
    new-instance v5, Landroid/view/KeyEvent;

    invoke-direct {v5, v13, v4}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v3, v5}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    :cond_4
    if-eqz p2, :cond_5

    iget-object v3, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2515
    new-instance v4, Landroid/view/KeyEvent;

    invoke-direct {v4, v13, v2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v3, v4}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    :cond_5
    if-eqz v1, :cond_a

    iget-object v1, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2518
    new-instance v2, Landroid/view/KeyEvent;

    invoke-direct {v2, v13, v15}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v1, v2}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    goto/16 :goto_2

    :cond_6
    :goto_0
    if-eqz p2, :cond_7

    or-int/lit16 v2, v1, 0x1000

    goto :goto_1

    :cond_7
    move v2, v1

    :goto_1
    if-eqz p3, :cond_8

    or-int/lit8 v2, v2, 0x2

    :cond_8
    move/from16 v16, v2

    .line 2481
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    if-eqz v1, :cond_9

    iget-object v2, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2483
    new-instance v4, Landroid/view/KeyEvent;

    invoke-direct {v4, v3, v15}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v2, v4}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    :cond_9
    iget-object v12, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2485
    new-instance v11, Landroid/view/KeyEvent;

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/16 v17, -0x1

    const/16 v18, 0x0

    const/16 v19, 0x6

    move-object v2, v11

    move-wide v3, v5

    move/from16 v8, p4

    move/from16 v10, v16

    move-object v15, v11

    move/from16 v11, v17

    move-object/from16 v20, v12

    move/from16 v12, v18

    const/4 v14, 0x1

    move/from16 v13, v19

    invoke-direct/range {v2 .. v13}, Landroid/view/KeyEvent;-><init>(JJIIIIIII)V

    move-object/from16 v2, v20

    invoke-interface {v2, v15}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 2489
    invoke-static {}, Lkl/ime/oh/I;->slp()V

    .line 2490
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iget-object v15, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2491
    new-instance v13, Landroid/view/KeyEvent;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const/4 v7, 0x1

    const/4 v11, -0x1

    const/4 v12, 0x0

    const/16 v17, 0x6

    move-object v2, v13

    move-object v14, v13

    move/from16 v13, v17

    invoke-direct/range {v2 .. v13}, Landroid/view/KeyEvent;-><init>(JJIIIIIII)V

    invoke-interface {v15, v14}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    if-eqz v1, :cond_a

    iget-object v1, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 2496
    new-instance v2, Landroid/view/KeyEvent;

    const/16 v3, 0x3b

    const/4 v4, 0x1

    invoke-direct {v2, v4, v3}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v1, v2}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    :cond_a
    :goto_2
    return-void
.end method

.method public se()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/I;->se1:Lkl/ime/oh/I$SE;

    if-nez v0, :cond_0

    .line 5788
    new-instance v0, Lkl/ime/oh/I$SE;

    invoke-direct {v0, p0}, Lkl/ime/oh/I$SE;-><init>(Lkl/ime/oh/I;)V

    iput-object v0, p0, Lkl/ime/oh/I;->se1:Lkl/ime/oh/I$SE;

    :cond_0
    return-void
.end method

.method public sef(IF)V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/I;->mAudioManager:Landroid/media/AudioManager;

    iget-boolean v1, p0, Lkl/ime/oh/I;->mSilentMode:Z

    invoke-static {v0, v1, p1, p2}, Lkl/ime/go/ModernKit;->playKeySound(Landroid/media/AudioManager;ZIF)V

    return-void
.end method

.method public shk()Ljava/lang/String;
    .locals 3

    const-string v0, "[HIDE]"

    const-string v1, "[VOICE]"

    const-string v2, ""

    .line 5360
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lkl/ime/oh/I;->shk:I

    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    .line 5361
    aget-object v0, v0, v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    aget-object v0, v0, v1

    :goto_0
    return-object v0
.end method

.method public shk(I)V
    .locals 0

    iput p1, p0, Lkl/ime/oh/I;->shk:I

    if-eqz p1, :cond_0

    .line 5350
    invoke-direct {p0}, Lkl/ime/oh/I;->ss1()V

    goto :goto_0

    .line 5352
    :cond_0
    invoke-direct {p0}, Lkl/ime/oh/I;->ss0()V

    :goto_0
    return-void
.end method

.method public sk()V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/I;->imm:Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lkl/ime/oh/I;->mToken:Landroid/os/IBinder;

    const/4 v2, 0x2

    .line 5072
    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInputFromInputMethod(Landroid/os/IBinder;I)V

    return-void
.end method

.method skc(C)V
    .locals 1

    const/4 v0, 0x5

    .line 4713
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->ous(I)V

    if-nez p1, :cond_0

    return-void

    .line 4718
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v0, p1}, Lkl/ime/oh/L;->g(C)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4721
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lkl/ime/oh/I;->cm1(Ljava/lang/CharSequence;I)V

    return-void

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    .line 4727
    invoke-virtual {v0, p1}, Lkl/ime/oh/UD;->ic(C)V

    .line 4728
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->sendKeyChar(C)V

    iget-char v0, p0, Lkl/ime/oh/I;->pc:C

    iput-char v0, p0, Lkl/ime/oh/I;->ppc:C

    iput-char p1, p0, Lkl/ime/oh/I;->pc:C

    return-void
.end method

.method ssdu(ZI)V
    .locals 2

    .line 2453
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-byte v0, v0, Lkl/ime/oh/K$TE1;->d:B

    const/4 v1, 0x1

    if-lez v0, :cond_0

    .line 2454
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->ous(I)V

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 2457
    invoke-virtual {p0, v1, p1, p1, p2}, Lkl/ime/oh/I;->sdu(ZZZI)V

    goto :goto_0

    .line 2461
    :cond_1
    invoke-virtual {p0, p2}, Lkl/ime/oh/I;->sdu(I)V

    :goto_0
    return-void
.end method

.method public sw()V
    .locals 6

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 5598
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->finishComposingText()Z

    .line 5602
    invoke-direct {p0}, Lkl/ime/oh/I;->gxt()Landroid/view/inputmethod/ExtractedText;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 5609
    :cond_0
    iget-object v1, v0, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 5610
    iget v2, v0, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-ltz v2, :cond_1

    .line 5612
    :goto_0
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ge v2, v4, :cond_1

    invoke-interface {v1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lkl/ime/oh/UR;->dw(C)Z

    move-result v4

    if-nez v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 5614
    :cond_1
    iget v4, v0, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    add-int/lit8 v4, v4, -0x2

    :goto_1
    if-lez v4, :cond_2

    .line 5616
    invoke-interface {v1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lkl/ime/oh/UR;->dw(C)Z

    move-result v5

    if-nez v5, :cond_2

    add-int/lit8 v4, v4, -0x1

    goto :goto_1

    :cond_2
    iget-boolean v1, p0, Lkl/ime/oh/I;->hs:Z

    if-nez v1, :cond_3

    const/16 v0, 0x15

    .line 5628
    invoke-virtual {p0, v3, v0}, Lkl/ime/oh/I;->ssdu(ZI)V

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 5630
    iget v5, v0, Landroid/view/inputmethod/ExtractedText;->startOffset:I

    add-int/2addr v5, v4

    add-int/2addr v5, v3

    iget v0, v0, Landroid/view/inputmethod/ExtractedText;->startOffset:I

    add-int/2addr v0, v2

    invoke-interface {v1, v5, v0}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    :goto_2
    return-void
.end method

.method public tf(C)Landroid/graphics/Typeface;
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    if-eqz v0, :cond_0

    .line 5090
    invoke-virtual {v0, p1}, Lkl/ime/oh/TF;->xtf(C)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p1, p1, Lkl/ime/oh/V;->tf:Landroid/graphics/Typeface;

    :goto_0
    return-object p1
.end method

.method public tg()V
    .locals 1

    .line 5031
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->isInputViewShown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 5032
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->requestHideSelf(I)V

    goto :goto_0

    .line 5034
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/I;->sk()V

    :goto_0
    return-void
.end method

.method tr(Ljava/lang/CharSequence;)V
    .locals 6

    .line 5324
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 5325
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_4

    .line 5327
    invoke-interface {p1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-ne v4, v5, :cond_1

    .line 5329
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 5330
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lkl/ime/oh/I;->prw(Ljava/lang/CharSequence;)V

    .line 5331
    :cond_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_1

    .line 5332
    :cond_1
    invoke-static {v4}, Lkl/ime/oh/UR;->isWordSep(C)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 5333
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_2

    .line 5334
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lkl/ime/oh/I;->prw(Ljava/lang/CharSequence;)V

    .line 5335
    :cond_2
    invoke-virtual {p0}, Lkl/ime/oh/I;->nwc()V

    .line 5336
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_1

    .line 5338
    :cond_3
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method trf()Z
    .locals 2

    .line 1198
    invoke-virtual {p0}, Lkl/ime/oh/I;->gst()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1200
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    if-eqz v1, :cond_0

    .line 1201
    sget-object v1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    invoke-virtual {v1}, Lkl/ime/oh/Suggest;->clearSuggestions()Ljava/util/List;

    .line 1202
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1203
    sget-object v1, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    .line 1204
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 1206
    invoke-direct {p0, v0, v1}, Lkl/ime/oh/I;->trf(Ljava/lang/String;Ljava/util/List;)V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method tz()V
    .locals 2

    iget-boolean v0, p0, Lkl/ime/oh/I;->zw:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lkl/ime/oh/I;->zw:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    const-string v0, "klye.plugin.my"

    .line 4840
    invoke-virtual {p0, v0}, Lkl/ime/oh/I;->cpc(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    .line 4841
    new-instance v1, Lkl/ime/oh/TF;

    invoke-direct {v1, v0}, Lkl/ime/oh/TF;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    .line 4842
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v0}, Lkl/ime/oh/S;->s()V

    return-void
.end method

.method public uc(Lkl/ime/oh/UD$I;Z)V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 5541
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 5544
    iget v1, p1, Lkl/ime/oh/UD$I;->p1:I

    iget v2, p1, Lkl/ime/oh/UD$I;->p1:I

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 5545
    iget v1, p1, Lkl/ime/oh/UD$I;->p2:I

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    if-eqz p2, :cond_0

    .line 5550
    sget-object p2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object p1, p1, Lkl/ime/oh/UD$I;->s:Ljava/lang/CharSequence;

    invoke-virtual {p2, p1}, Lkl/ime/oh/W;->set(Ljava/lang/CharSequence;)V

    .line 5551
    invoke-direct {p0}, Lkl/ime/oh/I;->sct()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 5554
    invoke-interface {p1}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-interface {p2}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 5555
    throw p1
.end method

.method public us()V
    .locals 3

    iget-boolean v0, p0, Lkl/ime/oh/I;->hs:Z

    if-nez v0, :cond_3

    .line 4492
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v0, v0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v0, v0, Lkl/ime/oh/TE$T;->mt:Z

    if-nez v0, :cond_3

    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v0, v0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v0, v0, Lkl/ime/oh/TE$T;->dr:Z

    if-nez v0, :cond_3

    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v0, v0, Lkl/ime/oh/K;->lck:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lkl/ime/oh/I;->aA:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-eqz v0, :cond_3

    .line 4504
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0}, Lkl/ime/oh/K;->rnl()V

    .line 4508
    invoke-virtual {p0}, Lkl/ime/oh/I;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lkl/ime/oh/I;->pw:Z

    if-nez v1, :cond_3

    .line 4514
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1}, Lkl/ime/oh/LC;->nc()Z

    move-result v1

    if-nez v1, :cond_3

    iget-char v1, p0, Lkl/ime/oh/I;->pc:C

    const/16 v2, 0xa

    if-eq v1, v2, :cond_2

    .line 4515
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6c65

    .line 4517
    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-char v1, p0, Lkl/ime/oh/I;->pc:C

    const/16 v2, 0x20

    if-ne v1, v2, :cond_1

    iget-char v1, p0, Lkl/ime/oh/I;->ppc:C

    const/16 v2, 0x3b

    if-eq v1, v2, :cond_2

    const/16 v2, 0x37e

    if-ne v1, v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    .line 4520
    iget v0, v0, Landroid/view/inputmethod/EditorInfo;->inputType:I

    invoke-interface {v1, v0}, Landroid/view/inputmethod/InputConnection;->getCursorCapsMode(I)I

    move-result v0

    if-eqz v0, :cond_3

    .line 4522
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0}, Lkl/ime/oh/K;->as()V

    goto :goto_1

    .line 4518
    :cond_2
    :goto_0
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0}, Lkl/ime/oh/K;->as()V

    :cond_3
    :goto_1
    return-void
.end method

.method zhps(Ljava/lang/CharSequence;IZ)Z
    .locals 3

    add-int/lit8 v0, p2, -0x1

    .line 3646
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    .line 3650
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget v1, v1, Lkl/ime/oh/W;->i:I

    add-int/lit8 v1, v1, 0x5

    const/4 v2, 0x0

    if-gt v0, v1, :cond_0

    add-int/lit8 p2, p2, -0x1

    .line 3652
    invoke-interface {p1, v2, p2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_0

    .line 3655
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget v0, v0, Lkl/ime/oh/W;->i:I

    :goto_0
    if-nez p2, :cond_1

    return v2

    :cond_1
    const/4 v1, 0x1

    if-eqz p3, :cond_3

    iget-object p3, p0, Lkl/ime/oh/I;->prw2:Ljava/lang/CharSequence;

    .line 3665
    invoke-direct {p0, p1, p2}, Lkl/ime/oh/I;->cm1(Ljava/lang/CharSequence;I)V

    .line 3666
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1, v0}, Lkl/ime/oh/W;->eat(I)V

    .line 3668
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget p1, p1, Lkl/ime/oh/W;->i:I

    if-nez p1, :cond_5

    .line 3669
    invoke-virtual {p0, v1}, Lkl/ime/oh/I;->ous(I)V

    .line 3670
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget p1, p1, Lkl/ime/oh/L;->zt:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_5

    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p1}, Lkl/ime/oh/C;->nw()I

    move-result p1

    const/16 p2, 0x14

    if-ge p1, p2, :cond_5

    iget-object p1, p0, Lkl/ime/oh/I;->prw1:Ljava/lang/CharSequence;

    if-eqz p1, :cond_5

    .line 3671
    invoke-direct {p0, p3}, Lkl/ime/oh/I;->prwC(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 3672
    sget-object p2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p2, p1}, Lkl/ime/oh/W;->set(Ljava/lang/CharSequence;)V

    .line 3674
    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    sget-object p3, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    .line 3675
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    .line 3674
    invoke-virtual {p3, v0, p1}, Lkl/ime/oh/H;->suggest(CI)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lkl/ime/oh/C;->zhnw:[Ljava/lang/String;

    .line 3677
    :try_start_0
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    .line 3679
    invoke-virtual {p1}, Lkl/ime/oh/C;->nw()I

    move-result p1

    if-ne p1, v1, :cond_2

    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object p1, p1, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    sget-object p1, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    .line 3680
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object p2, p2, Lkl/ime/oh/C;->zhnw:[Ljava/lang/String;

    aget-object p2, p2, v2

    .line 3681
    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-ne p1, p2, :cond_2

    .line 3682
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object p1, p1, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    sget-object p1, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3686
    :catchall_0
    :cond_2
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->rs()V

    goto :goto_1

    .line 3694
    :cond_3
    sget-object p2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p2}, Lkl/ime/oh/LC;->zhen()Z

    move-result p2

    if-nez p2, :cond_6

    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p2

    invoke-static {p2}, Lkl/ime/oh/UR;->n(I)Z

    move-result p3

    if-nez p3, :cond_6

    const/16 p3, 0xff

    if-le p2, p3, :cond_4

    invoke-static {p2}, Lkl/ime/oh/H;->IsBopomofoAll(C)Z

    move-result p2

    if-nez p2, :cond_4

    goto :goto_2

    .line 3699
    :cond_4
    sget-object p2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p2, p1, v0}, Lkl/ime/oh/W;->setH(Ljava/lang/CharSequence;I)V

    .line 3702
    :cond_5
    :goto_1
    invoke-direct {p0}, Lkl/ime/oh/I;->sct()V

    return v1

    .line 3696
    :cond_6
    :goto_2
    invoke-virtual {p0, p1}, Lkl/ime/oh/I;->cm(Ljava/lang/CharSequence;)V

    return v1
.end method
