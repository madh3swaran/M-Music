.class public Lcom/jsyn/unitgen/FilterHighPass;
.super Lcom/jsyn/unitgen/FilterBiquadCommon;
.source "FilterHighPass.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/jsyn/unitgen/FilterBiquadCommon;-><init>()V

    return-void
.end method


# virtual methods
.method public updateCoefficients()V
    .locals 12

    .line 36
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterHighPass;->alpha:D

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double/2addr v0, v2

    div-double v0, v2, v0

    .line 37
    .local v0, "scalar":D
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterHighPass;->cos_omega:D

    add-double/2addr v4, v2

    .line 38
    .local v4, "onePlusCosine":D
    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v4

    mul-double/2addr v6, v0

    .line 40
    .local v6, "a0_a2_value":D
    iput-wide v6, p0, Lcom/jsyn/unitgen/FilterHighPass;->a0:D

    .line 41
    neg-double v8, v4

    mul-double/2addr v8, v0

    iput-wide v8, p0, Lcom/jsyn/unitgen/FilterHighPass;->a1:D

    .line 42
    iput-wide v6, p0, Lcom/jsyn/unitgen/FilterHighPass;->a2:D

    .line 43
    const-wide/high16 v8, -0x4000000000000000L    # -2.0

    iget-wide v10, p0, Lcom/jsyn/unitgen/FilterHighPass;->cos_omega:D

    mul-double/2addr v10, v8

    mul-double/2addr v10, v0

    iput-wide v10, p0, Lcom/jsyn/unitgen/FilterHighPass;->b1:D

    .line 44
    iget-wide v8, p0, Lcom/jsyn/unitgen/FilterHighPass;->alpha:D

    sub-double/2addr v2, v8

    mul-double/2addr v2, v0

    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterHighPass;->b2:D

    .line 45
    return-void
.end method
