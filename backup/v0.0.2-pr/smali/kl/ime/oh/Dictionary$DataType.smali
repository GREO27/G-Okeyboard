.class public final enum Lkl/ime/oh/Dictionary$DataType;
.super Ljava/lang/Enum;
.source "Dictionary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/Dictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DataType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lkl/ime/oh/Dictionary$DataType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lkl/ime/oh/Dictionary$DataType;

.field public static final enum BIGRAM:Lkl/ime/oh/Dictionary$DataType;

.field public static final enum UNIGRAM:Lkl/ime/oh/Dictionary$DataType;


# direct methods
.method private static synthetic $values()[Lkl/ime/oh/Dictionary$DataType;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lkl/ime/oh/Dictionary$DataType;

    const/4 v1, 0x0

    sget-object v2, Lkl/ime/oh/Dictionary$DataType;->UNIGRAM:Lkl/ime/oh/Dictionary$DataType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lkl/ime/oh/Dictionary$DataType;->BIGRAM:Lkl/ime/oh/Dictionary$DataType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 35
    new-instance v0, Lkl/ime/oh/Dictionary$DataType;

    const-string v1, "UNIGRAM"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lkl/ime/oh/Dictionary$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkl/ime/oh/Dictionary$DataType;->UNIGRAM:Lkl/ime/oh/Dictionary$DataType;

    new-instance v0, Lkl/ime/oh/Dictionary$DataType;

    const-string v1, "BIGRAM"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lkl/ime/oh/Dictionary$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkl/ime/oh/Dictionary$DataType;->BIGRAM:Lkl/ime/oh/Dictionary$DataType;

    .line 34
    invoke-static {}, Lkl/ime/oh/Dictionary$DataType;->$values()[Lkl/ime/oh/Dictionary$DataType;

    move-result-object v0

    sput-object v0, Lkl/ime/oh/Dictionary$DataType;->$VALUES:[Lkl/ime/oh/Dictionary$DataType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lkl/ime/oh/Dictionary$DataType;
    .locals 1

    const-class v0, Lkl/ime/oh/Dictionary$DataType;

    .line 34
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lkl/ime/oh/Dictionary$DataType;

    return-object p0
.end method

.method public static values()[Lkl/ime/oh/Dictionary$DataType;
    .locals 1

    sget-object v0, Lkl/ime/oh/Dictionary$DataType;->$VALUES:[Lkl/ime/oh/Dictionary$DataType;

    .line 34
    invoke-virtual {v0}, [Lkl/ime/oh/Dictionary$DataType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lkl/ime/oh/Dictionary$DataType;

    return-object v0
.end method
