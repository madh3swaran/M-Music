.class public Lcom/jsyn/unitgen/TriangleOscillator;
.super Lcom/jsyn/unitgen/UnitOscillator;
.source "TriangleOscillator.java"


# instance fields
.field frame:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 28
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitOscillator;-><init>()V

    .line 29
    iget-object v0, p0, Lcom/jsyn/unitgen/TriangleOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    const-wide/high16 v1, -0x4020000000000000L    # -0.5

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 30
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 16
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 35
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/TriangleOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 36
    .local v1, "frequencies":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/TriangleOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 37
    .local v2, "amplitudes":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/TriangleOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 40
    .local v3, "outputs":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/TriangleOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v4

    .line 42
    .local v4, "currentPhase":D
    move/from16 v6, p1

    .local v6, "i":I
    :goto_0
    move/from16 v7, p2

    if-ge v6, v7, :cond_1

    .line 44
    aget-wide v8, v1, v6

    invoke-virtual {v0, v8, v9}, Lcom/jsyn/unitgen/TriangleOscillator;->convertFrequencyToPhaseIncrement(D)D

    move-result-wide v8

    .line 45
    .local v8, "phaseIncrement":D
    invoke-virtual {v0, v4, v5, v8, v9}, Lcom/jsyn/unitgen/TriangleOscillator;->incrementWrapPhase(DD)D

    move-result-wide v4

    .line 50
    const-wide/16 v10, 0x0

    cmpl-double v10, v4, v10

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    if-ltz v10, :cond_0

    sub-double/2addr v11, v4

    goto :goto_1

    :cond_0
    add-double/2addr v11, v4

    :goto_1
    move-wide v10, v11

    .line 52
    .local v10, "triangle":D
    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    mul-double/2addr v12, v10

    aget-wide v14, v2, v6

    mul-double/2addr v12, v14

    aput-wide v12, v3, v6

    .line 42
    .end local v8    # "phaseIncrement":D
    .end local v10    # "triangle":D
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 56
    .end local v6    # "i":I
    :cond_1
    iget-object v6, v0, Lcom/jsyn/unitgen/TriangleOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v6, v4, v5}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 57
    return-void
.end method
