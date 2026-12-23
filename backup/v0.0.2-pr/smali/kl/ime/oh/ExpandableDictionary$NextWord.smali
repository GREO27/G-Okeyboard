.class Lkl/ime/oh/ExpandableDictionary$NextWord;
.super Ljava/lang/Object;
.source "ExpandableDictionary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/ExpandableDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "NextWord"
.end annotation


# instance fields
.field frequency:I

.field nextWord:Lkl/ime/oh/ExpandableDictionary$NextWord;

.field word:Lkl/ime/oh/ExpandableDictionary$Node;


# direct methods
.method constructor <init>(Lkl/ime/oh/ExpandableDictionary$Node;I)V
    .locals 0

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/oh/ExpandableDictionary$NextWord;->word:Lkl/ime/oh/ExpandableDictionary$Node;

    iput p2, p0, Lkl/ime/oh/ExpandableDictionary$NextWord;->frequency:I

    return-void
.end method
