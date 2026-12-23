.class Lkl/ime/oh/ExpandableDictionary$NodeArray;
.super Ljava/lang/Object;
.source "ExpandableDictionary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/ExpandableDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "NodeArray"
.end annotation


# static fields
.field private static final INCREMENT:I = 0x2


# instance fields
.field data:[Lkl/ime/oh/ExpandableDictionary$Node;

.field length:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/ExpandableDictionary$NodeArray;->length:I

    const/4 v0, 0x2

    new-array v0, v0, [Lkl/ime/oh/ExpandableDictionary$Node;

    iput-object v0, p0, Lkl/ime/oh/ExpandableDictionary$NodeArray;->data:[Lkl/ime/oh/ExpandableDictionary$Node;

    return-void
.end method


# virtual methods
.method add(Lkl/ime/oh/ExpandableDictionary$Node;)V
    .locals 4

    iget v0, p0, Lkl/ime/oh/ExpandableDictionary$NodeArray;->length:I

    add-int/lit8 v1, v0, 0x1

    iget-object v2, p0, Lkl/ime/oh/ExpandableDictionary$NodeArray;->data:[Lkl/ime/oh/ExpandableDictionary$Node;

    .line 55
    array-length v3, v2

    if-le v1, v3, :cond_1

    add-int/lit8 v1, v0, 0x2

    .line 56
    new-array v1, v1, [Lkl/ime/oh/ExpandableDictionary$Node;

    if-lez v0, :cond_0

    const/4 v3, 0x0

    .line 58
    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_0
    iput-object v1, p0, Lkl/ime/oh/ExpandableDictionary$NodeArray;->data:[Lkl/ime/oh/ExpandableDictionary$Node;

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/ExpandableDictionary$NodeArray;->data:[Lkl/ime/oh/ExpandableDictionary$Node;

    iget v1, p0, Lkl/ime/oh/ExpandableDictionary$NodeArray;->length:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lkl/ime/oh/ExpandableDictionary$NodeArray;->length:I

    .line 62
    aput-object p1, v0, v1

    return-void
.end method
