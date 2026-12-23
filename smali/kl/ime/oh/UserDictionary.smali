.class public Lkl/ime/oh/UserDictionary;
.super Lkl/ime/oh/ExpandableDictionary;
.source "UserDictionary.java"


# static fields
.field private static final INDEX_FREQUENCY:I = 0x2

.field private static final INDEX_WORD:I = 0x1

.field private static final PROJECTION:[Ljava/lang/String;

.field private static final PROJECTION2:[Ljava/lang/String;


# instance fields
.field private mLocale:Ljava/lang/String;

.field private mObserver:Landroid/database/ContentObserver;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const-string v0, "_id"

    const-string v1, "word"

    const-string v2, "frequency"

    const-string v3, "shortcut"

    .line 31
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/oh/UserDictionary;->PROJECTION:[Ljava/lang/String;

    const-string v0, "locale"

    .line 33
    filled-new-array {v1, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/oh/UserDictionary;->PROJECTION2:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x2

    .line 44
    invoke-direct {p0, p1, v0}, Lkl/ime/oh/ExpandableDictionary;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lkl/ime/oh/UserDictionary;->mLocale:Ljava/lang/String;

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 52
    sget-object p2, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    new-instance v0, Lkl/ime/oh/UserDictionary$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lkl/ime/oh/UserDictionary$1;-><init>(Lkl/ime/oh/UserDictionary;Landroid/os/Handler;)V

    iput-object v0, p0, Lkl/ime/oh/UserDictionary;->mObserver:Landroid/database/ContentObserver;

    const/4 v1, 0x1

    invoke-virtual {p1, p2, v1, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 61
    invoke-static {}, Lkl/ime/go/ImeNavColor;->invalidateShortcuts()V

    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->loadDictionaryAsync()V

    const/16 p1, 0x82

    .line 62
    iput p1, p0, Lkl/ime/oh/UserDictionary;->ratio1:I

    return-void
.end method

.method private acw(Landroid/database/Cursor;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 344
    :cond_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0xc8

    .line 346
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v1

    if-nez v1, :cond_3

    const/4 v1, 0x0

    .line 347
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 348
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 349
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-boolean v3, v3, Lkl/ime/oh/LC;->nsp:Z

    if-eqz v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_1

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    shr-int/lit8 v2, v0, 0x1

    invoke-super {p0, v1, v2}, Lkl/ime/oh/ExpandableDictionary;->addWord(Ljava/lang/String;I)V

    const/4 v1, 0x6

    if-le v0, v1, :cond_2

    add-int/lit8 v0, v0, -0x1

    .line 352
    :cond_2
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    .line 355
    :cond_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-void
.end method

.method private addWords(Landroid/database/Cursor;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 320
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->clearDictionary()V

    invoke-static {}, Lkl/ime/go/ImeNavColor;->clearShortcuts()V

    .line 322
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 323
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 324
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    .line 325
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 330
    invoke-static {p1, v0}, Lkl/ime/go/ImeNavColor;->addShortcutFromCursor(Landroid/database/Cursor;Ljava/lang/String;)V

    invoke-super {p0, v0, v1}, Lkl/ime/oh/ExpandableDictionary;->addWord(Ljava/lang/String;I)V

    .line 333
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    .line 336
    :cond_1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-void
.end method


# virtual methods
.method public declared-synchronized addWord(Ljava/lang/String;I)V
    .locals 7

    monitor-enter p0

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    .line 234
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Landroid/content/ContentValues;-><init>(I)V

    const-string v1, "word"

    .line 235
    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "frequency"

    .line 236
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "locale"

    iget-object v2, p0, Lkl/ime/oh/UserDictionary;->mLocale:Ljava/lang/String;

    .line 237
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "appid"

    const/4 v2, 0x0

    .line 238
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 239
    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 240
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, -0x1

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq p2, v3, :cond_1

    if-eq p2, v5, :cond_0

    const/16 v3, 0x63

    if-eq p2, v3, :cond_1

    const/16 v3, 0x64

    if-eq p2, v3, :cond_0

    .line 263
    sget-object p2, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    const-string v3, "locale=? and word=? "

    new-array v4, v4, [Ljava/lang/String;

    iget-object v6, p0, Lkl/ime/oh/UserDictionary;->mLocale:Ljava/lang/String;

    aput-object v6, v4, v2

    aput-object p1, v4, v5

    invoke-virtual {v1, p2, v0, v3, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_0

    .line 252
    :cond_0
    :try_start_1
    sget-object p1, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, p1, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 254
    :try_start_2
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 274
    :cond_1
    sget-object v0, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    const-string v3, "locale=? and word=? "

    new-array v4, v4, [Ljava/lang/String;

    iget-object v6, p0, Lkl/ime/oh/UserDictionary;->mLocale:Ljava/lang/String;

    aput-object v6, v4, v2

    aput-object p1, v4, v5

    invoke-virtual {v1, v0, v3, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 282
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    if-eqz v0, :cond_2

    const-string v0, " "

    .line 283
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 284
    array-length v1, v0

    if-le v1, v5, :cond_2

    .line 285
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v1, v1, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    aget-object v3, v0, v2

    aget-object v0, v0, v5

    invoke-virtual {v1, v3, v0}, Lkl/ime/oh/NW;->rm(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    :cond_2
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 291
    invoke-static {v0}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lkl/ime/oh/UserDictionary;->addWord(Ljava/lang/String;I)V

    .line 302
    :cond_3
    :goto_0
    invoke-static {}, Lkl/ime/go/ImeNavColor;->invalidateShortcuts()V

    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->loadDictionaryAsync()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 304
    :cond_4
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized close()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/UserDictionary;->mObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_0

    .line 69
    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lkl/ime/oh/UserDictionary;->mObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/UserDictionary;->mObserver:Landroid/database/ContentObserver;

    .line 73
    :cond_0
    invoke-super {p0}, Lkl/ime/oh/ExpandableDictionary;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized exp()Ljava/lang/String;
    .locals 8

    monitor-enter p0

    :try_start_0
    const-string v0, ""

    .line 79
    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->getContext()Landroid/content/Context;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 81
    :try_start_1
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    sget-object v4, Lkl/ime/oh/UserDictionary;->PROJECTION2:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_0

    .line 85
    monitor-exit p0

    return-object v0

    .line 86
    :cond_0
    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v0, "MLK_UDic_Begin\n"

    .line 88
    invoke-interface {v2}, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;

    .line 90
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v3

    if-nez v3, :cond_1

    .line 91
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    .line 92
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "::"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "::"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    .line 93
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    .line 110
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "MLK_UDic_End\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 112
    :cond_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    .line 114
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    const-string v2, "User dictionary maybe currupted"

    .line 115
    invoke-static {v1, v2}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 117
    :goto_1
    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public imp(Ljava/lang/String;)V
    .locals 12

    # R2: validate everything first, then apply delete+inserts as one
    # provider batch. Any failure leaves the old dictionary intact.
    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :r2_invalid

    :try_start_r2
    const-string v2, "MLK_UDic_"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v2, p1

    const/4 v3, 0x3

    if-lt v2, v3, :r2_missing

    const/4 v2, 0x1

    aget-object p1, p1, v2

    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x1

    :r2_loop
    array-length v4, p1

    if-ge v3, v4, :r2_apply

    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :r2_next

    const-string v5, "::"

    const/4 v6, 0x3

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    array-length v7, v5

    if-eq v7, v6, :r2_fields

    const-string v5, "\t"

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    array-length v7, v5

    if-eq v7, v6, :r2_fields

    const-string v5, " "

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    array-length v7, v5

    if-eq v7, v6, :r2_fields

    move v1, v3

    goto :r2_invalid

    :r2_fields
    const/4 v7, 0x0

    aget-object v7, v5, v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :r2_bad_line

    const/4 v8, 0x1

    aget-object v8, v5, v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    if-gez v8, :r2_freq_hi

    const/4 v8, 0x0

    :r2_freq_hi
    const/16 v9, 0xff

    if-le v8, v9, :r2_freq_ok

    move v8, v9

    :r2_freq_ok
    const/4 v9, 0x2

    aget-object v9, v5, v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Landroid/content/ContentValues;

    invoke-direct {v10}, Landroid/content/ContentValues;-><init>()V

    const-string v11, "word"

    invoke-virtual {v10, v11, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string v11, "frequency"

    invoke-virtual {v10, v11, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v11, "locale"

    const-string v7, "null"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :r2_locale

    const/4 v9, 0x0

    :r2_locale
    invoke-virtual {v10, v11, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :r2_next
    add-int/lit8 v3, v3, 0x1

    goto :r2_loop

    :r2_bad_line
    move v1, v3

    goto :r2_invalid

    :r2_apply
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sget-object v4, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v4}, Landroid/content/ContentProviderOperation;->newDelete(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    :r2_batch_loop
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :r2_batch_done

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/ContentValues;

    sget-object v6, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v6}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/ContentProviderOperation$Builder;->withValues(Landroid/content/ContentValues;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :r2_batch_loop

    :r2_batch_done
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "user_dictionary"

    invoke-virtual {v4, v5, v3}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;
    :try_end_r2
    .catchall {:try_start_r2 .. :try_end_r2} :r2_catch

    const-string p1, "Saved"

    invoke-static {v0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :r2_missing
    const-string p1, "Missing MLK_UDic_Begin or MLK_UDic_End"

    invoke-static {v0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :r2_catch
    move-exception p1

    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :r2_invalid
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid data, aborted at line "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " (existing dictionary unchanged)"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public loadDictionaryAsync()V
    .locals 8

    .line 173
    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 175
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    sget-object v3, Lkl/ime/oh/UserDictionary;->PROJECTION:[Ljava/lang/String;

    const-string v4, "(locale IS NULL) or (locale=?)"

    const/4 v0, 0x1

    new-array v5, v0, [Ljava/lang/String;

    iget-object v6, p0, Lkl/ime/oh/UserDictionary;->mLocale:Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 178
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    .line 179
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/16 v4, 0x190

    if-ge v2, v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, v3, Lkl/ime/oh/I;->sud:Z

    .line 180
    invoke-direct {p0, v1}, Lkl/ime/oh/UserDictionary;->addWords(Landroid/database/Cursor;)V

    .line 181
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->sud:Z

    if-eqz v0, :cond_1

    .line 182
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    invoke-virtual {v0, v2}, Lkl/ime/oh/NW;->gcw(I)Landroid/database/Cursor;

    move-result-object v0

    .line 184
    invoke-direct {p0, v0}, Lkl/ime/oh/UserDictionary;->acw(Landroid/database/Cursor;)V

    :cond_1
    const/4 v0, 0x0

    .line 189
    iput-object v0, p0, Lkl/ime/oh/UserDictionary;->bb:Ljava/nio/ByteBuffer;

    .line 190
    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->mb()I

    move-result v0

    if-lez v0, :cond_2

    .line 192
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/UserDictionary;->bb:Ljava/nio/ByteBuffer;

    .line 195
    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->mb()I

    move-result v0

    .line 196
    invoke-virtual {p0}, Lkl/ime/oh/UserDictionary;->clearDictionary()V

    .line 197
    sget-boolean v1, Lkl/ime/oh/BinaryDictionary;->nativeUnavailable:Z

    if-nez v1, :cond_2

    new-instance v1, Lkl/ime/oh/BinaryDictionary;

    iget-object v2, p0, Lkl/ime/oh/UserDictionary;->bb:Ljava/nio/ByteBuffer;

    invoke-direct {v1, v0, v2}, Lkl/ime/oh/BinaryDictionary;-><init>(ILjava/nio/ByteBuffer;)V

    sput-object v1, Lkl/ime/oh/Old;->dicU2:Lkl/ime/oh/BinaryDictionary;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {v0}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 203
    invoke-static {v0}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    return-void
.end method
