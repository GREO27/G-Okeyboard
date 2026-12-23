.class final enum Lkl/ime/oh/H$EState;
.super Ljava/lang/Enum;
.source "H.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/H;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "EState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lkl/ime/oh/H$EState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lkl/ime/oh/H$EState;

.field public static final enum eHibernate:Lkl/ime/oh/H$EState;

.field public static final enum eRun:Lkl/ime/oh/H$EState;

.field public static final enum eWaking:Lkl/ime/oh/H$EState;


# direct methods
.method private static synthetic $values()[Lkl/ime/oh/H$EState;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lkl/ime/oh/H$EState;

    const/4 v1, 0x0

    sget-object v2, Lkl/ime/oh/H$EState;->eHibernate:Lkl/ime/oh/H$EState;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lkl/ime/oh/H$EState;->eWaking:Lkl/ime/oh/H$EState;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lkl/ime/oh/H$EState;->eRun:Lkl/ime/oh/H$EState;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 466
    new-instance v0, Lkl/ime/oh/H$EState;

    const-string v1, "eHibernate"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lkl/ime/oh/H$EState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkl/ime/oh/H$EState;->eHibernate:Lkl/ime/oh/H$EState;

    new-instance v0, Lkl/ime/oh/H$EState;

    const-string v1, "eWaking"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lkl/ime/oh/H$EState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkl/ime/oh/H$EState;->eWaking:Lkl/ime/oh/H$EState;

    new-instance v0, Lkl/ime/oh/H$EState;

    const-string v1, "eRun"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lkl/ime/oh/H$EState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkl/ime/oh/H$EState;->eRun:Lkl/ime/oh/H$EState;

    .line 465
    invoke-static {}, Lkl/ime/oh/H$EState;->$values()[Lkl/ime/oh/H$EState;

    move-result-object v0

    sput-object v0, Lkl/ime/oh/H$EState;->$VALUES:[Lkl/ime/oh/H$EState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 465
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lkl/ime/oh/H$EState;
    .locals 1

    const-class v0, Lkl/ime/oh/H$EState;

    .line 465
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lkl/ime/oh/H$EState;

    return-object p0
.end method

.method public static values()[Lkl/ime/oh/H$EState;
    .locals 1

    sget-object v0, Lkl/ime/oh/H$EState;->$VALUES:[Lkl/ime/oh/H$EState;

    .line 465
    invoke-virtual {v0}, [Lkl/ime/oh/H$EState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lkl/ime/oh/H$EState;

    return-object v0
.end method
