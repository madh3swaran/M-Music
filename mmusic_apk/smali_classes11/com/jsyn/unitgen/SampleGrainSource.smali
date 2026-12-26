.class public Lcom/jsyn/unitgen/SampleGrainSource;
.super Lcom/jsyn/unitgen/GrainCommon;
.source "SampleGrainSource.java"

# interfaces
.implements Lcom/jsyn/unitgen/GrainSource;


# static fields
.field private static final MAX_PHASE:D = 0.9999999999


# instance fields
.field private numFramesGuarded:I

.field private phase:D

.field private phaseIncrement:D

.field private position:D

.field private positionRange:D

.field private sample:Lcom/jsyn/data/FloatSample;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/jsyn/unitgen/GrainCommon;-><init>()V

    return-void
.end method


# virtual methods
.method public next()D
    .locals 4

    .line 32
    iget-wide v0, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phase:D

    iget-wide v2, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phaseIncrement:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phase:D

    .line 33
    iget-wide v0, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phase:D

    const-wide v2, 0x3feffffffff24190L    # 0.9999999999

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    .line 34
    iput-wide v2, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phase:D

    .line 36
    :cond_0
    iget-wide v0, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phase:D

    iget v2, p0, Lcom/jsyn/unitgen/SampleGrainSource;->numFramesGuarded:I

    int-to-double v2, v2

    mul-double/2addr v0, v2

    .line 37
    .local v0, "fractionalIndex":D
    iget-object v2, p0, Lcom/jsyn/unitgen/SampleGrainSource;->sample:Lcom/jsyn/data/FloatSample;

    invoke-virtual {v2, v0, v1}, Lcom/jsyn/data/FloatSample;->interpolate(D)D

    move-result-wide v2

    return-wide v2
.end method

.method public reset()V
    .locals 8

    .line 56
    iget-wide v0, p0, Lcom/jsyn/unitgen/SampleGrainSource;->position:D

    iget-wide v2, p0, Lcom/jsyn/unitgen/SampleGrainSource;->positionRange:D

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v6

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    .line 57
    .local v0, "randomPosition":D
    mul-double v2, v0, v6

    add-double/2addr v2, v6

    iput-wide v2, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phase:D

    .line 58
    iget-wide v2, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phase:D

    const-wide/16 v4, 0x0

    cmpg-double v2, v2, v4

    if-gez v2, :cond_0

    .line 59
    iput-wide v4, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phase:D

    goto :goto_0

    .line 60
    :cond_0
    iget-wide v2, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phase:D

    const-wide v4, 0x3feffffffff24190L    # 0.9999999999

    cmpl-double v2, v2, v4

    if-lez v2, :cond_1

    .line 61
    iput-wide v4, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phase:D

    .line 63
    :cond_1
    :goto_0
    return-void
.end method

.method public setPosition(D)V
    .locals 0
    .param p1, "position"    # D

    .line 51
    iput-wide p1, p0, Lcom/jsyn/unitgen/SampleGrainSource;->position:D

    .line 52
    return-void
.end method

.method public setPositionRange(D)V
    .locals 0
    .param p1, "positionRange"    # D

    .line 66
    iput-wide p1, p0, Lcom/jsyn/unitgen/SampleGrainSource;->positionRange:D

    .line 67
    return-void
.end method

.method public setRate(D)V
    .locals 6
    .param p1, "rate"    # D

    .line 42
    iget-object v0, p0, Lcom/jsyn/unitgen/SampleGrainSource;->sample:Lcom/jsyn/data/FloatSample;

    invoke-virtual {v0}, Lcom/jsyn/data/FloatSample;->getFrameRate()D

    move-result-wide v0

    mul-double/2addr v0, p1

    invoke-virtual {p0}, Lcom/jsyn/unitgen/SampleGrainSource;->getFrameRate()D

    move-result-wide v2

    iget v4, p0, Lcom/jsyn/unitgen/SampleGrainSource;->numFramesGuarded:I

    int-to-double v4, v4

    mul-double/2addr v2, v4

    div-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/SampleGrainSource;->phaseIncrement:D

    .line 43
    return-void
.end method

.method public setSample(Lcom/jsyn/data/FloatSample;)V
    .locals 1
    .param p1, "sample"    # Lcom/jsyn/data/FloatSample;

    .line 46
    iput-object p1, p0, Lcom/jsyn/unitgen/SampleGrainSource;->sample:Lcom/jsyn/data/FloatSample;

    .line 47
    invoke-virtual {p1}, Lcom/jsyn/data/FloatSample;->getNumFrames()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/jsyn/unitgen/SampleGrainSource;->numFramesGuarded:I

    .line 48
    return-void
.end method
