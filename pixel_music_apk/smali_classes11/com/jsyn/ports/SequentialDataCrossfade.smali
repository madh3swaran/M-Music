.class Lcom/jsyn/ports/SequentialDataCrossfade;
.super Lcom/jsyn/data/SequentialDataCommon;
.source "SequentialDataCrossfade.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private crossFadeFrames:I

.field private frameScaler:D

.field private source:Lcom/jsyn/data/SequentialData;

.field private sourceStartIndex:I

.field private target:Lcom/jsyn/data/SequentialData;

.field private targetStartIndex:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 52
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/jsyn/data/SequentialDataCommon;-><init>()V

    return-void
.end method


# virtual methods
.method public getChannelsPerFrame()I
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->target:Lcom/jsyn/data/SequentialData;

    invoke-interface {v0}, Lcom/jsyn/data/SequentialData;->getChannelsPerFrame()I

    move-result v0

    return v0
.end method

.method public getRateScaler(ID)D
    .locals 2
    .param p1, "index"    # I
    .param p2, "synthesisRate"    # D

    .line 131
    iget-object v0, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->target:Lcom/jsyn/data/SequentialData;

    invoke-interface {v0, p1, p2, p3}, Lcom/jsyn/data/SequentialData;->getRateScaler(ID)D

    move-result-wide v0

    return-wide v0
.end method

.method public readDouble(I)D
    .locals 7
    .param p1, "index"    # I

    .line 118
    iget-object v0, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->source:Lcom/jsyn/data/SequentialData;

    invoke-interface {v0}, Lcom/jsyn/data/SequentialData;->getChannelsPerFrame()I

    move-result v0

    div-int v0, p1, v0

    .line 119
    .local v0, "frame":I
    iget v1, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->crossFadeFrames:I

    if-ge v0, v1, :cond_0

    .line 120
    int-to-double v1, v0

    iget-wide v3, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->frameScaler:D

    mul-double/2addr v1, v3

    .line 121
    .local v1, "factor":D
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v1

    iget-object v5, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->source:Lcom/jsyn/data/SequentialData;

    iget v6, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->sourceStartIndex:I

    add-int/2addr v6, p1

    invoke-interface {v5, v6}, Lcom/jsyn/data/SequentialData;->readDouble(I)D

    move-result-wide v5

    mul-double/2addr v3, v5

    .line 122
    .local v3, "value":D
    iget-object v5, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->target:Lcom/jsyn/data/SequentialData;

    iget v6, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->targetStartIndex:I

    add-int/2addr v6, p1

    invoke-interface {v5, v6}, Lcom/jsyn/data/SequentialData;->readDouble(I)D

    move-result-wide v5

    mul-double/2addr v5, v1

    add-double/2addr v3, v5

    .line 123
    return-wide v3

    .line 125
    .end local v1    # "factor":D
    .end local v3    # "value":D
    :cond_0
    iget-object v1, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->target:Lcom/jsyn/data/SequentialData;

    iget v2, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->targetStartIndex:I

    add-int/2addr v2, p1

    invoke-interface {v1, v2}, Lcom/jsyn/data/SequentialData;->readDouble(I)D

    move-result-wide v1

    return-wide v1
.end method

.method public setup(Lcom/jsyn/data/SequentialData;IILcom/jsyn/data/SequentialData;II)V
    .locals 4
    .param p1, "source"    # Lcom/jsyn/data/SequentialData;
    .param p2, "sourceStartFrame"    # I
    .param p3, "crossFadeFrames"    # I
    .param p4, "target"    # Lcom/jsyn/data/SequentialData;
    .param p5, "targetStartFrame"    # I
    .param p6, "numFrames"    # I

    .line 74
    add-int v0, p2, p3

    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getNumFrames()I

    move-result v1

    if-gt v0, v1, :cond_4

    .line 75
    add-int v0, p5, p6

    invoke-interface {p4}, Lcom/jsyn/data/SequentialData;->getNumFrames()I

    move-result v1

    if-gt v0, v1, :cond_3

    .line 86
    instance-of v0, p1, Lcom/jsyn/ports/SequentialDataCrossfade;

    if-eqz v0, :cond_0

    .line 87
    move-object v0, p1

    check-cast v0, Lcom/jsyn/ports/SequentialDataCrossfade;

    .line 90
    .local v0, "crossfade":Lcom/jsyn/ports/SequentialDataCrossfade;
    iget v1, v0, Lcom/jsyn/ports/SequentialDataCrossfade;->crossFadeFrames:I

    if-lt p2, v1, :cond_0

    .line 91
    iget-object p1, v0, Lcom/jsyn/ports/SequentialDataCrossfade;->target:Lcom/jsyn/data/SequentialData;

    .line 92
    iget v1, v0, Lcom/jsyn/ports/SequentialDataCrossfade;->targetStartIndex:I

    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getChannelsPerFrame()I

    move-result v2

    div-int/2addr v1, v2

    add-int/2addr p2, v1

    .line 96
    .end local v0    # "crossfade":Lcom/jsyn/ports/SequentialDataCrossfade;
    :cond_0
    instance-of v0, p4, Lcom/jsyn/ports/SequentialDataCrossfade;

    if-eqz v0, :cond_1

    .line 97
    move-object v0, p4

    check-cast v0, Lcom/jsyn/ports/SequentialDataCrossfade;

    .line 98
    .restart local v0    # "crossfade":Lcom/jsyn/ports/SequentialDataCrossfade;
    iget-object p4, v0, Lcom/jsyn/ports/SequentialDataCrossfade;->target:Lcom/jsyn/data/SequentialData;

    .line 99
    iget v1, v0, Lcom/jsyn/ports/SequentialDataCrossfade;->targetStartIndex:I

    invoke-interface {p4}, Lcom/jsyn/data/SequentialData;->getChannelsPerFrame()I

    move-result v2

    div-int/2addr v1, v2

    add-int/2addr p5, v1

    .line 102
    .end local v0    # "crossfade":Lcom/jsyn/ports/SequentialDataCrossfade;
    :cond_1
    iput-object p1, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->source:Lcom/jsyn/data/SequentialData;

    .line 103
    iput-object p4, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->target:Lcom/jsyn/data/SequentialData;

    .line 104
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getChannelsPerFrame()I

    move-result v0

    mul-int/2addr v0, p2

    iput v0, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->sourceStartIndex:I

    .line 105
    iput p3, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->crossFadeFrames:I

    .line 106
    invoke-interface {p4}, Lcom/jsyn/data/SequentialData;->getChannelsPerFrame()I

    move-result v0

    mul-int/2addr v0, p5

    iput v0, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->targetStartIndex:I

    .line 108
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    if-nez p3, :cond_2

    goto :goto_0

    :cond_2
    int-to-double v2, p3

    div-double/2addr v0, v2

    :goto_0
    iput-wide v0, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->frameScaler:D

    .line 109
    iput p6, p0, Lcom/jsyn/ports/SequentialDataCrossfade;->numFrames:I

    .line 110
    return-void

    .line 75
    :cond_3
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 74
    :cond_4
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public writeDouble(ID)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "value"    # D

    .line 114
    return-void
.end method
