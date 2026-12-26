.class public Lcom/jsyn/unitgen/VariableRateStereoReader;
.super Lcom/jsyn/unitgen/VariableRateDataReader;
.source "VariableRateStereoReader.java"


# instance fields
.field private baseIncrement:D

.field private current0:D

.field private current1:D

.field private phase:D

.field private ranout:Z

.field private source0:D

.field private source1:D

.field private starved:Z

.field private target0:D

.field private target1:D


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 39
    invoke-direct {p0}, Lcom/jsyn/unitgen/VariableRateDataReader;-><init>()V

    .line 40
    iget-object v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitDataQueuePort;->setNumChannels(I)V

    .line 41
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v2, "Output"

    invoke-direct {v0, v1, v2}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/VariableRateStereoReader;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 42
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->starved:Z

    .line 43
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->baseIncrement:D

    .line 44
    return-void
.end method

.method private advanceToNextFrame()D
    .locals 5

    .line 94
    iget-object v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitDataQueuePort;->firePendingCallbacks()V

    .line 95
    iget-object v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitDataQueuePort;->hasMore()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 96
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->starved:Z

    .line 98
    iget-object v2, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {p0}, Lcom/jsyn/unitgen/VariableRateStereoReader;->getFramePeriod()D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/jsyn/ports/UnitDataQueuePort;->beginFrame(D)V

    .line 99
    iget-object v2, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v2, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->readCurrentChannelDouble(I)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->target0:D

    .line 100
    iget-object v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitDataQueuePort;->readCurrentChannelDouble(I)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->target1:D

    .line 101
    iget-object v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitDataQueuePort;->endFrame()V

    .line 104
    iget-object v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine;->getFramePeriod()D

    move-result-wide v0

    iget-object v2, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitDataQueuePort;->getNormalizedRate()D

    move-result-wide v2

    mul-double/2addr v0, v2

    return-wide v0

    .line 106
    :cond_0
    iput-boolean v1, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->starved:Z

    .line 107
    iput-boolean v1, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->ranout:Z

    .line 108
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->phase:D

    .line 109
    return-wide v0
.end method


# virtual methods
.method public generate(II)V
    .locals 12
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 48
    iget-object v0, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 49
    .local v0, "amplitudes":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->rate:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 50
    .local v1, "rates":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v2

    .line 51
    .local v2, "output0s":[D
    iget-object v4, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v4

    .line 53
    .local v4, "output1s":[D
    move v5, p1

    .local v5, "i":I
    :goto_0
    if-ge v5, p2, :cond_3

    .line 56
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->phase:D

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    cmpl-double v6, v6, v8

    if-ltz v6, :cond_0

    .line 57
    :goto_1
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->phase:D

    cmpl-double v6, v6, v8

    if-ltz v6, :cond_2

    .line 58
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->target0:D

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->source0:D

    .line 59
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->target1:D

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->source1:D

    .line 60
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->phase:D

    sub-double/2addr v6, v8

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->phase:D

    .line 61
    invoke-direct {p0}, Lcom/jsyn/unitgen/VariableRateStereoReader;->advanceToNextFrame()D

    move-result-wide v6

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->baseIncrement:D

    goto :goto_1

    .line 63
    :cond_0
    if-nez v5, :cond_2

    iget-boolean v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->starved:Z

    if-nez v6, :cond_1

    iget-object v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v6}, Lcom/jsyn/ports/UnitDataQueuePort;->isTargetValid()Z

    move-result v6

    if-nez v6, :cond_2

    .line 65
    :cond_1
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->current0:D

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->target0:D

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->source0:D

    .line 66
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->current1:D

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->target1:D

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->source1:D

    .line 67
    const-wide/16 v6, 0x0

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->phase:D

    .line 68
    invoke-direct {p0}, Lcom/jsyn/unitgen/VariableRateStereoReader;->advanceToNextFrame()D

    move-result-wide v6

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->baseIncrement:D

    .line 72
    :cond_2
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->target0:D

    iget-wide v8, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->source0:D

    sub-double/2addr v6, v8

    iget-wide v8, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->phase:D

    mul-double/2addr v6, v8

    iget-wide v8, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->source0:D

    add-double/2addr v6, v8

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->current0:D

    .line 73
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->current0:D

    aget-wide v8, v0, v5

    mul-double/2addr v6, v8

    aput-wide v6, v2, v5

    .line 74
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->target1:D

    iget-wide v8, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->source1:D

    sub-double/2addr v6, v8

    iget-wide v8, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->phase:D

    mul-double/2addr v6, v8

    iget-wide v8, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->source1:D

    add-double/2addr v6, v8

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->current1:D

    .line 75
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->current1:D

    aget-wide v8, v0, v5

    mul-double/2addr v6, v8

    aput-wide v6, v4, v5

    .line 77
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->baseIncrement:D

    aget-wide v8, v1, v5

    mul-double/2addr v6, v8

    .line 78
    .local v6, "phaseIncrement":D
    iget-wide v8, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->phase:D

    invoke-virtual {p0, v6, v7}, Lcom/jsyn/unitgen/VariableRateStereoReader;->limitPhaseIncrement(D)D

    move-result-wide v10

    add-double/2addr v8, v10

    iput-wide v8, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->phase:D

    .line 53
    .end local v6    # "phaseIncrement":D
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 81
    .end local v5    # "i":I
    :cond_3
    iget-boolean v5, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->ranout:Z

    if-eqz v5, :cond_4

    .line 82
    iput-boolean v3, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->ranout:Z

    .line 83
    iget-object v3, p0, Lcom/jsyn/unitgen/VariableRateStereoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitDataQueuePort;->testAndClearAutoStop()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 84
    invoke-virtual {p0}, Lcom/jsyn/unitgen/VariableRateStereoReader;->autoStop()V

    .line 87
    :cond_4
    return-void
.end method

.method public limitPhaseIncrement(D)D
    .locals 0
    .param p1, "phaseIncrement"    # D

    .line 90
    return-wide p1
.end method
