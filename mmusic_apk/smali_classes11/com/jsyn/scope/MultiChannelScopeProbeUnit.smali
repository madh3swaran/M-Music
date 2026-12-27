.class public Lcom/jsyn/scope/MultiChannelScopeProbeUnit;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "MultiChannelScopeProbeUnit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/scope/MultiChannelScopeProbeUnit$ScheduledArm;,
        Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;
    }
.end annotation


# static fields
.field private static final FRAMES_PER_BUFFER:I = 0x1000

.field private static final FRAMES_PER_BUFFER_MASK:I = 0xfff

.field private static final STATE_ARMED:I = 0x1

.field private static final STATE_IDLE:I = 0x0

.field private static final STATE_READY:I = 0x2

.field private static final STATE_TRIGGERED:I = 0x3


# instance fields
.field private autoCountdown:I

.field private callback:Ljava/lang/Runnable;

.field captureBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

.field private countdown:I

.field displayBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field private inputValues:[[D

.field private numChannels:I

.field private postTriggerSize:I

.field private state:I

.field public trigger:Lcom/jsyn/ports/UnitInputPort;

.field private triggerModel:Lcom/jsyn/scope/TriggerModel;


# direct methods
.method public constructor <init>(ILcom/jsyn/scope/TriggerModel;)V
    .locals 2
    .param p1, "numChannels"    # I
    .param p2, "triggerModel"    # Lcom/jsyn/scope/TriggerModel;

    .line 123
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 40
    const/4 v0, 0x0

    iput v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->state:I

    .line 51
    const/16 v0, 0x200

    iput v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->postTriggerSize:I

    .line 124
    iput p1, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->numChannels:I

    .line 125
    new-instance v0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    invoke-direct {v0, p1}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;-><init>(I)V

    iput-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->captureBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    .line 126
    new-instance v0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    invoke-direct {v0, p1}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;-><init>(I)V

    iput-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->displayBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    .line 127
    iput-object p2, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    .line 128
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Trigger"

    invoke-direct {v0, p1, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->trigger:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 129
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, p1, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 130
    new-array v0, p1, [[D

    iput-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->inputValues:[[D

    .line 131
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/scope/MultiChannelScopeProbeUnit;Ljava/lang/Runnable;)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/scope/MultiChannelScopeProbeUnit;
    .param p1, "x1"    # Ljava/lang/Runnable;

    .line 29
    invoke-direct {p0, p1}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->internalArm(Ljava/lang/Runnable;)V

    return-void
.end method

.method private fireCallback()V
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->callback:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 222
    iget-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->callback:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 224
    :cond_0
    return-void
.end method

.method private internalArm(Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "callback"    # Ljava/lang/Runnable;

    .line 140
    iput-object p1, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->callback:Ljava/lang/Runnable;

    .line 141
    const/4 v0, 0x1

    iput v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->state:I

    .line 142
    iget-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->captureBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    invoke-virtual {v0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->reset()V

    .line 143
    return-void
.end method

.method private declared-synchronized switchBuffers()V
    .locals 2

    monitor-enter p0

    .line 134
    :try_start_0
    iget-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->captureBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    .line 135
    .local v0, "temp":Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;
    iget-object v1, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->displayBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    iput-object v1, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->captureBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    .line 136
    iput-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->displayBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    monitor-exit p0

    return-void

    .line 133
    .end local v0    # "temp":Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;
    .end local p0    # "this":Lcom/jsyn/scope/MultiChannelScopeProbeUnit;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public arm(DLjava/lang/Runnable;)V
    .locals 2
    .param p1, "time"    # D
    .param p3, "callback"    # Ljava/lang/Runnable;

    .line 160
    new-instance v0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$ScheduledArm;

    invoke-direct {v0, p0, p3}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$ScheduledArm;-><init>(Lcom/jsyn/scope/MultiChannelScopeProbeUnit;Ljava/lang/Runnable;)V

    .line 161
    .local v0, "command":Lcom/jsyn/scope/MultiChannelScopeProbeUnit$ScheduledArm;
    invoke-virtual {p0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v1

    invoke-virtual {v1, p1, p2, v0}, Lcom/jsyn/engine/SynthesisEngine;->scheduleCommand(DLcom/softsynth/shared/time/ScheduledCommand;)V

    .line 162
    return-void
.end method

.method public generate(II)V
    .locals 10
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 166
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->state:I

    if-eqz v0, :cond_6

    .line 167
    iget-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    invoke-virtual {v0}, Lcom/jsyn/scope/TriggerModel;->getMode()Lcom/jsyn/scope/AudioScope$TriggerMode;

    move-result-object v0

    .line 168
    .local v0, "triggerMode":Lcom/jsyn/scope/AudioScope$TriggerMode;
    iget-object v1, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    invoke-virtual {v1}, Lcom/jsyn/scope/TriggerModel;->getTriggerLevel()D

    move-result-wide v1

    .line 169
    .local v1, "triggerLevel":D
    iget-object v3, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->trigger:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v3

    .line 171
    .local v3, "triggerValues":[D
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_0
    iget v5, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->numChannels:I

    if-ge v4, v5, :cond_0

    .line 172
    iget-object v5, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->inputValues:[[D

    iget-object v6, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6, v4}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v6

    aput-object v6, v5, v4

    .line 171
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 175
    .end local v4    # "j":I
    :cond_0
    move v4, p1

    .local v4, "i":I
    :goto_1
    if-ge v4, p2, :cond_6

    .line 177
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_2
    iget v6, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->numChannels:I

    if-ge v5, v6, :cond_1

    .line 178
    iget-object v6, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->captureBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    iget-object v7, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->inputValues:[[D

    aget-object v7, v7, v5

    aget-wide v8, v7, v4

    double-to-float v7, v8

    invoke-virtual {v6, v5, v7}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->saveChannelValue(IF)V

    .line 177
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 180
    .end local v5    # "j":I
    :cond_1
    iget-object v5, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->captureBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    invoke-virtual {v5}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->bumpCursor()V

    .line 182
    iget v5, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->state:I

    packed-switch v5, :pswitch_data_0

    goto :goto_4

    .line 208
    :pswitch_0
    iget v5, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->countdown:I

    add-int/lit8 v5, v5, -0x1

    iput v5, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->countdown:I

    .line 209
    iget v5, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->countdown:I

    if-gtz v5, :cond_5

    .line 210
    const/4 v5, 0x0

    iput v5, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->state:I

    .line 211
    invoke-direct {p0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->switchBuffers()V

    .line 212
    invoke-direct {p0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->fireCallback()V

    goto :goto_4

    .line 191
    :pswitch_1
    const/4 v5, 0x0

    .line 192
    .local v5, "triggered":Z
    aget-wide v6, v3, v4

    cmpl-double v6, v6, v1

    if-lez v6, :cond_2

    .line 193
    const/4 v5, 0x1

    goto :goto_3

    .line 194
    :cond_2
    sget-object v6, Lcom/jsyn/scope/AudioScope$TriggerMode;->AUTO:Lcom/jsyn/scope/AudioScope$TriggerMode;

    invoke-virtual {v0, v6}, Lcom/jsyn/scope/AudioScope$TriggerMode;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 195
    iget v6, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->autoCountdown:I

    add-int/lit8 v6, v6, -0x1

    iput v6, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->autoCountdown:I

    if-nez v6, :cond_3

    .line 196
    const/4 v5, 0x1

    .line 199
    :cond_3
    :goto_3
    if-eqz v5, :cond_4

    .line 200
    iget-object v6, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->captureBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    invoke-virtual {v6}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->markTrigger()V

    .line 201
    const/4 v6, 0x3

    iput v6, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->state:I

    .line 202
    iget v6, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->postTriggerSize:I

    iput v6, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->countdown:I

    .line 205
    .end local v5    # "triggered":Z
    :cond_4
    goto :goto_4

    .line 184
    :pswitch_2
    aget-wide v5, v3, v4

    cmpg-double v5, v5, v1

    if-gtz v5, :cond_5

    .line 185
    const/4 v5, 0x2

    iput v5, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->state:I

    .line 186
    const v5, 0xac44

    iput v5, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->autoCountdown:I

    .line 175
    :cond_5
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 218
    .end local v0    # "triggerMode":Lcom/jsyn/scope/AudioScope$TriggerMode;
    .end local v1    # "triggerLevel":D
    .end local v3    # "triggerValues":[D
    .end local v4    # "i":I
    :cond_6
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getFramesCaptured()I
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->displayBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    invoke-virtual {v0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->getFramesCaptured()I

    move-result v0

    return v0
.end method

.method public getFramesPerBuffer()I
    .locals 1

    .line 239
    const/16 v0, 0x1000

    return v0
.end method

.method public getPostTriggerSize()I
    .locals 1

    .line 243
    iget v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->postTriggerSize:I

    return v0
.end method

.method public getSample(II)F
    .locals 1
    .param p1, "bufferIndex"    # I
    .param p2, "sampleIndex"    # I

    .line 227
    iget-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->displayBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->getSample(II)F

    move-result v0

    return v0
.end method

.method public getTriggerIndex()I
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->displayBuffer:Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;

    invoke-virtual {v0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$SignalBuffer;->getTriggerIndex()I

    move-result v0

    return v0
.end method
