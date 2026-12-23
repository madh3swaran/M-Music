.class public Lcom/jsyn/unitgen/FixedRateMonoReader;
.super Lcom/jsyn/unitgen/SequentialDataReader;
.source "FixedRateMonoReader.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Lcom/jsyn/unitgen/SequentialDataReader;-><init>()V

    .line 29
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    invoke-direct {v0}, Lcom/jsyn/ports/UnitOutputPort;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/FixedRateMonoReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FixedRateMonoReader;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 30
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 7
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 35
    iget-object v0, p0, Lcom/jsyn/unitgen/FixedRateMonoReader;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 36
    .local v0, "amplitudes":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/FixedRateMonoReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 38
    .local v1, "outputs":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_2

    .line 39
    iget-object v3, p0, Lcom/jsyn/unitgen/FixedRateMonoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitDataQueuePort;->hasMore()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 40
    iget-object v3, p0, Lcom/jsyn/unitgen/FixedRateMonoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {p0}, Lcom/jsyn/unitgen/FixedRateMonoReader;->getFramePeriod()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/jsyn/ports/UnitDataQueuePort;->readNextMonoDouble(D)D

    move-result-wide v3

    .line 41
    .local v3, "fdata":D
    aget-wide v5, v0, v2

    mul-double/2addr v5, v3

    aput-wide v5, v1, v2

    .line 42
    .end local v3    # "fdata":D
    goto :goto_1

    .line 43
    :cond_0
    const-wide/16 v3, 0x0

    aput-wide v3, v1, v2

    .line 44
    iget-object v3, p0, Lcom/jsyn/unitgen/FixedRateMonoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitDataQueuePort;->testAndClearAutoStop()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 45
    invoke-virtual {p0}, Lcom/jsyn/unitgen/FixedRateMonoReader;->autoStop()V

    .line 48
    :cond_1
    :goto_1
    iget-object v3, p0, Lcom/jsyn/unitgen/FixedRateMonoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitDataQueuePort;->firePendingCallbacks()V

    .line 38
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 50
    .end local v2    # "i":I
    :cond_2
    return-void
.end method
