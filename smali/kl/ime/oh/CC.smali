.class public Lkl/ime/oh/CC;
.super Lkl/ime/oh/Dictionary;
.source "CC.java"


# instance fields
.field ja:Lkl/ime/oh/Ja;

.field private mPrjtn:[Ljava/lang/String;

.field private mUrl:Landroid/net/Uri;

.field private p:Landroid/content/ContentProviderClient;


# direct methods
.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Lkl/ime/oh/Dictionary;-><init>()V

    .line 39
    new-instance v0, Lkl/ime/oh/Ja;

    invoke-direct {v0}, Lkl/ime/oh/Ja;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/CC;->ja:Lkl/ime/oh/Ja;

    .line 50
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/CC;->mUrl:Landroid/net/Uri;

    iput-object p2, p0, Lkl/ime/oh/CC;->mPrjtn:[Ljava/lang/String;

    return-void
.end method

.method private static add(Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;)V
    .locals 0

    .line 199
    sget-object p1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    iget-object p1, p1, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static add(Ljava/lang/StringBuilder;Lkl/ime/oh/Dictionary$WordCallback;)V
    .locals 0

    .line 202
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lkl/ime/oh/CC;->add(Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;)V

    return-void
.end method


# virtual methods
.method public finalize()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/CC;->p:Landroid/content/ContentProviderClient;

    if-eqz v0, :cond_0

    .line 89
    invoke-virtual {v0}, Landroid/content/ContentProviderClient;->release()Z

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/CC;->p:Landroid/content/ContentProviderClient;

    :cond_0
    return-void
.end method

.method public getWord(Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;[I)V
    .locals 6

    iget-object p3, p0, Lkl/ime/oh/CC;->p:Landroid/content/ContentProviderClient;

    if-nez p3, :cond_0

    return-void

    .line 218
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    iget-object v0, p0, Lkl/ime/oh/CC;->p:Landroid/content/ContentProviderClient;

    iget-object v1, p0, Lkl/ime/oh/CC;->mUrl:Landroid/net/Uri;

    iget-object v2, p0, Lkl/ime/oh/CC;->mPrjtn:[Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    .line 219
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 222
    :cond_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToLast()Z

    move-result p3

    if-eqz p3, :cond_2

    .line 223
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->isBeforeFirst()Z

    move-result p3

    if-nez p3, :cond_2

    const/4 p3, 0x1

    .line 224
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    const/16 v0, 0x49c8

    .line 234
    invoke-interface {p2, p3, v0}, Lkl/ime/oh/Dictionary$WordCallback;->addWord(Ljava/lang/String;I)Z

    .line 235
    invoke-interface {p1}, Landroid/database/Cursor;->moveToPrevious()Z

    goto :goto_0

    .line 238
    :cond_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 241
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public declared-synchronized getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[I)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object p1, p0, Lkl/ime/oh/CC;->p:Landroid/content/ContentProviderClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    .line 161
    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object p1, p0, Lkl/ime/oh/CC;->ja:Lkl/ime/oh/Ja;

    .line 164
    invoke-virtual {p1}, Lkl/ime/oh/Ja;->jaIme()Ljava/lang/String;

    move-result-object p1

    .line 168
    invoke-virtual {p0, p1, p2, p3}, Lkl/ime/oh/CC;->getWord(Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;[I)V

    .line 169
    sget-boolean p3, Lkl/ime/oh/Ja;->as:Z

    if-eqz p3, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    const/4 v0, 0x1

    if-ne p3, v0, :cond_1

    const/4 p3, 0x0

    invoke-interface {p2, p1, p3}, Lkl/ime/oh/Dictionary$WordCallback;->addWord(Ljava/lang/String;I)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 195
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getWords([Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;[I)V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/CC;->p:Landroid/content/ContentProviderClient;

    if-nez v0, :cond_0

    return-void

    .line 208
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 209
    invoke-virtual {p0, v2, p2, p3}, Lkl/ime/oh/CC;->getWord(Ljava/lang/String;Lkl/ime/oh/Dictionary$WordCallback;[I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public init(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    iget-object v0, p0, Lkl/ime/oh/CC;->p:Landroid/content/ContentProviderClient;

    if-nez v0, :cond_1

    .line 78
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v0, p0, Lkl/ime/oh/CC;->mUrl:Landroid/net/Uri;

    .line 79
    invoke-virtual {p1, v0}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/CC;->p:Landroid/content/ContentProviderClient;

    if-eqz p1, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    new-instance p1, Ljava/lang/Throwable;

    invoke-direct {p1}, Ljava/lang/Throwable;-><init>()V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method public declared-synchronized isValidWord(Ljava/lang/CharSequence;)Z
    .locals 0

    monitor-enter p0

    .line 278
    monitor-exit p0

    const/4 p1, 0x0

    return p1
.end method

.method public learnWord(Ljava/lang/CharSequence;)V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/CC;->p:Landroid/content/ContentProviderClient;

    if-nez v0, :cond_0

    return-void

    .line 250
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Landroid/content/ContentValues;-><init>(I)V

    const-string v1, "word"

    .line 251
    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lkl/ime/oh/CC;->p:Landroid/content/ContentProviderClient;

    iget-object v1, p0, Lkl/ime/oh/CC;->mUrl:Landroid/net/Uri;

    .line 252
    invoke-virtual {p1, v1, v0}, Landroid/content/ContentProviderClient;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 256
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method
