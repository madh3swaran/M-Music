.class public Lcom/jsyn/unitgen/PulseOscillator;
.super Lcom/jsyn/unitgen/UnitOscillator;
.source "PulseOscillator.java"


# instance fields
.field public width:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitOscillator;-><init>()V

    .line 33
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Width"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PulseOscillator;->width:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PulseOscillator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 34
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 13
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 38
    iget-object v0, p0, Lcom/jsyn/unitgen/PulseOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 39
    .local v0, "frequencies":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/PulseOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 40
    .local v1, "amplitudes":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/PulseOscillator;->width:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 41
    .local v2, "widths":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/PulseOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 44
    .local v3, "outputs":[D
    iget-object v4, p0, Lcom/jsyn/unitgen/PulseOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v4

    .line 46
    .local v4, "currentPhase":D
    move v6, p1

    .local v6, "i":I
    :goto_0
    if-ge v6, p2, :cond_1

    .line 48
    aget-wide v7, v0, v6

    invoke-virtual {p0, v7, v8}, Lcom/jsyn/unitgen/PulseOscillator;->convertFrequencyToPhaseIncrement(D)D

    move-result-wide v7

    .line 49
    .local v7, "phaseIncrement":D
    invoke-virtual {p0, v4, v5, v7, v8}, Lcom/jsyn/unitgen/PulseOscillator;->incrementWrapPhase(DD)D

    move-result-wide v4

    .line 50
    aget-wide v9, v1, v6

    .line 52
    .local v9, "ampl":D
    aget-wide v11, v2, v6

    cmpg-double v11, v4, v11

    if-gez v11, :cond_0

    neg-double v11, v9

    goto :goto_1

    :cond_0
    move-wide v11, v9

    :goto_1
    aput-wide v11, v3, v6

    .line 46
    .end local v7    # "phaseIncrement":D
    .end local v9    # "ampl":D
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 56
    .end local v6    # "i":I
    :cond_1
    iget-object v6, p0, Lcom/jsyn/unitgen/PulseOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v6, v4, v5}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 57
    return-void
.end method
