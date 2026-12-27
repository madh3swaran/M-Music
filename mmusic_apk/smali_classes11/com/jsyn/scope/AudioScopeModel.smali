.class public Lcom/jsyn/scope/AudioScopeModel;
.super Ljava/lang/Object;
.source "AudioScopeModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final PRE_TRIGGER_SIZE:I = 0x20


# instance fields
.field private changeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljavax/swing/event/ChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private period:D

.field private probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

.field private probes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/scope/AudioScopeProbe;",
            ">;"
        }
    .end annotation
.end field

.field private synthesisEngine:Lcom/jsyn/Synthesizer;

.field private timeToArm:D

.field private triggerModel:Lcom/jsyn/scope/TriggerModel;


# direct methods
.method public constructor <init>(Lcom/jsyn/Synthesizer;)V
    .locals 2
    .param p1, "synth"    # Lcom/jsyn/Synthesizer;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probes:Ljava/util/ArrayList;

    .line 33
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->changeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 36
    const-wide v0, 0x3fc999999999999aL    # 0.2

    iput-wide v0, p0, Lcom/jsyn/scope/AudioScopeModel;->period:D

    .line 40
    iput-object p1, p0, Lcom/jsyn/scope/AudioScopeModel;->synthesisEngine:Lcom/jsyn/Synthesizer;

    .line 41
    new-instance v0, Lcom/jsyn/scope/TriggerModel;

    invoke-direct {v0}, Lcom/jsyn/scope/TriggerModel;-><init>()V

    iput-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    .line 42
    return-void
.end method

.method private fireChangeListeners()V
    .locals 3

    .line 102
    new-instance v0, Ljavax/swing/event/ChangeEvent;

    invoke-direct {v0, p0}, Ljavax/swing/event/ChangeEvent;-><init>(Ljava/lang/Object;)V

    .line 103
    .local v0, "changeEvent":Ljavax/swing/event/ChangeEvent;
    iget-object v1, p0, Lcom/jsyn/scope/AudioScopeModel;->changeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljavax/swing/event/ChangeListener;

    .line 104
    .local v2, "listener":Ljavax/swing/event/ChangeListener;
    invoke-interface {v2, v0}, Ljavax/swing/event/ChangeListener;->stateChanged(Ljavax/swing/event/ChangeEvent;)V

    .line 105
    .end local v2    # "listener":Ljavax/swing/event/ChangeListener;
    goto :goto_0

    .line 107
    :cond_0
    return-void
.end method


# virtual methods
.method public addChangeListener(Ljavax/swing/event/ChangeListener;)V
    .locals 1
    .param p1, "changeListener"    # Ljavax/swing/event/ChangeListener;

    .line 110
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->changeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    return-void
.end method

.method public addProbe(Lcom/jsyn/ports/UnitOutputPort;I)Lcom/jsyn/scope/AudioScopeProbe;
    .locals 3
    .param p1, "output"    # Lcom/jsyn/ports/UnitOutputPort;
    .param p2, "partIndex"    # I

    .line 45
    new-instance v0, Lcom/jsyn/scope/AudioScopeProbe;

    invoke-direct {v0, p0, p1, p2}, Lcom/jsyn/scope/AudioScopeProbe;-><init>(Lcom/jsyn/scope/AudioScopeModel;Lcom/jsyn/ports/UnitOutputPort;I)V

    .line 46
    .local v0, "probe":Lcom/jsyn/scope/AudioScopeProbe;
    new-instance v1, Lcom/jsyn/scope/DefaultWaveTraceModel;

    iget-object v2, p0, Lcom/jsyn/scope/AudioScopeModel;->probes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-direct {v1, p0, v2}, Lcom/jsyn/scope/DefaultWaveTraceModel;-><init>(Lcom/jsyn/scope/AudioScopeModel;I)V

    .line 47
    .local v1, "waveTraceModel":Lcom/jsyn/scope/DefaultWaveTraceModel;
    invoke-virtual {v0, v1}, Lcom/jsyn/scope/AudioScopeProbe;->setWaveTraceModel(Lcom/jsyn/scope/WaveTraceModel;)V

    .line 48
    iget-object v2, p0, Lcom/jsyn/scope/AudioScopeModel;->probes:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 49
    iget-object v2, p0, Lcom/jsyn/scope/AudioScopeModel;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    invoke-virtual {v2}, Lcom/jsyn/scope/TriggerModel;->getSource()Lcom/jsyn/scope/AudioScopeProbe;

    move-result-object v2

    if-nez v2, :cond_0

    .line 50
    iget-object v2, p0, Lcom/jsyn/scope/AudioScopeModel;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    invoke-virtual {v2, v0}, Lcom/jsyn/scope/TriggerModel;->setSource(Lcom/jsyn/scope/AudioScopeProbe;)V

    .line 52
    :cond_0
    return-object v0
.end method

.method public getFramesCaptured()I
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    invoke-virtual {v0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->getFramesCaptured()I

    move-result v0

    return v0
.end method

.method public getFramesPerBuffer()I
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    invoke-virtual {v0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->getFramesPerBuffer()I

    move-result v0

    return v0
.end method

.method public getProbes()[Lcom/jsyn/scope/AudioScopeProbe;
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probes:Ljava/util/ArrayList;

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/jsyn/scope/AudioScopeProbe;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jsyn/scope/AudioScopeProbe;

    return-object v0
.end method

.method public getSample(II)D
    .locals 2
    .param p1, "bufferIndex"    # I
    .param p2, "i"    # I

    .line 126
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->getSample(II)F

    move-result v0

    float-to-double v0, v0

    return-wide v0
.end method

.method public getStartIndex()I
    .locals 2

    .line 150
    invoke-virtual {p0}, Lcom/jsyn/scope/AudioScopeModel;->getFramesCaptured()I

    move-result v0

    invoke-virtual {p0}, Lcom/jsyn/scope/AudioScopeModel;->getVisibleSize()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public getSynthesizer()Lcom/jsyn/Synthesizer;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->synthesisEngine:Lcom/jsyn/Synthesizer;

    return-object v0
.end method

.method public getTriggerModel()Lcom/jsyn/scope/TriggerModel;
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    return-object v0
.end method

.method public getVisibleSize()I
    .locals 2

    .line 138
    const/4 v0, 0x0

    .line 139
    .local v0, "size":I
    iget-object v1, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    if-eqz v1, :cond_0

    .line 140
    iget-object v1, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    invoke-virtual {v1}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->getPostTriggerSize()I

    move-result v1

    add-int/lit8 v0, v1, 0x20

    .line 141
    invoke-virtual {p0}, Lcom/jsyn/scope/AudioScopeModel;->getFramesCaptured()I

    move-result v1

    if-le v0, v1, :cond_0

    .line 142
    invoke-virtual {p0}, Lcom/jsyn/scope/AudioScopeModel;->getFramesCaptured()I

    move-result v0

    .line 145
    :cond_0
    return v0
.end method

.method public removeChangeListener(Ljavax/swing/event/ChangeListener;)V
    .locals 1
    .param p1, "changeListener"    # Ljavax/swing/event/ChangeListener;

    .line 114
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->changeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 115
    return-void
.end method

.method public run()V
    .locals 4

    .line 95
    invoke-direct {p0}, Lcom/jsyn/scope/AudioScopeModel;->fireChangeListeners()V

    .line 96
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->synthesisEngine:Lcom/jsyn/Synthesizer;

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->getCurrentTime()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/scope/AudioScopeModel;->timeToArm:D

    .line 97
    iget-wide v0, p0, Lcom/jsyn/scope/AudioScopeModel;->timeToArm:D

    iget-wide v2, p0, Lcom/jsyn/scope/AudioScopeModel;->period:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/scope/AudioScopeModel;->timeToArm:D

    .line 98
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    iget-wide v1, p0, Lcom/jsyn/scope/AudioScopeModel;->timeToArm:D

    invoke-virtual {v0, v1, v2, p0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->arm(DLjava/lang/Runnable;)V

    .line 99
    return-void
.end method

.method public setTriggerMode(Lcom/jsyn/scope/AudioScope$TriggerMode;)V
    .locals 1
    .param p1, "triggerMode"    # Lcom/jsyn/scope/AudioScope$TriggerMode;

    .line 118
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    invoke-virtual {v0}, Lcom/jsyn/scope/TriggerModel;->getModeModel()Ljavax/swing/DefaultComboBoxModel;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljavax/swing/DefaultComboBoxModel;->setSelectedItem(Ljava/lang/Object;)V

    .line 119
    return-void
.end method

.method public setTriggerSource(Lcom/jsyn/scope/AudioScopeProbe;)V
    .locals 1
    .param p1, "probe"    # Lcom/jsyn/scope/AudioScopeProbe;

    .line 122
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    invoke-virtual {v0, p1}, Lcom/jsyn/scope/TriggerModel;->setSource(Lcom/jsyn/scope/AudioScopeProbe;)V

    .line 123
    return-void
.end method

.method public start()V
    .locals 5

    .line 56
    invoke-virtual {p0}, Lcom/jsyn/scope/AudioScopeModel;->stop()V

    .line 57
    new-instance v0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    iget-object v1, p0, Lcom/jsyn/scope/AudioScopeModel;->probes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, p0, Lcom/jsyn/scope/AudioScopeModel;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    invoke-direct {v0, v1, v2}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;-><init>(ILcom/jsyn/scope/TriggerModel;)V

    iput-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    .line 58
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->synthesisEngine:Lcom/jsyn/Synthesizer;

    iget-object v1, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 59
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/jsyn/scope/AudioScopeModel;->probes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 60
    iget-object v1, p0, Lcom/jsyn/scope/AudioScopeModel;->probes:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/scope/AudioScopeProbe;

    .line 61
    .local v1, "probe":Lcom/jsyn/scope/AudioScopeProbe;
    invoke-virtual {v1}, Lcom/jsyn/scope/AudioScopeProbe;->getSource()Lcom/jsyn/ports/UnitOutputPort;

    move-result-object v2

    invoke-virtual {v1}, Lcom/jsyn/scope/AudioScopeProbe;->getPartIndex()I

    move-result v3

    iget-object v4, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    iget-object v4, v4, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v3, v4, v0}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 59
    .end local v1    # "probe":Lcom/jsyn/scope/AudioScopeProbe;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 64
    .end local v0    # "i":I
    :cond_0
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    invoke-virtual {v0}, Lcom/jsyn/scope/TriggerModel;->getSource()Lcom/jsyn/scope/AudioScopeProbe;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/scope/AudioScopeProbe;->getSource()Lcom/jsyn/ports/UnitOutputPort;

    move-result-object v0

    iget-object v1, p0, Lcom/jsyn/scope/AudioScopeModel;->triggerModel:Lcom/jsyn/scope/TriggerModel;

    .line 65
    invoke-virtual {v1}, Lcom/jsyn/scope/TriggerModel;->getSource()Lcom/jsyn/scope/AudioScopeProbe;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jsyn/scope/AudioScopeProbe;->getPartIndex()I

    move-result v1

    iget-object v2, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    iget-object v2, v2, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->trigger:Lcom/jsyn/ports/UnitInputPort;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 66
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    invoke-virtual {v0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->start()V

    .line 69
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->synthesisEngine:Lcom/jsyn/Synthesizer;

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->getCurrentTime()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/scope/AudioScopeModel;->timeToArm:D

    .line 70
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    iget-wide v1, p0, Lcom/jsyn/scope/AudioScopeModel;->timeToArm:D

    invoke-virtual {v0, v1, v2, p0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->arm(DLjava/lang/Runnable;)V

    .line 71
    return-void
.end method

.method public stop()V
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    if-eqz v0, :cond_1

    .line 75
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/jsyn/scope/AudioScopeModel;->probes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 76
    iget-object v1, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    iget-object v1, v1, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v0}, Lcom/jsyn/ports/UnitInputPort;->disconnectAll(I)V

    .line 75
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 78
    .end local v0    # "i":I
    :cond_0
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    iget-object v0, v0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->trigger:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->disconnectAll()V

    .line 79
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    invoke-virtual {v0}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->stop()V

    .line 80
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->synthesisEngine:Lcom/jsyn/Synthesizer;

    iget-object v1, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->remove(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 81
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jsyn/scope/AudioScopeModel;->probeUnit:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    .line 83
    :cond_1
    return-void
.end method
