.class public Lkl/ime/go/ClipboardFilePage$OpenClipboard;
.super Ljava/lang/Object;
.source "ClipboardFilePage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final act:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/ClipboardFilePage$OpenClipboard;->act:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lkl/ime/go/ClipboardFilePage$OpenClipboard;->act:Landroid/app/Activity;

    const-string v1, "clipboard"

    invoke-static {v0, v1}, Lkl/ime/go/GOKSettingsUI;->openCustomPage(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
