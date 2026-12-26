.class public Lcom/jsyn/unitgen/FilterStateVariable;
.super Lcom/jsyn/unitgen/TunableFilter;
.source "FilterStateVariable.java"


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public bandPass:Lcom/jsyn/ports/UnitOutputPort;

.field private bandPassValue:D

.field private freqInternal:D

.field public highPass:Lcom/jsyn/ports/UnitOutputPort;

.field public lowPass:Lcom/jsyn/ports/UnitOutputPort;

.field private lowPassValue:D

.field private previousFrequency:D

.field public resonance:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 74
    invoke-direct {p0}, Lcom/jsyn/unitgen/TunableFilter;-><init>()V

    .line 66
    const-wide v0, 0x7fefffffffffffffL    # Double.MAX_VALUE

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterStateVariable;->previousFrequency:D

    .line 75
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterStateVariable;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x407b800000000000L    # 440.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 76
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Resonance"

    const-wide v2, 0x3fc999999999999aL    # 0.2

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterStateVariable;->resonance:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterStateVariable;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 77
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterStateVariable;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterStateVariable;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 78
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "LowPass"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterStateVariable;->lowPass:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterStateVariable;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 79
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "BandPass"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterStateVariable;->bandPass:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterStateVariable;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 80
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "HighPass"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterStateVariable;->highPass:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterStateVariable;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 81
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 19
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 85
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/FilterStateVariable;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 86
    .local v1, "inputs":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/FilterStateVariable;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 87
    .local v2, "outputs":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/FilterStateVariable;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v3

    .line 88
    .local v3, "frequencies":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/FilterStateVariable;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v4

    .line 89
    .local v4, "amplitudes":[D
    iget-object v5, v0, Lcom/jsyn/unitgen/FilterStateVariable;->resonance:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v5

    .line 90
    .local v5, "reses":[D
    iget-object v6, v0, Lcom/jsyn/unitgen/FilterStateVariable;->lowPass:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v6}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v6

    .line 91
    .local v6, "lows":[D
    iget-object v7, v0, Lcom/jsyn/unitgen/FilterStateVariable;->highPass:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v7}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v7

    .line 92
    .local v7, "highs":[D
    iget-object v8, v0, Lcom/jsyn/unitgen/FilterStateVariable;->bandPass:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v8}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v8

    .line 94
    .local v8, "bands":[D
    const/4 v9, 0x0

    aget-wide v9, v3, v9

    .line 95
    .local v9, "newFreq":D
    iget-wide v11, v0, Lcom/jsyn/unitgen/FilterStateVariable;->previousFrequency:D

    cmpl-double v11, v9, v11

    if-eqz v11, :cond_0

    .line 96
    iput-wide v9, v0, Lcom/jsyn/unitgen/FilterStateVariable;->previousFrequency:D

    .line 97
    const-wide v11, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v11, v9

    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/unitgen/FilterStateVariable;->getFramePeriod()D

    move-result-wide v13

    mul-double/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    mul-double/2addr v11, v13

    iput-wide v11, v0, Lcom/jsyn/unitgen/FilterStateVariable;->freqInternal:D

    .line 100
    :cond_0
    move/from16 v11, p1

    .local v11, "i":I
    :goto_0
    move/from16 v12, p2

    if-ge v11, v12, :cond_3

    .line 101
    iget-wide v13, v0, Lcom/jsyn/unitgen/FilterStateVariable;->freqInternal:D

    move-wide v15, v9

    .end local v9    # "newFreq":D
    .local v15, "newFreq":D
    iget-wide v9, v0, Lcom/jsyn/unitgen/FilterStateVariable;->bandPassValue:D

    mul-double/2addr v13, v9

    iget-wide v9, v0, Lcom/jsyn/unitgen/FilterStateVariable;->lowPassValue:D

    add-double/2addr v13, v9

    iput-wide v13, v0, Lcom/jsyn/unitgen/FilterStateVariable;->lowPassValue:D

    .line 103
    iget-wide v9, v0, Lcom/jsyn/unitgen/FilterStateVariable;->lowPassValue:D

    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    cmpg-double v9, v9, v13

    if-gez v9, :cond_1

    :goto_1
    goto :goto_2

    :cond_1
    iget-wide v9, v0, Lcom/jsyn/unitgen/FilterStateVariable;->lowPassValue:D

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    cmpl-double v9, v9, v13

    if-lez v9, :cond_2

    goto :goto_1

    :cond_2
    iget-wide v13, v0, Lcom/jsyn/unitgen/FilterStateVariable;->lowPassValue:D

    :goto_2
    iput-wide v13, v0, Lcom/jsyn/unitgen/FilterStateVariable;->lowPassValue:D

    .line 105
    iget-wide v9, v0, Lcom/jsyn/unitgen/FilterStateVariable;->lowPassValue:D

    aput-wide v9, v6, v11

    .line 107
    iget-wide v9, v0, Lcom/jsyn/unitgen/FilterStateVariable;->lowPassValue:D

    aget-wide v13, v4, v11

    mul-double/2addr v9, v13

    aput-wide v9, v2, v11

    .line 108
    aget-wide v9, v1, v11

    aget-wide v13, v5, v11

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    .end local v1    # "inputs":[D
    .end local v2    # "outputs":[D
    .local v17, "inputs":[D
    .local v18, "outputs":[D
    iget-wide v1, v0, Lcom/jsyn/unitgen/FilterStateVariable;->bandPassValue:D

    mul-double/2addr v13, v1

    sub-double/2addr v9, v13

    iget-wide v1, v0, Lcom/jsyn/unitgen/FilterStateVariable;->lowPassValue:D

    sub-double/2addr v9, v1

    .line 111
    .local v9, "highPassValue":D
    aput-wide v9, v7, v11

    .line 113
    iget-wide v1, v0, Lcom/jsyn/unitgen/FilterStateVariable;->freqInternal:D

    mul-double/2addr v1, v9

    iget-wide v13, v0, Lcom/jsyn/unitgen/FilterStateVariable;->bandPassValue:D

    add-double/2addr v1, v13

    iput-wide v1, v0, Lcom/jsyn/unitgen/FilterStateVariable;->bandPassValue:D

    .line 114
    iget-wide v1, v0, Lcom/jsyn/unitgen/FilterStateVariable;->bandPassValue:D

    aput-wide v1, v8, v11

    .line 100
    .end local v9    # "highPassValue":D
    add-int/lit8 v11, v11, 0x1

    move-wide v9, v15

    move-object/from16 v1, v17

    move-object/from16 v2, v18

    goto :goto_0

    .line 118
    .end local v11    # "i":I
    .end local v15    # "newFreq":D
    .end local v17    # "inputs":[D
    .end local v18    # "outputs":[D
    .restart local v1    # "inputs":[D
    .restart local v2    # "outputs":[D
    .local v9, "newFreq":D
    :cond_3
    return-void
.end method
