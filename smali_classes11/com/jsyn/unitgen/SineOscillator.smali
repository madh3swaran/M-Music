.class public Lcom/jsyn/unitgen/SineOscillator;
.super Lcom/jsyn/unitgen/UnitOscillator;
.source "SineOscillator.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitOscillator;-><init>()V

    .line 27
    return-void
.end method

.method public constructor <init>(D)V
    .locals 1
    .param p1, "freq"    # D

    .line 29
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitOscillator;-><init>()V

    .line 30
    iget-object v0, p0, Lcom/jsyn/unitgen/SineOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 31
    return-void
.end method

.method public constructor <init>(DD)V
    .locals 1
    .param p1, "freq"    # D
    .param p3, "amp"    # D

    .line 33
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitOscillator;-><init>()V

    .line 34
    iget-object v0, p0, Lcom/jsyn/unitgen/SineOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 35
    iget-object v0, p0, Lcom/jsyn/unitgen/SineOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p3, p4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 36
    return-void
.end method

.method public static fastSin(D)D
    .locals 23
    .param p0, "currentPhase"    # D

    .line 68
    const-wide v0, 0x3fc5555555555555L    # 0.16666666666666666

    .line 69
    .local v0, "IF3":D
    const-wide v2, 0x3f81111111111111L    # 0.008333333333333333

    .line 70
    .local v2, "IF5":D
    const-wide v4, 0x3f2a01a01a01a01aL    # 1.984126984126984E-4

    .line 71
    .local v4, "IF7":D
    const-wide v6, 0x3ec71de3a556c734L    # 2.7557319223985893E-6

    .line 72
    .local v6, "IF9":D
    const-wide v8, 0x3e5ae64567f544e4L    # 2.505210838544172E-8

    .line 75
    .local v8, "IF11":D
    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    cmpl-double v10, p0, v10

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    if-lez v10, :cond_0

    sub-double v13, v11, p0

    goto :goto_0

    :cond_0
    const-wide/high16 v13, -0x4020000000000000L    # -0.5

    cmpg-double v10, p0, v13

    if-gez v10, :cond_1

    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    sub-double v13, v13, p0

    goto :goto_0

    :cond_1
    move-wide/from16 v13, p0

    .line 78
    .local v13, "yp":D
    :goto_0
    const-wide v15, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v15, v13

    .line 79
    .local v15, "x":D
    mul-double v17, v15, v15

    .line 81
    .local v17, "x2":D
    const-wide v19, -0x41a519ba980abb1cL    # -2.505210838544172E-8

    mul-double v19, v19, v17

    const-wide v21, 0x3ec71de3a556c734L    # 2.7557319223985893E-6

    add-double v19, v19, v21

    mul-double v19, v19, v17

    const-wide v21, 0x3f2a01a01a01a01aL    # 1.984126984126984E-4

    sub-double v19, v19, v21

    mul-double v19, v19, v17

    const-wide v21, 0x3f81111111111111L    # 0.008333333333333333

    add-double v19, v19, v21

    mul-double v19, v19, v17

    const-wide v21, 0x3fc5555555555555L    # 0.16666666666666666

    sub-double v19, v19, v21

    mul-double v19, v19, v17

    add-double v19, v19, v11

    mul-double v19, v19, v15

    return-wide v19
.end method


# virtual methods
.method public generate(II)V
    .locals 12
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 40
    iget-object v0, p0, Lcom/jsyn/unitgen/SineOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 41
    .local v0, "frequencies":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/SineOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 42
    .local v1, "amplitudes":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/SineOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 43
    .local v2, "outputs":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/SineOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v3

    .line 45
    .local v3, "currentPhase":D
    move v5, p1

    .local v5, "i":I
    :goto_0
    if-ge v5, p2, :cond_0

    .line 47
    aget-wide v6, v0, v5

    invoke-virtual {p0, v6, v7}, Lcom/jsyn/unitgen/SineOscillator;->convertFrequencyToPhaseIncrement(D)D

    move-result-wide v6

    .line 48
    .local v6, "phaseIncrement":D
    invoke-virtual {p0, v3, v4, v6, v7}, Lcom/jsyn/unitgen/SineOscillator;->incrementWrapPhase(DD)D

    move-result-wide v3

    .line 50
    invoke-static {v3, v4}, Lcom/jsyn/unitgen/SineOscillator;->fastSin(D)D

    move-result-wide v8

    .line 51
    .local v8, "value":D
    aget-wide v10, v1, v5

    mul-double/2addr v10, v8

    aput-wide v10, v2, v5

    .line 45
    .end local v6    # "phaseIncrement":D
    .end local v8    # "value":D
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 58
    .end local v5    # "i":I
    :cond_0
    iget-object v5, p0, Lcom/jsyn/unitgen/SineOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v5, v3, v4}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 59
    return-void
.end method
