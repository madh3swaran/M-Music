.class public Lcom/jsyn/engine/SynthesisEngine;
.super Ljava/lang/Object;
.source "SynthesisEngine.java"

# interfaces
.implements Lcom/jsyn/Synthesizer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/engine/SynthesisEngine$EngineThread;,
        Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;,
        Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;
    }
.end annotation


# static fields
.field private static final BLOCKS_PER_BUFFER:I = 0x8

.field public static final DB90:D = 3.0517578125E-5

.field public static final DB96:D = 1.5848931924611107E-5

.field public static final DEFAULT_FRAME_RATE:I = 0xac44

.field private static final FRAMES_PER_BUFFER:I = 0x40

.field private static final MAX_THREAD_STOP_TIME:I = 0x7d0

.field static logger:Ljava/util/logging/Logger;


# instance fields
.field private final allUnitList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/unitgen/UnitGenerator;",
            ">;"
        }
    .end annotation
.end field

.field private final audioDeviceManager:Lcom/jsyn/devices/AudioDeviceManager;

.field private final audioTasks:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final commandQueue:Lcom/softsynth/shared/time/ScheduledQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/softsynth/shared/time/ScheduledQueue<",
            "Lcom/softsynth/shared/time/ScheduledCommand;",
            ">;"
        }
    .end annotation
.end field

.field private engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

.field private frameCount:J

.field private framePeriod:D

.field private frameRate:I

.field private inputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

.field private inverseNyquist:D

.field private loadAnalyzer:Lcom/jsyn/engine/LoadAnalyzer;

.field private mInputLatency:D

.field private mOutputLatency:D

.field private outputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

.field private pullDataEnabled:Z

.field private final runningUnitList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/unitgen/UnitGenerator;",
            ">;"
        }
    .end annotation
.end field

.field private started:Z

.field private final stoppingUnitList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/unitgen/UnitGenerator;",
            ">;"
        }
    .end annotation
.end field

.field private useRealTime:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 96
    const-class v0, Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 103
    invoke-static {}, Lcom/jsyn/devices/AudioDeviceFactory;->createAudioDeviceManager()Lcom/jsyn/devices/AudioDeviceManager;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jsyn/engine/SynthesisEngine;-><init>(Lcom/jsyn/devices/AudioDeviceManager;)V

    .line 104
    return-void
.end method

.method public constructor <init>(Lcom/jsyn/devices/AudioDeviceManager;)V
    .locals 4
    .param p1, "audioDeviceManager"    # Lcom/jsyn/devices/AudioDeviceManager;

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Lcom/softsynth/shared/time/ScheduledQueue;

    invoke-direct {v0}, Lcom/softsynth/shared/time/ScheduledQueue;-><init>()V

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->commandQueue:Lcom/softsynth/shared/time/ScheduledQueue;

    .line 72
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine;->pullDataEnabled:Z

    .line 73
    iput-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine;->useRealTime:Z

    .line 75
    const v0, 0xac44

    iput v0, p0, Lcom/jsyn/engine/SynthesisEngine;->frameRate:I

    .line 76
    iget v0, p0, Lcom/jsyn/engine/SynthesisEngine;->frameRate:I

    int-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    div-double/2addr v2, v0

    iput-wide v2, p0, Lcom/jsyn/engine/SynthesisEngine;->framePeriod:D

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->allUnitList:Ljava/util/ArrayList;

    .line 81
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->stoppingUnitList:Ljava/util/ArrayList;

    .line 88
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->audioTasks:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 99
    iput-object p1, p0, Lcom/jsyn/engine/SynthesisEngine;->audioDeviceManager:Lcom/jsyn/devices/AudioDeviceManager;

    .line 100
    return-void
.end method

.method static synthetic access$100(Lcom/jsyn/engine/SynthesisEngine;)I
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;

    .line 55
    iget v0, p0, Lcom/jsyn/engine/SynthesisEngine;->frameRate:I

    return v0
.end method

.method static synthetic access$1000(Lcom/jsyn/engine/SynthesisEngine;Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;
    .param p1, "x1"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 55
    invoke-direct {p0, p1}, Lcom/jsyn/engine/SynthesisEngine;->internalStartUnit(Lcom/jsyn/unitgen/UnitGenerator;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/jsyn/engine/SynthesisEngine;Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;
    .param p1, "x1"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 55
    invoke-direct {p0, p1}, Lcom/jsyn/engine/SynthesisEngine;->internalStopUnit(Lcom/jsyn/unitgen/UnitGenerator;)V

    return-void
.end method

.method static synthetic access$200(Lcom/jsyn/engine/SynthesisEngine;)Lcom/jsyn/devices/AudioDeviceManager;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;

    .line 55
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->audioDeviceManager:Lcom/jsyn/devices/AudioDeviceManager;

    return-object v0
.end method

.method static synthetic access$300(Lcom/jsyn/engine/SynthesisEngine;)D
    .locals 2
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;

    .line 55
    iget-wide v0, p0, Lcom/jsyn/engine/SynthesisEngine;->mInputLatency:D

    return-wide v0
.end method

.method static synthetic access$302(Lcom/jsyn/engine/SynthesisEngine;D)D
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;
    .param p1, "x1"    # D

    .line 55
    iput-wide p1, p0, Lcom/jsyn/engine/SynthesisEngine;->mInputLatency:D

    return-wide p1
.end method

.method static synthetic access$400(Lcom/jsyn/engine/SynthesisEngine;)D
    .locals 2
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;

    .line 55
    iget-wide v0, p0, Lcom/jsyn/engine/SynthesisEngine;->mOutputLatency:D

    return-wide v0
.end method

.method static synthetic access$402(Lcom/jsyn/engine/SynthesisEngine;D)D
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;
    .param p1, "x1"    # D

    .line 55
    iput-wide p1, p0, Lcom/jsyn/engine/SynthesisEngine;->mOutputLatency:D

    return-wide p1
.end method

.method static synthetic access$500(Lcom/jsyn/engine/SynthesisEngine;)Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;

    .line 55
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->outputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    return-object v0
.end method

.method static synthetic access$700(Lcom/jsyn/engine/SynthesisEngine;)Lcom/jsyn/engine/LoadAnalyzer;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;

    .line 55
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->loadAnalyzer:Lcom/jsyn/engine/LoadAnalyzer;

    return-object v0
.end method

.method static synthetic access$702(Lcom/jsyn/engine/SynthesisEngine;Lcom/jsyn/engine/LoadAnalyzer;)Lcom/jsyn/engine/LoadAnalyzer;
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;
    .param p1, "x1"    # Lcom/jsyn/engine/LoadAnalyzer;

    .line 55
    iput-object p1, p0, Lcom/jsyn/engine/SynthesisEngine;->loadAnalyzer:Lcom/jsyn/engine/LoadAnalyzer;

    return-object p1
.end method

.method static synthetic access$800(Lcom/jsyn/engine/SynthesisEngine;)Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;

    .line 55
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->inputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    return-object v0
.end method

.method static synthetic access$900(Lcom/jsyn/engine/SynthesisEngine;)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine;

    .line 55
    invoke-direct {p0}, Lcom/jsyn/engine/SynthesisEngine;->runAudioTasks()V

    return-void
.end method

.method private clearBlockBuffers()V
    .locals 1

    .line 448
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->outputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->clear()V

    .line 449
    return-void
.end method

.method public static convertDoubleToShort(D)S
    .locals 4
    .param p0, "d"    # D

    .line 603
    const-wide v0, 0x3fefffbfff7fff00L    # 0.999969481490524

    .line 604
    .local v0, "maxValue":D
    const-wide v2, 0x3fefffbfff7fff00L    # 0.999969481490524

    cmpl-double v2, p0, v2

    if-lez v2, :cond_0

    .line 605
    const-wide p0, 0x3fefffbfff7fff00L    # 0.999969481490524

    goto :goto_0

    .line 606
    :cond_0
    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    cmpg-double v2, p0, v2

    if-gez v2, :cond_1

    .line 607
    const-wide/high16 p0, -0x4010000000000000L    # -1.0

    .line 609
    :cond_1
    :goto_0
    const-wide v2, 0x40dfffc000000000L    # 32767.0

    mul-double/2addr v2, p0

    double-to-int v2, v2

    int-to-short v2, v2

    return v2
.end method

.method public static convertShortToDouble(S)D
    .locals 4
    .param p0, "sdata"    # S

    .line 595
    int-to-double v0, p0

    const-wide v2, 0x3f00002000400080L    # 3.051850947599719E-5

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method private internalStartUnit(Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 2
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 547
    invoke-virtual {p1}, Lcom/jsyn/unitgen/UnitGenerator;->getCircuit()Lcom/jsyn/unitgen/Circuit;

    move-result-object v0

    if-nez v0, :cond_1

    .line 548
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    monitor-enter v0

    .line 549
    :try_start_0
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 550
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 552
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 560
    :cond_1
    :goto_0
    return-void
.end method

.method private internalStopUnit(Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 2
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 488
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    monitor-enter v0

    .line 489
    :try_start_0
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 490
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 491
    invoke-virtual {p1}, Lcom/jsyn/unitgen/UnitGenerator;->flattenOutputs()V

    .line 492
    return-void

    .line 490
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private processScheduledCommands(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 6
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 407
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->commandQueue:Lcom/softsynth/shared/time/ScheduledQueue;

    invoke-virtual {v0, p1}, Lcom/softsynth/shared/time/ScheduledQueue;->removeNextList(Lcom/softsynth/shared/time/TimeStamp;)Ljava/util/List;

    move-result-object v0

    .line 409
    .local v0, "timeList":Ljava/util/List;, "Ljava/util/List<Lcom/softsynth/shared/time/ScheduledCommand;>;"
    :goto_0
    if-eqz v0, :cond_1

    .line 410
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 411
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/softsynth/shared/time/ScheduledCommand;

    .line 412
    .local v1, "command":Lcom/softsynth/shared/time/ScheduledCommand;
    sget-object v2, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "processing "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", at time "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Lcom/softsynth/shared/time/TimeStamp;->getTime()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 413
    invoke-interface {v1}, Lcom/softsynth/shared/time/ScheduledCommand;->run()V

    .line 414
    .end local v1    # "command":Lcom/softsynth/shared/time/ScheduledCommand;
    goto :goto_1

    .line 416
    :cond_0
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine;->commandQueue:Lcom/softsynth/shared/time/ScheduledQueue;

    invoke-virtual {v1, p1}, Lcom/softsynth/shared/time/ScheduledQueue;->removeNextList(Lcom/softsynth/shared/time/TimeStamp;)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 418
    :cond_1
    return-void
.end method

.method private runAudioTasks()V
    .locals 2

    .line 368
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->audioTasks:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 369
    .local v1, "task":Ljava/lang/Runnable;
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 370
    .end local v1    # "task":Ljava/lang/Runnable;
    goto :goto_0

    .line 371
    :cond_0
    return-void
.end method

.method private setupAudioBuffers(II)V
    .locals 3
    .param p1, "numInputChannels"    # I
    .param p2, "numOutputChannels"    # I

    .line 136
    new-instance v0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    const/16 v1, 0x40

    const/16 v2, 0x8

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;-><init>(Lcom/jsyn/engine/SynthesisEngine;III)V

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->inputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    .line 138
    new-instance v0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    invoke-direct {v0, p0, v1, v2, p2}, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;-><init>(Lcom/jsyn/engine/SynthesisEngine;III)V

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->outputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    .line 140
    return-void
.end method

.method private synthesizeBuffer()V
    .locals 8

    .line 452
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    monitor-enter v0

    .line 453
    :try_start_0
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->listIterator()Ljava/util/ListIterator;

    move-result-object v1

    .line 454
    .local v1, "iterator":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lcom/jsyn/unitgen/UnitGenerator;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/ListIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 455
    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jsyn/unitgen/UnitGenerator;

    .line 456
    .local v2, "unit":Lcom/jsyn/unitgen/UnitGenerator;
    iget-boolean v3, p0, Lcom/jsyn/engine/SynthesisEngine;->pullDataEnabled:Z

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    .line 457
    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->getFrameCount()J

    move-result-wide v6

    invoke-virtual {v2, v6, v7, v5, v4}, Lcom/jsyn/unitgen/UnitGenerator;->pullData(JII)V

    goto :goto_1

    .line 459
    :cond_0
    invoke-virtual {v2, v5, v4}, Lcom/jsyn/unitgen/UnitGenerator;->generate(II)V

    .line 461
    .end local v2    # "unit":Lcom/jsyn/unitgen/UnitGenerator;
    :goto_1
    goto :goto_0

    .line 463
    :cond_1
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine;->stoppingUnitList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jsyn/unitgen/UnitGenerator;

    .line 464
    .local v3, "ugen":Lcom/jsyn/unitgen/UnitGenerator;
    iget-object v4, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 465
    invoke-virtual {v3}, Lcom/jsyn/unitgen/UnitGenerator;->flattenOutputs()V

    .line 466
    .end local v3    # "ugen":Lcom/jsyn/unitgen/UnitGenerator;
    goto :goto_2

    .line 467
    .end local v1    # "iterator":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lcom/jsyn/unitgen/UnitGenerator;>;"
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 468
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->stoppingUnitList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 469
    return-void

    .line 467
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public add(Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 1
    .param p1, "ugen"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 658
    invoke-virtual {p1, p0}, Lcom/jsyn/unitgen/UnitGenerator;->setSynthesisEngine(Lcom/jsyn/engine/SynthesisEngine;)V

    .line 659
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->allUnitList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 660
    return-void
.end method

.method public addAudioTask(Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "blockTask"    # Ljava/lang/Runnable;

    .line 614
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->audioTasks:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 615
    return-void
.end method

.method public autoStopUnit(Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 2
    .param p1, "unitGenerator"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 495
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->stoppingUnitList:Ljava/util/ArrayList;

    monitor-enter v0

    .line 496
    :try_start_0
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine;->stoppingUnitList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 497
    monitor-exit v0

    .line 498
    return-void

    .line 497
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public clearCommandQueue()V
    .locals 1

    .line 444
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->commandQueue:Lcom/softsynth/shared/time/ScheduledQueue;

    invoke-virtual {v0}, Lcom/softsynth/shared/time/ScheduledQueue;->clear()V

    .line 445
    return-void
.end method

.method public convertTimeToExponentialScaler(D)D
    .locals 6
    .param p1, "duration"    # D

    .line 568
    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->getFrameRate()I

    move-result v0

    int-to-double v0, v0

    mul-double/2addr v0, p1

    .line 569
    .local v0, "numFrames":D
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    div-double/2addr v2, v0

    const-wide/high16 v4, 0x3f00000000000000L    # 3.0517578125E-5

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    return-wide v2
.end method

.method public createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;
    .locals 3

    .line 403
    new-instance v0, Lcom/softsynth/shared/time/TimeStamp;

    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->getCurrentTime()D

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/softsynth/shared/time/TimeStamp;-><init>(D)V

    return-object v0
.end method

.method public generateNextBuffer()V
    .locals 8

    .line 375
    const/4 v0, 0x0

    .line 376
    .local v0, "outIndex":I
    const/4 v1, 0x0

    .line 377
    .local v1, "inIndex":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_2

    .line 378
    iget-object v3, p0, Lcom/jsyn/engine/SynthesisEngine;->inputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    if-eqz v3, :cond_0

    .line 379
    iget-object v3, p0, Lcom/jsyn/engine/SynthesisEngine;->inputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    invoke-virtual {v3, v1}, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->deinterleave(I)I

    move-result v1

    .line 382
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v3

    .line 385
    .local v3, "timeStamp":Lcom/softsynth/shared/time/TimeStamp;
    invoke-direct {p0, v3}, Lcom/jsyn/engine/SynthesisEngine;->processScheduledCommands(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 386
    invoke-direct {p0}, Lcom/jsyn/engine/SynthesisEngine;->clearBlockBuffers()V

    .line 387
    invoke-direct {p0}, Lcom/jsyn/engine/SynthesisEngine;->synthesizeBuffer()V

    .line 389
    iget-object v4, p0, Lcom/jsyn/engine/SynthesisEngine;->outputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    if-eqz v4, :cond_1

    .line 390
    iget-object v4, p0, Lcom/jsyn/engine/SynthesisEngine;->outputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    invoke-virtual {v4, v0}, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->interleave(I)I

    move-result v0

    .line 392
    :cond_1
    iget-wide v4, p0, Lcom/jsyn/engine/SynthesisEngine;->frameCount:J

    const-wide/16 v6, 0x8

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/jsyn/engine/SynthesisEngine;->frameCount:J

    .line 377
    .end local v3    # "timeStamp":Lcom/softsynth/shared/time/TimeStamp;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 394
    .end local v2    # "i":I
    :cond_2
    return-void
.end method

.method public getAudioDeviceManager()Lcom/jsyn/devices/AudioDeviceManager;
    .locals 1

    .line 635
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->audioDeviceManager:Lcom/jsyn/devices/AudioDeviceManager;

    return-object v0
.end method

.method public getCurrentTime()D
    .locals 4

    .line 398
    iget-wide v0, p0, Lcom/jsyn/engine/SynthesisEngine;->frameCount:J

    long-to-double v0, v0

    iget-wide v2, p0, Lcom/jsyn/engine/SynthesisEngine;->framePeriod:D

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method public getFrameCount()J
    .locals 2

    .line 574
    iget-wide v0, p0, Lcom/jsyn/engine/SynthesisEngine;->frameCount:J

    return-wide v0
.end method

.method public getFramePeriod()D
    .locals 2

    .line 590
    iget-wide v0, p0, Lcom/jsyn/engine/SynthesisEngine;->framePeriod:D

    return-wide v0
.end method

.method public getFrameRate()I
    .locals 1

    .line 582
    iget v0, p0, Lcom/jsyn/engine/SynthesisEngine;->frameRate:I

    return v0
.end method

.method public getInputBuffer(I)[D
    .locals 3
    .param p1, "i"    # I

    .line 473
    :try_start_0
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->inputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    invoke-virtual {v0, p1}, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->getChannelBuffer(I)[D

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 474
    :catch_0
    move-exception v0

    .line 475
    .local v0, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Audio Input not configured in start() method."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getInputLatency()D
    .locals 2

    .line 653
    iget-wide v0, p0, Lcom/jsyn/engine/SynthesisEngine;->mInputLatency:D

    return-wide v0
.end method

.method public getInverseNyquist()D
    .locals 2

    .line 563
    iget-wide v0, p0, Lcom/jsyn/engine/SynthesisEngine;->inverseNyquist:D

    return-wide v0
.end method

.method public getOutputBuffer(I)[D
    .locals 3
    .param p1, "i"    # I

    .line 481
    :try_start_0
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->outputBuffer:Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    invoke-virtual {v0, p1}, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->getChannelBuffer(I)[D

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 482
    :catch_0
    move-exception v0

    .line 483
    .local v0, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Audio Output not configured in start() method."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getOutputLatency()D
    .locals 2

    .line 649
    iget-wide v0, p0, Lcom/jsyn/engine/SynthesisEngine;->mOutputLatency:D

    return-wide v0
.end method

.method public getUsage()D
    .locals 3

    .line 625
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->loadAnalyzer:Lcom/jsyn/engine/LoadAnalyzer;

    .line 626
    .local v0, "temp":Lcom/jsyn/engine/LoadAnalyzer;
    if-eqz v0, :cond_0

    .line 627
    invoke-virtual {v0}, Lcom/jsyn/engine/LoadAnalyzer;->getAverageLoad()D

    move-result-wide v1

    return-wide v1

    .line 629
    :cond_0
    const-wide/16 v1, 0x0

    return-wide v1
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .line 108
    const-string v0, "17.1.0"

    return-object v0
.end method

.method public getVersionCode()I
    .locals 1

    .line 113
    const v0, 0x110100

    return v0
.end method

.method public isPullDataEnabled()Z
    .locals 1

    .line 122
    iget-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine;->pullDataEnabled:Z

    return v0
.end method

.method public isRealTime()Z
    .locals 1

    .line 645
    iget-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine;->useRealTime:Z

    return v0
.end method

.method public isRunning()Z
    .locals 2

    .line 251
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    .line 252
    .local v0, "thread":Ljava/lang/Thread;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public printConnections()V
    .locals 2

    .line 691
    iget-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine;->pullDataEnabled:Z

    if-eqz v0, :cond_0

    .line 692
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    .line 693
    .local v0, "iterator":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lcom/jsyn/unitgen/UnitGenerator;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 694
    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/unitgen/UnitGenerator;

    .line 695
    .local v1, "unit":Lcom/jsyn/unitgen/UnitGenerator;
    invoke-virtual {v1}, Lcom/jsyn/unitgen/UnitGenerator;->printConnections()V

    .line 696
    .end local v1    # "unit":Lcom/jsyn/unitgen/UnitGenerator;
    goto :goto_0

    .line 699
    .end local v0    # "iterator":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lcom/jsyn/unitgen/UnitGenerator;>;"
    :cond_0
    return-void
.end method

.method public queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V
    .locals 1
    .param p1, "command"    # Lcom/softsynth/shared/time/ScheduledCommand;

    .line 438
    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v0

    .line 439
    .local v0, "timeStamp":Lcom/softsynth/shared/time/TimeStamp;
    invoke-virtual {p0, v0, p1}, Lcom/jsyn/engine/SynthesisEngine;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 440
    return-void
.end method

.method public remove(Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 1
    .param p1, "ugen"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 664
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->allUnitList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 665
    return-void
.end method

.method public removeAudioTask(Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "blockTask"    # Ljava/lang/Runnable;

    .line 619
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->audioTasks:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 620
    return-void
.end method

.method public scheduleCommand(DLcom/softsynth/shared/time/ScheduledCommand;)V
    .locals 1
    .param p1, "time"    # D
    .param p3, "command"    # Lcom/softsynth/shared/time/ScheduledCommand;

    .line 432
    new-instance v0, Lcom/softsynth/shared/time/TimeStamp;

    invoke-direct {v0, p1, p2}, Lcom/softsynth/shared/time/TimeStamp;-><init>(D)V

    .line 433
    .local v0, "timeStamp":Lcom/softsynth/shared/time/TimeStamp;
    invoke-virtual {p0, v0, p3}, Lcom/jsyn/engine/SynthesisEngine;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 434
    return-void
.end method

.method public scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V
    .locals 4
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;
    .param p2, "command"    # Lcom/softsynth/shared/time/ScheduledCommand;

    .line 422
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/softsynth/shared/time/TimeStamp;->getTime()D

    move-result-wide v0

    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->getCurrentTime()D

    move-result-wide v2

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_0

    .line 423
    invoke-interface {p2}, Lcom/softsynth/shared/time/ScheduledCommand;->run()V

    goto :goto_0

    .line 425
    :cond_0
    sget-object v0, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "scheduling "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", at time "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/softsynth/shared/time/TimeStamp;->getTime()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 426
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->commandQueue:Lcom/softsynth/shared/time/ScheduledQueue;

    invoke-virtual {v0, p1, p2}, Lcom/softsynth/shared/time/ScheduledQueue;->add(Lcom/softsynth/shared/time/TimeStamp;Ljava/lang/Object;)V

    .line 428
    :goto_0
    return-void
.end method

.method public setPullDataEnabled(Z)V
    .locals 0
    .param p1, "pullDataEnabled"    # Z

    .line 132
    iput-boolean p1, p0, Lcom/jsyn/engine/SynthesisEngine;->pullDataEnabled:Z

    .line 133
    return-void
.end method

.method public setRealTime(Z)V
    .locals 0
    .param p1, "realTime"    # Z

    .line 640
    iput-boolean p1, p0, Lcom/jsyn/engine/SynthesisEngine;->useRealTime:Z

    .line 641
    return-void
.end method

.method public sleepFor(D)V
    .locals 2
    .param p1, "duration"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 687
    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->getCurrentTime()D

    move-result-wide v0

    add-double/2addr v0, p1

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/engine/SynthesisEngine;->sleepUntil(D)V

    .line 688
    return-void
.end method

.method public sleepUntil(D)V
    .locals 6
    .param p1, "time"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 669
    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->getCurrentTime()D

    move-result-wide v0

    sub-double v0, p1, v0

    .line 670
    .local v0, "timeToSleep":D
    :goto_0
    const-wide/16 v2, 0x0

    cmpl-double v2, v0, v2

    if-lez v2, :cond_2

    .line 671
    iget-boolean v2, p0, Lcom/jsyn/engine/SynthesisEngine;->useRealTime:Z

    if-eqz v2, :cond_1

    .line 672
    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v2, v0

    double-to-long v2, v2

    .line 673
    .local v2, "msecToSleep":J
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-gtz v4, :cond_0

    .line 674
    const-wide/16 v2, 0x1

    .line 676
    :cond_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 677
    .end local v2    # "msecToSleep":J
    goto :goto_1

    .line 679
    :cond_1
    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->generateNextBuffer()V

    .line 681
    :goto_1
    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->getCurrentTime()D

    move-result-wide v2

    sub-double v0, p1, v2

    goto :goto_0

    .line 683
    :cond_2
    return-void
.end method

.method public start()V
    .locals 6

    .line 206
    const/4 v4, -0x1

    const/4 v5, 0x2

    const v1, 0xac44

    const/4 v2, -0x1

    const/4 v3, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/jsyn/engine/SynthesisEngine;->start(IIIII)V

    .line 207
    return-void
.end method

.method public start(I)V
    .locals 6
    .param p1, "frameRate"    # I

    .line 212
    const/4 v4, -0x1

    const/4 v5, 0x2

    const/4 v2, -0x1

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/jsyn/engine/SynthesisEngine;->start(IIIII)V

    .line 213
    return-void
.end method

.method public declared-synchronized start(IIIII)V
    .locals 7
    .param p1, "frameRate"    # I
    .param p2, "inputDeviceID"    # I
    .param p3, "numInputChannels"    # I
    .param p4, "outputDeviceID"    # I
    .param p5, "numOutputChannels"    # I

    monitor-enter p0

    .line 218
    :try_start_0
    iget-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine;->started:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 219
    monitor-exit p0

    return-void

    .line 222
    :cond_0
    :try_start_1
    iput p1, p0, Lcom/jsyn/engine/SynthesisEngine;->frameRate:I

    .line 223
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    int-to-double v2, p1

    div-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/engine/SynthesisEngine;->framePeriod:D

    .line 225
    invoke-direct {p0, p3, p5}, Lcom/jsyn/engine/SynthesisEngine;->setupAudioBuffers(II)V

    .line 233
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    int-to-double v2, p1

    div-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/engine/SynthesisEngine;->inverseNyquist:D

    .line 235
    iget-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine;->useRealTime:Z

    if-eqz v0, :cond_2

    .line 236
    new-instance v0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    move-object v1, v0

    move-object v2, p0

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/jsyn/engine/SynthesisEngine$EngineThread;-><init>(Lcom/jsyn/engine/SynthesisEngine;IIII)V

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    .line 238
    sget-object v0, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Synth thread old priority = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    invoke-virtual {v2}, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->getPriority()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 239
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->getPriority()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    const/16 v1, 0xa

    if-le v0, v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    .line 240
    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->getPriority()I

    move-result v0

    add-int/lit8 v1, v0, 0x2

    :goto_0
    move v0, v1

    .line 241
    .local v0, "engineThreadPriority":I
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    invoke-virtual {v1, v0}, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->setPriority(I)V

    .line 242
    sget-object v1, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Synth thread new priority = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    invoke-virtual {v3}, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->getPriority()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 243
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    invoke-virtual {v1}, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->start()V

    .line 246
    .end local v0    # "engineThreadPriority":I
    .end local p0    # "this":Lcom/jsyn/engine/SynthesisEngine;
    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine;->started:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 247
    monitor-exit p0

    return-void

    .line 217
    .end local p1    # "frameRate":I
    .end local p2    # "inputDeviceID":I
    .end local p3    # "numInputChannels":I
    .end local p4    # "outputDeviceID":I
    .end local p5    # "numOutputChannels":I
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public startUnit(Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 1
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 536
    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jsyn/engine/SynthesisEngine;->startUnit(Lcom/jsyn/unitgen/UnitGenerator;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 537
    return-void
.end method

.method public startUnit(Lcom/jsyn/unitgen/UnitGenerator;D)V
    .locals 1
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;
    .param p2, "time"    # D

    .line 502
    new-instance v0, Lcom/softsynth/shared/time/TimeStamp;

    invoke-direct {v0, p2, p3}, Lcom/softsynth/shared/time/TimeStamp;-><init>(D)V

    invoke-virtual {p0, p1, v0}, Lcom/jsyn/engine/SynthesisEngine;->startUnit(Lcom/jsyn/unitgen/UnitGenerator;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 503
    return-void
.end method

.method public startUnit(Lcom/jsyn/unitgen/UnitGenerator;Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;
    .param p2, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 514
    invoke-virtual {p1}, Lcom/jsyn/unitgen/UnitGenerator;->getCircuit()Lcom/jsyn/unitgen/Circuit;

    move-result-object v0

    if-nez v0, :cond_0

    .line 515
    new-instance v0, Lcom/jsyn/engine/SynthesisEngine$1;

    invoke-direct {v0, p0, p1}, Lcom/jsyn/engine/SynthesisEngine$1;-><init>(Lcom/jsyn/engine/SynthesisEngine;Lcom/jsyn/unitgen/UnitGenerator;)V

    invoke-virtual {p0, p2, v0}, Lcom/jsyn/engine/SynthesisEngine;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 522
    :cond_0
    return-void
.end method

.method public declared-synchronized stop()V
    .locals 3

    monitor-enter p0

    .line 257
    :try_start_0
    iget-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine;->started:Z

    if-nez v0, :cond_0

    .line 258
    sget-object v0, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    const-string v1, "JSyn already stopped."

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->info(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 259
    monitor-exit p0

    return-void

    .line 262
    .end local p0    # "this":Lcom/jsyn/engine/SynthesisEngine;
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine;->useRealTime:Z

    if-eqz v0, :cond_1

    .line 264
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_1

    .line 267
    :try_start_2
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->requestStop()V

    .line 268
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->engineThread:Lcom/jsyn/engine/SynthesisEngine$EngineThread;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->join(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 271
    goto :goto_0

    .line 269
    :catch_0
    move-exception v0

    .line 270
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 274
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 275
    :try_start_4
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine;->runningUnitList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 276
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 277
    const/4 v0, 0x0

    :try_start_5
    iput-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine;->started:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 278
    monitor-exit p0

    return-void

    .line 276
    :catchall_0
    move-exception v1

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    throw v1

    .line 256
    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw v0
.end method

.method public stopUnit(Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 1
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 541
    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jsyn/engine/SynthesisEngine;->stopUnit(Lcom/jsyn/unitgen/UnitGenerator;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 542
    return-void
.end method

.method public stopUnit(Lcom/jsyn/unitgen/UnitGenerator;D)V
    .locals 1
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;
    .param p2, "time"    # D

    .line 507
    new-instance v0, Lcom/softsynth/shared/time/TimeStamp;

    invoke-direct {v0, p2, p3}, Lcom/softsynth/shared/time/TimeStamp;-><init>(D)V

    invoke-virtual {p0, p1, v0}, Lcom/jsyn/engine/SynthesisEngine;->stopUnit(Lcom/jsyn/unitgen/UnitGenerator;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 508
    return-void
.end method

.method public stopUnit(Lcom/jsyn/unitgen/UnitGenerator;Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;
    .param p2, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 526
    new-instance v0, Lcom/jsyn/engine/SynthesisEngine$2;

    invoke-direct {v0, p0, p1}, Lcom/jsyn/engine/SynthesisEngine$2;-><init>(Lcom/jsyn/engine/SynthesisEngine;Lcom/jsyn/unitgen/UnitGenerator;)V

    invoke-virtual {p0, p2, v0}, Lcom/jsyn/engine/SynthesisEngine;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 532
    return-void
.end method

.method public terminate()V
    .locals 0

    .line 143
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JSyn "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/jsyn/JSyn;->VERSION_TEXT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
