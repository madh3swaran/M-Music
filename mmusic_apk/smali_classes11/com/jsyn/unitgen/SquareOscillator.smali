.class public Lcom/jsyn/unitgen/SquareOscillator;
.super Lcom/jsyn/unitgen/UnitOscillator;
.source "SquareOscillator.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitOscillator;-><init>()V

    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 12
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 28
    iget-object v0, p0, Lcom/jsyn/unitgen/SquareOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 29
    .local v0, "frequencies":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/SquareOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 30
    .local v1, "amplitudes":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/SquareOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 33
    .local v2, "outputs":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/SquareOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v3

    .line 35
    .local v3, "currentPhase":D
    move v5, p1

    .local v5, "i":I
    :goto_0
    if-ge v5, p2, :cond_1

    .line 37
    aget-wide v6, v0, v5

    invoke-virtual {p0, v6, v7}, Lcom/jsyn/unitgen/SquareOscillator;->convertFrequencyToPhaseIncrement(D)D

    move-result-wide v6

    .line 38
    .local v6, "phaseIncrement":D
    invoke-virtual {p0, v3, v4, v6, v7}, Lcom/jsyn/unitgen/SquareOscillator;->incrementWrapPhase(DD)D

    move-result-wide v3

    .line 40
    aget-wide v8, v1, v5

    .line 42
    .local v8, "ampl":D
    const-wide/16 v10, 0x0

    cmpg-double v10, v3, v10

    if-gez v10, :cond_0

    neg-double v10, v8

    goto :goto_1

    :cond_0
    move-wide v10, v8

    :goto_1
    aput-wide v10, v2, v5

    .line 35
    .end local v6    # "phaseIncrement":D
    .end local v8    # "ampl":D
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 46
    .end local v5    # "i":I
    :cond_1
    iget-object v5, p0, Lcom/jsyn/unitgen/SquareOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v5, v3, v4}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 47
    return-void
.end method
