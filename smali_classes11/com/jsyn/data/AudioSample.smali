.class public abstract Lcom/jsyn/data/AudioSample;
.super Lcom/jsyn/data/SequentialDataCommon;
.source "AudioSample.java"


# instance fields
.field protected channelsPerFrame:I

.field private frameRate:D

.field private markers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/data/SampleMarker;",
            ">;"
        }
    .end annotation
.end field

.field protected numFrames:I

.field private pitch:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Lcom/jsyn/data/SequentialDataCommon;-><init>()V

    .line 28
    const/4 v0, 0x1

    iput v0, p0, Lcom/jsyn/data/AudioSample;->channelsPerFrame:I

    .line 29
    const-wide v0, 0x40e5888000000000L    # 44100.0

    iput-wide v0, p0, Lcom/jsyn/data/AudioSample;->frameRate:D

    return-void
.end method


# virtual methods
.method public addMarker(Lcom/jsyn/data/SampleMarker;)V
    .locals 5
    .param p1, "marker"    # Lcom/jsyn/data/SampleMarker;

    .line 96
    iget-object v0, p0, Lcom/jsyn/data/AudioSample;->markers:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/data/AudioSample;->markers:Ljava/util/ArrayList;

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/jsyn/data/AudioSample;->markers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 99
    .local v0, "idx":I
    const/4 v1, 0x0

    .local v1, "k":I
    :goto_0
    iget-object v2, p0, Lcom/jsyn/data/AudioSample;->markers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 100
    iget-object v2, p0, Lcom/jsyn/data/AudioSample;->markers:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jsyn/data/SampleMarker;

    .line 101
    .local v2, "cue":Lcom/jsyn/data/SampleMarker;
    iget v3, v2, Lcom/jsyn/data/SampleMarker;->position:I

    iget v4, p1, Lcom/jsyn/data/SampleMarker;->position:I

    if-le v3, v4, :cond_1

    .line 102
    move v0, v1

    .line 103
    goto :goto_1

    .line 99
    .end local v2    # "cue":Lcom/jsyn/data/SampleMarker;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 106
    .end local v1    # "k":I
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/jsyn/data/AudioSample;->markers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 107
    return-void
.end method

.method public abstract allocate(II)V
.end method

.method public getChannelsPerFrame()I
    .locals 1

    .line 55
    iget v0, p0, Lcom/jsyn/data/AudioSample;->channelsPerFrame:I

    return v0
.end method

.method public getFrameRate()D
    .locals 2

    .line 41
    iget-wide v0, p0, Lcom/jsyn/data/AudioSample;->frameRate:D

    return-wide v0
.end method

.method public getMarker(I)Lcom/jsyn/data/SampleMarker;
    .locals 1
    .param p1, "index"    # I

    .line 83
    iget-object v0, p0, Lcom/jsyn/data/AudioSample;->markers:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 84
    const/4 v0, 0x0

    return-object v0

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/jsyn/data/AudioSample;->markers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/data/SampleMarker;

    return-object v0
.end method

.method public getMarkerCount()I
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/jsyn/data/AudioSample;->markers:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 77
    const/4 v0, 0x0

    return v0

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/jsyn/data/AudioSample;->markers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getNumFrames()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/jsyn/data/AudioSample;->numFrames:I

    return v0
.end method

.method public getPitch()D
    .locals 2

    .line 72
    iget-wide v0, p0, Lcom/jsyn/data/AudioSample;->pitch:D

    return-wide v0
.end method

.method public getRateScaler(ID)D
    .locals 2
    .param p1, "index"    # I
    .param p2, "synthesisRate"    # D

    .line 37
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0
.end method

.method public setChannelsPerFrame(I)V
    .locals 0
    .param p1, "channelsPerFrame"    # I

    .line 59
    iput p1, p0, Lcom/jsyn/data/AudioSample;->channelsPerFrame:I

    .line 60
    return-void
.end method

.method public setFrameRate(D)V
    .locals 0
    .param p1, "f"    # D

    .line 45
    iput-wide p1, p0, Lcom/jsyn/data/AudioSample;->frameRate:D

    .line 46
    return-void
.end method

.method public setPitch(D)V
    .locals 0
    .param p1, "pitch"    # D

    .line 68
    iput-wide p1, p0, Lcom/jsyn/data/AudioSample;->pitch:D

    .line 69
    return-void
.end method
