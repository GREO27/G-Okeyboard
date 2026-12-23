.class public final synthetic Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkl/ime/go/ModernKit$IntConsumer;


# instance fields
.field public final synthetic f$0:[Ljava/lang/CharSequence;

.field public final synthetic f$1:Landroid/preference/ListPreference;

.field public final synthetic f$2:Landroid/content/SharedPreferences;

.field public final synthetic f$3:Landroid/widget/Button;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:[Ljava/lang/CharSequence;


# direct methods
.method public synthetic constructor <init>([Ljava/lang/CharSequence;Landroid/preference/ListPreference;Landroid/content/SharedPreferences;Landroid/widget/Button;Ljava/lang/String;[Ljava/lang/CharSequence;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$0:[Ljava/lang/CharSequence;

    iput-object p2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$1:Landroid/preference/ListPreference;

    iput-object p3, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$2:Landroid/content/SharedPreferences;

    iput-object p4, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$3:Landroid/widget/Button;

    iput-object p5, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$5:[Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 7

    .line 0
    iget-object v0, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$0:[Ljava/lang/CharSequence;

    iget-object v1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$1:Landroid/preference/ListPreference;

    iget-object v2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$2:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$3:Landroid/widget/Button;

    iget-object v4, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;->f$5:[Ljava/lang/CharSequence;

    move v6, p1

    invoke-static/range {v0 .. v6}, Lkl/ime/go/ModernKit;->lambda$handleModernPreferenceClick$5([Ljava/lang/CharSequence;Landroid/preference/ListPreference;Landroid/content/SharedPreferences;Landroid/widget/Button;Ljava/lang/String;[Ljava/lang/CharSequence;I)V

    return-void
.end method
