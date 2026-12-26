.class public Lcom/jsyn/data/SegmentedEnvelope;
.super Lcom/jsyn/data/SequentialDataCommon;
.source "SegmentedEnvelope.java"


# instance fields
.field private buffer:[D


# direct methods
.method public constructor <init>(I)V
    .locals 0
    .param p1, "maxFrames"    # I

    .line 56
    invoke-direct {p0}, Lcom/jsyn/data/SequentialDataCommon;-><init>()V

    .line 57
    invoke-virtual {p0, p1}, Lcom/jsyn/data/SegmentedEnvelope;->allocate(I)V

    .line 58
    return-void
.end method

.method public constructor <init>([D)V
    .locals 1
    .param p1, "pairs"    # [D

    .line 61
    array-length v0, p1

    div-int/lit8 v0, v0, 0x2

    invoke-direct {p0, v0}, Lcom/jsyn/data/SegmentedEnvelope;-><init>(I)V

    .line 62
    invoke-virtual {p0, p1}, Lcom/jsyn/data/SegmentedEnvelope;->write([D)V

    .line 63
    return-void
.end method


# virtual methods
.method public allocate(I)V
    .locals 1
    .param p1, "maxFrames"    # I

    .line 66
    mul-int/lit8 v0, p1, 0x2

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/jsyn/data/SegmentedEnvelope;->buffer:[D

    .line 67
    iput p1, p0, Lcom/jsyn/data/SegmentedEnvelope;->maxFrames:I

    .line 68
    const/4 v0, 0x0

    iput v0, p0, Lcom/jsyn/data/SegmentedEnvelope;->numFrames:I

    .line 69
    return-void
.end method

.method public getChannelsPerFrame()I
    .locals 1

    .line 123
    const/4 v0, 0x1

    return v0
.end method

.method public getRateScaler(ID)D
    .locals 5
    .param p1, "index"    # I
    .param p2, "synthesisPeriod"    # D

    .line 114
    iget-object v0, p0, Lcom/jsyn/data/SegmentedEnvelope;->buffer:[D

    mul-int/lit8 v1, p1, 0x2

    aget-wide v1, v0, v1

    .line 115
    .local v1, "duration":D
    cmpg-double v0, v1, p2

    if-gez v0, :cond_0

    .line 116
    move-wide v1, p2

    .line 118
    :cond_0
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    div-double/2addr v3, v1

    return-wide v3
.end method

.method public read(I[DII)V
    .locals 4
    .param p1, "startFrame"    # I
    .param p2, "data"    # [D
    .param p3, "startIndex"    # I
    .param p4, "numToRead"    # I

    .line 87
    iget-object v0, p0, Lcom/jsyn/data/SegmentedEnvelope;->buffer:[D

    mul-int/lit8 v1, p1, 0x2

    mul-int/lit8 v2, p3, 0x2

    mul-int/lit8 v3, p4, 0x2

    invoke-static {v0, v1, p2, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 88
    return-void
.end method

.method public read([D)V
    .locals 2
    .param p1, "data"    # [D

    .line 95
    array-length v0, p1

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1, v1, v0}, Lcom/jsyn/data/SegmentedEnvelope;->read(I[DII)V

    .line 96
    return-void
.end method

.method public readDouble(I)D
    .locals 3
    .param p1, "index"    # I

    .line 101
    iget-object v0, p0, Lcom/jsyn/data/SegmentedEnvelope;->buffer:[D

    mul-int/lit8 v1, p1, 0x2

    add-int/lit8 v1, v1, 0x1

    aget-wide v1, v0, v1

    return-wide v1
.end method

.method public write(I[DII)V
    .locals 4
    .param p1, "startFrame"    # I
    .param p2, "data"    # [D
    .param p3, "startIndex"    # I
    .param p4, "numToWrite"    # I

    .line 80
    mul-int/lit8 v0, p3, 0x2

    iget-object v1, p0, Lcom/jsyn/data/SegmentedEnvelope;->buffer:[D

    mul-int/lit8 v2, p1, 0x2

    mul-int/lit8 v3, p4, 0x2

    invoke-static {p2, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 81
    add-int v0, p1, p4

    iget v1, p0, Lcom/jsyn/data/SegmentedEnvelope;->numFrames:I

    if-le v0, v1, :cond_0

    .line 82
    add-int v0, p1, p4

    iput v0, p0, Lcom/jsyn/data/SegmentedEnvelope;->numFrames:I

    .line 84
    :cond_0
    return-void
.end method

.method public write([D)V
    .locals 2
    .param p1, "data"    # [D

    .line 91
    array-length v0, p1

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1, v1, v0}, Lcom/jsyn/data/SegmentedEnvelope;->write(I[DII)V

    .line 92
    return-void
.end method

.method public writeDouble(ID)V
    .locals 2
    .param p1, "index"    # I
    .param p2, "value"    # D

    .line 106
    iget-object v0, p0, Lcom/jsyn/data/SegmentedEnvelope;->buffer:[D

    mul-int/lit8 v1, p1, 0x2

    add-int/lit8 v1, v1, 0x1

    aput-wide p2, v0, v1

    .line 107
    add-int/lit8 v0, p1, 0x1

    iget v1, p0, Lcom/jsyn/data/SegmentedEnvelope;->numFrames:I

    if-le v0, v1, :cond_0

    .line 108
    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Lcom/jsyn/data/SegmentedEnvelope;->numFrames:I

    .line 110
    :cond_0
    return-void
.end method
