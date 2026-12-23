.class public Lcom/jsyn/unitgen/FixedRateMonoWriter;
.super Lcom/jsyn/unitgen/SequentialDataWriter;
.source "FixedRateMonoWriter.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Lcom/jsyn/unitgen/SequentialDataWriter;-><init>()V

    .line 33
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FixedRateMonoWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FixedRateMonoWriter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 34
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 5
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 38
    iget-object v0, p0, Lcom/jsyn/unitgen/FixedRateMonoWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 40
    .local v0, "inputs":[D
    move v1, p1

    .local v1, "i":I
    :goto_0
    if-ge v1, p2, :cond_2

    .line 41
    iget-object v2, p0, Lcom/jsyn/unitgen/FixedRateMonoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitDataQueuePort;->hasMore()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 42
    aget-wide v2, v0, v1

    .line 43
    .local v2, "value":D
    iget-object v4, p0, Lcom/jsyn/unitgen/FixedRateMonoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v4, v2, v3}, Lcom/jsyn/ports/UnitDataQueuePort;->writeNextDouble(D)V

    .line 44
    .end local v2    # "value":D
    goto :goto_1

    .line 45
    :cond_0
    iget-object v2, p0, Lcom/jsyn/unitgen/FixedRateMonoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitDataQueuePort;->testAndClearAutoStop()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 46
    invoke-virtual {p0}, Lcom/jsyn/unitgen/FixedRateMonoWriter;->autoStop()V

    .line 49
    :cond_1
    :goto_1
    iget-object v2, p0, Lcom/jsyn/unitgen/FixedRateMonoWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitDataQueuePort;->firePendingCallbacks()V

    .line 40
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 52
    .end local v1    # "i":I
    :cond_2
    return-void
.end method
