.class public Lcom/jsyn/unitgen/FilterFourPoles;
.super Lcom/jsyn/unitgen/TunableFilter;
.source "FilterFourPoles.java"


# static fields
.field private static final MINIMUM_FREQUENCY:D = 1.0

.field private static final MINIMUM_Q:D = 1.0E-5

.field private static final SATURATION_COEFFICIENT:D = 0.2

.field private static final SATURATION_LOWER_INPUT:D

.field private static final SATURATION_LOWER_OUTPUT:D

.field private static final SATURATION_UPPER_INPUT:D

.field private static final SATURATION_UPPER_OUTPUT:D


# instance fields
.field public Q:Lcom/jsyn/ports/UnitInputPort;

.field private f:D

.field private fTo4th:D

.field private feedback:D

.field public gain:Lcom/jsyn/ports/UnitInputPort;

.field private oversampled:Z

.field private previousFrequency:D

.field private previousQ:D

.field private x1:D

.field private x2:D

.field private x3:D

.field private x4:D

.field private y1:D

.field private y2:D

.field private y3:D

.field private y4:D


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 43
    const-wide v0, 0x3fe3333333333334L    # 0.6000000000000001

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    div-double/2addr v2, v0

    sput-wide v2, Lcom/jsyn/unitgen/FilterFourPoles;->SATURATION_UPPER_INPUT:D

    .line 44
    const-wide/16 v0, 0x0

    sget-wide v2, Lcom/jsyn/unitgen/FilterFourPoles;->SATURATION_UPPER_INPUT:D

    sub-double/2addr v0, v2

    sput-wide v0, Lcom/jsyn/unitgen/FilterFourPoles;->SATURATION_LOWER_INPUT:D

    .line 45
    sget-wide v0, Lcom/jsyn/unitgen/FilterFourPoles;->SATURATION_UPPER_INPUT:D

    invoke-static {v0, v1}, Lcom/jsyn/unitgen/FilterFourPoles;->cubicPolynomial(D)D

    move-result-wide v0

    sput-wide v0, Lcom/jsyn/unitgen/FilterFourPoles;->SATURATION_UPPER_OUTPUT:D

    .line 46
    sget-wide v0, Lcom/jsyn/unitgen/FilterFourPoles;->SATURATION_LOWER_INPUT:D

    invoke-static {v0, v1}, Lcom/jsyn/unitgen/FilterFourPoles;->cubicPolynomial(D)D

    move-result-wide v0

    sput-wide v0, Lcom/jsyn/unitgen/FilterFourPoles;->SATURATION_LOWER_OUTPUT:D

    return-void
.end method

.method public constructor <init>()V
    .locals 17

    .line 66
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/jsyn/unitgen/TunableFilter;-><init>()V

    .line 64
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/jsyn/unitgen/FilterFourPoles;->oversampled:Z

    .line 67
    new-instance v1, Lcom/jsyn/ports/UnitInputPort;

    const-string v2, "Q"

    invoke-direct {v1, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/jsyn/unitgen/FilterFourPoles;->Q:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/FilterFourPoles;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 68
    iget-object v3, v0, Lcom/jsyn/unitgen/FilterFourPoles;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v6, 0x4079000000000000L    # 400.0

    const-wide v8, 0x40af400000000000L    # 4000.0

    const-wide/high16 v4, 0x4044000000000000L    # 40.0

    invoke-virtual/range {v3 .. v9}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 69
    iget-object v10, v0, Lcom/jsyn/unitgen/FilterFourPoles;->Q:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    const-wide/high16 v15, 0x4024000000000000L    # 10.0

    const-wide v11, 0x3fb999999999999aL    # 0.1

    invoke-virtual/range {v10 .. v16}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 70
    return-void
.end method

.method private static clip(D)D
    .locals 2
    .param p0, "x"    # D

    .line 160
    sget-wide v0, Lcom/jsyn/unitgen/FilterFourPoles;->SATURATION_UPPER_INPUT:D

    cmpl-double v0, p0, v0

    if-lez v0, :cond_0

    .line 161
    sget-wide v0, Lcom/jsyn/unitgen/FilterFourPoles;->SATURATION_UPPER_OUTPUT:D

    return-wide v0

    .line 162
    :cond_0
    sget-wide v0, Lcom/jsyn/unitgen/FilterFourPoles;->SATURATION_LOWER_INPUT:D

    cmpg-double v0, p0, v0

    if-gez v0, :cond_1

    .line 163
    sget-wide v0, Lcom/jsyn/unitgen/FilterFourPoles;->SATURATION_LOWER_OUTPUT:D

    return-wide v0

    .line 165
    :cond_1
    invoke-static {p0, p1}, Lcom/jsyn/unitgen/FilterFourPoles;->cubicPolynomial(D)D

    move-result-wide v0

    return-wide v0
.end method

.method private computeCoefficients()V
    .locals 13

    .line 98
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->previousFrequency:D

    invoke-virtual {p0}, Lcom/jsyn/unitgen/FilterFourPoles;->getFramePeriod()D

    move-result-wide v2

    mul-double/2addr v0, v2

    .line 99
    .local v0, "normalizedFrequency":D
    const-wide v2, 0x3fd147ae147ae148L    # 0.27

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterFourPoles;->previousQ:D

    mul-double/2addr v4, v2

    const-wide v2, 0x401399999999999aL    # 4.9

    sub-double/2addr v2, v4

    .line 100
    .local v2, "fudge":D
    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    cmpg-double v4, v2, v4

    if-gez v4, :cond_0

    .line 101
    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    .line 102
    :cond_0
    iget-boolean v4, p0, Lcom/jsyn/unitgen/FilterFourPoles;->oversampled:Z

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    if-eqz v4, :cond_1

    move-wide v7, v5

    goto :goto_0

    :cond_1
    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    :goto_0
    mul-double/2addr v7, v0

    mul-double/2addr v7, v2

    iput-wide v7, p0, Lcom/jsyn/unitgen/FilterFourPoles;->f:D

    .line 104
    iget-wide v7, p0, Lcom/jsyn/unitgen/FilterFourPoles;->f:D

    iget-wide v9, p0, Lcom/jsyn/unitgen/FilterFourPoles;->f:D

    mul-double/2addr v7, v9

    .line 105
    .local v7, "fSquared":D
    mul-double v9, v7, v7

    iput-wide v9, p0, Lcom/jsyn/unitgen/FilterFourPoles;->fTo4th:D

    .line 106
    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    iget-wide v11, p0, Lcom/jsyn/unitgen/FilterFourPoles;->previousQ:D

    mul-double/2addr v11, v9

    const-wide v9, 0x3fc3333333333333L    # 0.15

    mul-double/2addr v9, v7

    sub-double/2addr v5, v9

    mul-double/2addr v11, v5

    iput-wide v11, p0, Lcom/jsyn/unitgen/FilterFourPoles;->feedback:D

    .line 107
    return-void
.end method

.method private static cubicPolynomial(D)D
    .locals 4
    .param p0, "x"    # D

    .line 156
    mul-double v0, p0, p0

    mul-double/2addr v0, p0

    const-wide v2, 0x3fc999999999999aL    # 0.2

    mul-double/2addr v0, v2

    sub-double v0, p0, v0

    return-wide v0
.end method

.method private oneSample(D)V
    .locals 12
    .param p1, "x0"    # D

    .line 132
    const-wide v0, 0x3fd3333333333333L    # 0.3

    .line 133
    .local v0, "coeff":D
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y4:D

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterFourPoles;->feedback:D

    mul-double/2addr v2, v4

    sub-double/2addr p1, v2

    .line 134
    const-wide v2, 0x3fd66887a8d64d7fL    # 0.35013

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterFourPoles;->fTo4th:D

    mul-double/2addr v4, v2

    mul-double/2addr p1, v4

    .line 135
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x1:D

    const-wide v4, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v2, v4

    add-double/2addr v2, p1

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterFourPoles;->f:D

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double v6, v8, v6

    iget-wide v10, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y1:D

    mul-double/2addr v6, v10

    add-double/2addr v2, v6

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y1:D

    .line 136
    iput-wide p1, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x1:D

    .line 137
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y1:D

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x2:D

    mul-double/2addr v6, v4

    add-double/2addr v2, v6

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterFourPoles;->f:D

    sub-double v6, v8, v6

    iget-wide v10, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y2:D

    mul-double/2addr v6, v10

    add-double/2addr v2, v6

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y2:D

    .line 138
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y1:D

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x2:D

    .line 139
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y2:D

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x3:D

    mul-double/2addr v6, v4

    add-double/2addr v2, v6

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterFourPoles;->f:D

    sub-double v6, v8, v6

    iget-wide v10, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y3:D

    mul-double/2addr v6, v10

    add-double/2addr v2, v6

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y3:D

    .line 140
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y2:D

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x3:D

    .line 141
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y3:D

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x4:D

    mul-double/2addr v6, v4

    add-double/2addr v2, v6

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterFourPoles;->f:D

    sub-double/2addr v8, v4

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y4:D

    mul-double/2addr v8, v4

    add-double/2addr v2, v8

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y4:D

    .line 142
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y4:D

    invoke-static {v2, v3}, Lcom/jsyn/unitgen/FilterFourPoles;->clip(D)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y4:D

    .line 143
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y3:D

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x4:D

    .line 144
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 7
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 111
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 112
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/FilterFourPoles;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 114
    .local v1, "outputs":[D
    invoke-virtual {p0}, Lcom/jsyn/unitgen/FilterFourPoles;->recalculate()V

    .line 116
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_1

    .line 117
    aget-wide v3, v0, v2

    .line 119
    .local v3, "x0":D
    iget-boolean v5, p0, Lcom/jsyn/unitgen/FilterFourPoles;->oversampled:Z

    if-eqz v5, :cond_0

    .line 120
    const-wide/16 v5, 0x0

    invoke-direct {p0, v5, v6}, Lcom/jsyn/unitgen/FilterFourPoles;->oneSample(D)V

    .line 122
    :cond_0
    invoke-direct {p0, v3, v4}, Lcom/jsyn/unitgen/FilterFourPoles;->oneSample(D)V

    .line 123
    iget-wide v5, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y4:D

    aput-wide v5, v1, v2

    .line 116
    .end local v3    # "x0":D
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 127
    .end local v2    # "i":I
    :cond_1
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y1:D

    const-wide v4, 0x3a88c240c4aecb14L    # 1.0E-26

    add-double/2addr v2, v4

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y1:D

    .line 128
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y2:D

    sub-double/2addr v2, v4

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y2:D

    .line 129
    return-void
.end method

.method public isOversampled()Z
    .locals 1

    .line 147
    iget-boolean v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->oversampled:Z

    return v0
.end method

.method public recalculate()V
    .locals 6

    .line 77
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    .line 78
    .local v2, "frequencyValue":D
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->Q:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    aget-wide v4, v0, v1

    .line 80
    .local v4, "qValue":D
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpg-double v0, v2, v0

    if-gez v0, :cond_0

    .line 82
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 84
    :cond_0
    const-wide v0, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v0, v4, v0

    if-gez v0, :cond_1

    .line 86
    const-wide v4, 0x3ee4f8b588e368f1L    # 1.0E-5

    .line 90
    :cond_1
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->previousFrequency:D

    cmpl-double v0, v2, v0

    if-nez v0, :cond_2

    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->previousQ:D

    cmpl-double v0, v4, v0

    if-eqz v0, :cond_3

    .line 91
    :cond_2
    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterFourPoles;->previousFrequency:D

    .line 92
    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterFourPoles;->previousQ:D

    .line 93
    invoke-direct {p0}, Lcom/jsyn/unitgen/FilterFourPoles;->computeCoefficients()V

    .line 95
    :cond_3
    return-void
.end method

.method public reset()V
    .locals 2

    .line 170
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x1:D

    .line 171
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x2:D

    .line 172
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x3:D

    .line 173
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->x4:D

    .line 174
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y1:D

    .line 175
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y2:D

    .line 176
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y3:D

    .line 177
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->y4:D

    .line 179
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->previousFrequency:D

    .line 180
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->previousQ:D

    .line 181
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->f:D

    .line 182
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->fTo4th:D

    .line 183
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterFourPoles;->feedback:D

    .line 184
    return-void
.end method

.method public setOversampled(Z)V
    .locals 0
    .param p1, "oversampled"    # Z

    .line 151
    iput-boolean p1, p0, Lcom/jsyn/unitgen/FilterFourPoles;->oversampled:Z

    .line 152
    return-void
.end method
