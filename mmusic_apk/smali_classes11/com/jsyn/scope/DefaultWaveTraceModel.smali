.class public Lcom/jsyn/scope/DefaultWaveTraceModel;
.super Ljava/lang/Object;
.source "DefaultWaveTraceModel.java"

# interfaces
.implements Lcom/jsyn/scope/WaveTraceModel;


# instance fields
.field private audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

.field private bufferIndex:I


# direct methods
.method public constructor <init>(Lcom/jsyn/scope/AudioScopeModel;I)V
    .locals 0
    .param p1, "audioScopeModel"    # Lcom/jsyn/scope/AudioScopeModel;
    .param p2, "bufferIndex"    # I

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/jsyn/scope/DefaultWaveTraceModel;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    .line 25
    iput p2, p0, Lcom/jsyn/scope/DefaultWaveTraceModel;->bufferIndex:I

    .line 26
    return-void
.end method


# virtual methods
.method public getSample(I)D
    .locals 2
    .param p1, "i"    # I

    .line 30
    iget-object v0, p0, Lcom/jsyn/scope/DefaultWaveTraceModel;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    iget v1, p0, Lcom/jsyn/scope/DefaultWaveTraceModel;->bufferIndex:I

    invoke-virtual {v0, v1, p1}, Lcom/jsyn/scope/AudioScopeModel;->getSample(II)D

    move-result-wide v0

    return-wide v0
.end method

.method public getSize()I
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/jsyn/scope/DefaultWaveTraceModel;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    invoke-virtual {v0}, Lcom/jsyn/scope/AudioScopeModel;->getFramesCaptured()I

    move-result v0

    return v0
.end method

.method public getStartIndex()I
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/jsyn/scope/DefaultWaveTraceModel;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    invoke-virtual {v0}, Lcom/jsyn/scope/AudioScopeModel;->getStartIndex()I

    move-result v0

    return v0
.end method

.method public getVisibleSize()I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/jsyn/scope/DefaultWaveTraceModel;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    invoke-virtual {v0}, Lcom/jsyn/scope/AudioScopeModel;->getVisibleSize()I

    move-result v0

    return v0
.end method
