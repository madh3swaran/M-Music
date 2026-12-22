.class public Lcom/jsyn/unitgen/LinearRamp;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "LinearRamp.java"


# instance fields
.field public current:Lcom/jsyn/ports/UnitVariablePort;

.field private phase:D

.field private rate:D

.field private source:D

.field private target:D

.field public time:Lcom/jsyn/ports/UnitInputPort;

.field private timeHeld:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 43
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/LinearRamp;->timeHeld:D

    .line 44
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/LinearRamp;->rate:D

    .line 47
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Time"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/LinearRamp;->time:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/LinearRamp;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 48
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "Current"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/LinearRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/LinearRamp;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 49
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 19
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 53
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-object v2, v0, Lcom/jsyn/unitgen/LinearRamp;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 54
    .local v2, "outputs":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v3

    const/4 v4, 0x0

    aget-wide v5, v3, v4

    .line 55
    .local v5, "currentInput":D
    iget-object v3, v0, Lcom/jsyn/unitgen/LinearRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v7

    .line 59
    .local v7, "currentValue":D
    iget-wide v9, v0, Lcom/jsyn/unitgen/LinearRamp;->target:D

    cmpl-double v3, v5, v9

    if-eqz v3, :cond_0

    .line 61
    iput-wide v7, v0, Lcom/jsyn/unitgen/LinearRamp;->source:D

    .line 62
    const-wide/16 v9, 0x0

    iput-wide v9, v0, Lcom/jsyn/unitgen/LinearRamp;->phase:D

    .line 63
    iput-wide v5, v0, Lcom/jsyn/unitgen/LinearRamp;->target:D

    .line 66
    :cond_0
    iget-wide v9, v0, Lcom/jsyn/unitgen/LinearRamp;->target:D

    cmpl-double v3, v7, v9

    if-nez v3, :cond_2

    .line 68
    move/from16 v3, p1

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_1

    .line 69
    aput-wide v7, v2, v3

    .line 68
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move-wide v15, v5

    .end local v3    # "i":I
    goto :goto_3

    .line 73
    :cond_2
    iget-object v3, v0, Lcom/jsyn/unitgen/LinearRamp;->time:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v3

    aget-wide v9, v3, v4

    .line 75
    .local v9, "currentTime":D
    iget-wide v3, v0, Lcom/jsyn/unitgen/LinearRamp;->timeHeld:D

    cmpl-double v3, v9, v3

    if-eqz v3, :cond_3

    .line 76
    invoke-virtual {v0, v9, v10}, Lcom/jsyn/unitgen/LinearRamp;->convertTimeToRate(D)D

    move-result-wide v3

    iput-wide v3, v0, Lcom/jsyn/unitgen/LinearRamp;->rate:D

    .line 77
    iput-wide v9, v0, Lcom/jsyn/unitgen/LinearRamp;->timeHeld:D

    .line 80
    :cond_3
    move/from16 v3, p1

    .restart local v3    # "i":I
    :goto_1
    if-ge v3, v1, :cond_5

    .line 81
    iget-wide v11, v0, Lcom/jsyn/unitgen/LinearRamp;->phase:D

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    cmpg-double v4, v11, v13

    if-gez v4, :cond_4

    .line 83
    iget-wide v11, v0, Lcom/jsyn/unitgen/LinearRamp;->source:D

    iget-wide v13, v0, Lcom/jsyn/unitgen/LinearRamp;->phase:D

    move-wide v15, v5

    .end local v5    # "currentInput":D
    .local v15, "currentInput":D
    iget-wide v4, v0, Lcom/jsyn/unitgen/LinearRamp;->target:D

    move-wide/from16 v17, v7

    .end local v7    # "currentValue":D
    .local v17, "currentValue":D
    iget-wide v6, v0, Lcom/jsyn/unitgen/LinearRamp;->source:D

    sub-double/2addr v4, v6

    mul-double/2addr v13, v4

    add-double/2addr v11, v13

    .line 84
    .end local v17    # "currentValue":D
    .local v11, "currentValue":D
    iget-wide v4, v0, Lcom/jsyn/unitgen/LinearRamp;->phase:D

    iget-wide v6, v0, Lcom/jsyn/unitgen/LinearRamp;->rate:D

    add-double/2addr v4, v6

    iput-wide v4, v0, Lcom/jsyn/unitgen/LinearRamp;->phase:D

    move-wide v7, v11

    goto :goto_2

    .line 86
    .end local v11    # "currentValue":D
    .end local v15    # "currentInput":D
    .restart local v5    # "currentInput":D
    .restart local v7    # "currentValue":D
    :cond_4
    move-wide v15, v5

    move-wide/from16 v17, v7

    .end local v5    # "currentInput":D
    .end local v7    # "currentValue":D
    .restart local v15    # "currentInput":D
    .restart local v17    # "currentValue":D
    iget-wide v4, v0, Lcom/jsyn/unitgen/LinearRamp;->target:D

    move-wide v7, v4

    .line 88
    .end local v17    # "currentValue":D
    .restart local v7    # "currentValue":D
    :goto_2
    aput-wide v7, v2, v3

    .line 80
    add-int/lit8 v3, v3, 0x1

    move-wide v5, v15

    goto :goto_1

    .end local v15    # "currentInput":D
    .restart local v5    # "currentInput":D
    :cond_5
    move-wide v15, v5

    move-wide/from16 v17, v7

    .line 92
    .end local v3    # "i":I
    .end local v5    # "currentInput":D
    .end local v9    # "currentTime":D
    .restart local v15    # "currentInput":D
    :goto_3
    iget-object v3, v0, Lcom/jsyn/unitgen/LinearRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v3, v7, v8}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 93
    return-void
.end method
