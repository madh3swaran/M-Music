.class public Lcom/jsyn/unitgen/SawtoothOscillatorBL;
.super Lcom/jsyn/unitgen/UnitOscillator;
.source "SawtoothOscillatorBL.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitOscillator;-><init>()V

    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 23
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 30
    move-object/from16 v9, p0

    invoke-static {}, Lcom/jsyn/engine/MultiTable;->getInstance()Lcom/jsyn/engine/MultiTable;

    move-result-object v10

    .line 32
    .local v10, "multiTable":Lcom/jsyn/engine/MultiTable;
    iget-object v0, v9, Lcom/jsyn/unitgen/SawtoothOscillatorBL;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v11

    .line 33
    .local v11, "frequencies":[D
    iget-object v0, v9, Lcom/jsyn/unitgen/SawtoothOscillatorBL;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v12

    .line 34
    .local v12, "amplitudes":[D
    iget-object v0, v9, Lcom/jsyn/unitgen/SawtoothOscillatorBL;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v13

    .line 36
    .local v13, "outputs":[D
    iget-object v0, v9, Lcom/jsyn/unitgen/SawtoothOscillatorBL;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v0

    .line 38
    .local v0, "currentPhase":D
    const/4 v2, 0x0

    aget-wide v2, v11, v2

    invoke-virtual {v9, v2, v3}, Lcom/jsyn/unitgen/SawtoothOscillatorBL;->convertFrequencyToPhaseIncrement(D)D

    move-result-wide v2

    .line 39
    .local v2, "phaseIncrement":D
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    .line 42
    .local v4, "positivePhaseIncrement":D
    invoke-virtual {v10, v4, v5}, Lcom/jsyn/engine/MultiTable;->convertPhaseIncrementToLevel(D)D

    move-result-wide v14

    .line 44
    .local v14, "flevel":D
    move/from16 v6, p1

    move v8, v6

    .local v8, "i":I
    :goto_0
    move/from16 v6, p2

    if-ge v8, v6, :cond_0

    .line 46
    move-wide/from16 v16, v2

    .end local v2    # "phaseIncrement":D
    .local v16, "phaseIncrement":D
    aget-wide v2, v11, v8

    invoke-virtual {v9, v2, v3}, Lcom/jsyn/unitgen/SawtoothOscillatorBL;->convertFrequencyToPhaseIncrement(D)D

    move-result-wide v2

    .line 47
    .end local v16    # "phaseIncrement":D
    .restart local v2    # "phaseIncrement":D
    invoke-virtual {v9, v0, v1, v2, v3}, Lcom/jsyn/unitgen/SawtoothOscillatorBL;->incrementWrapPhase(DD)D

    move-result-wide v16

    .line 48
    .end local v0    # "currentPhase":D
    .local v16, "currentPhase":D
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v18

    .line 50
    .end local v4    # "positivePhaseIncrement":D
    .local v18, "positivePhaseIncrement":D
    move-object/from16 v0, p0

    move-object v1, v10

    move-wide/from16 v20, v2

    .end local v2    # "phaseIncrement":D
    .local v20, "phaseIncrement":D
    move-wide/from16 v2, v16

    move-wide/from16 v4, v18

    move-wide v6, v14

    move/from16 v22, v8

    .end local v8    # "i":I
    .local v22, "i":I
    invoke-virtual/range {v0 .. v8}, Lcom/jsyn/unitgen/SawtoothOscillatorBL;->generateBL(Lcom/jsyn/engine/MultiTable;DDDI)D

    move-result-wide v0

    .line 52
    .local v0, "val":D
    aget-wide v2, v12, v22

    mul-double/2addr v2, v0

    aput-wide v2, v13, v22

    .line 44
    .end local v0    # "val":D
    add-int/lit8 v8, v22, 0x1

    move-wide/from16 v0, v16

    move-wide/from16 v2, v20

    .end local v22    # "i":I
    .restart local v8    # "i":I
    goto :goto_0

    .end local v16    # "currentPhase":D
    .end local v18    # "positivePhaseIncrement":D
    .end local v20    # "phaseIncrement":D
    .local v0, "currentPhase":D
    .restart local v2    # "phaseIncrement":D
    .restart local v4    # "positivePhaseIncrement":D
    :cond_0
    move-wide/from16 v16, v2

    .line 56
    .end local v2    # "phaseIncrement":D
    .end local v8    # "i":I
    .local v16, "phaseIncrement":D
    iget-object v2, v9, Lcom/jsyn/unitgen/SawtoothOscillatorBL;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v2, v0, v1}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 57
    return-void
.end method

.method protected generateBL(Lcom/jsyn/engine/MultiTable;DDDI)D
    .locals 2
    .param p1, "multiTable"    # Lcom/jsyn/engine/MultiTable;
    .param p2, "currentPhase"    # D
    .param p4, "positivePhaseIncrement"    # D
    .param p6, "flevel"    # D
    .param p8, "i"    # I

    .line 62
    invoke-virtual/range {p1 .. p7}, Lcom/jsyn/engine/MultiTable;->calculateSawtooth(DDD)D

    move-result-wide v0

    return-wide v0
.end method
