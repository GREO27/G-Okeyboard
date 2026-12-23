.class public Lkl/ime/voice/VoiceRecognitionTrigger;
.super Ljava/lang/Object;
.source "VoiceRecognitionTrigger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/voice/VoiceRecognitionTrigger$Listener;
    }
.end annotation


# instance fields
.field private mImeTrigger:Lkl/ime/voice/ImeTrigger;

.field private final mInputMethodService:Landroid/inputmethodservice/InputMethodService;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private mTrigger:Lkl/ime/voice/Trigger;


# direct methods
.method public constructor <init>(Landroid/inputmethodservice/InputMethodService;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mInputMethodService:Landroid/inputmethodservice/InputMethodService;

    .line 46
    invoke-direct {p0}, Lkl/ime/voice/VoiceRecognitionTrigger;->getTrigger()Lkl/ime/voice/Trigger;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mTrigger:Lkl/ime/voice/Trigger;

    return-void
.end method

.method private getImeTrigger()Lkl/ime/voice/Trigger;
    .locals 2

    iget-object v0, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mImeTrigger:Lkl/ime/voice/ImeTrigger;

    if-nez v0, :cond_0

    .line 68
    new-instance v0, Lkl/ime/voice/ImeTrigger;

    iget-object v1, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mInputMethodService:Landroid/inputmethodservice/InputMethodService;

    invoke-direct {v0, v1}, Lkl/ime/voice/ImeTrigger;-><init>(Landroid/inputmethodservice/InputMethodService;)V

    iput-object v0, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mImeTrigger:Lkl/ime/voice/ImeTrigger;

    :cond_0
    iget-object v0, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mImeTrigger:Lkl/ime/voice/ImeTrigger;

    return-object v0
.end method

.method private getTrigger()Lkl/ime/voice/Trigger;
    .locals 1

    iget-object v0, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mInputMethodService:Landroid/inputmethodservice/InputMethodService;

    .line 50
    invoke-static {v0}, Lkl/ime/voice/ImeTrigger;->isInstalled(Landroid/inputmethodservice/InputMethodService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 51
    invoke-direct {p0}, Lkl/ime/voice/VoiceRecognitionTrigger;->getImeTrigger()Lkl/ime/voice/Trigger;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private isNetworkAvailable()Z
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mInputMethodService:Landroid/inputmethodservice/InputMethodService;

    const-string v2, "connectivity"

    .line 117
    invoke-virtual {v1, v2}, Landroid/inputmethodservice/InputMethodService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    .line 119
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 120
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :catch_0
    :goto_0
    return v0
.end method


# virtual methods
.method public isEnabled()Z
    .locals 1

    .line 78
    invoke-direct {p0}, Lkl/ime/voice/VoiceRecognitionTrigger;->isNetworkAvailable()Z

    move-result v0

    return v0
.end method

.method public isInstalled()Z
    .locals 1

    iget-object v0, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mTrigger:Lkl/ime/voice/Trigger;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onStartInputView()V
    .locals 1

    iget-object v0, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mTrigger:Lkl/ime/voice/Trigger;

    if-eqz v0, :cond_0

    .line 107
    invoke-interface {v0}, Lkl/ime/voice/Trigger;->onStartInputView()V

    .line 111
    :cond_0
    invoke-direct {p0}, Lkl/ime/voice/VoiceRecognitionTrigger;->getTrigger()Lkl/ime/voice/Trigger;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mTrigger:Lkl/ime/voice/Trigger;

    return-void
.end method

.method public register(Lkl/ime/voice/VoiceRecognitionTrigger$Listener;)V
    .locals 4

    .line 137
    new-instance v0, Lkl/ime/voice/VoiceRecognitionTrigger$1;

    invoke-direct {v0, p0, p1}, Lkl/ime/voice/VoiceRecognitionTrigger$1;-><init>(Lkl/ime/voice/VoiceRecognitionTrigger;Lkl/ime/voice/VoiceRecognitionTrigger$Listener;)V

    iput-object v0, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 146
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 147
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v0, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mInputMethodService:Landroid/inputmethodservice/InputMethodService;

    iget-object v1, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 148
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_gok_legacy_reg

    const/4 v3, 0x2

    invoke-virtual {v0, v1, p1, v3}, Landroid/inputmethodservice/InputMethodService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_gok_reg_done

    :cond_gok_legacy_reg
    invoke-virtual {v0, v1, p1}, Landroid/inputmethodservice/InputMethodService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_gok_reg_done

    return-void
.end method

.method public startVoiceRecognition()V
    .locals 1

    iget-object v0, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mTrigger:Lkl/ime/voice/Trigger;

    if-eqz v0, :cond_0

    .line 101
    invoke-interface {v0}, Lkl/ime/voice/Trigger;->startVoiceRecognition()V

    :cond_0
    return-void
.end method

.method public unregister(Landroid/content/Context;)V
    .locals 1

    iget-object p1, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mInputMethodService:Landroid/inputmethodservice/InputMethodService;

    .line 156
    invoke-virtual {v0, p1}, Landroid/inputmethodservice/InputMethodService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lkl/ime/voice/VoiceRecognitionTrigger;->mReceiver:Landroid/content/BroadcastReceiver;

    :cond_0
    return-void
.end method
