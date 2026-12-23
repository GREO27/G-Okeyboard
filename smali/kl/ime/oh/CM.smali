.class public Lkl/ime/oh/CM;
.super Ljava/lang/Object;
.source "CM.java"


# static fields
.field private static final CBLM:I = 0xc8

.field private static final DOTS:Ljava/lang/String; = "\u2026"

.field public static pp:Z


# instance fields
.field public l:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Landroid/content/ClipData;",
            ">;"
        }
    .end annotation
.end field

.field private mClipboard:Landroid/content/ClipboardManager;

.field private mPrimaryChangeListener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

.field public pt:J

.field public sz:I


# direct methods
.method constructor <init>()V
    .locals 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lkl/ime/oh/CM;->pt:J

    .line 22
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Lkl/ime/oh/I;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    iput-object v0, p0, Lkl/ime/oh/CM;->mClipboard:Landroid/content/ClipboardManager;

    .line 23
    new-instance v0, Lkl/ime/oh/CM$1;

    invoke-direct {v0, p0}, Lkl/ime/oh/CM$1;-><init>(Lkl/ime/oh/CM;)V

    iput-object v0, p0, Lkl/ime/oh/CM;->mPrimaryChangeListener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    iget-object v1, p0, Lkl/ime/oh/CM;->mClipboard:Landroid/content/ClipboardManager;

    .line 31
    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->addPrimaryClipChangedListener(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V

    .line 32
    invoke-direct {p0}, Lkl/ime/oh/CM;->icb()V

    return-void
.end method

.method static synthetic access$000(Lkl/ime/oh/CM;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Lkl/ime/oh/CM;->updateClipData()V

    return-void
.end method

.method private icb()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/CM;->mClipboard:Landroid/content/ClipboardManager;

    invoke-static {p0, v0}, Lkl/ime/go/ModernKit;->initClipboard(Lkl/ime/oh/CM;Landroid/content/ClipboardManager;)V

    return-void
.end method

.method private updateClipData()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/CM;->mClipboard:Landroid/content/ClipboardManager;

    invoke-static {p0, v0}, Lkl/ime/go/ModernKit;->onClipboardUpdated(Lkl/ime/oh/CM;Landroid/content/ClipboardManager;)V

    return-void
.end method


# virtual methods
.method d()V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/CM;->mClipboard:Landroid/content/ClipboardManager;

    iget-object v1, p0, Lkl/ime/oh/CM;->mPrimaryChangeListener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    .line 62
    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->removePrimaryClipChangedListener(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V

    return-void
.end method

.method public g(I)Ljava/lang/CharSequence;
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    .line 67
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    return-object v1

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    .line 69
    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipData;

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 70
    invoke-virtual {p1, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public g()[Ljava/lang/CharSequence;
    .locals 8

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    .line 74
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    new-array v1, v0, [Ljava/lang/CharSequence;

    .line 75
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_2

    .line 77
    invoke-virtual {p0, v4}, Lkl/ime/oh/CM;->g(I)Ljava/lang/CharSequence;

    move-result-object v5

    aput-object v5, v1, v4

    if-nez v5, :cond_0

    const-string v5, ""

    .line 79
    aput-object v5, v1, v4

    goto :goto_1

    .line 82
    :cond_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v5, "\n"

    .line 85
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    aget-object v6, v1, v4

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 87
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    const/16 v7, 0xc8

    if-le v6, v7, :cond_1

    .line 88
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v6, "\u2026"

    .line 89
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    :cond_1
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public p(I)Landroid/content/ClipData;
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/CM;->mClipboard:Landroid/content/ClipboardManager;

    invoke-static {p0, v0, p1}, Lkl/ime/go/ModernKit;->onClipboardPicked(Lkl/ime/oh/CM;Landroid/content/ClipboardManager;I)Landroid/content/ClipData;

    move-result-object v0

    return-object v0
.end method

.method public rs()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    invoke-static {}, Lkl/ime/go/ModernKit;->clearClipboardHistory()V

    return-void
.end method
