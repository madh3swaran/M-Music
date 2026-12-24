.class public Lcom/jsyn/ports/UnitDataQueuePort;
.super Lcom/jsyn/ports/UnitPort;
.source "UnitDataQueuePort.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/ports/UnitDataQueuePort$ClearQueueCommand;,
        Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;
    }
.end annotation


# static fields
.field public static final LOOP_IF_LAST:I = -0x1


# instance fields
.field private autoStopPending:Z

.field private final blocks:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;",
            ">;"
        }
    .end annotation
.end field

.field private currentBlock:Lcom/jsyn/ports/QueueDataCommand;

.field private finishingBlock:Lcom/jsyn/ports/QueueDataCommand;

.field private frameIndex:I

.field private framesMoved:J

.field private loopingBlock:Lcom/jsyn/ports/QueueDataCommand;

.field private normalizedRate:D

.field private numChannels:I

.field private targetValid:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 45
    invoke-direct {p0, p1}, Lcom/jsyn/ports/UnitPort;-><init>(Ljava/lang/String;)V

    .line 32
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->blocks:Ljava/util/LinkedList;

    .line 35
    const/4 v0, 0x1

    iput v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->numChannels:I

    .line 46
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/ports/UnitDataQueuePort;)Ljava/util/LinkedList;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/ports/UnitDataQueuePort;

    .line 31
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->blocks:Ljava/util/LinkedList;

    return-object v0
.end method

.method static synthetic access$100(Lcom/jsyn/ports/UnitDataQueuePort;)Lcom/jsyn/ports/QueueDataCommand;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/ports/UnitDataQueuePort;

    .line 31
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    return-object v0
.end method

.method static synthetic access$200(Lcom/jsyn/ports/UnitDataQueuePort;)I
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/ports/UnitDataQueuePort;

    .line 31
    iget v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    return v0
.end method

.method private advanceFrameIndex()V
    .locals 6

    .line 178
    iget v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    .line 179
    iget-wide v2, p0, Lcom/jsyn/ports/UnitDataQueuePort;->framesMoved:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/jsyn/ports/UnitDataQueuePort;->framesMoved:J

    .line 181
    iget v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    iget-object v2, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v2}, Lcom/jsyn/ports/QueueDataCommand;->getStartFrame()I

    move-result v2

    iget-object v3, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v3}, Lcom/jsyn/ports/QueueDataCommand;->getNumFrames()I

    move-result v3

    add-int/2addr v2, v3

    if-lt v0, v2, :cond_3

    .line 183
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iget v0, v0, Lcom/jsyn/ports/QueueDataCommand;->loopsLeft:I

    if-lez v0, :cond_0

    .line 184
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iget v2, v0, Lcom/jsyn/ports/QueueDataCommand;->loopsLeft:I

    sub-int/2addr v2, v1

    iput v2, v0, Lcom/jsyn/ports/QueueDataCommand;->loopsLeft:I

    .line 185
    invoke-direct {p0}, Lcom/jsyn/ports/UnitDataQueuePort;->loopToStart()V

    goto :goto_0

    .line 188
    :cond_0
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->blocks:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iget v0, v0, Lcom/jsyn/ports/QueueDataCommand;->loopsLeft:I

    if-gez v0, :cond_1

    .line 189
    invoke-direct {p0}, Lcom/jsyn/ports/UnitDataQueuePort;->loopToStart()V

    goto :goto_0

    .line 193
    :cond_1
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v0}, Lcom/jsyn/ports/QueueDataCommand;->isAutoStop()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 194
    iput-boolean v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->autoStopPending:Z

    .line 196
    :cond_2
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iput-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->finishingBlock:Lcom/jsyn/ports/QueueDataCommand;

    .line 197
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->setCurrentBlock(Lcom/jsyn/ports/QueueDataCommand;)V

    .line 201
    :cond_3
    :goto_0
    return-void
.end method

.method private checkBlock()V
    .locals 3

    .line 165
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    if-nez v0, :cond_1

    .line 166
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->blocks:Ljava/util/LinkedList;

    monitor-enter v0

    .line 167
    :try_start_0
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->blocks:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {p0, v1}, Lcom/jsyn/ports/UnitDataQueuePort;->setCurrentBlock(Lcom/jsyn/ports/QueueDataCommand;)V

    .line 168
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v1}, Lcom/jsyn/ports/QueueDataCommand;->getStartFrame()I

    move-result v1

    iput v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    .line 169
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iget-object v2, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v2}, Lcom/jsyn/ports/QueueDataCommand;->getNumLoops()I

    move-result v2

    iput v2, v1, Lcom/jsyn/ports/QueueDataCommand;->loopsLeft:I

    .line 170
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v1}, Lcom/jsyn/ports/QueueDataCommand;->getCallback()Lcom/jsyn/ports/UnitDataQueueCallback;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 171
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v1}, Lcom/jsyn/ports/QueueDataCommand;->getCallback()Lcom/jsyn/ports/UnitDataQueueCallback;

    move-result-object v1

    iget-object v2, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-interface {v1, v2}, Lcom/jsyn/ports/UnitDataQueueCallback;->started(Lcom/jsyn/ports/QueueDataEvent;)V

    .line 173
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 175
    :cond_1
    :goto_0
    return-void
.end method

.method private loopToStart()V
    .locals 3

    .line 204
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v0}, Lcom/jsyn/ports/QueueDataCommand;->getCrossFadeIn()I

    move-result v0

    if-lez v0, :cond_0

    .line 205
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iget v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    iget-object v2, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {p0, v0, v1, v2}, Lcom/jsyn/ports/UnitDataQueuePort;->setupCrossFade(Lcom/jsyn/ports/QueueDataCommand;ILcom/jsyn/ports/QueueDataCommand;)V

    .line 207
    :cond_0
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v0}, Lcom/jsyn/ports/QueueDataCommand;->getStartFrame()I

    move-result v0

    iput v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    .line 208
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iput-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->loopingBlock:Lcom/jsyn/ports/QueueDataCommand;

    .line 209
    return-void
.end method


# virtual methods
.method protected addQueuedBlock(Lcom/jsyn/ports/QueueDataEvent;)V
    .locals 2
    .param p1, "block"    # Lcom/jsyn/ports/QueueDataEvent;

    .line 242
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->blocks:Ljava/util/LinkedList;

    move-object v1, p1

    check-cast v1, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 243
    return-void
.end method

.method public beginFrame(D)V
    .locals 2
    .param p1, "synthesisPeriod"    # D

    .line 224
    invoke-direct {p0}, Lcom/jsyn/ports/UnitDataQueuePort;->checkBlock()V

    .line 225
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iget-object v0, v0, Lcom/jsyn/ports/QueueDataCommand;->currentData:Lcom/jsyn/data/SequentialData;

    iget v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    invoke-interface {v0, v1, p1, p2}, Lcom/jsyn/data/SequentialData;->getRateScaler(ID)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->normalizedRate:D

    .line 226
    return-void
.end method

.method public clear()V
    .locals 1

    .line 435
    new-instance v0, Lcom/jsyn/ports/UnitDataQueuePort$ClearQueueCommand;

    invoke-direct {v0, p0}, Lcom/jsyn/ports/UnitDataQueuePort$ClearQueueCommand;-><init>(Lcom/jsyn/ports/UnitDataQueuePort;)V

    .line 436
    .local v0, "command":Lcom/softsynth/shared/time/ScheduledCommand;
    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 437
    return-void
.end method

.method public clear(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 430
    new-instance v0, Lcom/jsyn/ports/UnitDataQueuePort$ClearQueueCommand;

    invoke-direct {v0, p0}, Lcom/jsyn/ports/UnitDataQueuePort$ClearQueueCommand;-><init>(Lcom/jsyn/ports/UnitDataQueuePort;)V

    .line 431
    .local v0, "command":Lcom/softsynth/shared/time/ScheduledCommand;
    invoke-virtual {p0, p1, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 432
    return-void
.end method

.method protected clearQueue()V
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->blocks:Ljava/util/LinkedList;

    monitor-enter v0

    .line 248
    :try_start_0
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->blocks:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 249
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/jsyn/ports/UnitDataQueuePort;->setCurrentBlock(Lcom/jsyn/ports/QueueDataCommand;)V

    .line 250
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->targetValid:Z

    .line 251
    iput-boolean v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->autoStopPending:Z

    .line 252
    monitor-exit v0

    .line 253
    return-void

    .line 252
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public createQueueDataCommand(Lcom/jsyn/data/SequentialData;)Lcom/jsyn/ports/QueueDataCommand;
    .locals 2
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;

    .line 117
    const/4 v0, 0x0

    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getNumFrames()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/ports/UnitDataQueuePort;->createQueueDataCommand(Lcom/jsyn/data/SequentialData;II)Lcom/jsyn/ports/QueueDataCommand;

    move-result-object v0

    return-object v0
.end method

.method public createQueueDataCommand(Lcom/jsyn/data/SequentialData;II)Lcom/jsyn/ports/QueueDataCommand;
    .locals 3
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "startFrame"    # I
    .param p3, "numFrames"    # I

    .line 122
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getChannelsPerFrame()I

    move-result v0

    iget v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->numChannels:I

    if-ne v0, v1, :cond_0

    .line 127
    new-instance v0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;-><init>(Lcom/jsyn/ports/UnitDataQueuePort;Lcom/jsyn/data/SequentialData;II)V

    return-object v0

    .line 123
    :cond_0
    new-instance v0, Lcom/jsyn/exceptions/ChannelMismatchException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Tried to queue "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 124
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getChannelsPerFrame()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " channel data to a "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/jsyn/ports/UnitDataQueuePort;->numChannels:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " channel port."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/jsyn/exceptions/ChannelMismatchException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public endFrame()V
    .locals 1

    .line 229
    invoke-direct {p0}, Lcom/jsyn/ports/UnitDataQueuePort;->advanceFrameIndex()V

    .line 230
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->targetValid:Z

    .line 231
    return-void
.end method

.method public firePendingCallbacks()V
    .locals 3

    .line 145
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->loopingBlock:Lcom/jsyn/ports/QueueDataCommand;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 146
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->loopingBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v0}, Lcom/jsyn/ports/QueueDataCommand;->getCallback()Lcom/jsyn/ports/UnitDataQueueCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 147
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->loopingBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v0}, Lcom/jsyn/ports/QueueDataCommand;->getCallback()Lcom/jsyn/ports/UnitDataQueueCallback;

    move-result-object v0

    iget-object v2, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-interface {v0, v2}, Lcom/jsyn/ports/UnitDataQueueCallback;->looped(Lcom/jsyn/ports/QueueDataEvent;)V

    .line 149
    :cond_0
    iput-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->loopingBlock:Lcom/jsyn/ports/QueueDataCommand;

    .line 151
    :cond_1
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->finishingBlock:Lcom/jsyn/ports/QueueDataCommand;

    if-eqz v0, :cond_3

    .line 152
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->finishingBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v0}, Lcom/jsyn/ports/QueueDataCommand;->getCallback()Lcom/jsyn/ports/UnitDataQueueCallback;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 153
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->finishingBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-virtual {v0}, Lcom/jsyn/ports/QueueDataCommand;->getCallback()Lcom/jsyn/ports/UnitDataQueueCallback;

    move-result-object v0

    iget-object v2, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    invoke-interface {v0, v2}, Lcom/jsyn/ports/UnitDataQueueCallback;->finished(Lcom/jsyn/ports/QueueDataEvent;)V

    .line 156
    :cond_2
    iput-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->finishingBlock:Lcom/jsyn/ports/QueueDataCommand;

    .line 158
    :cond_3
    return-void
.end method

.method public getEndBlock()Lcom/jsyn/ports/QueueDataCommand;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->blocks:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 132
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->blocks:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/ports/QueueDataCommand;

    return-object v0

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    if-eqz v0, :cond_1

    .line 134
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    return-object v0

    .line 136
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFrameCount()J
    .locals 2

    .line 446
    iget-wide v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->framesMoved:J

    return-wide v0
.end method

.method public getNormalizedRate()D
    .locals 2

    .line 212
    iget-wide v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->normalizedRate:D

    return-wide v0
.end method

.method public getNumChannels()I
    .locals 1

    .line 464
    iget v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->numChannels:I

    return v0
.end method

.method public hasMore()Z
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->blocks:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isTargetValid()Z
    .locals 1

    .line 456
    iget-boolean v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->targetValid:Z

    return v0
.end method

.method public queue(Lcom/jsyn/data/SequentialData;)V
    .locals 2
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;

    .line 337
    const/4 v0, 0x0

    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getNumFrames()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/ports/UnitDataQueuePort;->queue(Lcom/jsyn/data/SequentialData;II)V

    .line 338
    return-void
.end method

.method public queue(Lcom/jsyn/data/SequentialData;II)V
    .locals 1
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "startFrame"    # I
    .param p3, "numFrames"    # I

    .line 327
    invoke-virtual {p0, p1, p2, p3}, Lcom/jsyn/ports/UnitDataQueuePort;->createQueueDataCommand(Lcom/jsyn/data/SequentialData;II)Lcom/jsyn/ports/QueueDataCommand;

    move-result-object v0

    .line 328
    .local v0, "command":Lcom/jsyn/ports/QueueDataCommand;
    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 329
    return-void
.end method

.method public queue(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "startFrame"    # I
    .param p3, "numFrames"    # I
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 265
    invoke-virtual {p0, p1, p2, p3}, Lcom/jsyn/ports/UnitDataQueuePort;->createQueueDataCommand(Lcom/jsyn/data/SequentialData;II)Lcom/jsyn/ports/QueueDataCommand;

    move-result-object v0

    .line 266
    .local v0, "command":Lcom/jsyn/ports/QueueDataCommand;
    invoke-virtual {p0, p4, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 267
    return-void
.end method

.method public queueImmediate(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V
    .locals 2
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "startFrame"    # I
    .param p3, "numFrames"    # I
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 274
    invoke-virtual {p0, p1, p2, p3}, Lcom/jsyn/ports/UnitDataQueuePort;->createQueueDataCommand(Lcom/jsyn/data/SequentialData;II)Lcom/jsyn/ports/QueueDataCommand;

    move-result-object v0

    .line 275
    .local v0, "command":Lcom/jsyn/ports/QueueDataCommand;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/QueueDataCommand;->setImmediate(Z)V

    .line 276
    invoke-virtual {p0, p4, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 277
    return-void
.end method

.method public queueLoop(Lcom/jsyn/data/SequentialData;)V
    .locals 2
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;

    .line 297
    const/4 v0, 0x0

    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getNumFrames()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/ports/UnitDataQueuePort;->queueLoop(Lcom/jsyn/data/SequentialData;II)V

    .line 298
    return-void
.end method

.method public queueLoop(Lcom/jsyn/data/SequentialData;II)V
    .locals 1
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "startFrame"    # I
    .param p3, "numFrames"    # I

    .line 302
    const/4 v0, -0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->queueLoop(Lcom/jsyn/data/SequentialData;III)V

    .line 303
    return-void
.end method

.method public queueLoop(Lcom/jsyn/data/SequentialData;III)V
    .locals 1
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "startFrame"    # I
    .param p3, "numFrames"    # I
    .param p4, "numLoops"    # I

    .line 309
    invoke-virtual {p0, p1, p2, p3}, Lcom/jsyn/ports/UnitDataQueuePort;->createQueueDataCommand(Lcom/jsyn/data/SequentialData;II)Lcom/jsyn/ports/QueueDataCommand;

    move-result-object v0

    .line 310
    .local v0, "command":Lcom/jsyn/ports/QueueDataCommand;
    invoke-virtual {v0, p4}, Lcom/jsyn/ports/QueueDataCommand;->setNumLoops(I)V

    .line 311
    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 312
    return-void
.end method

.method public queueLoop(Lcom/jsyn/data/SequentialData;IIILcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "startFrame"    # I
    .param p3, "numFrames"    # I
    .param p4, "numLoops"    # I
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 290
    invoke-virtual {p0, p1, p2, p3}, Lcom/jsyn/ports/UnitDataQueuePort;->createQueueDataCommand(Lcom/jsyn/data/SequentialData;II)Lcom/jsyn/ports/QueueDataCommand;

    move-result-object v0

    .line 291
    .local v0, "command":Lcom/jsyn/ports/QueueDataCommand;
    invoke-virtual {v0, p4}, Lcom/jsyn/ports/QueueDataCommand;->setNumLoops(I)V

    .line 292
    invoke-virtual {p0, p5, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 293
    return-void
.end method

.method public queueLoop(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V
    .locals 6
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "startFrame"    # I
    .param p3, "numFrames"    # I
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 282
    const/4 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/jsyn/ports/UnitDataQueuePort;->queueLoop(Lcom/jsyn/data/SequentialData;IIILcom/softsynth/shared/time/TimeStamp;)V

    .line 283
    return-void
.end method

.method public queueOff(Lcom/jsyn/data/SequentialData;)V
    .locals 1
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;

    .line 347
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->queueOff(Lcom/jsyn/data/SequentialData;Z)V

    .line 348
    return-void
.end method

.method public queueOff(Lcom/jsyn/data/SequentialData;Z)V
    .locals 1
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "ifStop"    # Z

    .line 352
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitDataQueuePort;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->queueOff(Lcom/jsyn/data/SequentialData;ZLcom/softsynth/shared/time/TimeStamp;)V

    .line 353
    return-void
.end method

.method public queueOff(Lcom/jsyn/data/SequentialData;ZLcom/softsynth/shared/time/TimeStamp;)V
    .locals 4
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "ifStop"    # Z
    .param p3, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 397
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainBegin()I

    move-result v0

    if-ltz v0, :cond_4

    .line 399
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseEnd()I

    move-result v0

    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseBegin()I

    move-result v1

    sub-int/2addr v0, v1

    .line 400
    .local v0, "relSize":I
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseBegin()I

    move-result v1

    if-gez v1, :cond_2

    .line 401
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainEnd()I

    move-result v1

    .line 402
    .local v1, "susEnd":I
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getNumFrames()I

    move-result v2

    sub-int/2addr v2, v1

    .line 404
    .local v2, "size":I
    if-gtz v2, :cond_0

    .line 407
    const/4 v2, 0x1

    .line 408
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getNumFrames()I

    move-result v3

    add-int/lit8 v1, v3, -0x1

    .line 410
    :cond_0
    if-eqz p2, :cond_1

    .line 411
    invoke-virtual {p0, p1, v1, v2, p3}, Lcom/jsyn/ports/UnitDataQueuePort;->queueStop(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    goto :goto_0

    .line 413
    :cond_1
    invoke-virtual {p0, p1, v1, v2, p3}, Lcom/jsyn/ports/UnitDataQueuePort;->queue(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    .line 415
    .end local v1    # "susEnd":I
    .end local v2    # "size":I
    :goto_0
    goto :goto_1

    :cond_2
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseBegin()I

    move-result v1

    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainEnd()I

    move-result v2

    if-le v1, v2, :cond_3

    .line 417
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainEnd()I

    move-result v1

    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseEnd()I

    move-result v2

    .line 418
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainEnd()I

    move-result v3

    sub-int/2addr v2, v3

    .line 417
    invoke-virtual {p0, p1, v1, v2, p3}, Lcom/jsyn/ports/UnitDataQueuePort;->queue(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    .line 419
    if-lez v0, :cond_4

    .line 420
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseBegin()I

    move-result v1

    invoke-virtual {p0, p1, v1, v0, p3}, Lcom/jsyn/ports/UnitDataQueuePort;->queueLoop(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    goto :goto_1

    .line 421
    :cond_3
    if-lez v0, :cond_4

    .line 423
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseBegin()I

    move-result v1

    invoke-virtual {p0, p1, v1, v0, p3}, Lcom/jsyn/ports/UnitDataQueuePort;->queueLoop(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    .line 427
    .end local v0    # "relSize":I
    :cond_4
    :goto_1
    return-void
.end method

.method public queueOn(Lcom/jsyn/data/SequentialData;)V
    .locals 1
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;

    .line 342
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitDataQueuePort;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->queueOn(Lcom/jsyn/data/SequentialData;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 343
    return-void
.end method

.method public queueOn(Lcom/jsyn/data/SequentialData;Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 4
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 361
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainBegin()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_1

    .line 363
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseBegin()I

    move-result v0

    if-gez v0, :cond_0

    .line 365
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getNumFrames()I

    move-result v0

    invoke-virtual {p0, p1, v1, v0, p2}, Lcom/jsyn/ports/UnitDataQueuePort;->queueImmediate(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    goto :goto_0

    .line 367
    :cond_0
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseEnd()I

    move-result v0

    invoke-virtual {p0, p1, v1, v0, p2}, Lcom/jsyn/ports/UnitDataQueuePort;->queueImmediate(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    .line 368
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseEnd()I

    move-result v0

    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseBegin()I

    move-result v1

    sub-int/2addr v0, v1

    .line 369
    .local v0, "size":I
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getReleaseBegin()I

    move-result v1

    invoke-virtual {p0, p1, v1, v0, p2}, Lcom/jsyn/ports/UnitDataQueuePort;->queueLoop(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    .line 370
    .end local v0    # "size":I
    goto :goto_0

    .line 373
    :cond_1
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainEnd()I

    move-result v0

    if-lez v0, :cond_3

    .line 374
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainBegin()I

    move-result v0

    .line 375
    .local v0, "frontSize":I
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainEnd()I

    move-result v2

    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainBegin()I

    move-result v3

    sub-int/2addr v2, v3

    .line 377
    .local v2, "loopSize":I
    if-lez v0, :cond_2

    .line 378
    invoke-virtual {p0, p1, v1, v0, p2}, Lcom/jsyn/ports/UnitDataQueuePort;->queueImmediate(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    .line 380
    :cond_2
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainEnd()I

    move-result v1

    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainBegin()I

    move-result v3

    sub-int/2addr v1, v3

    .line 381
    .end local v2    # "loopSize":I
    .local v1, "loopSize":I
    if-lez v1, :cond_3

    .line 382
    invoke-interface {p1}, Lcom/jsyn/data/SequentialData;->getSustainBegin()I

    move-result v2

    invoke-virtual {p0, p1, v2, v1, p2}, Lcom/jsyn/ports/UnitDataQueuePort;->queueLoop(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    .line 387
    .end local v0    # "frontSize":I
    .end local v1    # "loopSize":I
    :cond_3
    :goto_0
    return-void
.end method

.method public queueStop(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V
    .locals 2
    .param p1, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p2, "startFrame"    # I
    .param p3, "numFrames"    # I
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 320
    invoke-virtual {p0, p1, p2, p3}, Lcom/jsyn/ports/UnitDataQueuePort;->createQueueDataCommand(Lcom/jsyn/data/SequentialData;II)Lcom/jsyn/ports/QueueDataCommand;

    move-result-object v0

    .line 321
    .local v0, "command":Lcom/jsyn/ports/QueueDataCommand;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/QueueDataCommand;->setAutoStop(Z)V

    .line 322
    invoke-virtual {p0, p4, v0}, Lcom/jsyn/ports/UnitDataQueuePort;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 323
    return-void
.end method

.method public readCurrentChannelDouble(I)D
    .locals 3
    .param p1, "channelIndex"    # I

    .line 216
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iget-object v0, v0, Lcom/jsyn/ports/QueueDataCommand;->currentData:Lcom/jsyn/data/SequentialData;

    iget v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    iget v2, p0, Lcom/jsyn/ports/UnitDataQueuePort;->numChannels:I

    mul-int/2addr v1, v2

    add-int/2addr v1, p1

    invoke-interface {v0, v1}, Lcom/jsyn/data/SequentialData;->readDouble(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public readNextMonoDouble(D)D
    .locals 2
    .param p1, "synthesisPeriod"    # D

    .line 234
    invoke-virtual {p0, p1, p2}, Lcom/jsyn/ports/UnitDataQueuePort;->beginFrame(D)V

    .line 235
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iget-object v0, v0, Lcom/jsyn/ports/QueueDataCommand;->currentData:Lcom/jsyn/data/SequentialData;

    iget v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    invoke-interface {v0, v1}, Lcom/jsyn/data/SequentialData;->readDouble(I)D

    move-result-wide v0

    .line 236
    .local v0, "value":D
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitDataQueuePort;->endFrame()V

    .line 237
    return-wide v0
.end method

.method public setCurrentBlock(Lcom/jsyn/ports/QueueDataCommand;)V
    .locals 0
    .param p1, "currentBlock"    # Lcom/jsyn/ports/QueueDataCommand;

    .line 141
    iput-object p1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    .line 142
    return-void
.end method

.method public setNumChannels(I)V
    .locals 0
    .param p1, "numChannels"    # I

    .line 460
    iput p1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->numChannels:I

    .line 461
    return-void
.end method

.method protected setupCrossFade(Lcom/jsyn/ports/QueueDataCommand;ILcom/jsyn/ports/QueueDataCommand;)V
    .locals 12
    .param p1, "sourceCommand"    # Lcom/jsyn/ports/QueueDataCommand;
    .param p2, "sourceStartIndex"    # I
    .param p3, "targetCommand"    # Lcom/jsyn/ports/QueueDataCommand;

    .line 98
    invoke-virtual {p3}, Lcom/jsyn/ports/QueueDataCommand;->getCrossFadeIn()I

    move-result v0

    .line 99
    .local v0, "crossFrames":I
    invoke-virtual {p1}, Lcom/jsyn/ports/QueueDataCommand;->getCurrentData()Lcom/jsyn/data/SequentialData;

    move-result-object v8

    .line 100
    .local v8, "sourceData":Lcom/jsyn/data/SequentialData;
    invoke-virtual {p3}, Lcom/jsyn/ports/QueueDataCommand;->getCurrentData()Lcom/jsyn/data/SequentialData;

    move-result-object v9

    .line 101
    .local v9, "targetData":Lcom/jsyn/data/SequentialData;
    invoke-interface {v8}, Lcom/jsyn/data/SequentialData;->getNumFrames()I

    move-result v1

    sub-int v10, v1, p2

    .line 103
    .local v10, "remainingSource":I
    if-le v0, v10, :cond_0

    .line 104
    move v0, v10

    .line 105
    :cond_0
    if-lez v0, :cond_1

    .line 108
    invoke-interface {v9}, Lcom/jsyn/data/SequentialData;->getNumFrames()I

    move-result v1

    invoke-virtual {p3}, Lcom/jsyn/ports/QueueDataCommand;->getStartFrame()I

    move-result v2

    sub-int v11, v1, v2

    .line 109
    .local v11, "remainingTarget":I
    iget-object v1, p3, Lcom/jsyn/ports/QueueDataCommand;->crossfadeData:Lcom/jsyn/ports/SequentialDataCrossfade;

    .line 110
    invoke-virtual {p3}, Lcom/jsyn/ports/QueueDataCommand;->getStartFrame()I

    move-result v6

    .line 109
    move-object v2, v8

    move v3, p2

    move v4, v0

    move-object v5, v9

    move v7, v11

    invoke-virtual/range {v1 .. v7}, Lcom/jsyn/ports/SequentialDataCrossfade;->setup(Lcom/jsyn/data/SequentialData;IILcom/jsyn/data/SequentialData;II)V

    .line 111
    iget-object v1, p3, Lcom/jsyn/ports/QueueDataCommand;->crossfadeData:Lcom/jsyn/ports/SequentialDataCrossfade;

    iput-object v1, p3, Lcom/jsyn/ports/QueueDataCommand;->currentData:Lcom/jsyn/data/SequentialData;

    .line 112
    const/4 v1, 0x0

    iput v1, p3, Lcom/jsyn/ports/QueueDataCommand;->startFrame:I

    .line 114
    .end local v11    # "remainingTarget":I
    :cond_1
    return-void
.end method

.method public testAndClearAutoStop()Z
    .locals 2

    .line 450
    iget-boolean v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->autoStopPending:Z

    .line 451
    .local v0, "temp":Z
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->autoStopPending:Z

    .line 452
    return v0
.end method

.method public writeCurrentChannelDouble(ID)V
    .locals 3
    .param p1, "channelIndex"    # I
    .param p2, "value"    # D

    .line 220
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iget-object v0, v0, Lcom/jsyn/ports/QueueDataCommand;->currentData:Lcom/jsyn/data/SequentialData;

    iget v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    iget v2, p0, Lcom/jsyn/ports/UnitDataQueuePort;->numChannels:I

    mul-int/2addr v1, v2

    add-int/2addr v1, p1

    invoke-interface {v0, v1, p2, p3}, Lcom/jsyn/data/SequentialData;->writeDouble(ID)V

    .line 221
    return-void
.end method

.method public writeNextDouble(D)V
    .locals 2
    .param p1, "value"    # D

    .line 440
    invoke-direct {p0}, Lcom/jsyn/ports/UnitDataQueuePort;->checkBlock()V

    .line 441
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort;->currentBlock:Lcom/jsyn/ports/QueueDataCommand;

    iget-object v0, v0, Lcom/jsyn/ports/QueueDataCommand;->currentData:Lcom/jsyn/data/SequentialData;

    iget v1, p0, Lcom/jsyn/ports/UnitDataQueuePort;->frameIndex:I

    invoke-interface {v0, v1, p1, p2}, Lcom/jsyn/data/SequentialData;->writeDouble(ID)V

    .line 442
    invoke-direct {p0}, Lcom/jsyn/ports/UnitDataQueuePort;->advanceFrameIndex()V

    .line 443
    return-void
.end method
