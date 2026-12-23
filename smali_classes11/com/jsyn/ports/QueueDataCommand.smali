.class public abstract Lcom/jsyn/ports/QueueDataCommand;
.super Lcom/jsyn/ports/QueueDataEvent;
.source "QueueDataCommand.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# static fields
.field private static final serialVersionUID:J = -0x1072f0d76bfed570L


# instance fields
.field private callback:Lcom/jsyn/ports/UnitDataQueueCallback;

.field protected crossfadeData:Lcom/jsyn/ports/SequentialDataCrossfade;

.field protected currentData:Lcom/jsyn/data/SequentialData;


# direct methods
.method public constructor <init>(Lcom/jsyn/ports/UnitDataQueuePort;Lcom/jsyn/data/SequentialData;II)V
    .locals 3
    .param p1, "port"    # Lcom/jsyn/ports/UnitDataQueuePort;
    .param p2, "sequentialData"    # Lcom/jsyn/data/SequentialData;
    .param p3, "startFrame"    # I
    .param p4, "numFrames"    # I

    .line 76
    invoke-direct {p0, p1}, Lcom/jsyn/ports/QueueDataEvent;-><init>(Ljava/lang/Object;)V

    .line 78
    add-int v0, p3, p4

    invoke-interface {p2}, Lcom/jsyn/data/SequentialData;->getNumFrames()I

    move-result v1

    if-gt v0, v1, :cond_1

    .line 80
    if-ltz p3, :cond_0

    .line 83
    iput-object p2, p0, Lcom/jsyn/ports/QueueDataCommand;->sequentialData:Lcom/jsyn/data/SequentialData;

    .line 84
    iput-object p2, p0, Lcom/jsyn/ports/QueueDataCommand;->currentData:Lcom/jsyn/data/SequentialData;

    .line 85
    new-instance v0, Lcom/jsyn/ports/SequentialDataCrossfade;

    invoke-direct {v0}, Lcom/jsyn/ports/SequentialDataCrossfade;-><init>()V

    iput-object v0, p0, Lcom/jsyn/ports/QueueDataCommand;->crossfadeData:Lcom/jsyn/ports/SequentialDataCrossfade;

    .line 86
    iput p3, p0, Lcom/jsyn/ports/QueueDataCommand;->startFrame:I

    .line 87
    iput p4, p0, Lcom/jsyn/ports/QueueDataCommand;->numFrames:I

    .line 88
    return-void

    .line 81
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tried to queue before start of data, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 79
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tried to queue past end of data, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int v2, p3, p4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getCallback()Lcom/jsyn/ports/UnitDataQueueCallback;
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/jsyn/ports/QueueDataCommand;->callback:Lcom/jsyn/ports/UnitDataQueueCallback;

    return-object v0
.end method

.method public getCrossfadeData()Lcom/jsyn/ports/SequentialDataCrossfade;
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/jsyn/ports/QueueDataCommand;->crossfadeData:Lcom/jsyn/ports/SequentialDataCrossfade;

    return-object v0
.end method

.method public getCurrentData()Lcom/jsyn/data/SequentialData;
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/jsyn/ports/QueueDataCommand;->currentData:Lcom/jsyn/data/SequentialData;

    return-object v0
.end method

.method public abstract run()V
.end method

.method public setAutoStop(Z)V
    .locals 0
    .param p1, "autoStop"    # Z

    .line 145
    iput-boolean p1, p0, Lcom/jsyn/ports/QueueDataCommand;->autoStop:Z

    .line 146
    return-void
.end method

.method public setCallback(Lcom/jsyn/ports/UnitDataQueueCallback;)V
    .locals 0
    .param p1, "callback"    # Lcom/jsyn/ports/UnitDataQueueCallback;

    .line 120
    iput-object p1, p0, Lcom/jsyn/ports/QueueDataCommand;->callback:Lcom/jsyn/ports/UnitDataQueueCallback;

    .line 121
    return-void
.end method

.method public setCrossFadeIn(I)V
    .locals 0
    .param p1, "size"    # I

    .line 167
    iput p1, p0, Lcom/jsyn/ports/QueueDataCommand;->crossFadeIn:I

    .line 168
    return-void
.end method

.method public setCrossfadeData(Lcom/jsyn/ports/SequentialDataCrossfade;)V
    .locals 0
    .param p1, "crossfadeData"    # Lcom/jsyn/ports/SequentialDataCrossfade;

    .line 128
    iput-object p1, p0, Lcom/jsyn/ports/QueueDataCommand;->crossfadeData:Lcom/jsyn/ports/SequentialDataCrossfade;

    .line 129
    return-void
.end method

.method public setCurrentData(Lcom/jsyn/data/SequentialData;)V
    .locals 0
    .param p1, "currentData"    # Lcom/jsyn/data/SequentialData;

    .line 136
    iput-object p1, p0, Lcom/jsyn/ports/QueueDataCommand;->currentData:Lcom/jsyn/data/SequentialData;

    .line 137
    return-void
.end method

.method public setImmediate(Z)V
    .locals 0
    .param p1, "immediate"    # Z

    .line 112
    iput-boolean p1, p0, Lcom/jsyn/ports/QueueDataCommand;->immediate:Z

    .line 113
    return-void
.end method

.method public setNumLoops(I)V
    .locals 0
    .param p1, "numLoops"    # I

    .line 156
    iput p1, p0, Lcom/jsyn/ports/QueueDataCommand;->numLoops:I

    .line 157
    return-void
.end method

.method public setSkipIfOthers(Z)V
    .locals 0
    .param p1, "skipIfOthers"    # Z

    .line 100
    iput-boolean p1, p0, Lcom/jsyn/ports/QueueDataCommand;->skipIfOthers:Z

    .line 101
    return-void
.end method
