.class public Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;
.super Lcom/jsyn/unitgen/SineOscillator;
.source "SineOscillatorPhaseModulated.java"


# instance fields
.field public modulation:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Lcom/jsyn/unitgen/SineOscillator;-><init>()V

    .line 37
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Modulation"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->modulation:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 38
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 17
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 42
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 43
    .local v1, "frequencies":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 44
    .local v2, "amplitudes":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 45
    .local v3, "outputs":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->modulation:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v4

    .line 46
    .local v4, "modulations":[D
    iget-object v5, v0, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v5

    .line 48
    .local v5, "currentPhase":D
    move/from16 v7, p1

    .local v7, "i":I
    :goto_0
    move/from16 v8, p2

    if-ge v7, v8, :cond_0

    .line 50
    aget-wide v9, v1, v7

    invoke-virtual {v0, v9, v10}, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->convertFrequencyToPhaseIncrement(D)D

    move-result-wide v9

    .line 51
    .local v9, "phaseIncrement":D
    invoke-virtual {v0, v5, v6, v9, v10}, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->incrementWrapPhase(DD)D

    move-result-wide v5

    .line 52
    aget-wide v11, v4, v7

    add-double/2addr v11, v5

    .line 64
    .local v11, "modulatedPhase":D
    const-wide v13, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v13, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    .line 66
    .local v13, "value":D
    aget-wide v15, v2, v7

    mul-double/2addr v15, v13

    aput-wide v15, v3, v7

    .line 48
    .end local v9    # "phaseIncrement":D
    .end local v11    # "modulatedPhase":D
    .end local v13    # "value":D
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 71
    .end local v7    # "i":I
    :cond_0
    iget-object v7, v0, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v7, v5, v6}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 72
    return-void
.end method
