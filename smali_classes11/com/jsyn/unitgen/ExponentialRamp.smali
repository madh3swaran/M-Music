.class public Lcom/jsyn/unitgen/ExponentialRamp;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "ExponentialRamp.java"


# instance fields
.field private MIN_VALUE:D

.field public current:Lcom/jsyn/ports/UnitVariablePort;

.field private scaler:D

.field private target:D

.field public time:Lcom/jsyn/ports/UnitInputPort;

.field private timeHeld:D


# direct methods
.method public constructor <init>()V
    .locals 11

    .line 40
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 36
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/ExponentialRamp;->timeHeld:D

    .line 37
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/ExponentialRamp;->scaler:D

    .line 38
    const-wide v2, 0x3ee4f8b588e368f1L    # 1.0E-5

    iput-wide v2, p0, Lcom/jsyn/unitgen/ExponentialRamp;->MIN_VALUE:D

    .line 41
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Time"

    invoke-direct {v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/jsyn/unitgen/ExponentialRamp;->time:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/ExponentialRamp;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 42
    iget-object v4, p0, Lcom/jsyn/unitgen/ExponentialRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    iget-wide v5, p0, Lcom/jsyn/unitgen/ExponentialRamp;->MIN_VALUE:D

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v4 .. v10}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 43
    new-instance v2, Lcom/jsyn/ports/UnitVariablePort;

    const-string v3, "Current"

    invoke-direct {v2, v3, v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;D)V

    iput-object v2, p0, Lcom/jsyn/unitgen/ExponentialRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/ExponentialRamp;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    return-void
.end method

.method private convertTimeToExponentialScaler(DDD)D
    .locals 6
    .param p1, "duration"    # D
    .param p3, "source"    # D
    .param p5, "target"    # D

    .line 101
    invoke-virtual {p0}, Lcom/jsyn/unitgen/ExponentialRamp;->getFrameRate()I

    move-result v0

    int-to-double v0, v0

    mul-double/2addr v0, p1

    .line 102
    .local v0, "numFrames":D
    div-double v2, p5, p3

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    div-double/2addr v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    return-wide v2
.end method


# virtual methods
.method public generate(II)V
    .locals 16
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 48
    move-object/from16 v7, p0

    move/from16 v8, p2

    iget-object v0, v7, Lcom/jsyn/unitgen/ExponentialRamp;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v9

    .line 49
    .local v9, "outputs":[D
    iget-object v0, v7, Lcom/jsyn/unitgen/ExponentialRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    .line 50
    .local v2, "currentInput":D
    iget-object v0, v7, Lcom/jsyn/unitgen/ExponentialRamp;->time:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    aget-wide v10, v0, v1

    .line 51
    .local v10, "currentTime":D
    iget-object v0, v7, Lcom/jsyn/unitgen/ExponentialRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v0

    .line 54
    .local v0, "currentValue":D
    iget-wide v4, v7, Lcom/jsyn/unitgen/ExponentialRamp;->MIN_VALUE:D

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    .line 55
    .end local v2    # "currentInput":D
    .local v12, "currentInput":D
    iget-wide v2, v7, Lcom/jsyn/unitgen/ExponentialRamp;->MIN_VALUE:D

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v14

    .line 57
    .end local v0    # "currentValue":D
    .local v14, "currentValue":D
    iget-wide v0, v7, Lcom/jsyn/unitgen/ExponentialRamp;->timeHeld:D

    cmpl-double v0, v10, v0

    if-eqz v0, :cond_0

    .line 58
    move-object/from16 v0, p0

    move-wide v1, v10

    move-wide v3, v14

    move-wide v5, v12

    invoke-direct/range {v0 .. v6}, Lcom/jsyn/unitgen/ExponentialRamp;->convertTimeToExponentialScaler(DDD)D

    move-result-wide v0

    iput-wide v0, v7, Lcom/jsyn/unitgen/ExponentialRamp;->scaler:D

    .line 59
    iput-wide v10, v7, Lcom/jsyn/unitgen/ExponentialRamp;->timeHeld:D

    .line 64
    :cond_0
    iget-wide v0, v7, Lcom/jsyn/unitgen/ExponentialRamp;->target:D

    cmpl-double v0, v12, v0

    if-eqz v0, :cond_1

    .line 65
    move-object/from16 v0, p0

    move-wide v1, v10

    move-wide v3, v14

    move-wide v5, v12

    invoke-direct/range {v0 .. v6}, Lcom/jsyn/unitgen/ExponentialRamp;->convertTimeToExponentialScaler(DDD)D

    move-result-wide v0

    iput-wide v0, v7, Lcom/jsyn/unitgen/ExponentialRamp;->scaler:D

    .line 66
    iput-wide v12, v7, Lcom/jsyn/unitgen/ExponentialRamp;->target:D

    .line 69
    :cond_1
    iget-wide v0, v7, Lcom/jsyn/unitgen/ExponentialRamp;->target:D

    cmpg-double v0, v14, v0

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    if-gez v0, :cond_4

    .line 71
    move/from16 v0, p1

    .local v0, "i":I
    :goto_0
    if-ge v0, v8, :cond_3

    .line 72
    iget-wide v3, v7, Lcom/jsyn/unitgen/ExponentialRamp;->scaler:D

    mul-double/2addr v14, v3

    .line 73
    iget-wide v3, v7, Lcom/jsyn/unitgen/ExponentialRamp;->target:D

    cmpl-double v3, v14, v3

    if-lez v3, :cond_2

    .line 74
    iget-wide v3, v7, Lcom/jsyn/unitgen/ExponentialRamp;->target:D

    .line 75
    .end local v14    # "currentValue":D
    .local v3, "currentValue":D
    iput-wide v1, v7, Lcom/jsyn/unitgen/ExponentialRamp;->scaler:D

    move-wide v14, v3

    .line 77
    .end local v3    # "currentValue":D
    .restart local v14    # "currentValue":D
    :cond_2
    aput-wide v14, v9, v0

    .line 71
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .end local v0    # "i":I
    :cond_3
    goto :goto_3

    .line 79
    :cond_4
    iget-wide v3, v7, Lcom/jsyn/unitgen/ExponentialRamp;->target:D

    cmpl-double v0, v14, v3

    if-lez v0, :cond_7

    .line 81
    move/from16 v0, p1

    .restart local v0    # "i":I
    :goto_1
    if-ge v0, v8, :cond_6

    .line 82
    iget-wide v3, v7, Lcom/jsyn/unitgen/ExponentialRamp;->scaler:D

    mul-double/2addr v14, v3

    .line 83
    iget-wide v3, v7, Lcom/jsyn/unitgen/ExponentialRamp;->target:D

    cmpg-double v3, v14, v3

    if-gez v3, :cond_5

    .line 84
    iget-wide v3, v7, Lcom/jsyn/unitgen/ExponentialRamp;->target:D

    .line 85
    .end local v14    # "currentValue":D
    .restart local v3    # "currentValue":D
    iput-wide v1, v7, Lcom/jsyn/unitgen/ExponentialRamp;->scaler:D

    move-wide v14, v3

    .line 87
    .end local v3    # "currentValue":D
    .restart local v14    # "currentValue":D
    :cond_5
    aput-wide v14, v9, v0

    .line 81
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .end local v0    # "i":I
    :cond_6
    goto :goto_3

    .line 90
    :cond_7
    iget-wide v0, v7, Lcom/jsyn/unitgen/ExponentialRamp;->target:D

    cmpl-double v0, v14, v0

    if-nez v0, :cond_8

    .line 91
    move/from16 v0, p1

    .restart local v0    # "i":I
    :goto_2
    if-ge v0, v8, :cond_8

    .line 92
    iget-wide v1, v7, Lcom/jsyn/unitgen/ExponentialRamp;->target:D

    aput-wide v1, v9, v0

    .line 91
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 96
    .end local v0    # "i":I
    :cond_8
    :goto_3
    iget-object v0, v7, Lcom/jsyn/unitgen/ExponentialRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v0, v14, v15}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 97
    return-void
.end method
