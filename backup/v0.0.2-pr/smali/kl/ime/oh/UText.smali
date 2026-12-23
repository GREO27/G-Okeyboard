.class public Lkl/ime/oh/UText;
.super Lkl/ime/oh/Dictionary;
.source "UText.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/oh/UText$Notes;
    }
.end annotation


# static fields
.field private static final INDEX_WORD:I = 0x1

.field private static final PROJECTION:[Ljava/lang/String;


# instance fields
.field private p:Landroid/content/ContentProviderClient;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "title"

    const-string v1, "note"

    const-string v2, "_id"

    .line 89
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/oh/UText;->PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 107
    invoke-direct {p0}, Lkl/ime/oh/Dictionary;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized exp()Ljava/lang/String;
    .locals 7

    monitor-enter p0

    :try_start_0
    const-string v0, ""

    iget-object v1, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 322
    monitor-exit p0

    return-object v0

    .line 325
    :cond_0
    :try_start_1
    sget-object v2, Lkl/ime/oh/UText$Notes;->CONTENT_URI:Landroid/net/Uri;

    sget-object v3, Lkl/ime/oh/UText;->PROJECTION:[Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    .line 327
    monitor-exit p0

    return-object v0

    .line 328
    :cond_1
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v0, "MLK_AText_Begin\n"

    .line 330
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v2

    if-nez v2, :cond_2

    const/4 v2, 0x2

    .line 331
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    const-string v4, "\\n"

    .line 333
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 335
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "::"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 340
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    .line 342
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "MLK_AText_End\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 344
    :cond_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 346
    :try_start_3
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 348
    :goto_1
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected finalize()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;

    if-eqz v0, :cond_0

    .line 146
    invoke-virtual {v0}, Landroid/content/ContentProviderClient;->release()Z

    :cond_0
    return-void
.end method

.method public declared-synchronized getWords(Lkl/ime/oh/W;Lkl/ime/oh/Dictionary$WordCallback;[I)V
    .locals 9

    monitor-enter p0

    :try_start_0
    iget-object p3, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez p3, :cond_0

    .line 216
    monitor-exit p0

    return-void

    :cond_0
    const/4 p3, 0x0

    .line 219
    :try_start_1
    invoke-virtual {p1}, Lkl/ime/oh/W;->gac()Ljava/lang/String;

    move-result-object p1

    .line 221
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 224
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    .line 225
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v3, "title"

    .line 226
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " like \'"

    .line 227
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\'"

    const-string v4, "\'\'"

    .line 228
    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "%\'"

    .line 229
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v3, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;

    .line 232
    sget-object v4, Lkl/ime/oh/UText$Notes;->CONTENT_URI:Landroid/net/Uri;

    sget-object v5, Lkl/ime/oh/UText;->PROJECTION:[Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, p1

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_2
    .catch Landroid/os/DeadObjectException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 241
    :try_start_3
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 242
    monitor-exit p0

    return-void

    :catch_0
    :try_start_4
    iget-object v1, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;

    .line 235
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->release()Z

    iput-object p3, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;

    .line 237
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p0, v1}, Lkl/ime/oh/UText;->init(Landroid/content/Context;)V

    iget-object v3, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;

    .line 238
    sget-object v4, Lkl/ime/oh/UText$Notes;->CONTENT_URI:Landroid/net/Uri;

    sget-object v5, Lkl/ime/oh/UText;->PROJECTION:[Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, p1

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_0
    if-nez p1, :cond_1

    .line 245
    monitor-exit p0

    return-void

    .line 247
    :cond_1
    :try_start_5
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 248
    :goto_1
    invoke-interface {p1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v1

    if-nez v1, :cond_8

    const/4 v1, 0x2

    .line 252
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 253
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_2

    move-object v1, v4

    .line 282
    :cond_2
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v0

    if-gez v4, :cond_3

    const/4 v4, 0x0

    :cond_3
    add-int/lit8 v4, v4, 0x32

    .line 288
    sget-object v5, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v5}, Lkl/ime/oh/W;->ac()Z

    move-result v5

    if-eqz v5, :cond_4

    sget-object v5, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v5}, Lkl/ime/oh/K;->uc()Z

    move-result v5

    if-nez v5, :cond_5

    :cond_4
    sget-object v5, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v5, v5, Lkl/ime/oh/K;->lck:Z

    if-eqz v5, :cond_6

    .line 290
    :cond_5
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 291
    :cond_6
    sget-object v5, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v5, v3}, Lkl/ime/oh/W;->hc(I)Z

    move-result v5

    if-eqz v5, :cond_7

    sget-object v5, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v5}, Lkl/ime/oh/K;->uc()Z

    move-result v5

    if-nez v5, :cond_7

    .line 292
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 293
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 295
    :cond_7
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v5, 0x200b

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v3, 0x3b56f8

    div-int/2addr v3, v4

    invoke-interface {p2, v1, v3}, Lkl/ime/oh/Dictionary$WordCallback;->addWord(Ljava/lang/String;I)Z

    .line 299
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    goto/16 :goto_1

    .line 302
    :cond_8
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_6
    iget-object p2, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;

    .line 306
    invoke-virtual {p2}, Landroid/content/ContentProviderClient;->release()Z

    iput-object p3, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;

    .line 308
    sget-object p2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p0, p2}, Lkl/ime/oh/UText;->init(Landroid/content/Context;)V

    .line 309
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 313
    :goto_3
    monitor-exit p0

    return-void

    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public imp(Ljava/lang/String;Landroid/content/Context;)V
    .locals 9

    const-string v0, "\n"

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "MLK_AText_"

    .line 377
    invoke-virtual {p1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 378
    array-length v3, p1

    const/4 v4, 0x3

    if-ne v3, v4, :cond_4

    const/4 v3, 0x1

    .line 379
    aget-object p1, p1, v3

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iget-object v4, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;

    .line 381
    sget-object v5, Lkl/ime/oh/UText$Notes;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v4, v5, v1, v1}, Landroid/content/ContentProviderClient;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x1

    .line 385
    :goto_0
    :try_start_1
    array-length v5, p1

    if-ge v4, v5, :cond_3

    .line 389
    aget-object v1, p1, v4

    .line 390
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 391
    :cond_0
    aget-object v5, p1, v4

    const-string v6, "::"

    const/4 v7, 0x2

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 392
    array-length v6, v5

    if-ne v6, v3, :cond_2

    .line 395
    aget-object v5, p1, v4

    const-string v6, "\t"

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 396
    array-length v6, v5

    if-ne v6, v3, :cond_1

    .line 399
    aget-object v5, p1, v4

    const-string v6, " "

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 401
    :cond_1
    array-length v6, v5

    if-ne v6, v3, :cond_2

    goto :goto_1

    .line 407
    :cond_2
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    const-string v7, "title"

    .line 408
    aget-object v8, v5, v2

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v7, "note"

    .line 409
    aget-object v5, v5, v3

    const-string v8, "\\n"

    invoke-virtual {v5, v8, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v7, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;

    .line 411
    sget-object v7, Lkl/ime/oh/UText$Notes;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v5, v7, v6}, Landroid/content/ContentProviderClient;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    const-string p1, "Saved"

    .line 414
    invoke-static {p2, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    move v2, v4

    goto :goto_2

    :catchall_1
    move-exception p1

    .line 418
    :goto_2
    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    .line 424
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "Invalid data, aborted at line "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public init(Landroid/content/Context;)V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;

    if-nez v0, :cond_0

    .line 132
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 133
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-string v1, "klye.usertext"

    invoke-virtual {v0, v1}, Lkl/ime/oh/I;->cpc(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 135
    sget-object v0, Lkl/ime/oh/UText$Notes;->CONTENT_URI:Landroid/net/Uri;

    .line 136
    invoke-virtual {p1, v0}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/UText;->p:Landroid/content/ContentProviderClient;

    :cond_0
    return-void
.end method

.method public declared-synchronized isValidWord(Ljava/lang/CharSequence;)Z
    .locals 0

    monitor-enter p0

    .line 368
    monitor-exit p0

    const/4 p1, 0x0

    return p1
.end method
