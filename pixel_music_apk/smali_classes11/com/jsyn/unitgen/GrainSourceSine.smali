.class public Lcom/jsyn/unitgen/GrainSourceSine;
.super Lcom/jsyn/unitgen/GrainCommon;
.source "GrainSourceSine.java"

# interfaces
.implements Lcom/jsyn/unitgen/GrainSource;


# instance fields
.field protected phase:D

.field protected phaseIncrement:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Lcom/jsyn/unitgen/GrainCommon;-><init>()V

    .line 30
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/unitgen/GrainSourceSine;->setRate(D)V

    .line 31
    return-void
.end method


# virtual methods
.method public next()D
    .locals 4

    .line 39
    iget-wide v0, p0, Lcom/jsyn/unitgen/GrainSourceSine;->phase:D

    iget-wide v2, p0, Lcom/jsyn/unitgen/GrainSourceSine;->phaseIncrement:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/GrainSourceSine;->phase:D

    .line 40
    iget-wide v0, p0, Lcom/jsyn/unitgen/GrainSourceSine;->phase:D

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    .line 41
    iget-wide v0, p0, Lcom/jsyn/unitgen/GrainSourceSine;->phase:D

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    sub-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/GrainSourceSine;->phase:D

    .line 43
    :cond_0
    iget-wide v0, p0, Lcom/jsyn/unitgen/GrainSourceSine;->phase:D

    invoke-static {v0, v1}, Lcom/jsyn/unitgen/SineOscillator;->fastSin(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public setPhaseIncrement(D)V
    .locals 0
    .param p1, "phaseIncrement"    # D

    .line 34
    iput-wide p1, p0, Lcom/jsyn/unitgen/GrainSourceSine;->phaseIncrement:D

    .line 35
    return-void
.end method

.method public setRate(D)V
    .locals 4
    .param p1, "rate"    # D

    .line 48
    const-wide v0, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v0, p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/unitgen/GrainSourceSine;->setPhaseIncrement(D)V

    .line 49
    return-void
.end method
