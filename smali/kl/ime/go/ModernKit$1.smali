.class public Lkl/ime/go/ModernKit$1;
.super Ljava/lang/Object;
.source "ModernKit.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/go/ModernKit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 138
    invoke-static {}, Lkl/ime/go/ModernKit;->clearAutofillBar()V

    .line 139
    return-void
.end method
