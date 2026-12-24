.class public Lcom/jsyn/unitgen/RedNoise;
.super Lcom/jsyn/unitgen/UnitOscillator;
.source "RedNoise.java"


# instance fields
.field protected currNoise:D

.field protected prevNoise:D

.field private randomNum:Lcom/jsyn/util/PseudoRandom;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitOscillator;-><init>()V

    .line 37
    new-instance v0, Lcom/jsyn/util/PseudoRandom;

    invoke-direct {v0}, Lcom/jsyn/util/PseudoRandom;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/RedNoise;->randomNum:Lcom/jsyn/util/PseudoRandom;

    .line 38
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 18
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 42
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/RedNoise;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 43
    .local v1, "amplitudes":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/RedNoise;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 44
    .local v2, "frequencies":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/RedNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 45
    .local v3, "outputs":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/RedNoise;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v4

    .line 48
    .local v4, "currPhase":D
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/unitgen/RedNoise;->getFramePeriod()D

    move-result-wide v6

    .line 50
    .local v6, "framePeriod":D
    move/from16 v8, p1

    .local v8, "i":I
    :goto_0
    move/from16 v9, p2

    if-ge v8, v9, :cond_3

    .line 52
    aget-wide v10, v2, v8

    mul-double/2addr v10, v6

    .line 55
    .local v10, "phaseIncrement":D
    const-wide/16 v12, 0x0

    cmpg-double v14, v10, v12

    if-gez v14, :cond_0

    .line 56
    sub-double v10, v12, v10

    .line 58
    :cond_0
    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    cmpl-double v14, v10, v12

    if-lez v14, :cond_1

    .line 59
    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    .line 62
    :cond_1
    add-double/2addr v4, v10

    .line 65
    cmpl-double v14, v4, v12

    if-lez v14, :cond_2

    .line 66
    iget-wide v14, v0, Lcom/jsyn/unitgen/RedNoise;->currNoise:D

    iput-wide v14, v0, Lcom/jsyn/unitgen/RedNoise;->prevNoise:D

    .line 67
    iget-object v14, v0, Lcom/jsyn/unitgen/RedNoise;->randomNum:Lcom/jsyn/util/PseudoRandom;

    invoke-virtual {v14}, Lcom/jsyn/util/PseudoRandom;->nextRandomDouble()D

    move-result-wide v14

    iput-wide v14, v0, Lcom/jsyn/unitgen/RedNoise;->currNoise:D

    .line 69
    sub-double/2addr v4, v12

    .line 73
    :cond_2
    iget-wide v12, v0, Lcom/jsyn/unitgen/RedNoise;->prevNoise:D

    iget-wide v14, v0, Lcom/jsyn/unitgen/RedNoise;->currNoise:D

    move-wide/from16 v16, v6

    .end local v6    # "framePeriod":D
    .local v16, "framePeriod":D
    iget-wide v6, v0, Lcom/jsyn/unitgen/RedNoise;->prevNoise:D

    sub-double/2addr v14, v6

    mul-double/2addr v14, v4

    add-double/2addr v12, v14

    .line 74
    .local v12, "currOutput":D
    aget-wide v6, v1, v8

    mul-double/2addr v6, v12

    aput-wide v6, v3, v8

    .line 50
    add-int/lit8 v8, v8, 0x1

    move-wide/from16 v6, v16

    goto :goto_0

    .end local v10    # "phaseIncrement":D
    .end local v12    # "currOutput":D
    .end local v16    # "framePeriod":D
    .restart local v6    # "framePeriod":D
    :cond_3
    move-wide/from16 v16, v6

    .line 78
    .end local v6    # "framePeriod":D
    .end local v8    # "i":I
    .restart local v16    # "framePeriod":D
    iget-object v6, v0, Lcom/jsyn/unitgen/RedNoise;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v6, v4, v5}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 79
    return-void
.end method
