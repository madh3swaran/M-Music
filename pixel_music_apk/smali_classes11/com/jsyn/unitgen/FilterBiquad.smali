.class public abstract Lcom/jsyn/unitgen/FilterBiquad;
.super Lcom/jsyn/unitgen/TunableFilter;
.source "FilterBiquad.java"


# static fields
.field protected static final MINIMUM_FREQUENCY:D = 1.0E-5

.field protected static final MINIMUM_GAIN:D = 1.0E-5

.field protected static final RATIO_MINIMUM:D = 0.499


# instance fields
.field protected a0:D

.field protected a1:D

.field protected a2:D

.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field protected b1:D

.field protected b2:D

.field protected cos_omega:D

.field protected omega:D

.field protected previousFrequency:D

.field protected sin_omega:D

.field private x1:D

.field private x2:D

.field private y1:D

.field private y2:D


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 51
    invoke-direct {p0}, Lcom/jsyn/unitgen/TunableFilter;-><init>()V

    .line 52
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterBiquad;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterBiquad;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 53
    return-void
.end method


# virtual methods
.method protected calculateOmega(D)V
    .locals 2
    .param p1, "ratio"    # D

    .line 145
    const-wide v0, 0x3fdfef9db22d0e56L    # 0.499

    cmpl-double v0, p1, v0

    if-ltz v0, :cond_0

    .line 148
    const-wide p1, 0x3fdfef9db22d0e56L    # 0.499

    .line 151
    :cond_0
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v0, p1

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquad;->omega:D

    .line 152
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquad;->omega:D

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquad;->cos_omega:D

    .line 153
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquad;->omega:D

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquad;->sin_omega:D

    .line 154
    return-void
.end method

.method public generate(II)V
    .locals 0
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 61
    invoke-virtual {p0}, Lcom/jsyn/unitgen/FilterBiquad;->recalculate()V

    .line 62
    invoke-virtual {p0, p1, p2}, Lcom/jsyn/unitgen/FilterBiquad;->performBiquadFilter(II)V

    .line 63
    return-void
.end method

.method public performBiquadFilter(II)V
    .locals 32
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 97
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/FilterBiquad;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 98
    .local v1, "inputs":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/FilterBiquad;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 99
    .local v2, "amplitudes":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/FilterBiquad;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 103
    .local v3, "outputs":[D
    iget-wide v4, v0, Lcom/jsyn/unitgen/FilterBiquad;->x1:D

    .line 104
    .local v4, "x1_jsyn":D
    iget-wide v6, v0, Lcom/jsyn/unitgen/FilterBiquad;->x2:D

    .line 106
    .local v6, "x2_jsyn":D
    iget-wide v8, v0, Lcom/jsyn/unitgen/FilterBiquad;->y1:D

    .line 107
    .local v8, "y1_jsyn":D
    iget-wide v10, v0, Lcom/jsyn/unitgen/FilterBiquad;->y2:D

    .line 109
    .local v10, "y2_jsyn":D
    iget-wide v12, v0, Lcom/jsyn/unitgen/FilterBiquad;->a0:D

    .line 110
    .local v12, "a0_jsyn":D
    iget-wide v14, v0, Lcom/jsyn/unitgen/FilterBiquad;->a1:D

    .line 111
    .local v14, "a1_jsyn":D
    move-wide/from16 v16, v4

    .end local v4    # "x1_jsyn":D
    .local v16, "x1_jsyn":D
    iget-wide v4, v0, Lcom/jsyn/unitgen/FilterBiquad;->a2:D

    .line 113
    .local v4, "a2_jsyn":D
    move-wide/from16 v18, v6

    .end local v6    # "x2_jsyn":D
    .local v18, "x2_jsyn":D
    iget-wide v6, v0, Lcom/jsyn/unitgen/FilterBiquad;->b1:D

    .line 114
    .local v6, "b1_jsyn":D
    move-wide/from16 v20, v8

    .end local v8    # "y1_jsyn":D
    .local v20, "y1_jsyn":D
    iget-wide v8, v0, Lcom/jsyn/unitgen/FilterBiquad;->b2:D

    .line 117
    .local v8, "b2_jsyn":D
    move/from16 v22, p1

    move/from16 v0, v22

    move-wide/from16 v30, v16

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-wide/from16 v2, v18

    move-wide/from16 v18, v10

    move-wide/from16 v10, v30

    .end local v3    # "outputs":[D
    .local v0, "i":I
    .local v2, "x2_jsyn":D
    .local v10, "x1_jsyn":D
    .local v16, "amplitudes":[D
    .local v17, "outputs":[D
    .local v18, "y2_jsyn":D
    :goto_0
    move-wide/from16 v22, v8

    move/from16 v8, p2

    .end local v8    # "b2_jsyn":D
    .local v22, "b2_jsyn":D
    if-ge v0, v8, :cond_0

    .line 120
    aget-wide v24, v1, v0

    .line 121
    .local v24, "x0_jsyn":D
    mul-double v26, v12, v24

    mul-double v28, v14, v10

    add-double v26, v26, v28

    mul-double v28, v4, v2

    add-double v26, v26, v28

    mul-double v28, v6, v20

    sub-double v26, v26, v28

    mul-double v28, v22, v18

    sub-double v18, v26, v28

    .line 124
    aget-wide v26, v16, v0

    mul-double v26, v26, v18

    aput-wide v26, v17, v0

    .line 126
    add-int/lit8 v9, v0, 0x1

    aget-wide v2, v1, v9

    .line 127
    mul-double v26, v12, v2

    mul-double v28, v14, v24

    add-double v26, v26, v28

    mul-double v28, v4, v10

    add-double v26, v26, v28

    mul-double v28, v6, v18

    sub-double v26, v26, v28

    mul-double v28, v22, v20

    sub-double v20, v26, v28

    .line 130
    add-int/lit8 v9, v0, 0x1

    add-int/lit8 v26, v0, 0x1

    aget-wide v26, v16, v26

    mul-double v26, v26, v20

    aput-wide v26, v17, v9

    .line 132
    move-wide v10, v2

    .line 133
    move-wide/from16 v2, v24

    .line 117
    add-int/lit8 v0, v0, 0x2

    move-wide/from16 v8, v22

    goto :goto_0

    .line 136
    .end local v0    # "i":I
    .end local v24    # "x0_jsyn":D
    :cond_0
    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/jsyn/unitgen/FilterBiquad;->x1:D

    .line 137
    iput-wide v2, v0, Lcom/jsyn/unitgen/FilterBiquad;->x2:D

    .line 140
    const-wide v24, 0x3a88c240c4aecb14L    # 1.0E-26

    move-object v9, v1

    move-wide/from16 v26, v2

    .end local v1    # "inputs":[D
    .end local v2    # "x2_jsyn":D
    .local v9, "inputs":[D
    .local v26, "x2_jsyn":D
    add-double v1, v20, v24

    iput-wide v1, v0, Lcom/jsyn/unitgen/FilterBiquad;->y1:D

    .line 141
    sub-double v1, v18, v24

    iput-wide v1, v0, Lcom/jsyn/unitgen/FilterBiquad;->y2:D

    .line 142
    return-void
.end method

.method protected abstract recalculate()V
.end method
