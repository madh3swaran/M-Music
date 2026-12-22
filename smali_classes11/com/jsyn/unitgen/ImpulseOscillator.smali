.class public Lcom/jsyn/unitgen/ImpulseOscillator;
.super Lcom/jsyn/unitgen/UnitOscillator;
.source "ImpulseOscillator.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitOscillator;-><init>()V

    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 21
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 29
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/ImpulseOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 30
    .local v1, "frequencies":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/ImpulseOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 31
    .local v2, "amplitudes":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/ImpulseOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 34
    .local v3, "outputs":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/ImpulseOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v4

    .line 36
    .local v4, "currentPhase":D
    iget-object v6, v0, Lcom/jsyn/unitgen/ImpulseOscillator;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v6}, Lcom/jsyn/engine/SynthesisEngine;->getInverseNyquist()D

    move-result-wide v6

    .line 38
    .local v6, "inverseNyquist":D
    move/from16 v8, p1

    .local v8, "i":I
    :goto_0
    move/from16 v9, p2

    if-ge v8, v9, :cond_2

    .line 40
    aget-wide v10, v1, v8

    mul-double/2addr v10, v6

    .line 41
    .local v10, "phaseIncrement":D
    add-double/2addr v4, v10

    .line 43
    aget-wide v12, v2, v8

    .line 44
    .local v12, "ampl":D
    const-wide/16 v14, 0x0

    .line 45
    .local v14, "result":D
    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    cmpl-double v16, v4, v16

    const-wide/high16 v17, 0x4000000000000000L    # 2.0

    if-ltz v16, :cond_0

    .line 46
    sub-double v4, v4, v17

    .line 47
    move-wide v14, v12

    goto :goto_1

    .line 48
    :cond_0
    const-wide/high16 v19, -0x4010000000000000L    # -1.0

    cmpg-double v16, v4, v19

    if-gez v16, :cond_1

    .line 49
    add-double v4, v4, v17

    .line 50
    move-wide v14, v12

    .line 52
    :cond_1
    :goto_1
    aput-wide v14, v3, v8

    .line 38
    .end local v10    # "phaseIncrement":D
    .end local v12    # "ampl":D
    .end local v14    # "result":D
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 56
    .end local v8    # "i":I
    :cond_2
    iget-object v8, v0, Lcom/jsyn/unitgen/ImpulseOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v8, v4, v5}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 57
    return-void
.end method
