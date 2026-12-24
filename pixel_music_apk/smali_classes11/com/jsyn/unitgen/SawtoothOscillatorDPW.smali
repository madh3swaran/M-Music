.class public Lcom/jsyn/unitgen/SawtoothOscillatorDPW;
.super Lcom/jsyn/unitgen/UnitOscillator;
.source "SawtoothOscillatorDPW.java"


# static fields
.field private static final VERY_LOW_FREQUENCY:D = 4.535147392290249E-6


# instance fields
.field private z1:D

.field private z2:D


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitOscillator;-><init>()V

    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 20
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 34
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/SawtoothOscillatorDPW;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 35
    .local v1, "frequencies":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/SawtoothOscillatorDPW;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 36
    .local v2, "amplitudes":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/SawtoothOscillatorDPW;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 39
    .local v3, "outputs":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/SawtoothOscillatorDPW;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v4

    .line 41
    .local v4, "currentPhase":D
    move/from16 v6, p1

    .local v6, "i":I
    :goto_0
    move/from16 v7, p2

    if-ge v6, v7, :cond_2

    .line 43
    aget-wide v8, v1, v6

    invoke-virtual {v0, v8, v9}, Lcom/jsyn/unitgen/SawtoothOscillatorDPW;->convertFrequencyToPhaseIncrement(D)D

    move-result-wide v8

    .line 44
    .local v8, "phaseIncrement":D
    invoke-virtual {v0, v4, v5, v8, v9}, Lcom/jsyn/unitgen/SawtoothOscillatorDPW;->incrementWrapPhase(DD)D

    move-result-wide v4

    .line 47
    mul-double v10, v4, v4

    .line 49
    .local v10, "squared":D
    iget-wide v12, v0, Lcom/jsyn/unitgen/SawtoothOscillatorDPW;->z2:D

    sub-double v12, v10, v12

    .line 50
    .local v12, "diffed":D
    iget-wide v14, v0, Lcom/jsyn/unitgen/SawtoothOscillatorDPW;->z1:D

    iput-wide v14, v0, Lcom/jsyn/unitgen/SawtoothOscillatorDPW;->z2:D

    .line 51
    iput-wide v10, v0, Lcom/jsyn/unitgen/SawtoothOscillatorDPW;->z1:D

    .line 54
    move-wide v14, v8

    .line 56
    .local v14, "pinc":D
    const-wide/16 v16, 0x0

    cmpg-double v18, v14, v16

    if-gez v18, :cond_0

    .line 57
    sub-double v14, v16, v14

    .line 63
    :cond_0
    const-wide v16, 0x3ed30593d2a7f45fL    # 4.535147392290249E-6

    cmpg-double v16, v14, v16

    if-gez v16, :cond_1

    .line 64
    move-wide/from16 v16, v4

    .local v16, "dpw":D
    goto :goto_1

    .line 66
    .end local v16    # "dpw":D
    :cond_1
    const-wide/high16 v16, 0x3fd0000000000000L    # 0.25

    mul-double v16, v16, v12

    div-double v16, v16, v14

    .line 69
    .restart local v16    # "dpw":D
    :goto_1
    aget-wide v18, v2, v6

    mul-double v18, v18, v16

    aput-wide v18, v3, v6

    .line 41
    .end local v8    # "phaseIncrement":D
    .end local v10    # "squared":D
    .end local v12    # "diffed":D
    .end local v14    # "pinc":D
    .end local v16    # "dpw":D
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 73
    .end local v6    # "i":I
    :cond_2
    iget-object v6, v0, Lcom/jsyn/unitgen/SawtoothOscillatorDPW;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v6, v4, v5}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 74
    return-void
.end method
