.class Lkl/ime/oh/V$10;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->ho()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/V;


# direct methods
.method constructor <init>(Lkl/ime/oh/V;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/V$10;->this$0:Lkl/ime/oh/V;

    .line 1423
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    if-eqz p2, :cond_2

    const/4 p1, 0x1

    if-eq p2, p1, :cond_1

    const/4 p1, 0x2

    if-eq p2, p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string p1, "/pitchforks"

    goto :goto_0

    :cond_1
    const-string p1, "/ponystream"

    goto :goto_0

    :cond_2
    const-string p1, "/ponies"

    .line 1440
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p2, :cond_3

    .line 1442
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v1, v2}, Lkl/ime/oh/I;->skc(C)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1446
    :cond_3
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Lkl/ime/oh/I;->skc(C)V

    return-void
.end method
