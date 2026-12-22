.class public Lcom/jsyn/unitgen/ContinuousRamp;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "ContinuousRamp.java"


# instance fields
.field private a:D

.field private b:D

.field public current:Lcom/jsyn/ports/UnitVariablePort;

.field private d:D

.field private framesLeft:I

.field private previousInput:D

.field public time:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 46
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 38
    const-wide/16 v0, 0x1

    iput-wide v0, p0, Lcom/jsyn/unitgen/ContinuousRamp;->previousInput:D

    .line 47
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Time"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/4 v4, 0x1

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/ContinuousRamp;->time:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ContinuousRamp;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 48
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "Current"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/ContinuousRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ContinuousRamp;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 49
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 27
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 53
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/ContinuousRamp;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 54
    .local v1, "outputs":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/ContinuousRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 55
    .local v2, "inputs":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/ContinuousRamp;->time:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v3

    const/4 v4, 0x0

    aget-wide v4, v3, v4

    .line 56
    .local v4, "currentTime":D
    iget-object v3, v0, Lcom/jsyn/unitgen/ContinuousRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v6

    .line 57
    .local v6, "currentValue":D
    move-wide v8, v6

    .line 59
    .local v8, "inputValue":D
    move/from16 v3, p1

    .local v3, "i":I
    :goto_0
    move/from16 v10, p2

    if-ge v3, v10, :cond_3

    .line 60
    aget-wide v8, v2, v3

    .line 62
    iget-wide v11, v0, Lcom/jsyn/unitgen/ContinuousRamp;->previousInput:D

    cmpl-double v11, v8, v11

    if-eqz v11, :cond_1

    .line 63
    iget v11, v0, Lcom/jsyn/unitgen/ContinuousRamp;->framesLeft:I

    int-to-double v13, v11

    .line 65
    .local v13, "x":D
    move-wide v15, v13

    .end local v13    # "x":D
    .local v15, "x":D
    iget-wide v12, v0, Lcom/jsyn/unitgen/ContinuousRamp;->a:D

    const-wide/high16 v17, 0x4008000000000000L    # 3.0

    mul-double v12, v12, v17

    mul-double/2addr v12, v15

    move-wide/from16 v19, v12

    iget-wide v11, v0, Lcom/jsyn/unitgen/ContinuousRamp;->b:D

    const-wide/high16 v21, 0x4000000000000000L    # 2.0

    mul-double v11, v11, v21

    add-double v12, v19, v11

    mul-double/2addr v12, v15

    .line 67
    .local v12, "currentSlope":D
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/unitgen/ContinuousRamp;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v11

    invoke-virtual {v11}, Lcom/jsyn/engine/SynthesisEngine;->getFrameRate()I

    move-result v11

    move-wide/from16 v19, v15

    .end local v15    # "x":D
    .local v19, "x":D
    int-to-double v14, v11

    mul-double/2addr v14, v4

    double-to-int v11, v14

    iput v11, v0, Lcom/jsyn/unitgen/ContinuousRamp;->framesLeft:I

    .line 68
    iget v11, v0, Lcom/jsyn/unitgen/ContinuousRamp;->framesLeft:I

    const/4 v14, 0x1

    if-ge v11, v14, :cond_0

    .line 69
    iput v14, v0, Lcom/jsyn/unitgen/ContinuousRamp;->framesLeft:I

    .line 71
    :cond_0
    iget v14, v0, Lcom/jsyn/unitgen/ContinuousRamp;->framesLeft:I

    int-to-double v14, v14

    .line 73
    .end local v19    # "x":D
    .local v14, "x":D
    iput-wide v8, v0, Lcom/jsyn/unitgen/ContinuousRamp;->d:D

    .line 74
    mul-double v19, v14, v14

    .line 75
    .local v19, "xsq":D
    mul-double v23, v6, v17

    mul-double v25, v12, v14

    sub-double v23, v23, v25

    move-wide/from16 v25, v12

    .end local v12    # "currentSlope":D
    .local v25, "currentSlope":D
    iget-wide v11, v0, Lcom/jsyn/unitgen/ContinuousRamp;->d:D

    mul-double v11, v11, v17

    sub-double v23, v23, v11

    div-double v11, v23, v19

    iput-wide v11, v0, Lcom/jsyn/unitgen/ContinuousRamp;->b:D

    .line 76
    iget-wide v11, v0, Lcom/jsyn/unitgen/ContinuousRamp;->b:D

    mul-double v11, v11, v21

    mul-double/2addr v11, v14

    sub-double v12, v25, v11

    mul-double v17, v17, v19

    div-double v12, v12, v17

    iput-wide v12, v0, Lcom/jsyn/unitgen/ContinuousRamp;->a:D

    .line 77
    iput-wide v8, v0, Lcom/jsyn/unitgen/ContinuousRamp;->previousInput:D

    .line 80
    .end local v14    # "x":D
    .end local v19    # "xsq":D
    .end local v25    # "currentSlope":D
    :cond_1
    iget v11, v0, Lcom/jsyn/unitgen/ContinuousRamp;->framesLeft:I

    if-lez v11, :cond_2

    .line 81
    iget v11, v0, Lcom/jsyn/unitgen/ContinuousRamp;->framesLeft:I

    const/4 v12, 0x1

    sub-int/2addr v11, v12

    iput v11, v0, Lcom/jsyn/unitgen/ContinuousRamp;->framesLeft:I

    int-to-double v11, v11

    .line 83
    .local v11, "x":D
    iget-wide v13, v0, Lcom/jsyn/unitgen/ContinuousRamp;->a:D

    mul-double/2addr v13, v11

    move-wide v15, v4

    .end local v4    # "currentTime":D
    .local v15, "currentTime":D
    iget-wide v4, v0, Lcom/jsyn/unitgen/ContinuousRamp;->b:D

    add-double/2addr v13, v4

    mul-double/2addr v13, v11

    mul-double/2addr v13, v11

    iget-wide v4, v0, Lcom/jsyn/unitgen/ContinuousRamp;->d:D

    add-double/2addr v13, v4

    move-wide v6, v13

    .end local v6    # "currentValue":D
    .local v13, "currentValue":D
    goto :goto_1

    .line 80
    .end local v11    # "x":D
    .end local v13    # "currentValue":D
    .end local v15    # "currentTime":D
    .restart local v4    # "currentTime":D
    .restart local v6    # "currentValue":D
    :cond_2
    move-wide v15, v4

    .line 86
    .end local v4    # "currentTime":D
    .restart local v15    # "currentTime":D
    :goto_1
    aput-wide v6, v1, v3

    .line 59
    add-int/lit8 v3, v3, 0x1

    move-wide v4, v15

    goto :goto_0

    .line 89
    .end local v3    # "i":I
    .end local v15    # "currentTime":D
    .restart local v4    # "currentTime":D
    :cond_3
    iget-object v3, v0, Lcom/jsyn/unitgen/ContinuousRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v3, v6, v7}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 90
    return-void
.end method
