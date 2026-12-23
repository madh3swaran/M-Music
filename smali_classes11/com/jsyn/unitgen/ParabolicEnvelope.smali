.class public Lcom/jsyn/unitgen/ParabolicEnvelope;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "ParabolicEnvelope.java"


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field private curve:D

.field public frequency:Lcom/jsyn/ports/UnitInputPort;

.field private level:D

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field private running:Z

.field private slope:D

.field public triggerInput:Lcom/jsyn/ports/UnitInputPort;

.field public triggerOutput:Lcom/jsyn/ports/UnitOutputPort;

.field public triggerPass:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 59
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 60
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/ParabolicEnvelope;->triggerInput:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ParabolicEnvelope;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 61
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Frequency"

    const-wide v2, 0x407b800000000000L    # 440.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/ParabolicEnvelope;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ParabolicEnvelope;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 62
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/ParabolicEnvelope;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ParabolicEnvelope;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 64
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/ParabolicEnvelope;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ParabolicEnvelope;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 65
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "TriggerOutput"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/ParabolicEnvelope;->triggerOutput:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ParabolicEnvelope;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 66
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "TriggerPass"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/ParabolicEnvelope;->triggerPass:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ParabolicEnvelope;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 67
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 24
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 71
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 72
    .local v1, "frequencies":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 73
    .local v2, "amplitudes":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->triggerInput:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v3

    .line 74
    .local v3, "triggerInputs":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v4

    .line 75
    .local v4, "outputs":[D
    iget-object v5, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->triggerPass:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v5

    .line 76
    .local v5, "triggerPasses":[D
    iget-object v6, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->triggerOutput:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v6}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v6

    .line 78
    .local v6, "triggerOutputs":[D
    move/from16 v7, p1

    .local v7, "i":I
    :goto_0
    move/from16 v8, p2

    if-ge v7, v8, :cond_5

    .line 79
    iget-boolean v9, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->running:Z

    const-wide/16 v10, 0x0

    if-nez v9, :cond_3

    .line 80
    aget-wide v12, v3, v7

    cmpl-double v9, v12, v10

    if-lez v9, :cond_2

    .line 81
    aget-wide v12, v1, v7

    iget-object v9, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v9}, Lcom/jsyn/engine/SynthesisEngine;->getInverseNyquist()D

    move-result-wide v14

    mul-double/2addr v12, v14

    .line 82
    .local v12, "freq":D
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    cmpl-double v9, v12, v14

    if-lez v9, :cond_0

    move-wide/from16 v16, v14

    goto :goto_1

    :cond_0
    const-wide/high16 v16, -0x4010000000000000L    # -1.0

    cmpg-double v9, v12, v16

    if-gez v9, :cond_1

    goto :goto_1

    :cond_1
    move-wide/from16 v16, v12

    :goto_1
    move-wide/from16 v12, v16

    .line 83
    aget-wide v16, v2, v7

    .line 84
    .local v16, "ampl":D
    mul-double v18, v12, v12

    .line 85
    .local v18, "freq2":D
    const-wide/high16 v20, 0x4010000000000000L    # 4.0

    mul-double v20, v20, v16

    sub-double v22, v12, v18

    mul-double v14, v20, v22

    iput-wide v14, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->slope:D

    .line 86
    const-wide/high16 v14, -0x3fe0000000000000L    # -8.0

    mul-double v14, v14, v16

    mul-double v14, v14, v18

    iput-wide v14, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->curve:D

    .line 87
    iput-wide v10, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->level:D

    .line 88
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    aput-wide v14, v6, v7

    .line 89
    const/4 v9, 0x1

    iput-boolean v9, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->running:Z

    .line 90
    .end local v12    # "freq":D
    .end local v16    # "ampl":D
    .end local v18    # "freq2":D
    goto :goto_2

    .line 91
    :cond_2
    aput-wide v10, v6, v7

    .line 93
    :goto_2
    aput-wide v10, v5, v7

    goto :goto_3

    .line 96
    :cond_3
    iget-wide v12, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->level:D

    iget-wide v14, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->slope:D

    add-double/2addr v12, v14

    iput-wide v12, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->level:D

    .line 97
    iget-wide v12, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->slope:D

    iget-wide v14, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->curve:D

    add-double/2addr v12, v14

    iput-wide v12, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->slope:D

    .line 98
    iget-wide v12, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->level:D

    cmpg-double v9, v12, v10

    if-gtz v9, :cond_4

    .line 99
    iput-wide v10, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->level:D

    .line 100
    const/4 v9, 0x0

    iput-boolean v9, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->running:Z

    .line 104
    :cond_4
    aput-wide v10, v6, v7

    .line 105
    aget-wide v9, v3, v7

    aput-wide v9, v5, v7

    .line 107
    :goto_3
    iget-wide v9, v0, Lcom/jsyn/unitgen/ParabolicEnvelope;->level:D

    aput-wide v9, v4, v7

    .line 78
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 109
    .end local v7    # "i":I
    :cond_5
    return-void
.end method
