.class public final synthetic Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;


# instance fields
.field public final synthetic f$0:[Ljava/lang/String;

.field public final synthetic f$1:Landroid/content/SharedPreferences;

.field public final synthetic f$2:[Landroid/graphics/drawable/GradientDrawable;

.field public final synthetic f$3:[Landroid/view/View;

.field public final synthetic f$4:[Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>([Ljava/lang/String;Landroid/content/SharedPreferences;[Landroid/graphics/drawable/GradientDrawable;[Landroid/view/View;[Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;->f$0:[Ljava/lang/String;

    iput-object p2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;->f$1:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;->f$2:[Landroid/graphics/drawable/GradientDrawable;

    iput-object p4, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;->f$3:[Landroid/view/View;

    iput-object p5, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;->f$4:[Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onWindowFocusChanged(Z)V
    .locals 6

    .line 0
    iget-object v0, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;->f$0:[Ljava/lang/String;

    iget-object v1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;->f$1:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;->f$2:[Landroid/graphics/drawable/GradientDrawable;

    iget-object v3, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;->f$3:[Landroid/view/View;

    iget-object v4, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;->f$4:[Landroid/widget/EditText;

    move v5, p1

    invoke-static/range {v0 .. v5}, Lkl/ime/go/ModernKit;->lambda$handleCustomColorActivity$13([Ljava/lang/String;Landroid/content/SharedPreferences;[Landroid/graphics/drawable/GradientDrawable;[Landroid/view/View;[Landroid/widget/EditText;Z)V

    return-void
.end method
