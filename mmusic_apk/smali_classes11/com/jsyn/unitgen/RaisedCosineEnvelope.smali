.class public Lcom/jsyn/unitgen/RaisedCosineEnvelope;
.super Lcom/jsyn/unitgen/GrainCommon;
.source "RaisedCosineEnvelope.java"

# interfaces
.implements Lcom/jsyn/unitgen/GrainEnvelope;


# instance fields
.field protected phase:D

.field protected phaseIncrement:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Lcom/jsyn/unitgen/GrainCommon;-><init>()V

    .line 35
    const-wide v0, 0x40e5888000000000L    # 44100.0

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/unitgen/RaisedCosineEnvelope;->setFrameRate(D)V

    .line 36
    const-wide v0, 0x3fb999999999999aL    # 0.1

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/unitgen/RaisedCosineEnvelope;->setDuration(D)V

    .line 37
    return-void
.end method


# virtual methods
.method public hasMoreValues()Z
    .locals 4

    .line 57
    iget-wide v0, p0, Lcom/jsyn/unitgen/RaisedCosineEnvelope;->phase:D

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    cmpg-double v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()D
    .locals 4

    .line 44
    iget-wide v0, p0, Lcom/jsyn/unitgen/RaisedCosineEnvelope;->phase:D

    iget-wide v2, p0, Lcom/jsyn/unitgen/RaisedCosineEnvelope;->phaseIncrement:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/RaisedCosineEnvelope;->phase:D

    .line 45
    iget-wide v0, p0, Lcom/jsyn/unitgen/RaisedCosineEnvelope;->phase:D

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    .line 46
    const-wide/16 v0, 0x0

    return-wide v0

    .line 48
    :cond_0
    iget-wide v0, p0, Lcom/jsyn/unitgen/RaisedCosineEnvelope;->phase:D

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v2

    sub-double/2addr v2, v0

    return-wide v2
.end method

.method public reset()V
    .locals 2

    .line 65
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/RaisedCosineEnvelope;->phase:D

    .line 66
    return-void
.end method

.method public setDuration(D)V
    .locals 4
    .param p1, "duration"    # D

    .line 70
    invoke-virtual {p0}, Lcom/jsyn/unitgen/RaisedCosineEnvelope;->getFrameRate()D

    move-result-wide v0

    mul-double/2addr v0, p1

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    div-double/2addr v2, v0

    iput-wide v2, p0, Lcom/jsyn/unitgen/RaisedCosineEnvelope;->phaseIncrement:D

    .line 71
    return-void
.end method
