.class public Lkl/ime/oh/NW;
.super Ljava/lang/Object;
.source "NW.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/oh/NW$Notes;
    }
.end annotation


# static fields
.field private static final PROJECTION:[Ljava/lang/String;

.field public static nw:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private p:Landroid/content/ContentProviderClient;

.field sc:[J


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const-string v0, "c"

    const-string v1, "l"

    const-string v2, "w1"

    const-string v3, "w2"

    .line 28
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/oh/NW;->PROJECTION:[Ljava/lang/String;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x28

    new-array v0, v0, [J

    iput-object v0, p0, Lkl/ime/oh/NW;->sc:[J

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 56
    sget-object v0, Lkl/ime/oh/NW$Notes;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p1, v0}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/NW;->p:Landroid/content/ContentProviderClient;

    return-void
.end method


# virtual methods
.method public declared-synchronized exp()Ljava/lang/String;
    .locals 7

    monitor-enter p0

    :try_start_0
    const-string v0, ""

    iget-object v1, p0, Lkl/ime/oh/NW;->p:Landroid/content/ContentProviderClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    .line 114
    monitor-exit p0

    return-object v0

    .line 117
    :cond_0
    :try_start_1
    sget-object v2, Lkl/ime/oh/NW$Notes;->CONTENT_URI:Landroid/net/Uri;

    sget-object v3, Lkl/ime/oh/NW;->PROJECTION:[Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v6, "c DESC limit 1111"

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    .line 120
    monitor-exit p0

    return-object v0

    .line 121
    :cond_1
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v0, "MLK_Bigram_Begin\n"

    .line 123
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v2

    if-nez v2, :cond_2

    .line 124
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "::"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "::"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    .line 125
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "::"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    .line 126
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 127
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    .line 129
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "MLK_Bigram_End\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 131
    :cond_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 133
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 135
    :goto_1
    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected finalize()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/NW;->p:Landroid/content/ContentProviderClient;

    if-eqz v0, :cond_0

    .line 69
    invoke-virtual {v0}, Landroid/content/ContentProviderClient;->release()Z

    :cond_0
    return-void
.end method

.method public g()V
    .locals 4

    sget-object v0, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    .line 254
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 256
    :try_start_0
    sget-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lkl/ime/oh/W;->mfc(C)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 257
    sget-object v2, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    iget-object v2, v2, Lkl/ime/oh/Suggest;->mS:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    goto :goto_0

    :cond_1
    return-void
.end method

.method public gcw(I)Landroid/database/Cursor;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    rsub-int p1, p1, 0x258

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "c DESC limit "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v2, p0, Lkl/ime/oh/NW;->p:Landroid/content/ContentProviderClient;

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 272
    :cond_0
    sget-object v3, Lkl/ime/oh/NW$Notes;->CONTENT_URI:Landroid/net/Uri;

    sget-object v4, Lkl/ime/oh/NW;->PROJECTION:[Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "l=\'"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->ul2:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\' and c>60"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/CharSequence;)I
    .locals 9

    const-string v0, "\'"

    const-string v1, "l=\'"

    const/4 v2, 0x0

    .line 77
    :try_start_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    iget-object v3, p0, Lkl/ime/oh/NW;->p:Landroid/content/ContentProviderClient;

    .line 78
    sget-object v4, Lkl/ime/oh/NW$Notes;->CONTENT_URI:Landroid/net/Uri;

    sget-object v5, Lkl/ime/oh/NW;->PROJECTION:[Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ul2:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND w1=\'"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "\'\'"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const-string v8, "c DESC limit 20"

    .line 78
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-nez p1, :cond_0

    return v2

    .line 85
    :cond_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 86
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/NW;->sc:[J

    const/4 v1, 0x2

    .line 87
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    aput-wide v3, v0, v2

    const/4 v0, 0x1

    .line 88
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    .line 92
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 98
    :cond_1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 101
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return v2
.end method

.method public h(Ljava/lang/CharSequence;)J
    .locals 7

    sget-object v0, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    .line 220
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const-wide/16 v2, 0x0

    if-ge v1, v0, :cond_1

    iget-object v4, p0, Lkl/ime/oh/NW;->sc:[J

    .line 221
    aget-wide v5, v4, v1

    cmp-long v4, v5, v2

    if-lez v4, :cond_1

    sget-object v2, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    .line 223
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 224
    invoke-static {p1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object p1, p0, Lkl/ime/oh/NW;->sc:[J

    .line 226
    aget-wide v0, p1, v1

    return-wide v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-wide v2
.end method

.method public imp(Ljava/lang/String;Landroid/content/Context;)V
    .locals 11

    const-string v0, "\n"

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "MLK_Bigram_"

    .line 170
    invoke-virtual {p1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 171
    array-length v3, p1

    const/4 v4, 0x3

    if-ne v3, v4, :cond_3

    const/4 v3, 0x1

    .line 172
    aget-object p1, p1, v3

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iget-object v5, p0, Lkl/ime/oh/NW;->p:Landroid/content/ContentProviderClient;

    .line 174
    sget-object v6, Lkl/ime/oh/NW$Notes;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v5, v6, v1, v1}, Landroid/content/ContentProviderClient;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v5, 0x1

    .line 178
    :goto_0
    :try_start_1
    array-length v6, p1

    if-ge v5, v6, :cond_2

    .line 181
    aget-object v1, p1, v5

    const-string v6, "::"

    .line 182
    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 183
    array-length v7, v6

    const/4 v8, 0x4

    if-eq v7, v8, :cond_1

    .line 184
    aget-object v6, p1, v5

    const-string v7, "\t"

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 185
    array-length v7, v6

    if-eq v7, v8, :cond_0

    .line 186
    aget-object v6, p1, v5

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 188
    :cond_0
    array-length v7, v6

    if-eq v7, v8, :cond_1

    goto :goto_1

    .line 194
    :cond_1
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    sget-object v8, Lkl/ime/oh/NW;->PROJECTION:[Ljava/lang/String;

    .line 195
    aget-object v9, v8, v2

    aget-object v10, v6, v2

    invoke-virtual {v7, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    aget-object v9, v8, v3

    aget-object v10, v6, v3

    invoke-virtual {v7, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x2

    .line 197
    aget-object v10, v8, v9

    aget-object v9, v6, v9

    invoke-virtual {v7, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    aget-object v8, v8, v4

    aget-object v6, v6, v4

    invoke-virtual {v7, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, p0, Lkl/ime/oh/NW;->p:Landroid/content/ContentProviderClient;

    .line 200
    sget-object v8, Lkl/ime/oh/NW$Notes;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v6, v8, v7}, Landroid/content/ContentProviderClient;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    const-string p1, "Saved"

    .line 203
    invoke-static {p2, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    move v2, v5

    goto :goto_2

    :catchall_1
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 207
    :goto_2
    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    .line 213
    :cond_3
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

.method nw()I
    .locals 3

    sget-object v0, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    .line 61
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 62
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v1, v1, Lkl/ime/oh/L;->zt:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/16 v1, 0x28

    :goto_0
    if-le v0, v1, :cond_1

    move v0, v1

    :cond_1
    return v0
.end method

.method public put(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .locals 4

    .line 236
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    sget-object v1, Lkl/ime/oh/NW;->PROJECTION:[Ljava/lang/String;

    const/4 v2, 0x3

    .line 237
    aget-object v2, v1, v2

    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v3, v3, Lkl/ime/oh/I;->ul2:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 238
    aget-object v2, v1, v2

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 239
    aget-object p1, v1, p1

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lkl/ime/oh/NW;->p:Landroid/content/ContentProviderClient;

    if-eqz p1, :cond_0

    .line 241
    sget-object p2, Lkl/ime/oh/NW$Notes;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p1, p2, v0}, Landroid/content/ContentProviderClient;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 247
    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public rm(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-string v0, "\'\'"

    const-string v1, "\'"

    const-string v2, "l=\'"

    .line 287
    :try_start_0
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 288
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lkl/ime/oh/NW;->p:Landroid/content/ContentProviderClient;

    .line 290
    sget-object v3, Lkl/ime/oh/NW$Notes;->CONTENT_URI:Landroid/net/Uri;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v2, v2, Lkl/ime/oh/I;->ul2:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' AND w1=\'"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' AND w2=\'"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v0, v3, p1, p2}, Landroid/content/ContentProviderClient;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 292
    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public tdb()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/NW;->p:Landroid/content/ContentProviderClient;

    .line 158
    sget-object v1, Lkl/ime/oh/NW$Notes;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "c<15"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentProviderClient;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {v0}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 160
    invoke-static {v0}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
