.class public Lcom/jsyn/unitgen/FilterBandStop;
.super Lcom/jsyn/unitgen/FilterBiquadCommon;
.source "FilterBandStop.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/jsyn/unitgen/FilterBiquadCommon;-><init>()V

    return-void
.end method


# virtual methods
.method public updateCoefficients()V
    .locals 8

    .line 40
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterBandStop;->alpha:D

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double/2addr v0, v2

    div-double v0, v2, v0

    .line 41
    .local v0, "scalar":D
    const-wide/high16 v4, -0x4000000000000000L    # -2.0

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterBandStop;->cos_omega:D

    mul-double/2addr v6, v4

    mul-double/2addr v6, v0

    .line 43
    .local v6, "a1_b1_value":D
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterBandStop;->a0:D

    .line 44
    iput-wide v6, p0, Lcom/jsyn/unitgen/FilterBandStop;->a1:D

    .line 45
    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterBandStop;->a2:D

    .line 46
    iput-wide v6, p0, Lcom/jsyn/unitgen/FilterBandStop;->b1:D

    .line 47
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterBandStop;->alpha:D

    sub-double/2addr v2, v4

    mul-double/2addr v2, v0

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterBandStop;->b2:D

    .line 48
    return-void
.end method
