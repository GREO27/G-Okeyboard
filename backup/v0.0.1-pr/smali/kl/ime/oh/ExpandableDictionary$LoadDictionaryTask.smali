.class Lkl/ime/oh/ExpandableDictionary$LoadDictionaryTask;
.super Landroid/os/AsyncTask;
.source "ExpandableDictionary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/ExpandableDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoadDictionaryTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/ExpandableDictionary;


# direct methods
.method private constructor <init>(Lkl/ime/oh/ExpandableDictionary;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/ExpandableDictionary$LoadDictionaryTask;->this$0:Lkl/ime/oh/ExpandableDictionary;

    .line 629
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lkl/ime/oh/ExpandableDictionary;Lkl/ime/oh/ExpandableDictionary$1;)V
    .locals 0

    .line 629
    invoke-direct {p0, p1}, Lkl/ime/oh/ExpandableDictionary$LoadDictionaryTask;-><init>(Lkl/ime/oh/ExpandableDictionary;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 629
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lkl/ime/oh/ExpandableDictionary$LoadDictionaryTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 2

    iget-object p1, p0, Lkl/ime/oh/ExpandableDictionary$LoadDictionaryTask;->this$0:Lkl/ime/oh/ExpandableDictionary;

    .line 632
    invoke-virtual {p1}, Lkl/ime/oh/ExpandableDictionary;->loadDictionaryAsync()V

    iget-object p1, p0, Lkl/ime/oh/ExpandableDictionary$LoadDictionaryTask;->this$0:Lkl/ime/oh/ExpandableDictionary;

    .line 633
    invoke-static {p1}, Lkl/ime/oh/ExpandableDictionary;->access$100(Lkl/ime/oh/ExpandableDictionary;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary$LoadDictionaryTask;->this$0:Lkl/ime/oh/ExpandableDictionary;

    const/4 v1, 0x0

    .line 634
    invoke-static {v0, v1}, Lkl/ime/oh/ExpandableDictionary;->access$202(Lkl/ime/oh/ExpandableDictionary;Z)Z

    .line 635
    monitor-exit p1

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
