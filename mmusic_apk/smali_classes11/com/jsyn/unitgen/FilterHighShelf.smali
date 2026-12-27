.class public Lcom/jsyn/unitgen/FilterHighShelf;
.super Lcom/jsyn/unitgen/FilterBiquadShelf;
.source "FilterHighShelf.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/jsyn/unitgen/FilterBiquadShelf;-><init>()V

    return-void
.end method


# virtual methods
.method public updateCoefficients()V
    .locals 8

    .line 31
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AP1:D

    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AM1cs:D

    sub-double/2addr v0, v2

    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterHighShelf;->beta_sn:D

    add-double/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    div-double/2addr v2, v0

    .line 32
    .local v2, "scalar":D
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterHighShelf;->factorA:D

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AP1:D

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AM1cs:D

    add-double/2addr v4, v6

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterHighShelf;->beta_sn:D

    add-double/2addr v4, v6

    mul-double/2addr v0, v4

    mul-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterHighShelf;->a0:D

    .line 33
    const-wide/high16 v0, -0x4000000000000000L    # -2.0

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterHighShelf;->factorA:D

    mul-double/2addr v4, v0

    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AM1:D

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AP1cs:D

    add-double/2addr v0, v6

    mul-double/2addr v4, v0

    mul-double/2addr v4, v2

    iput-wide v4, p0, Lcom/jsyn/unitgen/FilterHighShelf;->a1:D

    .line 34
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterHighShelf;->factorA:D

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AP1:D

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AM1cs:D

    add-double/2addr v4, v6

    iget-wide v6, p0, Lcom/jsyn/unitgen/FilterHighShelf;->beta_sn:D

    sub-double/2addr v4, v6

    mul-double/2addr v0, v4

    mul-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterHighShelf;->a2:D

    .line 35
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AM1:D

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AP1cs:D

    sub-double/2addr v0, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v0, v4

    mul-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterHighShelf;->b1:D

    .line 36
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AP1:D

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterHighShelf;->AM1cs:D

    sub-double/2addr v0, v4

    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterHighShelf;->beta_sn:D

    sub-double/2addr v0, v4

    mul-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/FilterHighShelf;->b2:D

    .line 37
    return-void
.end method
