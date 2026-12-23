.class public Lcom/jsyn/unitgen/VariableRateMonoReader;
.super Lcom/jsyn/unitgen/VariableRateDataReader;
.source "VariableRateMonoReader.java"


# instance fields
.field private baseIncrement:D

.field private current:D

.field private phase:D

.field private ranout:Z

.field private source:D

.field private starved:Z

.field private target:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 48
    invoke-direct {p0}, Lcom/jsyn/unitgen/VariableRateDataReader;-><init>()V

    .line 49
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/VariableRateMonoReader;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 50
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->starved:Z

    .line 51
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->baseIncrement:D

    .line 52
    return-void
.end method

.method private advanceToNextFrame()D
    .locals 4

    .line 100
    iget-object v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitDataQueuePort;->firePendingCallbacks()V

    .line 101
    iget-object v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitDataQueuePort;->hasMore()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->starved:Z

    .line 103
    iget-object v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {p0}, Lcom/jsyn/unitgen/VariableRateMonoReader;->getFramePeriod()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitDataQueuePort;->readNextMonoDouble(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->target:D

    .line 106
    invoke-virtual {p0}, Lcom/jsyn/unitgen/VariableRateMonoReader;->getFramePeriod()D

    move-result-wide v0

    iget-object v2, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitDataQueuePort;->getNormalizedRate()D

    move-result-wide v2

    mul-double/2addr v0, v2

    return-wide v0

    .line 108
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->starved:Z

    .line 109
    iput-boolean v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->ranout:Z

    .line 110
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->phase:D

    .line 111
    return-wide v0
.end method


# virtual methods
.method public generate(II)V
    .locals 10
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 56
    iget-object v0, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 57
    .local v0, "amplitudes":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->rate:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 58
    .local v1, "rates":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 60
    .local v2, "outputs":[D
    move v3, p1

    .local v3, "i":I
    :goto_0
    if-ge v3, p2, :cond_3

    .line 63
    iget-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->phase:D

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, v4, v6

    if-ltz v4, :cond_0

    .line 64
    :goto_1
    iget-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->phase:D

    cmpl-double v4, v4, v6

    if-ltz v4, :cond_2

    .line 65
    iget-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->target:D

    iput-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->source:D

    .line 66
    iget-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->phase:D

    sub-double/2addr v4, v6

    iput-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->phase:D

    .line 67
    invoke-direct {p0}, Lcom/jsyn/unitgen/VariableRateMonoReader;->advanceToNextFrame()D

    move-result-wide v4

    iput-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->baseIncrement:D

    goto :goto_1

    .line 69
    :cond_0
    if-nez v3, :cond_2

    iget-boolean v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->starved:Z

    if-nez v4, :cond_1

    iget-object v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitDataQueuePort;->isTargetValid()Z

    move-result v4

    if-nez v4, :cond_2

    .line 72
    :cond_1
    iget-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->current:D

    iput-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->target:D

    iput-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->source:D

    .line 73
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->phase:D

    .line 74
    invoke-direct {p0}, Lcom/jsyn/unitgen/VariableRateMonoReader;->advanceToNextFrame()D

    move-result-wide v4

    iput-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->baseIncrement:D

    .line 78
    :cond_2
    iget-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->target:D

    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->source:D

    sub-double/2addr v4, v6

    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->phase:D

    mul-double/2addr v4, v6

    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->source:D

    add-double/2addr v4, v6

    iput-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->current:D

    .line 79
    iget-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->current:D

    aget-wide v6, v0, v3

    mul-double/2addr v4, v6

    aput-wide v4, v2, v3

    .line 81
    iget-wide v4, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->baseIncrement:D

    aget-wide v6, v1, v3

    mul-double/2addr v4, v6

    .line 82
    .local v4, "phaseIncrement":D
    iget-wide v6, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->phase:D

    invoke-virtual {p0, v4, v5}, Lcom/jsyn/unitgen/VariableRateMonoReader;->limitPhaseIncrement(D)D

    move-result-wide v8

    add-double/2addr v6, v8

    iput-wide v6, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->phase:D

    .line 60
    .end local v4    # "phaseIncrement":D
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 85
    .end local v3    # "i":I
    :cond_3
    iget-boolean v3, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->ranout:Z

    if-eqz v3, :cond_4

    .line 86
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->ranout:Z

    .line 87
    iget-object v3, p0, Lcom/jsyn/unitgen/VariableRateMonoReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitDataQueuePort;->testAndClearAutoStop()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 88
    invoke-virtual {p0}, Lcom/jsyn/unitgen/VariableRateMonoReader;->autoStop()V

    .line 91
    :cond_4
    return-void
.end method

.method public limitPhaseIncrement(D)D
    .locals 0
    .param p1, "phaseIncrement"    # D

    .line 94
    return-wide p1
.end method
