.class public Lcom/jsyn/data/FloatSample;
.super Lcom/jsyn/data/AudioSample;
.source "FloatSample.java"

# interfaces
.implements Lcom/jsyn/data/Function;


# instance fields
.field private buffer:[F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/jsyn/data/AudioSample;-><init>()V

    .line 40
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "numFrames"    # I

    .line 44
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/jsyn/data/FloatSample;-><init>(II)V

    .line 45
    return-void
.end method

.method public constructor <init>(II)V
    .locals 0
    .param p1, "numFrames"    # I
    .param p2, "channelsPerFrame"    # I

    .line 66
    invoke-direct {p0}, Lcom/jsyn/data/AudioSample;-><init>()V

    .line 67
    invoke-virtual {p0, p1, p2}, Lcom/jsyn/data/FloatSample;->allocate(II)V

    .line 68
    return-void
.end method

.method public constructor <init>([F)V
    .locals 2
    .param p1, "data"    # [F

    .line 49
    array-length v0, p1

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/jsyn/data/FloatSample;-><init>(II)V

    .line 50
    invoke-virtual {p0, p1}, Lcom/jsyn/data/FloatSample;->write([F)V

    .line 51
    return-void
.end method

.method public constructor <init>([FI)V
    .locals 1
    .param p1, "data"    # [F
    .param p2, "channelsPerFrame"    # I

    .line 55
    array-length v0, p1

    div-int/2addr v0, p2

    invoke-direct {p0, v0, p2}, Lcom/jsyn/data/FloatSample;-><init>(II)V

    .line 56
    invoke-virtual {p0, p1}, Lcom/jsyn/data/FloatSample;->write([F)V

    .line 57
    return-void
.end method


# virtual methods
.method public allocate(II)V
    .locals 1
    .param p1, "numFrames"    # I
    .param p2, "channelsPerFrame"    # I

    .line 79
    mul-int v0, p1, p2

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jsyn/data/FloatSample;->buffer:[F

    .line 80
    iput p1, p0, Lcom/jsyn/data/FloatSample;->numFrames:I

    .line 81
    iput p2, p0, Lcom/jsyn/data/FloatSample;->channelsPerFrame:I

    .line 82
    return-void
.end method

.method public evaluate(D)D
    .locals 6
    .param p1, "input"    # D

    .line 157
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    add-double v2, p1, v0

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v2, v4

    .line 159
    .local v2, "normalizedInput":D
    const-wide/16 v4, 0x0

    cmpg-double v4, v2, v4

    if-gez v4, :cond_0

    const-wide/16 v2, 0x0

    goto :goto_0

    .line 160
    :cond_0
    cmpl-double v0, v2, v0

    if-lez v0, :cond_1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 161
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/jsyn/data/FloatSample;->getNumFrames()I

    move-result v0

    int-to-double v0, v0

    const-wide v4, 0x3ff028f5c28f5c29L    # 1.01

    sub-double/2addr v0, v4

    mul-double/2addr v0, v2

    .line 162
    .local v0, "fractionalIndex":D
    invoke-virtual {p0, v0, v1}, Lcom/jsyn/data/FloatSample;->interpolate(D)D

    move-result-wide v4

    return-wide v4
.end method

.method public interpolate(D)D
    .locals 6
    .param p1, "fractionalIndex"    # D

    .line 143
    double-to-int v0, p1

    .line 144
    .local v0, "index":I
    int-to-double v1, v0

    sub-double v1, p1, v1

    double-to-float v1, v1

    .line 145
    .local v1, "phase":F
    iget-object v2, p0, Lcom/jsyn/data/FloatSample;->buffer:[F

    aget v2, v2, v0

    .line 146
    .local v2, "source":F
    iget-object v3, p0, Lcom/jsyn/data/FloatSample;->buffer:[F

    add-int/lit8 v4, v0, 0x1

    aget v3, v3, v4

    .line 147
    .local v3, "target":F
    sub-float v4, v3, v2

    mul-float/2addr v4, v1

    add-float/2addr v4, v2

    float-to-double v4, v4

    return-wide v4
.end method

.method public read(I[FII)V
    .locals 3
    .param p1, "startFrame"    # I
    .param p2, "data"    # [F
    .param p3, "startIndex"    # I
    .param p4, "numFrames"    # I

    .line 107
    iget v0, p0, Lcom/jsyn/data/FloatSample;->channelsPerFrame:I

    mul-int/2addr v0, p4

    .line 108
    .local v0, "numSamplesToRead":I
    iget v1, p0, Lcom/jsyn/data/FloatSample;->channelsPerFrame:I

    mul-int/2addr v1, p1

    .line 109
    .local v1, "firstSampleIndexToRead":I
    iget-object v2, p0, Lcom/jsyn/data/FloatSample;->buffer:[F

    invoke-static {v2, v1, p2, p3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 110
    return-void
.end method

.method public read([F)V
    .locals 2
    .param p1, "data"    # [F

    .line 123
    array-length v0, p1

    invoke-virtual {p0}, Lcom/jsyn/data/FloatSample;->getChannelsPerFrame()I

    move-result v1

    div-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1, v1, v0}, Lcom/jsyn/data/FloatSample;->read(I[FII)V

    .line 124
    return-void
.end method

.method public readDouble(I)D
    .locals 2
    .param p1, "index"    # I

    .line 128
    iget-object v0, p0, Lcom/jsyn/data/FloatSample;->buffer:[F

    aget v0, v0, p1

    float-to-double v0, v0

    return-wide v0
.end method

.method public write(I[FII)V
    .locals 3
    .param p1, "startFrame"    # I
    .param p2, "data"    # [F
    .param p3, "startIndex"    # I
    .param p4, "numFrames"    # I

    .line 93
    iget v0, p0, Lcom/jsyn/data/FloatSample;->channelsPerFrame:I

    mul-int/2addr v0, p4

    .line 94
    .local v0, "numSamplesToWrite":I
    iget v1, p0, Lcom/jsyn/data/FloatSample;->channelsPerFrame:I

    mul-int/2addr v1, p1

    .line 95
    .local v1, "firstSampleIndexToWrite":I
    iget-object v2, p0, Lcom/jsyn/data/FloatSample;->buffer:[F

    invoke-static {p2, p3, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 96
    return-void
.end method

.method public write([F)V
    .locals 2
    .param p1, "data"    # [F

    .line 119
    array-length v0, p1

    invoke-virtual {p0}, Lcom/jsyn/data/FloatSample;->getChannelsPerFrame()I

    move-result v1

    div-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1, v1, v0}, Lcom/jsyn/data/FloatSample;->write(I[FII)V

    .line 120
    return-void
.end method

.method public writeDouble(ID)V
    .locals 2
    .param p1, "index"    # I
    .param p2, "value"    # D

    .line 133
    iget-object v0, p0, Lcom/jsyn/data/FloatSample;->buffer:[F

    double-to-float v1, p2

    aput v1, v0, p1

    .line 134
    return-void
.end method
