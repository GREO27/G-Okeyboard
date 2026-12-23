.class public final Lkl/ime/go/CalcEngine;
.super Ljava/lang/Object;
.source "CalcEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/go/CalcEngine$Parser;
    }
.end annotation


# static fields
.field private static volatile sActive:Z = false

.field private static sExpr:Ljava/lang/String; = ""

.field private static sJustEvaluated:Z = false

.field private static volatile sLastTopY:I = 0x0

.field private static volatile sOpening:Z = false

.field private static sResult:Ljava/lang/String; = ""

.field private static volatile sRow0Bottom:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendDot()V
    .locals 4

    .line 359
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    const-string v1, "0."

    if-eqz v0, :cond_0

    .line 360
    sput-object v1, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    const/4 v0, 0x0

    .line 361
    sput-boolean v0, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    .line 362
    invoke-static {}, Lkl/ime/go/CalcEngine;->updatePreview()V

    return-void

    .line 365
    :cond_0
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_3

    .line 366
    sget-object v2, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    const/16 v3, 0x2e

    if-nez v2, :cond_1

    sget-object v2, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v3, :cond_3

    .line 367
    :cond_1
    sget-object v2, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v3, :cond_2

    return-void

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 370
    :cond_3
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    .line 373
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    goto :goto_2

    .line 371
    :cond_5
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 375
    :goto_2
    invoke-static {}, Lkl/ime/go/CalcEngine;->updatePreview()V

    return-void
.end method

.method private static appendOp(C)V
    .locals 4

    const/4 v0, 0x0

    .line 307
    sput-boolean v0, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    .line 308
    sget-object v1, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v0, 0x2d

    if-ne p0, v0, :cond_0

    .line 309
    const-string p0, "-"

    sput-object p0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    :cond_0
    return-void

    .line 312
    :cond_1
    sget-object v1, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 313
    invoke-static {v1}, Lkl/ime/go/CalcEngine;->isOp(C)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 314
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    goto :goto_0

    .line 316
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 318
    :goto_0
    invoke-static {}, Lkl/ime/go/CalcEngine;->updatePreview()V

    return-void
.end method

.method private static appendPercent()V
    .locals 2

    .line 334
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 335
    sput-boolean v0, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    .line 336
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x30

    if-lt v0, v1, :cond_1

    const/16 v1, 0x39

    if-le v0, v1, :cond_2

    :cond_1
    const/16 v1, 0x29

    if-ne v0, v1, :cond_3

    .line 338
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x25

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 339
    invoke-static {}, Lkl/ime/go/CalcEngine;->updatePreview()V

    :cond_3
    return-void
.end method

.method private static appendRaw(C)V
    .locals 2

    .line 322
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/16 v0, 0x28

    if-ne p0, v0, :cond_0

    .line 323
    const-string p0, "("

    sput-object p0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 324
    sput-boolean v1, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    .line 325
    invoke-static {}, Lkl/ime/go/CalcEngine;->updatePreview()V

    return-void

    .line 328
    :cond_0
    sput-boolean v1, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    .line 329
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 330
    invoke-static {}, Lkl/ime/go/CalcEngine;->updatePreview()V

    return-void
.end method

.method private static appendSqrt()V
    .locals 4

    .line 344
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    const-string v1, "\u221a("

    if-eqz v0, :cond_1

    .line 345
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    const-string v3, "Error"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 347
    sput-boolean v2, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    .line 348
    invoke-static {}, Lkl/ime/go/CalcEngine;->updatePreview()V

    return-void

    .line 351
    :cond_0
    const-string v0, ""

    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 352
    sput-boolean v2, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    .line 354
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 355
    invoke-static {}, Lkl/ime/go/CalcEngine;->updatePreview()V

    return-void
.end method

.method private static backspace()V
    .locals 3

    .line 296
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    if-eqz v0, :cond_0

    .line 297
    invoke-static {}, Lkl/ime/go/CalcEngine;->clearAll()V

    return-void

    .line 300
    :cond_0
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 301
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 302
    invoke-static {}, Lkl/ime/go/CalcEngine;->updatePreview()V

    :cond_1
    return-void
.end method

.method private static clearAll()V
    .locals 1

    .line 290
    const-string v0, ""

    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 291
    sput-object v0, Lkl/ime/go/CalcEngine;->sResult:Ljava/lang/String;

    const/4 v0, 0x0

    .line 292
    sput-boolean v0, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    return-void
.end method

.method private static clearComposing()V
    .locals 1

    .line 43
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    if-eqz v0, :cond_0

    .line 44
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->rs()V

    .line 46
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_1

    .line 47
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 49
    invoke-interface {v0}, Landroid/view/inputmethod/InputConnection;->finishComposingText()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static close()V
    .locals 3

    .line 80
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sActive:Z

    const/4 v1, 0x0

    .line 81
    sput-boolean v1, Lkl/ime/go/CalcEngine;->sActive:Z

    const/4 v2, 0x0

    .line 82
    sput v2, Lkl/ime/go/CalcEngine;->sRow0Bottom:F

    .line 83
    invoke-static {}, Lkl/ime/go/CalcEngine;->clearComposing()V

    if-eqz v0, :cond_0

    .line 84
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 85
    sput-boolean v0, Lkl/ime/go/CalcEngine;->sOpening:Z

    .line 87
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0, v1}, Lkl/ime/oh/K;->setCalcNumMode(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    sput-boolean v1, Lkl/ime/go/CalcEngine;->sOpening:Z

    goto :goto_0

    :catchall_0
    move-exception v0

    sput-boolean v1, Lkl/ime/go/CalcEngine;->sOpening:Z

    .line 90
    throw v0

    .line 92
    :cond_0
    :goto_0
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :cond_1

    .line 93
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    :cond_1
    return-void
.end method

.method private static commitOutput()V
    .locals 3

    .line 417
    sget-object v0, Lkl/ime/go/CalcEngine;->sResult:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "Error"

    if-nez v0, :cond_0

    sget-object v0, Lkl/ime/go/CalcEngine;->sResult:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 418
    sget-object v0, Lkl/ime/go/CalcEngine;->sResult:Ljava/lang/String;

    goto :goto_0

    .line 419
    :cond_0
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 420
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-static {v0}, Lkl/ime/go/CalcEngine;->evaluate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 421
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    goto :goto_0

    .line 419
    :cond_2
    const-string v0, ""

    .line 423
    :goto_0
    invoke-static {}, Lkl/ime/go/CalcEngine;->clearComposing()V

    .line 424
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v1, :cond_3

    .line 425
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v1}, Lkl/ime/oh/I;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    if-eqz v1, :cond_3

    const/4 v2, 0x1

    .line 427
    invoke-interface {v1, v0, v2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    :cond_3
    return-void
.end method

.method public static drawTextbox(Landroid/graphics/Canvas;II)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    const-string v2, "= "

    .line 98
    sget-boolean v3, Lkl/ime/go/CalcEngine;->sActive:Z

    if-eqz v3, :cond_e

    if-eqz v0, :cond_e

    if-gtz v1, :cond_0

    goto/16 :goto_5

    .line 100
    :cond_0
    :try_start_0
    sput p2, Lkl/ime/go/CalcEngine;->sLastTopY:I

    .line 101
    sget v3, Lkl/ime/go/CalcEngine;->sRow0Bottom:F

    const/high16 v4, 0x41200000    # 10.0f

    cmpg-float v5, v3, v4

    if-gez v5, :cond_2

    .line 103
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz v3, :cond_1

    .line 104
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v3}, Lkl/ime/oh/K;->kh()F

    move-result v3

    sget-object v5, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v5, v5, Lkl/ime/oh/K;->th1:I

    add-int/lit8 v5, v5, 0xa

    int-to-float v5, v5

    mul-float v3, v3, v5

    const/high16 v5, 0x42480000    # 50.0f

    div-float/2addr v3, v5

    goto :goto_0

    :cond_1
    const/high16 v3, 0x42c00000    # 96.0f

    .line 108
    :goto_0
    sput v3, Lkl/ime/go/CalcEngine;->sRow0Bottom:F

    .line 112
    :cond_2
    sget-object v5, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v5, :cond_3

    sget-object v5, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v5, v5, Lkl/ime/oh/V;->mH:I

    if-lez v5, :cond_3

    sget-object v5, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v5, v5, Lkl/ime/oh/V;->mH:I

    int-to-float v5, v5

    goto :goto_1

    :cond_3
    const/high16 v5, 0x44200000    # 640.0f

    .line 113
    :goto_1
    sget-object v6, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz v6, :cond_4

    .line 114
    sget-object v6, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v6, v6, Lkl/ime/oh/K;->gw:I

    int-to-float v6, v6

    .line 115
    sget-object v7, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v7, v7, Lkl/ime/oh/K;->gh:I

    int-to-float v7, v7

    .line 116
    sget-object v8, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v8, v8, Lkl/ime/oh/K;->pd:I

    int-to-float v8, v8

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_2
    int-to-float v1, v1

    mul-float v6, v6, v1

    const/high16 v9, 0x44fa0000    # 2000.0f

    div-float/2addr v6, v9

    mul-float v10, v1, v8

    div-float/2addr v10, v9

    add-float/2addr v6, v10

    mul-float v7, v7, v5

    div-float/2addr v7, v9

    mul-float v5, v5, v8

    div-float/2addr v5, v9

    add-float/2addr v7, v5

    sub-float/2addr v1, v6

    sub-float v5, v3, v7

    const/high16 v8, 0x41000000    # 8.0f

    add-float/2addr v8, v7

    const/high16 v9, 0x40000000    # 2.0f

    cmpg-float v8, v5, v8

    if-gtz v8, :cond_5

    sub-float/2addr v3, v9

    .line 127
    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v7, 0x40000000    # 2.0f

    .line 130
    :cond_5
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v6, v7, v1, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 135
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    const/4 v4, 0x1

    const v5, -0xd5cec4

    const v6, -0x130e03

    const v7, -0x5b5447

    if-eqz v1, :cond_8

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    if-eqz v1, :cond_8

    .line 136
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    .line 137
    array-length v8, v1

    if-le v8, v4, :cond_6

    aget v5, v1, v4

    .line 138
    :cond_6
    array-length v8, v1

    const/4 v10, 0x2

    if-le v8, v10, :cond_7

    aget v6, v1, v10

    .line 139
    :cond_7
    array-length v8, v1

    const/16 v10, 0xe

    if-le v8, v10, :cond_8

    aget v7, v1, v10

    .line 142
    :cond_8
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 143
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 144
    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 145
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz v4, :cond_9

    .line 146
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v4, v0, v3, v1}, Lkl/ime/oh/K;->drr(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_3

    :cond_9
    const/high16 v4, 0x41400000    # 12.0f

    .line 148
    invoke-virtual {v0, v3, v4, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 151
    :goto_3
    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3ecccccd    # 0.4f

    mul-float v5, v5, v4

    const/high16 v8, 0x41900000    # 18.0f

    .line 152
    invoke-static {v8, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v8, 0x41700000    # 15.0f

    const v10, 0x3eae147b    # 0.34f

    mul-float v11, v4, v10

    .line 153
    invoke-static {v8, v11}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 154
    sget-object v11, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 155
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    mul-float v12, v5, v10

    add-float/2addr v11, v12

    .line 156
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v12

    mul-float v13, v8, v10

    add-float/2addr v12, v13

    const v13, 0x3f733333    # 0.95f

    mul-float v13, v13, v4

    .line 158
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v14

    const v15, 0x3dcccccd    # 0.1f

    mul-float v14, v14, v15

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 159
    iget v14, v3, Landroid/graphics/RectF;->right:F

    const/high16 v15, 0x3f000000    # 0.5f

    mul-float v15, v15, v13

    sub-float/2addr v14, v15

    .line 160
    iget v15, v3, Landroid/graphics/RectF;->right:F

    const v16, 0x3fb9999a    # 1.45f

    mul-float v16, v16, v13

    sub-float v15, v15, v16

    .line 162
    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 163
    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 164
    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 165
    const-string v10, "\u00d7"

    invoke-virtual {v0, v10, v14, v12, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 166
    const-string v10, "C"

    invoke-virtual {v0, v10, v15, v12, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 168
    iget v10, v3, Landroid/graphics/RectF;->right:F

    mul-float v13, v13, v9

    sub-float/2addr v10, v13

    .line 169
    iget v9, v3, Landroid/graphics/RectF;->left:F

    const v13, 0x3e8f5c29    # 0.28f

    mul-float v4, v4, v13

    const/high16 v13, 0x41800000    # 16.0f

    invoke-static {v13, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-float/2addr v9, v4

    .line 172
    sget-object v4, Lkl/ime/go/CalcEngine;->sResult:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a

    sget-boolean v4, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    if-nez v4, :cond_a

    .line 173
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/go/CalcEngine;->sResult:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 174
    sget-object v4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 175
    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 176
    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 177
    invoke-virtual {v0, v2, v10, v12, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 178
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    add-float/2addr v2, v13

    sub-float/2addr v10, v2

    .line 182
    :cond_a
    sget-object v2, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    const-string v2, "0"

    goto :goto_4

    :cond_b
    sget-object v2, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 183
    :goto_4
    sget-object v4, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_c

    move v6, v7

    :cond_c
    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 184
    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 185
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v4, 0x42200000    # 40.0f

    sub-float/2addr v10, v9

    .line 186
    invoke-static {v4, v10}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 187
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    cmpl-float v7, v6, v4

    if-lez v7, :cond_d

    div-float/2addr v4, v6

    mul-float v5, v5, v4

    const/high16 v4, 0x41600000    # 14.0f

    .line 189
    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 190
    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 191
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const v5, 0x3eae147b    # 0.34f

    mul-float v4, v4, v5

    add-float v11, v3, v4

    .line 193
    :cond_d
    invoke-virtual {v0, v2, v9, v11, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_e
    :goto_5
    return-void
.end method

.method public static evaluate(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 433
    const-string v0, "Error"

    const-string v1, ""

    if-nez p0, :cond_0

    return-object v1

    :cond_0
    const/16 v2, 0xd7

    const/16 v3, 0x2a

    .line 434
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0xf7

    const/16 v3, 0x2f

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0x2c

    const/16 v3, 0x2e

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const-string v2, "\\s+"

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 435
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    :cond_1
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 439
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x29

    if-ge v1, v3, :cond_4

    .line 440
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x28

    if-ne v3, v5, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    if-ne v3, v4, :cond_3

    if-lez v2, :cond_3

    add-int/lit8 v2, v2, -0x1

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 444
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_2
    add-int/lit8 p0, v2, -0x1

    if-lez v2, :cond_5

    .line 445
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v2, p0

    goto :goto_2

    .line 446
    :cond_5
    new-instance p0, Lkl/ime/go/CalcEngine$Parser;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lkl/ime/go/CalcEngine$Parser;-><init>(Ljava/lang/String;)V

    .line 447
    invoke-virtual {p0}, Lkl/ime/go/CalcEngine$Parser;->parseExpression()D

    move-result-wide v1

    .line 448
    iget v3, p0, Lkl/ime/go/CalcEngine$Parser;->pos:I

    iget-object p0, p0, Lkl/ime/go/CalcEngine$Parser;->s:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lt v3, p0, :cond_7

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    move-result p0

    if-nez p0, :cond_7

    invoke-static {v1, v2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result p0

    if-eqz p0, :cond_6

    goto :goto_3

    .line 451
    :cond_6
    invoke-static {v1, v2}, Lkl/ime/go/CalcEngine;->formatNumber(D)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_7
    :goto_3
    return-object v0
.end method

.method private static evaluateNow()V
    .locals 1

    .line 406
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 407
    :cond_0
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-static {v0}, Lkl/ime/go/CalcEngine;->evaluate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 409
    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 410
    sput-object v0, Lkl/ime/go/CalcEngine;->sResult:Ljava/lang/String;

    const/4 v0, 0x1

    .line 411
    sput-boolean v0, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    :cond_1
    return-void
.end method

.method private static formatNumber(D)Ljava/lang/String;
    .locals 7

    .line 458
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3d719799812dea11L    # 1.0E-12

    cmpg-double v4, v0, v2

    if-gez v4, :cond_0

    const-string p0, "0"

    return-object p0

    .line 459
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v2, v0

    sub-double v2, p0, v2

    .line 460
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v6, v2, v4

    if-gez v6, :cond_1

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x430c6bf526340000L    # 1.0E15

    cmpg-double v6, v2, v4

    if-gez v6, :cond_1

    .line 461
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-wide v0, 0x4202a05f20000000L    # 1.0E10

    mul-double p0, p0, v0

    .line 463
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-double p0, p0

    div-double/2addr p0, v0

    .line 464
    invoke-static {p0, p1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p0

    .line 465
    const-string p1, ".0"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x2

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method public static handleRow0Touch(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 198
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sActive:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    if-nez p0, :cond_0

    goto/16 :goto_4

    .line 199
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz v0, :cond_8

    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-byte v0, v0, Lkl/ime/oh/K;->st:B

    const/4 v2, 0x6

    if-eq v0, v2, :cond_1

    goto :goto_3

    .line 203
    :cond_1
    sget v0, Lkl/ime/go/CalcEngine;->sLastTopY:I

    int-to-float v0, v0

    .line 204
    sget v2, Lkl/ime/go/CalcEngine;->sRow0Bottom:F

    const/high16 v3, 0x41200000    # 10.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2

    sget v2, Lkl/ime/go/CalcEngine;->sRow0Bottom:F

    goto :goto_0

    :cond_2
    const/high16 v2, 0x42c00000    # 96.0f

    .line 205
    :goto_0
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    cmpg-float v4, v3, v0

    if-ltz v4, :cond_7

    add-float/2addr v0, v2

    cmpl-float v0, v3, v0

    if-ltz v0, :cond_3

    goto :goto_2

    .line 209
    :cond_3
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7

    .line 210
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :cond_4

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->mW:I

    if-lez v0, :cond_4

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->mW:I

    int-to-float v0, v0

    goto :goto_1

    :cond_4
    const/high16 v0, 0x44870000    # 1080.0f

    .line 211
    :goto_1
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    move-result p0

    const v2, 0x3f6147ae    # 0.88f

    mul-float v2, v2, v0

    cmpl-float v2, p0, v2

    if-ltz v2, :cond_5

    .line 213
    invoke-static {}, Lkl/ime/go/CalcEngine;->close()V

    return v1

    :cond_5
    const v2, 0x3f428f5c    # 0.76f

    mul-float v0, v0, v2

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_6

    .line 217
    invoke-static {}, Lkl/ime/go/CalcEngine;->clearAll()V

    .line 218
    invoke-static {}, Lkl/ime/go/CalcEngine;->refresh()V

    return v1

    .line 221
    :cond_6
    invoke-static {}, Lkl/ime/go/CalcEngine;->evaluateNow()V

    .line 222
    invoke-static {}, Lkl/ime/go/CalcEngine;->refresh()V

    :cond_7
    :goto_2
    return v1

    .line 200
    :cond_8
    :goto_3
    invoke-static {}, Lkl/ime/go/CalcEngine;->onLeftNumLayout()V

    :cond_9
    :goto_4
    return v1
.end method

.method public static interceptChar(C)Z
    .locals 3

    .line 240
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sActive:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 241
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz v0, :cond_17

    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-byte v0, v0, Lkl/ime/oh/K;->st:B

    const/4 v2, 0x6

    if-eq v0, v2, :cond_1

    goto/16 :goto_8

    :cond_1
    const v0, 0xe900

    if-lt p0, v0, :cond_2

    const v0, 0xe9ff

    if-gt p0, v0, :cond_2

    return v1

    .line 248
    :cond_2
    invoke-static {}, Lkl/ime/go/CalcEngine;->clearComposing()V

    const/4 v0, 0x2

    if-eq p0, v0, :cond_15

    const/16 v0, 0x8

    if-ne p0, v0, :cond_3

    goto/16 :goto_6

    :cond_3
    const/4 v0, 0x7

    if-eq p0, v0, :cond_14

    const/16 v0, 0xa

    if-eq p0, v0, :cond_14

    const/16 v0, 0x20

    if-eq p0, v0, :cond_14

    const v0, 0xf822

    if-ne p0, v0, :cond_4

    goto/16 :goto_5

    :cond_4
    const/16 v0, 0x3d

    if-ne p0, v0, :cond_5

    .line 254
    invoke-static {}, Lkl/ime/go/CalcEngine;->evaluateNow()V

    goto/16 :goto_7

    :cond_5
    const/16 v0, 0xb1

    if-ne p0, v0, :cond_6

    .line 256
    invoke-static {}, Lkl/ime/go/CalcEngine;->toggleSign()V

    goto/16 :goto_7

    :cond_6
    const/16 v0, 0x221a

    if-ne p0, v0, :cond_7

    .line 258
    invoke-static {}, Lkl/ime/go/CalcEngine;->appendSqrt()V

    goto/16 :goto_7

    :cond_7
    const/16 v0, 0x2a

    const/16 v2, 0xd7

    if-eq p0, v0, :cond_13

    if-ne p0, v2, :cond_8

    goto/16 :goto_4

    :cond_8
    const/16 v0, 0x2f

    const/16 v2, 0xf7

    if-eq p0, v0, :cond_12

    if-ne p0, v2, :cond_9

    goto :goto_3

    :cond_9
    const/16 v0, 0x2b

    if-eq p0, v0, :cond_11

    const/16 v0, 0x2d

    if-ne p0, v0, :cond_a

    goto :goto_2

    :cond_a
    const/16 v0, 0x25

    if-ne p0, v0, :cond_b

    .line 266
    invoke-static {}, Lkl/ime/go/CalcEngine;->appendPercent()V

    goto :goto_7

    :cond_b
    const/16 v0, 0x28

    if-eq p0, v0, :cond_10

    const/16 v0, 0x29

    if-ne p0, v0, :cond_c

    goto :goto_1

    :cond_c
    const/16 v0, 0x2e

    if-eq p0, v0, :cond_f

    const/16 v0, 0x2c

    if-ne p0, v0, :cond_d

    goto :goto_0

    :cond_d
    const/16 v0, 0x30

    if-lt p0, v0, :cond_16

    const/16 v0, 0x39

    if-gt p0, v0, :cond_16

    .line 272
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    if-eqz v0, :cond_e

    .line 273
    const-string v0, ""

    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 274
    sput-boolean v1, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    .line 276
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 277
    invoke-static {}, Lkl/ime/go/CalcEngine;->updatePreview()V

    goto :goto_7

    .line 270
    :cond_f
    :goto_0
    invoke-static {}, Lkl/ime/go/CalcEngine;->appendDot()V

    goto :goto_7

    .line 268
    :cond_10
    :goto_1
    invoke-static {p0}, Lkl/ime/go/CalcEngine;->appendRaw(C)V

    goto :goto_7

    .line 264
    :cond_11
    :goto_2
    invoke-static {p0}, Lkl/ime/go/CalcEngine;->appendOp(C)V

    goto :goto_7

    .line 262
    :cond_12
    :goto_3
    invoke-static {v2}, Lkl/ime/go/CalcEngine;->appendOp(C)V

    goto :goto_7

    .line 260
    :cond_13
    :goto_4
    invoke-static {v2}, Lkl/ime/go/CalcEngine;->appendOp(C)V

    goto :goto_7

    .line 252
    :cond_14
    :goto_5
    invoke-static {}, Lkl/ime/go/CalcEngine;->commitOutput()V

    goto :goto_7

    .line 250
    :cond_15
    :goto_6
    invoke-static {}, Lkl/ime/go/CalcEngine;->backspace()V

    .line 279
    :cond_16
    :goto_7
    invoke-static {}, Lkl/ime/go/CalcEngine;->refresh()V

    const/4 p0, 0x1

    return p0

    .line 242
    :cond_17
    :goto_8
    invoke-static {}, Lkl/ime/go/CalcEngine;->onLeftNumLayout()V

    return v1
.end method

.method public static isActive()Z
    .locals 1

    .line 23
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sActive:Z

    return v0
.end method

.method private static isOp(C)Z
    .locals 1

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_1

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_1

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_1

    const/16 v0, 0x2f

    if-eq p0, v0, :cond_1

    const/16 v0, 0xd7

    if-eq p0, v0, :cond_1

    const/16 v0, 0xf7

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static onLeftNumLayout()V
    .locals 1

    .line 33
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sOpening:Z

    if-eqz v0, :cond_0

    return-void

    .line 34
    :cond_0
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sActive:Z

    if-eqz v0, :cond_1

    .line 35
    invoke-static {}, Lkl/ime/go/CalcEngine;->clearComposing()V

    :cond_1
    const/4 v0, 0x0

    .line 37
    sput-boolean v0, Lkl/ime/go/CalcEngine;->sActive:Z

    const/4 v0, 0x0

    .line 38
    sput v0, Lkl/ime/go/CalcEngine;->sRow0Bottom:F

    return-void
.end method

.method public static open()V
    .locals 4

    .line 56
    const-string v0, ""

    const/4 v1, 0x1

    sput-boolean v1, Lkl/ime/go/CalcEngine;->sOpening:Z

    const/4 v2, 0x0

    .line 58
    :try_start_0
    sput-boolean v1, Lkl/ime/go/CalcEngine;->sActive:Z

    .line 59
    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 60
    sput-object v0, Lkl/ime/go/CalcEngine;->sResult:Ljava/lang/String;

    .line 61
    sput-boolean v2, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    const/4 v0, 0x0

    .line 62
    sput v0, Lkl/ime/go/CalcEngine;->sRow0Bottom:F

    .line 63
    invoke-static {}, Lkl/ime/go/CalcEngine;->clearComposing()V

    .line 64
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    if-eqz v0, :cond_0

    .line 65
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    const/4 v3, 0x0

    iput-object v3, v0, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    .line 66
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iput-boolean v2, v0, Lkl/ime/oh/C;->emj:Z

    .line 68
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz v0, :cond_1

    .line 69
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0, v1}, Lkl/ime/oh/K;->setCalcNumMode(Z)V

    .line 71
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :cond_2

    .line 72
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    :cond_2
    sput-boolean v2, Lkl/ime/go/CalcEngine;->sOpening:Z

    return-void

    :catchall_0
    move-exception v0

    sput-boolean v2, Lkl/ime/go/CalcEngine;->sOpening:Z

    .line 76
    throw v0
.end method

.method public static overrideCalcKey(Lkl/ime/oh/L;IIIC)C
    .locals 3

    .line 229
    sget-boolean v0, Lkl/ime/go/CalcEngine;->sActive:Z

    if-eqz v0, :cond_5

    const/4 v0, 0x6

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 p1, 0x25

    const/4 v0, 0x5

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1

    if-ne p3, v0, :cond_1

    const/16 v2, 0x2f

    if-ne p4, v2, :cond_1

    return p1

    :cond_1
    const/4 v2, 0x2

    if-ne p2, v2, :cond_2

    if-ne p3, v1, :cond_2

    const/16 v1, 0x2a

    if-ne p4, v1, :cond_2

    const/16 p0, 0xd7

    return p0

    :cond_2
    if-ne p2, v2, :cond_4

    if-ne p3, v0, :cond_4

    const/16 v0, 0x23

    if-ne p4, v0, :cond_4

    if-eqz p0, :cond_3

    .line 233
    invoke-virtual {p0}, Lkl/ime/oh/L;->getOrAddEmj20()C

    move-result p4

    :cond_3
    return p4

    :cond_4
    const/4 p0, 0x3

    if-ne p2, p0, :cond_5

    if-nez p3, :cond_5

    if-ne p4, p1, :cond_5

    const/16 p0, 0xf7

    return p0

    :cond_5
    :goto_0
    return p4
.end method

.method private static refresh()V
    .locals 1

    .line 284
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :cond_0

    .line 285
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    :cond_0
    return-void
.end method

.method public static setRow0Bottom(F)V
    .locals 1

    const/high16 v0, 0x41200000    # 10.0f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_0

    .line 28
    sput p0, Lkl/ime/go/CalcEngine;->sRow0Bottom:F

    :cond_0
    return-void
.end method

.method private static toggleSign()V
    .locals 3

    .line 379
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "-"

    if-eqz v0, :cond_0

    .line 380
    sput-object v1, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 383
    sput-boolean v0, Lkl/ime/go/CalcEngine;->sJustEvaluated:Z

    .line 384
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    const/16 v1, 0x2b

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_1

    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    const/16 v1, 0xd7

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_1

    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    const/16 v1, 0xf7

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_1

    .line 385
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    goto :goto_0

    .line 387
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    .line 389
    :goto_0
    invoke-static {}, Lkl/ime/go/CalcEngine;->updatePreview()V

    return-void
.end method

.method private static updatePreview()V
    .locals 3

    .line 397
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    .line 398
    sput-object v1, Lkl/ime/go/CalcEngine;->sResult:Ljava/lang/String;

    return-void

    .line 401
    :cond_0
    sget-object v0, Lkl/ime/go/CalcEngine;->sExpr:Ljava/lang/String;

    invoke-static {v0}, Lkl/ime/go/CalcEngine;->evaluate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 402
    const-string v2, "Error"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    move-object v1, v0

    :cond_1
    sput-object v1, Lkl/ime/go/CalcEngine;->sResult:Ljava/lang/String;

    return-void
.end method
