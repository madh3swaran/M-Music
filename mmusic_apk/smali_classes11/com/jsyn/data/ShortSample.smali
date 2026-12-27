.class public Lcom/jsyn/data/ShortSample;
.super Lcom/jsyn/data/AudioSample;
.source "ShortSample.java"


# instance fields
.field private buffer:[S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/jsyn/data/AudioSample;-><init>()V

    .line 40
    return-void
.end method

.method public constructor <init>(II)V
    .locals 0
    .param p1, "numFrames"    # I
    .param p2, "channelsPerFrame"    # I

    .line 42
    invoke-direct {p0}, Lcom/jsyn/data/AudioSample;-><init>()V

    .line 43
    invoke-virtual {p0, p1, p2}, Lcom/jsyn/data/ShortSample;->allocate(II)V

    .line 44
    return-void
.end method

.method public constructor <init>([S)V
    .locals 2
    .param p1, "data"    # [S

    .line 48
    array-length v0, p1

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/jsyn/data/ShortSample;-><init>(II)V

    .line 49
    invoke-virtual {p0, p1}, Lcom/jsyn/data/ShortSample;->write([S)V

    .line 50
    return-void
.end method

.method public constructor <init>([SI)V
    .locals 1
    .param p1, "data"    # [S
    .param p2, "channelsPerFrame"    # I

    .line 54
    array-length v0, p1

    div-int/2addr v0, p2

    invoke-direct {p0, v0, p2}, Lcom/jsyn/data/ShortSample;-><init>(II)V

    .line 55
    invoke-virtual {p0, p1}, Lcom/jsyn/data/ShortSample;->write([S)V

    .line 56
    return-void
.end method


# virtual methods
.method public allocate(II)V
    .locals 1
    .param p1, "numFrames"    # I
    .param p2, "channelsPerFrame"    # I

    .line 60
    mul-int v0, p1, p2

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/jsyn/data/ShortSample;->buffer:[S

    .line 61
    iput p1, p0, Lcom/jsyn/data/ShortSample;->numFrames:I

    .line 62
    iput p2, p0, Lcom/jsyn/data/ShortSample;->channelsPerFrame:I

    .line 63
    return-void
.end method

.method public read(I[SII)V
    .locals 3
    .param p1, "startFrame"    # I
    .param p2, "data"    # [S
    .param p3, "startIndex"    # I
    .param p4, "numFrames"    # I

    .line 88
    iget v0, p0, Lcom/jsyn/data/ShortSample;->channelsPerFrame:I

    mul-int/2addr v0, p4

    .line 89
    .local v0, "numSamplesToRead":I
    iget v1, p0, Lcom/jsyn/data/ShortSample;->channelsPerFrame:I

    mul-int/2addr v1, p1

    .line 90
    .local v1, "firstSampleIndexToRead":I
    iget-object v2, p0, Lcom/jsyn/data/ShortSample;->buffer:[S

    invoke-static {v2, v1, p2, p3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 91
    return-void
.end method

.method public read([S)V
    .locals 2
    .param p1, "data"    # [S

    .line 98
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, v0, p1, v0, v1}, Lcom/jsyn/data/ShortSample;->read(I[SII)V

    .line 99
    return-void
.end method

.method public readDouble(I)D
    .locals 2
    .param p1, "index"    # I

    .line 112
    iget-object v0, p0, Lcom/jsyn/data/ShortSample;->buffer:[S

    aget-short v0, v0, p1

    invoke-static {v0}, Lcom/jsyn/engine/SynthesisEngine;->convertShortToDouble(S)D

    move-result-wide v0

    return-wide v0
.end method

.method public readShort(I)S
    .locals 1
    .param p1, "index"    # I

    .line 102
    iget-object v0, p0, Lcom/jsyn/data/ShortSample;->buffer:[S

    aget-short v0, v0, p1

    return v0
.end method

.method public write(I[SII)V
    .locals 3
    .param p1, "startFrame"    # I
    .param p2, "data"    # [S
    .param p3, "startIndex"    # I
    .param p4, "numFrames"    # I

    .line 74
    iget v0, p0, Lcom/jsyn/data/ShortSample;->channelsPerFrame:I

    mul-int/2addr v0, p4

    .line 75
    .local v0, "numSamplesToWrite":I
    iget v1, p0, Lcom/jsyn/data/ShortSample;->channelsPerFrame:I

    mul-int/2addr v1, p1

    .line 76
    .local v1, "firstSampleIndexToWrite":I
    iget-object v2, p0, Lcom/jsyn/data/ShortSample;->buffer:[S

    invoke-static {p2, p3, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 77
    return-void
.end method

.method public write([S)V
    .locals 2
    .param p1, "data"    # [S

    .line 94
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, v0, p1, v0, v1}, Lcom/jsyn/data/ShortSample;->write(I[SII)V

    .line 95
    return-void
.end method

.method public writeDouble(ID)V
    .locals 2
    .param p1, "index"    # I
    .param p2, "value"    # D

    .line 120
    iget-object v0, p0, Lcom/jsyn/data/ShortSample;->buffer:[S

    invoke-static {p2, p3}, Lcom/jsyn/engine/SynthesisEngine;->convertDoubleToShort(D)S

    move-result v1

    aput-short v1, v0, p1

    .line 121
    return-void
.end method

.method public writeShort(IS)V
    .locals 1
    .param p1, "index"    # I
    .param p2, "value"    # S

    .line 106
    iget-object v0, p0, Lcom/jsyn/data/ShortSample;->buffer:[S

    aput-short p2, v0, p1

    .line 107
    return-void
.end method
