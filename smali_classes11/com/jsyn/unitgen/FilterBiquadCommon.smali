.class public abstract Lcom/jsyn/unitgen/FilterBiquadCommon;
.super Lcom/jsyn/unitgen/FilterBiquad;
.source "FilterBiquadCommon.java"


# static fields
.field protected static final MINIMUM_Q:D = 1.0E-5


# instance fields
.field public Q:Lcom/jsyn/ports/UnitInputPort;

.field protected alpha:D

.field private previousQ:D


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 37
    invoke-direct {p0}, Lcom/jsyn/unitgen/FilterBiquad;-><init>()V

    .line 38
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Q"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->Q:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterBiquadCommon;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 39
    iget-object v2, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->Q:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    const-wide v3, 0x3fb999999999999aL    # 0.1

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 40
    return-void
.end method


# virtual methods
.method public computeBiquadCommon(DD)V
    .locals 4
    .param p1, "ratio"    # D
    .param p3, "Q"    # D

    .line 48
    const-wide v0, 0x3fdfef9db22d0e56L    # 0.499

    cmpl-double v0, p1, v0

    if-ltz v0, :cond_0

    .line 51
    const-wide p1, 0x3fdfef9db22d0e56L    # 0.499

    .line 54
    :cond_0
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v0, p1

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->omega:D

    .line 55
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->omega:D

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->cos_omega:D

    .line 56
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->omega:D

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->sin_omega:D

    .line 57
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->sin_omega:D

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, p3

    div-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->alpha:D

    .line 60
    return-void
.end method

.method protected isRecalculationNeeded(DD)Z
    .locals 2
    .param p1, "frequencyValue"    # D
    .param p3, "qValue"    # D

    .line 96
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->previousFrequency:D

    cmpl-double v0, p1, v0

    if-nez v0, :cond_1

    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->previousQ:D

    cmpl-double v0, p3, v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public recalculate()V
    .locals 7

    .line 68
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    .line 72
    .local v2, "frequencyValue":D
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->Q:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    aget-wide v4, v0, v1

    .line 75
    .local v4, "qValue":D
    const-wide v0, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v6, v2, v0

    if-gez v6, :cond_0

    .line 77
    const-wide v2, 0x3ee4f8b588e368f1L    # 1.0E-5

    .line 80
    :cond_0
    cmpg-double v0, v4, v0

    if-gez v0, :cond_1

    .line 82
    const-wide v4, 0x3ee4f8b588e368f1L    # 1.0E-5

    .line 85
    :cond_1
    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/jsyn/unitgen/FilterBiquadCommon;->isRecalculationNeeded(DD)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 86
    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->previousFrequency:D

    .line 87
    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterBiquadCommon;->previousQ:D

    .line 89
    invoke-virtual {p0}, Lcom/jsyn/unitgen/FilterBiquadCommon;->getFramePeriod()D

    move-result-wide v0

    mul-double/2addr v0, v2

    .line 90
    .local v0, "ratio":D
    invoke-virtual {p0, v0, v1, v4, v5}, Lcom/jsyn/unitgen/FilterBiquadCommon;->computeBiquadCommon(DD)V

    .line 91
    invoke-virtual {p0}, Lcom/jsyn/unitgen/FilterBiquadCommon;->updateCoefficients()V

    .line 93
    .end local v0    # "ratio":D
    :cond_2
    return-void
.end method

.method public abstract updateCoefficients()V
.end method
