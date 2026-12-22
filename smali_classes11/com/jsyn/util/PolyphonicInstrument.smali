.class public Lcom/jsyn/util/PolyphonicInstrument;
.super Lcom/jsyn/unitgen/Circuit;
.source "PolyphonicInstrument.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSource;
.implements Lcom/jsyn/util/Instrument;


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field private mixer:Lcom/jsyn/unitgen/Multiply;

.field private voiceAllocator:Lcom/jsyn/util/VoiceAllocator;

.field private voices:[Lcom/jsyn/unitgen/UnitVoice;


# direct methods
.method public constructor <init>([Lcom/jsyn/unitgen/UnitVoice;)V
    .locals 9
    .param p1, "voices"    # [Lcom/jsyn/unitgen/UnitVoice;

    .line 42
    invoke-direct {p0}, Lcom/jsyn/unitgen/Circuit;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/jsyn/util/PolyphonicInstrument;->voices:[Lcom/jsyn/unitgen/UnitVoice;

    .line 44
    new-instance v0, Lcom/jsyn/util/VoiceAllocator;

    invoke-direct {v0, p1}, Lcom/jsyn/util/VoiceAllocator;-><init>([Lcom/jsyn/unitgen/UnitVoice;)V

    iput-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->voiceAllocator:Lcom/jsyn/util/VoiceAllocator;

    .line 45
    new-instance v0, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    iput-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->mixer:Lcom/jsyn/unitgen/Multiply;

    invoke-virtual {p0, v0}, Lcom/jsyn/util/PolyphonicInstrument;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 47
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 48
    .local v2, "voice":Lcom/jsyn/unitgen/UnitVoice;
    invoke-interface {v2}, Lcom/jsyn/unitgen/UnitVoice;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v3

    .line 49
    .local v3, "unit":Lcom/jsyn/unitgen/UnitGenerator;
    invoke-virtual {v3}, Lcom/jsyn/unitgen/UnitGenerator;->isEnabled()Z

    move-result v4

    .line 51
    .local v4, "wasEnabled":Z
    invoke-virtual {p0, v3}, Lcom/jsyn/util/PolyphonicInstrument;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 52
    invoke-interface {v2}, Lcom/jsyn/unitgen/UnitVoice;->getOutput()Lcom/jsyn/ports/UnitOutputPort;

    move-result-object v5

    iget-object v6, p0, Lcom/jsyn/util/PolyphonicInstrument;->mixer:Lcom/jsyn/unitgen/Multiply;

    iget-object v6, v6, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v6}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 54
    invoke-virtual {v3, v4}, Lcom/jsyn/unitgen/UnitGenerator;->setEnabled(Z)V

    .line 47
    .end local v2    # "voice":Lcom/jsyn/unitgen/UnitVoice;
    .end local v3    # "unit":Lcom/jsyn/unitgen/UnitGenerator;
    .end local v4    # "wasEnabled":Z
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 57
    :cond_0
    iget-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->mixer:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/util/PolyphonicInstrument;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 58
    iget-object v2, p0, Lcom/jsyn/util/PolyphonicInstrument;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-wide v5, 0x3fd999999999999aL    # 0.4

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    const-wide v3, 0x3f1a36e2eb1c432dL    # 1.0E-4

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 59
    invoke-virtual {p0}, Lcom/jsyn/util/PolyphonicInstrument;->exportAllInputPorts()V

    .line 60
    return-void
.end method


# virtual methods
.method public allNotesOff(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 149
    iget-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->voiceAllocator:Lcom/jsyn/util/VoiceAllocator;

    invoke-virtual {v0, p1}, Lcom/jsyn/util/VoiceAllocator;->allNotesOff(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 150
    return-void
.end method

.method public exportAllInputPorts()V
    .locals 5

    .line 70
    iget-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->voices:[Lcom/jsyn/unitgen/UnitVoice;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lcom/jsyn/unitgen/UnitVoice;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/unitgen/UnitGenerator;->getPorts()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/ports/UnitPort;

    .line 71
    .local v1, "port":Lcom/jsyn/ports/UnitPort;
    instance-of v2, v1, Lcom/jsyn/ports/UnitInputPort;

    if-eqz v2, :cond_0

    .line 72
    move-object v2, v1

    check-cast v2, Lcom/jsyn/ports/UnitInputPort;

    .line 73
    .local v2, "inputPort":Lcom/jsyn/ports/UnitInputPort;
    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v3

    .line 75
    .local v3, "voicePortName":Ljava/lang/String;
    const-string v4, "Frequency"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "Amplitude"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 76
    invoke-virtual {p0, v3}, Lcom/jsyn/util/PolyphonicInstrument;->exportNamedInputPort(Ljava/lang/String;)V

    .line 79
    .end local v1    # "port":Lcom/jsyn/ports/UnitPort;
    .end local v2    # "inputPort":Lcom/jsyn/ports/UnitInputPort;
    .end local v3    # "voicePortName":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 80
    :cond_1
    return-void
.end method

.method public exportNamedInputPort(Ljava/lang/String;)V
    .locals 7
    .param p1, "portName"    # Ljava/lang/String;

    .line 90
    const/4 v0, 0x0

    .line 91
    .local v0, "voicePort":Lcom/jsyn/ports/UnitInputPort;
    new-instance v1, Lcom/jsyn/unitgen/PassThrough;

    invoke-direct {v1}, Lcom/jsyn/unitgen/PassThrough;-><init>()V

    .line 92
    .local v1, "fanout":Lcom/jsyn/unitgen/PassThrough;
    iget-object v2, p0, Lcom/jsyn/util/PolyphonicInstrument;->voices:[Lcom/jsyn/unitgen/UnitVoice;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 93
    .local v5, "voice":Lcom/jsyn/unitgen/UnitVoice;
    invoke-interface {v5}, Lcom/jsyn/unitgen/UnitVoice;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v6

    invoke-virtual {v6, p1}, Lcom/jsyn/unitgen/UnitGenerator;->getPortByName(Ljava/lang/String;)Lcom/jsyn/ports/UnitPort;

    move-result-object v6

    move-object v0, v6

    check-cast v0, Lcom/jsyn/ports/UnitInputPort;

    .line 94
    iget-object v6, v1, Lcom/jsyn/unitgen/PassThrough;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v6, v0}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 92
    .end local v5    # "voice":Lcom/jsyn/unitgen/UnitVoice;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 96
    :cond_0
    if-eqz v0, :cond_1

    .line 97
    iget-object v2, v1, Lcom/jsyn/unitgen/PassThrough;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2, p1}, Lcom/jsyn/util/PolyphonicInstrument;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 98
    iget-object v2, v1, Lcom/jsyn/unitgen/PassThrough;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v0}, Lcom/jsyn/ports/UnitInputPort;->setup(Lcom/jsyn/ports/UnitInputPort;)V

    .line 100
    :cond_1
    return-void
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->mixer:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public declared-synchronized isOn(I)Z
    .locals 1
    .param p1, "tag"    # I

    monitor-enter p0

    .line 153
    :try_start_0
    iget-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->voiceAllocator:Lcom/jsyn/util/VoiceAllocator;

    invoke-virtual {v0, p1}, Lcom/jsyn/util/VoiceAllocator;->isOn(I)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 153
    .end local p0    # "this":Lcom/jsyn/util/PolyphonicInstrument;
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
    .locals 1
    .param p1, "tag"    # I
    .param p2, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 139
    iget-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->voiceAllocator:Lcom/jsyn/util/VoiceAllocator;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/util/VoiceAllocator;->noteOff(ILcom/softsynth/shared/time/TimeStamp;)V

    .line 140
    return-void
.end method

.method public noteOn(IDDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 7
    .param p1, "tag"    # I
    .param p2, "frequency"    # D
    .param p4, "amplitude"    # D
    .param p6, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 134
    iget-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->voiceAllocator:Lcom/jsyn/util/VoiceAllocator;

    move v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/jsyn/util/VoiceAllocator;->noteOn(IDDLcom/softsynth/shared/time/TimeStamp;)V

    .line 135
    return-void
.end method

.method public setPort(ILjava/lang/String;DLcom/softsynth/shared/time/TimeStamp;)V
    .locals 6
    .param p1, "tag"    # I
    .param p2, "portName"    # Ljava/lang/String;
    .param p3, "value"    # D
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 144
    iget-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->voiceAllocator:Lcom/jsyn/util/VoiceAllocator;

    move v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/jsyn/util/VoiceAllocator;->setPort(ILjava/lang/String;DLcom/softsynth/shared/time/TimeStamp;)V

    .line 145
    return-void
.end method

.method public usePreset(I)V
    .locals 1
    .param p1, "presetIndex"    # I

    .line 109
    invoke-virtual {p0}, Lcom/jsyn/util/PolyphonicInstrument;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jsyn/util/PolyphonicInstrument;->usePreset(ILcom/softsynth/shared/time/TimeStamp;)V

    .line 110
    return-void
.end method

.method public usePreset(ILcom/softsynth/shared/time/TimeStamp;)V
    .locals 6
    .param p1, "presetIndex"    # I
    .param p2, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 116
    iget-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->voices:[Lcom/jsyn/unitgen/UnitVoice;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 117
    .local v4, "voice":Lcom/jsyn/unitgen/UnitVoice;
    invoke-interface {v4, p1}, Lcom/jsyn/unitgen/UnitVoice;->usePreset(I)V

    .line 116
    .end local v4    # "voice":Lcom/jsyn/unitgen/UnitVoice;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 120
    :cond_0
    iget-object v0, p0, Lcom/jsyn/util/PolyphonicInstrument;->voices:[Lcom/jsyn/unitgen/UnitVoice;

    aget-object v0, v0, v2

    invoke-interface {v0}, Lcom/jsyn/unitgen/UnitVoice;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/unitgen/UnitGenerator;->getPorts()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/ports/UnitPort;

    .line 121
    .local v1, "port":Lcom/jsyn/ports/UnitPort;
    instance-of v2, v1, Lcom/jsyn/ports/UnitInputPort;

    if-eqz v2, :cond_1

    .line 122
    move-object v2, v1

    check-cast v2, Lcom/jsyn/ports/UnitInputPort;

    .line 124
    .local v2, "inputPort":Lcom/jsyn/ports/UnitInputPort;
    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/jsyn/util/PolyphonicInstrument;->getPortByName(Ljava/lang/String;)Lcom/jsyn/ports/UnitPort;

    move-result-object v3

    check-cast v3, Lcom/jsyn/ports/UnitInputPort;

    .line 125
    .local v3, "fanPort":Lcom/jsyn/ports/UnitInputPort;
    if-eqz v3, :cond_1

    iget-object v4, p0, Lcom/jsyn/util/PolyphonicInstrument;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    if-eq v3, v4, :cond_1

    .line 126
    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->get()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 129
    .end local v1    # "port":Lcom/jsyn/ports/UnitPort;
    .end local v2    # "inputPort":Lcom/jsyn/ports/UnitInputPort;
    .end local v3    # "fanPort":Lcom/jsyn/ports/UnitInputPort;
    :cond_1
    goto :goto_1

    .line 130
    :cond_2
    return-void
.end method
