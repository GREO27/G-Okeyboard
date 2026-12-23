.class Lkl/ime/oh/ExpandableDictionary$Node;
.super Ljava/lang/Object;
.source "ExpandableDictionary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/ExpandableDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Node"
.end annotation


# instance fields
.field children:Lkl/ime/oh/ExpandableDictionary$NodeArray;

.field code:C

.field frequency:I

.field ngrams:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lkl/ime/oh/ExpandableDictionary$NextWord;",
            ">;"
        }
    .end annotation
.end field

.field parent:Lkl/ime/oh/ExpandableDictionary$Node;

.field terminal:Z


# direct methods
.method constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
