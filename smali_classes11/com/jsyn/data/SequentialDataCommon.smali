.class public abstract Lcom/jsyn/data/SequentialDataCommon;
.super Ljava/lang/Object;
.source "SequentialDataCommon.java"

# interfaces
.implements Lcom/jsyn/data/SequentialData;


# instance fields
.field protected maxFrames:I

.field protected numFrames:I

.field private releaseBegin:I

.field private releaseEnd:I

.field private sustainBegin:I

.field private sustainEnd:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const/4 v0, -0x1

    iput v0, p0, Lcom/jsyn/data/SequentialDataCommon;->sustainBegin:I

    .line 28
    iput v0, p0, Lcom/jsyn/data/SequentialDataCommon;->sustainEnd:I

    .line 29
    iput v0, p0, Lcom/jsyn/data/SequentialDataCommon;->releaseBegin:I

    .line 30
    iput v0, p0, Lcom/jsyn/data/SequentialDataCommon;->releaseEnd:I

    return-void
.end method


# virtual methods
.method public abstract getChannelsPerFrame()I
.end method

.method public getMaxFrames()I
    .locals 1

    .line 48
    iget v0, p0, Lcom/jsyn/data/SequentialDataCommon;->maxFrames:I

    return v0
.end method

.method public getNumFrames()I
    .locals 1

    .line 63
    iget v0, p0, Lcom/jsyn/data/SequentialDataCommon;->numFrames:I

    return v0
.end method

.method public abstract getRateScaler(ID)D
.end method

.method public getReleaseBegin()I
    .locals 1

    .line 80
    iget v0, p0, Lcom/jsyn/data/SequentialDataCommon;->releaseBegin:I

    return v0
.end method

.method public getReleaseEnd()I
    .locals 1

    .line 85
    iget v0, p0, Lcom/jsyn/data/SequentialDataCommon;->releaseEnd:I

    return v0
.end method

.method public getSustainBegin()I
    .locals 1

    .line 70
    iget v0, p0, Lcom/jsyn/data/SequentialDataCommon;->sustainBegin:I

    return v0
.end method

.method public getSustainEnd()I
    .locals 1

    .line 75
    iget v0, p0, Lcom/jsyn/data/SequentialDataCommon;->sustainEnd:I

    return v0
.end method

.method public abstract readDouble(I)D
.end method

.method public setNumFrames(I)V
    .locals 1
    .param p1, "numFrames"    # I

    .line 56
    iget v0, p0, Lcom/jsyn/data/SequentialDataCommon;->maxFrames:I

    if-le p1, v0, :cond_0

    .line 57
    iget p1, p0, Lcom/jsyn/data/SequentialDataCommon;->maxFrames:I

    .line 58
    :cond_0
    iput p1, p0, Lcom/jsyn/data/SequentialDataCommon;->numFrames:I

    .line 59
    return-void
.end method

.method public setReleaseBegin(I)V
    .locals 0
    .param p1, "releaseBegin"    # I

    .line 122
    iput p1, p0, Lcom/jsyn/data/SequentialDataCommon;->releaseBegin:I

    .line 123
    return-void
.end method

.method public setReleaseEnd(I)V
    .locals 0
    .param p1, "releaseEnd"    # I

    .line 133
    iput p1, p0, Lcom/jsyn/data/SequentialDataCommon;->releaseEnd:I

    .line 134
    return-void
.end method

.method public setSustainBegin(I)V
    .locals 0
    .param p1, "sustainBegin"    # I

    .line 102
    iput p1, p0, Lcom/jsyn/data/SequentialDataCommon;->sustainBegin:I

    .line 103
    return-void
.end method

.method public setSustainEnd(I)V
    .locals 0
    .param p1, "sustainEnd"    # I

    .line 112
    iput p1, p0, Lcom/jsyn/data/SequentialDataCommon;->sustainEnd:I

    .line 113
    return-void
.end method

.method public abstract writeDouble(ID)V
.end method
