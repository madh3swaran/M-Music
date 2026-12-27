.class public abstract Lcom/jsyn/unitgen/FilterBiquadShelf;
.super Lcom/jsyn/unitgen/FilterBiquad;
.source "FilterBiquadShelf.java"


# static fields
.field protected static final MINIMUM_SLOPE:D = 1.0E-5


# instance fields
.field protected AM1:D

.field protected AM1cs:D

.field protected AP1:D

.field protected AP1cs:D

.field protected alpha:D

.field private beta:D

.field protected beta_sn:D

.field protected factorA:D

.field public gain:Lcom/jsyn/ports/UnitInputPort;

.field private prevGain:D

.field private prevSlope:D

.field public slope:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 53
    invoke-direct {p0}, Lcom/jsyn/unitgen/FilterBiquad;-><init>()V

    .line 54
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Gain"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->gain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterBiquadShelf;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 55
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Slope"

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->slope:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterBiquadShelf;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 56
    return-void
.end method


# virtual methods
.method public recalculate()V
    .locals 14

    .line 69
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    .line 70
    .local v2, "frequencyValue":D
    const-wide v4, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v0, v2, v4

    if-gez v0, :cond_0

    .line 71
    const-wide v2, 0x3ee4f8b588e368f1L    # 1.0E-5

    .line 74
    :cond_0
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->gain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    aget-wide v6, v0, v1

    .line 75
    .local v6, "gainValue":D
    cmpg-double v0, v6, v4

    if-gez v0, :cond_1

    .line 76
    const-wide v6, 0x3ee4f8b588e368f1L    # 1.0E-5

    .line 79
    :cond_1
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->slope:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    aget-wide v8, v0, v1

    .line 80
    .local v8, "slopeValue":D
    cmpg-double v0, v8, v4

    if-gez v0, :cond_2

    .line 81
    const-wide v8, 0x3ee4f8b588e368f1L    # 1.0E-5

    .line 85
    :cond_2
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->previousFrequency:D

    cmpl-double v0, v2, v0

    if-nez v0, :cond_3

    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->prevGain:D

    cmpl-double v0, v6, v0

    if-nez v0, :cond_3

    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->prevSlope:D

    cmpl-double v0, v8, v0

    if-eqz v0, :cond_5

    .line 87
    :cond_3
    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->previousFrequency:D

    .line 88
    iput-wide v6, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->prevGain:D

    .line 89
    iput-wide v8, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->prevSlope:D

    .line 91
    invoke-virtual {p0}, Lcom/jsyn/unitgen/FilterBiquadShelf;->getFramePeriod()D

    move-result-wide v0

    mul-double/2addr v0, v2

    .line 92
    .local v0, "ratio":D
    invoke-virtual {p0, v0, v1}, Lcom/jsyn/unitgen/FilterBiquadShelf;->calculateOmega(D)V

    .line 94
    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->factorA:D

    .line 96
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->factorA:D

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    add-double/2addr v4, v10

    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->AP1:D

    .line 97
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->factorA:D

    sub-double/2addr v4, v10

    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->AM1:D

    .line 100
    add-double/2addr v10, v6

    div-double/2addr v10, v8

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->AM1:D

    iget-wide v12, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->AM1:D

    mul-double/2addr v4, v12

    sub-double/2addr v10, v4

    .line 101
    .local v10, "beta2":D
    const-wide/16 v4, 0x0

    cmpg-double v12, v10, v4

    if-gez v12, :cond_4

    goto :goto_0

    :cond_4
    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    :goto_0
    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->beta:D

    .line 103
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->beta:D

    iget-wide v12, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->sin_omega:D

    mul-double/2addr v4, v12

    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->beta_sn:D

    .line 104
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->AP1:D

    iget-wide v12, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->cos_omega:D

    mul-double/2addr v4, v12

    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->AP1cs:D

    .line 105
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->AM1:D

    iget-wide v12, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->cos_omega:D

    mul-double/2addr v4, v12

    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadShelf;->AM1cs:D

    .line 107
    invoke-virtual {p0}, Lcom/jsyn/unitgen/FilterBiquadShelf;->updateCoefficients()V

    .line 109
    .end local v0    # "ratio":D
    .end local v10    # "beta2":D
    :cond_5
    return-void
.end method

.method public abstract updateCoefficients()V
.end method
