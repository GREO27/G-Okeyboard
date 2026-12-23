.class Lkl/ime/oh/I$3;
.super Ljava/lang/Object;
.source "I.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/I;->ss1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mAccel:F

.field private mAccelCurrent:F

.field private mAccelLast:F

.field final synthetic this$0:Lkl/ime/oh/I;


# direct methods
.method constructor <init>(Lkl/ime/oh/I;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/I$3;->this$0:Lkl/ime/oh/I;

    .line 5389
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lkl/ime/oh/I$3;->mAccel:F

    const p1, 0x411ce80a

    iput p1, p0, Lkl/ime/oh/I$3;->mAccelCurrent:F

    iput p1, p0, Lkl/ime/oh/I$3;->mAccelLast:F

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 3

    # P1-3: guard event values and static IME state
    if-eqz p1, :p13_sens_ret

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    if-eqz v0, :p13_sens_ret

    array-length v0, v0

    const/4 v1, 0x2

    if-ge v0, v1, :p13_sens_ok

    :p13_sens_ret
    return-void

    :p13_sens_ok

    .line 5403
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 5404
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x1

    aget p1, p1, v1

    iget v1, p0, Lkl/ime/oh/I$3;->mAccelCurrent:F

    iput v1, p0, Lkl/ime/oh/I$3;->mAccelLast:F

    mul-float v0, v0, v0

    mul-float p1, p1, p1

    add-float/2addr v0, p1

    float-to-double v0, v0

    .line 5408
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p1, v0

    iput p1, p0, Lkl/ime/oh/I$3;->mAccelCurrent:F

    iget v0, p0, Lkl/ime/oh/I$3;->mAccelLast:F

    sub-float/2addr p1, v0

    iget v0, p0, Lkl/ime/oh/I$3;->mAccel:F

    const v1, 0x3f666666    # 0.9f

    mul-float v0, v0, v1

    add-float/2addr v0, p1

    iput v0, p0, Lkl/ime/oh/I$3;->mAccel:F

    iget-object p1, p0, Lkl/ime/oh/I$3;->this$0:Lkl/ime/oh/I;

    .line 5414
    iget-wide v1, p1, Lkl/ime/oh/I;->shs:J

    long-to-float p1, v1

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_0

    return-void

    :cond_0
    mul-float v0, v0, p1

    const/high16 p1, 0x44160000    # 600.0f

    cmpl-float p1, v0, p1

    if-lez p1, :cond_1

    .line 5418
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz p1, :cond_1

    iget-object p1, p1, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lkl/ime/oh/I$T;->vo()V

    :cond_1
    return-void
.end method
