.class Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;
.super Ljava/lang/Object;
.source "MultiChannelScopeProbeUnit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/scope/MultiChannelScopeProbeUnit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SignalBuffer"
.end annotation


# instance fields
.field buffers:[[F

.field private framesCaptured:I

.field private triggerIndex:I

.field private writeCursor:I


# direct methods
.method constructor <init>(I)V
    .locals 3
    .param p1, "numChannels"    # I

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-array v0, p1, [[F

    iput-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->buffers:[[F

    .line 64
    const/4 v0, 0x0

    .local v0, "j":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 65
    iget-object v1, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->buffers:[[F

    const/16 v2, 0x1000

    new-array v2, v2, [F

    aput-object v2, v1, v0

    .line 64
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 67
    .end local v0    # "j":I
    :cond_0
    return-void
.end method

.method private convertExternalToInternalIndex(I)I
    .locals 2
    .param p1, "externalIndex"    # I

    .line 102
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->framesCaptured:I

    const/16 v1, 0x1000

    if-ge v0, v1, :cond_0

    .line 103
    return p1

    .line 105
    :cond_0
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->writeCursor:I

    add-int/2addr v0, p1

    and-int/lit16 v0, v0, 0xfff

    return v0
.end method

.method private convertInternalToExternalIndex(I)I
    .locals 2
    .param p1, "internalIndex"    # I

    .line 94
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->framesCaptured:I

    const/16 v1, 0x1000

    if-ge v0, v1, :cond_0

    .line 95
    return p1

    .line 97
    :cond_0
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->writeCursor:I

    sub-int v0, p1, v0

    and-int/lit16 v0, v0, 0xfff

    return v0
.end method


# virtual methods
.method public bumpCursor()V
    .locals 2

    .line 84
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->writeCursor:I

    add-int/lit8 v0, v0, 0x1

    and-int/lit16 v0, v0, 0xfff

    iput v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->writeCursor:I

    .line 85
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->writeCursor:I

    const/16 v1, 0x1000

    if-lt v0, v1, :cond_0

    .line 86
    const/4 v0, 0x0

    iput v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->writeCursor:I

    .line 88
    :cond_0
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->framesCaptured:I

    if-ge v0, v1, :cond_1

    .line 89
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->framesCaptured:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->framesCaptured:I

    .line 91
    :cond_1
    return-void
.end method

.method public getFramesCaptured()I
    .locals 1

    .line 114
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->framesCaptured:I

    return v0
.end method

.method public getSample(II)F
    .locals 2
    .param p1, "bufferIndex"    # I
    .param p2, "sampleIndex"    # I

    .line 118
    invoke-direct {p0, p2}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->convertExternalToInternalIndex(I)I

    move-result v0

    .line 119
    .local v0, "index":I
    iget-object v1, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->buffers:[[F

    aget-object v1, v1, p1

    aget v1, v1, v0

    return v1
.end method

.method public getTriggerIndex()I
    .locals 1

    .line 110
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->triggerIndex:I

    invoke-direct {p0, v0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->convertInternalToExternalIndex(I)I

    move-result v0

    return v0
.end method

.method public markTrigger()V
    .locals 1

    .line 80
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->writeCursor:I

    iput v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->triggerIndex:I

    .line 81
    return-void
.end method

.method reset()V
    .locals 1

    .line 70
    const/4 v0, 0x0

    iput v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->writeCursor:I

    .line 71
    iput v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->triggerIndex:I

    .line 72
    iput v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->framesCaptured:I

    .line 73
    return-void
.end method

.method public saveChannelValue(IF)V
    .locals 2
    .param p1, "j"    # I
    .param p2, "value"    # F

    .line 76
    iget-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->buffers:[[F

    aget-object v0, v0, p1

    iget v1, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->writeCursor:I

    aput p2, v0, v1

    .line 77
    return-void
.end method
