.class Lkl/ime/oh/V$13;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/V;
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

    iput-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2859
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2865
    iget-boolean v0, v0, Lkl/ime/oh/V;->v:Z

    if-nez v0, :cond_0

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->sk()V

    :cond_0
    if-eqz p3, :cond_1a

    .line 2867
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getId()I

    move-result p1

    .line 2882
    sget p3, Lkl/ime/oh/R$id;->x:I

    if-ne p1, p3, :cond_2

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2883
    sget-object p3, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p3, p3, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int p3, p3, p2

    div-int/lit8 p3, p3, 0x64

    iput p3, p1, Lkl/ime/oh/V;->mX:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2884
    iget p1, p1, Lkl/ime/oh/V;->mX:I

    sget-object p2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object p3, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    iget p3, p3, Lkl/ime/oh/V;->mW:I

    sub-int/2addr p2, p3

    if-le p1, p2, :cond_1

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2885
    sget-object p2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object p3, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    iget p3, p3, Lkl/ime/oh/V;->mW:I

    sub-int/2addr p2, p3

    iput p2, p1, Lkl/ime/oh/V;->mX:I

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2887
    invoke-virtual {p1}, Lkl/ime/oh/V;->snap()V

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2888
    invoke-virtual {p1}, Lkl/ime/oh/V;->update()V

    goto/16 :goto_0

    .line 2889
    :cond_2
    sget p3, Lkl/ime/oh/R$id;->y:I

    if-ne p1, p3, :cond_5

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2890
    sget-object p3, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p3, p3, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int p3, p3, p2

    div-int/lit8 p3, p3, 0x64

    iput p3, p1, Lkl/ime/oh/V;->mY:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2891
    iget p1, p1, Lkl/ime/oh/V;->mY:I

    sget-object p2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object p3, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    iget p3, p3, Lkl/ime/oh/V;->mH:I

    sub-int/2addr p2, p3

    if-le p1, p2, :cond_3

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2892
    sget-object p2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object p3, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    iget p3, p3, Lkl/ime/oh/V;->mY:I

    sub-int/2addr p2, p3

    iput p2, p1, Lkl/ime/oh/V;->mH:I

    .line 2894
    :cond_3
    sget-boolean p1, Lkl/ime/oh/V;->fd:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2895
    sget-object p2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object p3, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    iget p3, p3, Lkl/ime/oh/V;->mY:I

    sub-int/2addr p2, p3

    iput p2, p1, Lkl/ime/oh/V;->mH:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2896
    invoke-virtual {p1}, Lkl/ime/oh/V;->us()V

    :cond_4
    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2898
    invoke-virtual {p1}, Lkl/ime/oh/V;->snap()V

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2899
    invoke-virtual {p1}, Lkl/ime/oh/V;->update()V

    goto/16 :goto_0

    .line 2900
    :cond_5
    sget p3, Lkl/ime/oh/R$id;->w:I

    if-ne p1, p3, :cond_6

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2901
    sget-object p3, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p3, p3, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int p3, p3, p2

    div-int/lit8 p3, p3, 0x64

    iput p3, p1, Lkl/ime/oh/V;->mW:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2902
    invoke-virtual {p1}, Lkl/ime/oh/V;->us()V

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2903
    invoke-virtual {p1}, Lkl/ime/oh/V;->snap()V

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2904
    invoke-virtual {p1}, Lkl/ime/oh/V;->update()V

    goto/16 :goto_0

    .line 2905
    :cond_6
    sget p3, Lkl/ime/oh/R$id;->h:I

    if-ne p1, p3, :cond_a

    const/16 p1, 0xa

    if-ge p2, p1, :cond_7

    const/16 p2, 0xa

    :cond_7
    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2907
    sget-object p3, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p3, p3, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int p3, p3, p2

    div-int/lit8 p3, p3, 0x64

    iput p3, p1, Lkl/ime/oh/V;->mH:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2908
    iget p1, p1, Lkl/ime/oh/V;->mM:I

    const/4 p2, 0x1

    if-eq p1, p2, :cond_8

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    iget p1, p1, Lkl/ime/oh/V;->mH:I

    iget-object p2, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    iget p2, p2, Lkl/ime/oh/V;->mY:I

    add-int/2addr p1, p2

    sget-object p2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le p1, p2, :cond_9

    :cond_8
    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2909
    sget-object p2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object p3, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    iget p3, p3, Lkl/ime/oh/V;->mH:I

    sub-int/2addr p2, p3

    iput p2, p1, Lkl/ime/oh/V;->mY:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2912
    invoke-virtual {p1}, Lkl/ime/oh/V;->snap()V

    :cond_9
    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2914
    invoke-virtual {p1}, Lkl/ime/oh/V;->us()V

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2916
    invoke-virtual {p1}, Lkl/ime/oh/V;->update()V

    goto/16 :goto_0

    .line 2917
    :cond_a
    sget p3, Lkl/ime/oh/R$id;->fntsz:I

    if-ne p1, p3, :cond_b

    .line 2918
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    add-int/lit8 p2, p2, 0x32

    iput p2, p1, Lkl/ime/oh/K;->fs:I

    goto/16 :goto_0

    .line 2919
    :cond_b
    sget p3, Lkl/ime/oh/R$id;->fntsz2:I

    if-ne p1, p3, :cond_c

    .line 2920
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    add-int/lit8 p2, p2, 0x32

    iput p2, p1, Lkl/ime/oh/K;->fs2:I

    goto/16 :goto_0

    .line 2921
    :cond_c
    sget p3, Lkl/ime/oh/R$id;->kyrd:I

    if-ne p1, p3, :cond_d

    .line 2922
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    const/high16 p3, 0x41f00000    # 30.0f

    int-to-float p2, p2

    mul-float p2, p2, p3

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr p2, p3

    iput p2, p1, Lkl/ime/oh/K;->rx:F

    goto/16 :goto_0

    .line 2923
    :cond_d
    sget p3, Lkl/ime/oh/R$id;->kh:I

    if-ne p1, p3, :cond_e

    .line 2924
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput p2, p1, Lkl/ime/oh/K;->gh:I

    goto/16 :goto_0

    .line 2928
    :cond_e
    sget p3, Lkl/ime/oh/R$id;->kw:I

    if-ne p1, p3, :cond_f

    .line 2929
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput p2, p1, Lkl/ime/oh/K;->gw:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2933
    invoke-virtual {p1}, Lkl/ime/oh/V;->us()V

    goto/16 :goto_0

    .line 2934
    :cond_f
    sget p3, Lkl/ime/oh/R$id;->th:I

    if-ne p1, p3, :cond_10

    .line 2935
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput p2, p1, Lkl/ime/oh/K;->th1:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2936
    invoke-virtual {p1}, Lkl/ime/oh/V;->us()V

    goto/16 :goto_0

    .line 2937
    :cond_10
    sget p3, Lkl/ime/oh/R$id;->pd:I

    if-ne p1, p3, :cond_11

    .line 2938
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput p2, p1, Lkl/ime/oh/K;->pd:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2939
    invoke-virtual {p1}, Lkl/ime/oh/V;->us()V

    goto/16 :goto_0

    .line 2940
    :cond_11
    sget p3, Lkl/ime/oh/R$id;->bh:I

    if-ne p1, p3, :cond_12

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2941
    iput p2, p1, Lkl/ime/oh/V;->bh:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2942
    invoke-virtual {p1}, Lkl/ime/oh/V;->us()V

    goto/16 :goto_0

    .line 2943
    :cond_12
    sget p3, Lkl/ime/oh/R$id;->bm:I

    if-ne p1, p3, :cond_13

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2944
    iput p2, p1, Lkl/ime/oh/V;->bm:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2945
    invoke-virtual {p1}, Lkl/ime/oh/V;->us()V

    goto/16 :goto_0

    .line 2946
    :cond_13
    sget p3, Lkl/ime/oh/R$id;->brh:I

    if-ne p1, p3, :cond_14

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2947
    iput p2, p1, Lkl/ime/oh/V;->brh:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2948
    invoke-virtual {p1}, Lkl/ime/oh/V;->us()V

    goto :goto_0

    .line 2949
    :cond_14
    sget p3, Lkl/ime/oh/R$id;->tm:I

    if-ne p1, p3, :cond_15

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2950
    iput p2, p1, Lkl/ime/oh/V;->tm:I

    goto :goto_0

    .line 2958
    :cond_15
    sget p3, Lkl/ime/oh/R$id;->r:I

    if-ne p1, p3, :cond_16

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    mul-int/lit16 p2, p2, 0xff

    .line 2959
    div-int/lit8 p2, p2, 0x64

    iput p2, p1, Lkl/ime/oh/V;->r:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2960
    invoke-static {p1}, Lkl/ime/oh/V;->access$400(Lkl/ime/oh/V;)V

    goto :goto_0

    .line 2961
    :cond_16
    sget p3, Lkl/ime/oh/R$id;->g:I

    if-ne p1, p3, :cond_17

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    mul-int/lit16 p2, p2, 0xff

    .line 2962
    div-int/lit8 p2, p2, 0x64

    iput p2, p1, Lkl/ime/oh/V;->g1:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2963
    invoke-static {p1}, Lkl/ime/oh/V;->access$400(Lkl/ime/oh/V;)V

    goto :goto_0

    .line 2964
    :cond_17
    sget p3, Lkl/ime/oh/R$id;->b:I

    if-ne p1, p3, :cond_18

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    mul-int/lit16 p2, p2, 0xff

    .line 2965
    div-int/lit8 p2, p2, 0x64

    iput p2, p1, Lkl/ime/oh/V;->b:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2966
    invoke-static {p1}, Lkl/ime/oh/V;->access$400(Lkl/ime/oh/V;)V

    goto :goto_0

    .line 2967
    :cond_18
    sget p3, Lkl/ime/oh/R$id;->o:I

    if-ne p1, p3, :cond_19

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    mul-int/lit16 p2, p2, 0xff

    .line 2968
    div-int/lit8 p2, p2, 0x64

    iput p2, p1, Lkl/ime/oh/V;->o:I

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2969
    invoke-static {p1}, Lkl/ime/oh/V;->access$400(Lkl/ime/oh/V;)V

    goto :goto_0

    .line 2970
    :cond_19
    sget p3, Lkl/ime/oh/R$id;->ra:I

    if-ne p1, p3, :cond_1a

    .line 2971
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->ra:[I

    iget-object p3, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    iget p3, p3, Lkl/ime/oh/V;->ci:I

    add-int/lit8 p3, p3, -0x6

    div-int/lit8 p2, p2, 0x2

    aput p2, p1, p3

    .line 2975
    :cond_1a
    :goto_0
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    invoke-virtual {p1}, Lkl/ime/oh/K$D1;->rs1()V

    iget-object p1, p0, Lkl/ime/oh/V$13;->this$0:Lkl/ime/oh/V;

    .line 2976
    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
