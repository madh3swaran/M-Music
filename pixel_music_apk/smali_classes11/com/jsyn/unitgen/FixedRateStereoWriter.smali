.class public Lcom/jsyn/unitgen/FixedRateStereoWriter;
.super Lcom/jsyn/unitgen/SequentialDataWriter;
.source "FixedRateStereoWriter.java"


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 32
    invoke-direct {p0}, Lcom/jsyn/unitgen/SequentialDataWriter;-><init>()V

    .line 33
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    const/4 v2, 0x2

    invoke-direct {v0, v2, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FixedRateStereoWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FixedRateStereoWriter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 34
    iget-object v0, p0, Lcom/jsyn/unitgen/FixedRateStereoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v0, v2}, Lcom/jsyn/ports/UnitDataQueuePort;->setNumChannels(I)V

    .line 35
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 8
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 39
    iget-object v0, p0, Lcom/jsyn/unitgen/FixedRateStereoWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v0

    .line 40
    .local v0, "input0s":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/FixedRateStereoWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v2

    .line 42
    .local v2, "input1s":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_2

    .line 43
    iget-object v5, p0, Lcom/jsyn/unitgen/FixedRateStereoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitDataQueuePort;->hasMore()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 44
    iget-object v5, p0, Lcom/jsyn/unitgen/FixedRateStereoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {p0}, Lcom/jsyn/unitgen/FixedRateStereoWriter;->getFramePeriod()D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Lcom/jsyn/ports/UnitDataQueuePort;->beginFrame(D)V

    .line 45
    aget-wide v5, v0, v4

    .line 46
    .local v5, "value":D
    iget-object v7, p0, Lcom/jsyn/unitgen/FixedRateStereoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v7, v1, v5, v6}, Lcom/jsyn/ports/UnitDataQueuePort;->writeCurrentChannelDouble(ID)V

    .line 47
    aget-wide v5, v2, v4

    .line 48
    iget-object v7, p0, Lcom/jsyn/unitgen/FixedRateStereoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v7, v3, v5, v6}, Lcom/jsyn/ports/UnitDataQueuePort;->writeCurrentChannelDouble(ID)V

    .line 49
    iget-object v7, p0, Lcom/jsyn/unitgen/FixedRateStereoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v7}, Lcom/jsyn/ports/UnitDataQueuePort;->endFrame()V

    .line 50
    .end local v5    # "value":D
    goto :goto_1

    .line 51
    :cond_0
    iget-object v5, p0, Lcom/jsyn/unitgen/FixedRateStereoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitDataQueuePort;->testAndClearAutoStop()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 52
    invoke-virtual {p0}, Lcom/jsyn/unitgen/FixedRateStereoWriter;->autoStop()V

    .line 55
    :cond_1
    :goto_1
    iget-object v5, p0, Lcom/jsyn/unitgen/FixedRateStereoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitDataQueuePort;->firePendingCallbacks()V

    .line 42
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 58
    .end local v4    # "i":I
    :cond_2
    return-void
.end method
