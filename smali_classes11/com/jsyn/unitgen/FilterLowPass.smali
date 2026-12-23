.class public Lcom/jsyn/unitgen/FilterLowPass;
.super Lcom/jsyn/unitgen/FilterBiquadCommon;
.source "FilterLowPass.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/jsyn/unitgen/FilterBiquadCommon;-><init>()V

    return-void
.end method


# virtual methods
.method public updateCoefficients()V
    .locals 12

    .line 55
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterLowPass;->alpha:D

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double/2addr v0, v2

    div-double v0, v2, v0

    .line 56
    .local v0, "scalar":D
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterLowPass;->cos_omega:D

    sub-double v4, v2, v4

    .line 57
    .local v4, "oneMinusCosine":D
    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v4

    mul-double/2addr v6, v0

    .line 59
    .local v6, "a0_a2_value":D
    iput-wide v6, p0, Lcom/jsyn/unitgen/FilterLowPass;->a0:D

    .line 60
    mul-double v8, v4, v0

    iput-wide v8, p0, Lcom/jsyn/unitgen/FilterLowPass;->a1:D

    .line 61
    iput-wide v6, p0, Lcom/jsyn/unitgen/FilterLowPass;->a2:D

    .line 62
    const-wide/high16 v8, -0x4000000000000000L    # -2.0

    iget-wide v10, p0, Lcom/jsyn/unitgen/FilterLowPass;->cos_omega:D

    mul-double/2addr v10, v8

    mul-double/2addr v10, v0

    iput-wide v10, p0, Lcom/jsyn/unitgen/FilterLowPass;->b1:D

    .line 63
    iget-wide v8, p0, Lcom/jsyn/unitgen/FilterLowPass;->alpha:D

    sub-double/2addr v2, v8

    mul-double/2addr v2, v0

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterLowPass;->b2:D

    .line 64
    return-void
.end method
