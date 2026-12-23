.class public Lkl/ime/oh/A;
.super Landroid/app/Application;
.source "A.java"


# static fields
.field private static _t:Lkl/ime/oh/A;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 0

    .line 11
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    sput-object p0, Lkl/ime/oh/A;->_t:Lkl/ime/oh/A;

    return-void
.end method
