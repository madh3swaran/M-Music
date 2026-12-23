.class public Lcom/jsyn/util/VoiceAllocator;
.super Ljava/lang/Object;
.source "VoiceAllocator.java"

# interfaces
.implements Lcom/jsyn/util/Instrument;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    }
.end annotation


# static fields
.field private static final UNASSIGNED_PRESET:I = -0x1


# instance fields
.field private mPresetIndex:I

.field private maxVoices:I

.field private synthesizer:Lcom/jsyn/Synthesizer;

.field private tick:J

.field private trackers:[Lcom/jsyn/util/VoiceAllocator$VoiceTracker;


# direct methods
.method public constructor <init>([Lcom/jsyn/unitgen/UnitVoice;)V
    .locals 4
    .param p1, "voices"    # [Lcom/jsyn/unitgen/UnitVoice;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    const/4 v0, -0x1

    iput v0, p0, Lcom/jsyn/util/VoiceAllocator;->mPresetIndex:I

    .line 46
    array-length v0, p1

    iput v0, p0, Lcom/jsyn/util/VoiceAllocator;->maxVoices:I

    .line 47
    iget v0, p0, Lcom/jsyn/util/VoiceAllocator;->maxVoices:I

    new-array v0, v0, [Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    iput-object v0, p0, Lcom/jsyn/util/VoiceAllocator;->trackers:[Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    .line 48
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/jsyn/util/VoiceAllocator;->maxVoices:I

    if-ge v0, v1, :cond_0

    .line 49
    iget-object v1, p0, Lcom/jsyn/util/VoiceAllocator;->trackers:[Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    new-instance v2, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;-><init>(Lcom/jsyn/util/VoiceAllocator;Lcom/jsyn/util/VoiceAllocator$1;)V

    aput-object v2, v1, v0

    .line 50
    iget-object v1, p0, Lcom/jsyn/util/VoiceAllocator;->trackers:[Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    aget-object v1, v1, v0

    aget-object v2, p1, v0

    iput-object v2, v1, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;

    .line 48
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 52
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method static synthetic access$108(Lcom/jsyn/util/VoiceAllocator;)J
    .locals 4
    .param p0, "x0"    # Lcom/jsyn/util/VoiceAllocator;

    .line 31
    iget-wide v0, p0, Lcom/jsyn/util/VoiceAllocator;->tick:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/jsyn/util/VoiceAllocator;->tick:J

    return-wide v0
.end method

.method static synthetic access$200(Lcom/jsyn/util/VoiceAllocator;)[Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/util/VoiceAllocator;

    .line 31
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator;->trackers:[Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    return-object v0
.end method

.method static synthetic access$300(Lcom/jsyn/util/VoiceAllocator;I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/util/VoiceAllocator;
    .param p1, "x1"    # I

    .line 31
    invoke-direct {p0, p1}, Lcom/jsyn/util/VoiceAllocator;->allocateTracker(I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Lcom/jsyn/util/VoiceAllocator;)I
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/util/VoiceAllocator;

    .line 31
    iget v0, p0, Lcom/jsyn/util/VoiceAllocator;->mPresetIndex:I

    return v0
.end method

.method static synthetic access$402(Lcom/jsyn/util/VoiceAllocator;I)I
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/util/VoiceAllocator;
    .param p1, "x1"    # I

    .line 31
    iput p1, p0, Lcom/jsyn/util/VoiceAllocator;->mPresetIndex:I

    return p1
.end method

.method static synthetic access$500(Lcom/jsyn/util/VoiceAllocator;I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/util/VoiceAllocator;
    .param p1, "x1"    # I

    .line 31
    invoke-direct {p0, p1}, Lcom/jsyn/util/VoiceAllocator;->findVoice(I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    return-object v0
.end method

.method private allocateTracker(I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    .locals 5
    .param p1, "tag"    # I

    .line 135
    invoke-direct {p0, p1}, Lcom/jsyn/util/VoiceAllocator;->findVoice(I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    .line 136
    .local v0, "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    if-nez v0, :cond_0

    .line 137
    invoke-direct {p0}, Lcom/jsyn/util/VoiceAllocator;->stealVoice()Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    .line 139
    :cond_0
    iput p1, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->tag:I

    .line 140
    iget-wide v1, p0, Lcom/jsyn/util/VoiceAllocator;->tick:J

    const-wide/16 v3, 0x1

    add-long/2addr v3, v1

    iput-wide v3, p0, Lcom/jsyn/util/VoiceAllocator;->tick:J

    iput-wide v1, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->when:J

    .line 141
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->on:Z

    .line 142
    return-object v0
.end method

.method private findVoice(I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    .locals 5
    .param p1, "tag"    # I

    .line 82
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator;->trackers:[Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 83
    .local v3, "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    iget v4, v3, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->tag:I

    if-ne v4, p1, :cond_0

    .line 84
    return-object v3

    .line 82
    .end local v3    # "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 87
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private stealVoice()Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    .locals 10

    .line 91
    const/4 v0, 0x0

    .line 92
    .local v0, "bestOff":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    const/4 v1, 0x0

    .line 93
    .local v1, "bestOn":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    iget-object v2, p0, Lcom/jsyn/util/VoiceAllocator;->trackers:[Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_5

    aget-object v5, v2, v4

    .line 94
    .local v5, "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    iget-object v6, v5, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;

    if-nez v6, :cond_0

    .line 95
    return-object v5

    .line 98
    :cond_0
    if-eqz v0, :cond_1

    .line 100
    iget-boolean v6, v5, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->on:Z

    if-nez v6, :cond_4

    iget-wide v6, v5, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->when:J

    iget-wide v8, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->when:J

    cmp-long v6, v6, v8

    if-gez v6, :cond_4

    .line 101
    move-object v0, v5

    goto :goto_1

    .line 103
    :cond_1
    iget-boolean v6, v5, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->on:Z

    if-eqz v6, :cond_3

    .line 104
    if-nez v1, :cond_2

    .line 105
    move-object v1, v5

    goto :goto_1

    .line 106
    :cond_2
    iget-wide v6, v5, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->when:J

    iget-wide v8, v1, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->when:J

    cmp-long v6, v6, v8

    if-gez v6, :cond_4

    .line 107
    move-object v1, v5

    goto :goto_1

    .line 110
    :cond_3
    move-object v0, v5

    .line 93
    .end local v5    # "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    :cond_4
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 113
    :cond_5
    if-eqz v0, :cond_6

    .line 114
    return-object v0

    .line 116
    :cond_6
    return-object v1
.end method


# virtual methods
.method public allNotesOff(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 2
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 165
    invoke-virtual {p0}, Lcom/jsyn/util/VoiceAllocator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v1, Lcom/jsyn/util/VoiceAllocator$1;

    invoke-direct {v1, p0}, Lcom/jsyn/util/VoiceAllocator$1;-><init>(Lcom/jsyn/util/VoiceAllocator;)V

    invoke-interface {v0, p1, v1}, Lcom/jsyn/Synthesizer;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 176
    return-void
.end method

.method protected declared-synchronized allocate(I)Lcom/jsyn/unitgen/UnitVoice;
    .locals 2
    .param p1, "tag"    # I

    monitor-enter p0

    .line 130
    :try_start_0
    invoke-direct {p0, p1}, Lcom/jsyn/util/VoiceAllocator;->allocateTracker(I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    .line 131
    .local v0, "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    iget-object v1, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v1

    .line 129
    .end local v0    # "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    .end local p0    # "this":Lcom/jsyn/util/VoiceAllocator;
    .end local p1    # "tag":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public getSynthesizer()Lcom/jsyn/Synthesizer;
    .locals 2

    .line 55
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator;->synthesizer:Lcom/jsyn/Synthesizer;

    if-nez v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator;->trackers:[Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;

    invoke-interface {v0}, Lcom/jsyn/unitgen/UnitVoice;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/unitgen/UnitGenerator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/util/VoiceAllocator;->synthesizer:Lcom/jsyn/Synthesizer;

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator;->synthesizer:Lcom/jsyn/Synthesizer;

    return-object v0
.end method

.method public getVoiceCount()I
    .locals 1

    .line 78
    iget v0, p0, Lcom/jsyn/util/VoiceAllocator;->maxVoices:I

    return v0
.end method

.method protected declared-synchronized isOn(I)Z
    .locals 2
    .param p1, "tag"    # I

    monitor-enter p0

    .line 146
    :try_start_0
    invoke-direct {p0, p1}, Lcom/jsyn/util/VoiceAllocator;->findVoice(I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    .line 147
    .local v0, "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    if-eqz v0, :cond_0

    .line 148
    iget-boolean v1, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->on:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v1

    .line 150
    .end local p0    # "this":Lcom/jsyn/util/VoiceAllocator;
    :cond_0
    monitor-exit p0

    const/4 v1, 0x0

    return v1

    .line 145
    .end local v0    # "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    .end local p1    # "tag":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public noteOff(ILcom/softsynth/shared/time/TimeStamp;)V
    .locals 2
    .param p1, "tag"    # I
    .param p2, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 221
    invoke-virtual {p0}, Lcom/jsyn/util/VoiceAllocator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v1, Lcom/jsyn/util/VoiceAllocator$4;

    invoke-direct {v1, p0, p1}, Lcom/jsyn/util/VoiceAllocator$4;-><init>(Lcom/jsyn/util/VoiceAllocator;I)V

    invoke-interface {v0, p2, v1}, Lcom/jsyn/Synthesizer;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 231
    return-void
.end method

.method public noteOn(IDDLcom/jsyn/util/VoiceOperation;Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 10
    .param p1, "tag"    # I
    .param p2, "frequency"    # D
    .param p4, "amplitude"    # D
    .param p6, "operation"    # Lcom/jsyn/util/VoiceOperation;
    .param p7, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 208
    invoke-virtual {p0}, Lcom/jsyn/util/VoiceAllocator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v9, Lcom/jsyn/util/VoiceAllocator$3;

    move-object v1, v9

    move-object v2, p0

    move v3, p1

    move-object/from16 v4, p6

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v1 .. v8}, Lcom/jsyn/util/VoiceAllocator$3;-><init>(Lcom/jsyn/util/VoiceAllocator;ILcom/jsyn/util/VoiceOperation;DD)V

    move-object/from16 v1, p7

    invoke-interface {v0, v1, v9}, Lcom/jsyn/Synthesizer;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 216
    return-void
.end method

.method public noteOn(IDDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 9
    .param p1, "tag"    # I
    .param p2, "frequency"    # D
    .param p4, "amplitude"    # D
    .param p6, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 185
    invoke-virtual {p0}, Lcom/jsyn/util/VoiceAllocator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v8, Lcom/jsyn/util/VoiceAllocator$2;

    move-object v1, v8

    move-object v2, p0

    move v3, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/jsyn/util/VoiceAllocator$2;-><init>(Lcom/jsyn/util/VoiceAllocator;IDD)V

    invoke-interface {v0, p6, v8}, Lcom/jsyn/Synthesizer;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 196
    return-void
.end method

.method protected declared-synchronized off(I)Lcom/jsyn/unitgen/UnitVoice;
    .locals 2
    .param p1, "tag"    # I

    monitor-enter p0

    .line 154
    :try_start_0
    invoke-direct {p0, p1}, Lcom/jsyn/util/VoiceAllocator;->findVoice(I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    .line 155
    .local v0, "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    if-eqz v0, :cond_0

    .line 156
    invoke-virtual {v0}, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->off()V

    .line 157
    iget-object v1, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v1

    .line 159
    .end local p0    # "this":Lcom/jsyn/util/VoiceAllocator;
    :cond_0
    monitor-exit p0

    const/4 v1, 0x0

    return-object v1

    .line 153
    .end local v0    # "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    .end local p1    # "tag":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public setPort(ILjava/lang/String;DLcom/softsynth/shared/time/TimeStamp;)V
    .locals 8
    .param p1, "tag"    # I
    .param p2, "portName"    # Ljava/lang/String;
    .param p3, "value"    # D
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 237
    invoke-virtual {p0}, Lcom/jsyn/util/VoiceAllocator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v7, Lcom/jsyn/util/VoiceAllocator$5;

    move-object v1, v7

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/jsyn/util/VoiceAllocator$5;-><init>(Lcom/jsyn/util/VoiceAllocator;ILjava/lang/String;D)V

    invoke-interface {v0, p5, v7}, Lcom/jsyn/Synthesizer;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 246
    return-void
.end method

.method public usePreset(ILcom/softsynth/shared/time/TimeStamp;)V
    .locals 2
    .param p1, "presetIndex"    # I
    .param p2, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 250
    invoke-virtual {p0}, Lcom/jsyn/util/VoiceAllocator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v1, Lcom/jsyn/util/VoiceAllocator$6;

    invoke-direct {v1, p0, p1}, Lcom/jsyn/util/VoiceAllocator$6;-><init>(Lcom/jsyn/util/VoiceAllocator;I)V

    invoke-interface {v0, p2, v1}, Lcom/jsyn/Synthesizer;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 256
    return-void
.end method
