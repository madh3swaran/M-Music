.class public Lcom/jsyn/unitgen/FixedRateStereoReader;
.super Lcom/jsyn/unitgen/SequentialDataReader;
.source "FixedRateStereoReader.java"


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 27
    invoke-direct {p0}, Lcom/jsyn/unitgen/SequentialDataReader;-><init>()V

    .line 28
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    const/4 v2, 0x2

    invoke-direct {v0, v2, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FixedRateStereoReader;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 29
    iget-object v0, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v0, v2}, Lcom/jsyn/ports/UnitDataQueuePort;->setNumChannels(I)V

    .line 30
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 12
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 34
    iget-object v0, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 35
    .local v0, "amplitudes":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v1

    .line 36
    .local v1, "output0s":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v3

    .line 38
    .local v3, "output1s":[D
    move v5, p1

    .local v5, "i":I
    :goto_0
    if-ge v5, p2, :cond_2

    .line 39
    iget-object v6, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v6}, Lcom/jsyn/ports/UnitDataQueuePort;->hasMore()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 40
    iget-object v6, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {p0}, Lcom/jsyn/unitgen/FixedRateStereoReader;->getFramePeriod()D

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Lcom/jsyn/ports/UnitDataQueuePort;->beginFrame(D)V

    .line 41
    iget-object v6, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v6, v2}, Lcom/jsyn/ports/UnitDataQueuePort;->readCurrentChannelDouble(I)D

    move-result-wide v6

    .line 43
    .local v6, "fdata":D
    aget-wide v8, v0, v5

    .line 44
    .local v8, "amp":D
    mul-double v10, v6, v8

    aput-wide v10, v1, v5

    .line 45
    iget-object v10, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v10, v4}, Lcom/jsyn/ports/UnitDataQueuePort;->readCurrentChannelDouble(I)D

    move-result-wide v6

    .line 47
    mul-double v10, v6, v8

    aput-wide v10, v3, v5

    .line 48
    iget-object v10, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v10}, Lcom/jsyn/ports/UnitDataQueuePort;->endFrame()V

    .line 49
    .end local v6    # "fdata":D
    .end local v8    # "amp":D
    goto :goto_1

    .line 50
    :cond_0
    const-wide/16 v6, 0x0

    aput-wide v6, v1, v5

    .line 51
    aput-wide v6, v3, v5

    .line 52
    iget-object v6, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v6}, Lcom/jsyn/ports/UnitDataQueuePort;->testAndClearAutoStop()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 53
    invoke-virtual {p0}, Lcom/jsyn/unitgen/FixedRateStereoReader;->autoStop()V

    .line 56
    :cond_1
    :goto_1
    iget-object v6, p0, Lcom/jsyn/unitgen/FixedRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v6}, Lcom/jsyn/ports/UnitDataQueuePort;->firePendingCallbacks()V

    .line 38
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 58
    .end local v5    # "i":I
    :cond_2
    return-void
.end method
