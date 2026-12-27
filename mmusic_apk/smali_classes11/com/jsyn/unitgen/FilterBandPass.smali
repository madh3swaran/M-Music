.class public Lcom/jsyn/unitgen/FilterBandPass;
.super Lcom/jsyn/unitgen/FilterBiquadCommon;
.source "FilterBandPass.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/jsyn/unitgen/FilterBiquadCommon;-><init>()V

    return-void
.end method


# virtual methods
.method public updateCoefficients()V
    .locals 8

    .line 36
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBandPass;->alpha:D

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double/2addr v0, v2

    div-double v0, v2, v0

    .line 38
    .local v0, "scalar":D
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterBandPass;->alpha:D

    mul-double/2addr v4, v0

    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterBandPass;->a0:D

    .line 39
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterBandPass;->a1:D

    .line 40
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterBandPass;->a0:D

    neg-double v4, v4

    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterBandPass;->a2:D

    .line 41
    const-wide/high16 v4, -0x4000000000000000L    # -2.0

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterBandPass;->cos_omega:D

    mul-double/2addr v6, v4

    mul-double/2addr v6, v0

    iput-wide v6, p0, Lcom/jsyn/unitgen/FilterBandPass;->b1:D

    .line 42
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterBandPass;->alpha:D

    sub-double/2addr v2, v4

    mul-double/2addr v2, v0

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterBandPass;->b2:D

    .line 43
    return-void
.end method
