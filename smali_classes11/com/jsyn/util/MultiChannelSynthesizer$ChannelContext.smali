.class Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
.super Ljava/lang/Object;
.source "MultiChannelSynthesizer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/util/MultiChannelSynthesizer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChannelContext"
.end annotation


# instance fields
.field private bendRangeOctaves:D

.field private channelIndex:I

.field private groupContext:Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;

.field private lfo:Lcom/jsyn/unitgen/UnitOscillator;

.field private panner:Lcom/jsyn/unitgen/Pan;

.field private pitchToLinear:Lcom/jsyn/unitgen/PowerOfTwo;

.field private presetIndex:I

.field private pressureRamp:Lcom/jsyn/unitgen/LinearRamp;

.field private rhythm:Z

.field final synthetic this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

.field private timbreRamp:Lcom/jsyn/unitgen/LinearRamp;

.field private vibratoRate:D

.field voiceOperation:Lcom/jsyn/util/VoiceOperation;

.field private volumeMultiplier:Lcom/jsyn/unitgen/Multiply;

.field private volumeRamp:Lcom/jsyn/unitgen/ExponentialRamp;


# direct methods
.method constructor <init>(Lcom/jsyn/util/MultiChannelSynthesizer;I)V
    .locals 2
    .param p2, "channelIndex"    # I

    .line 96
    iput-object p1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    const-wide/high16 v0, 0x4014000000000000L    # 5.0

    iput-wide v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->vibratoRate:D

    .line 90
    const-wide v0, 0x3fc5555555555555L    # 0.16666666666666666

    iput-wide v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->bendRangeOctaves:D

    .line 104
    new-instance p1, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext$1;

    invoke-direct {p1, p0}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext$1;-><init>(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;)V

    iput-object p1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->voiceOperation:Lcom/jsyn/util/VoiceOperation;

    .line 97
    iput p2, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->channelIndex:I

    .line 98
    const/16 p1, 0x9

    if-ne p2, p1, :cond_0

    .line 99
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->rhythm:Z

    .line 100
    const/16 p1, 0x80

    iput p1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->presetIndex:I

    .line 102
    :cond_0
    return-void
.end method

.method static synthetic access$100(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;)I
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    .line 81
    iget v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->presetIndex:I

    return v0
.end method

.method static synthetic access$200(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;Lcom/jsyn/unitgen/UnitVoice;)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    .param p1, "x1"    # Lcom/jsyn/unitgen/UnitVoice;

    .line 81
    invoke-direct {p0, p1}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->connectVoice(Lcom/jsyn/unitgen/UnitVoice;)V

    return-void
.end method

.method private connectVoice(Lcom/jsyn/unitgen/UnitVoice;)V
    .locals 6
    .param p1, "voice"    # Lcom/jsyn/unitgen/UnitVoice;

    .line 141
    invoke-interface {p1}, Lcom/jsyn/unitgen/UnitVoice;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    .line 143
    .local v0, "ugen":Lcom/jsyn/unitgen/UnitGenerator;
    nop

    .line 144
    const-string v1, "FreqScaler"

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/UnitGenerator;->getPortByName(Ljava/lang/String;)Lcom/jsyn/ports/UnitPort;

    move-result-object v1

    check-cast v1, Lcom/jsyn/ports/UnitInputPort;

    .line 145
    .local v1, "freqMod":Lcom/jsyn/ports/UnitInputPort;
    if-eqz v1, :cond_0

    .line 146
    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->disconnectAll()V

    .line 147
    iget-object v2, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pitchToLinear:Lcom/jsyn/unitgen/PowerOfTwo;

    iget-object v2, v2, Lcom/jsyn/unitgen/PowerOfTwo;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 149
    :cond_0
    nop

    .line 150
    const-string v2, "Timbre"

    invoke-virtual {v0, v2}, Lcom/jsyn/unitgen/UnitGenerator;->getPortByName(Ljava/lang/String;)Lcom/jsyn/ports/UnitPort;

    move-result-object v2

    check-cast v2, Lcom/jsyn/ports/UnitInputPort;

    .line 151
    .local v2, "timbrePort":Lcom/jsyn/ports/UnitInputPort;
    if-eqz v2, :cond_1

    .line 152
    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->disconnectAll()V

    .line 153
    iget-object v3, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->timbreRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v3, v3, Lcom/jsyn/unitgen/LinearRamp;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 154
    iget-object v3, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->timbreRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v3, v3, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3, v2}, Lcom/jsyn/ports/UnitInputPort;->setup(Lcom/jsyn/ports/UnitInputPort;)V

    .line 156
    :cond_1
    nop

    .line 157
    const-string v3, "Pressure"

    invoke-virtual {v0, v3}, Lcom/jsyn/unitgen/UnitGenerator;->getPortByName(Ljava/lang/String;)Lcom/jsyn/ports/UnitPort;

    move-result-object v3

    check-cast v3, Lcom/jsyn/ports/UnitInputPort;

    .line 158
    .local v3, "pressurePort":Lcom/jsyn/ports/UnitInputPort;
    if-eqz v3, :cond_2

    .line 159
    invoke-virtual {v3}, Lcom/jsyn/ports/UnitInputPort;->disconnectAll()V

    .line 160
    iget-object v4, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pressureRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v4, v4, Lcom/jsyn/unitgen/LinearRamp;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v4, v3}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 161
    iget-object v4, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pressureRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v4, v4, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4, v3}, Lcom/jsyn/ports/UnitInputPort;->setup(Lcom/jsyn/ports/UnitInputPort;)V

    .line 163
    :cond_2
    invoke-interface {p1}, Lcom/jsyn/unitgen/UnitVoice;->getOutput()Lcom/jsyn/ports/UnitOutputPort;

    move-result-object v4

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitOutputPort;->disconnectAll()V

    .line 164
    invoke-interface {p1}, Lcom/jsyn/unitgen/UnitVoice;->getOutput()Lcom/jsyn/ports/UnitOutputPort;

    move-result-object v4

    iget-object v5, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->volumeMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v5, v5, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4, v5}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 165
    return-void
.end method

.method private makeNoteTag(I)I
    .locals 1
    .param p1, "noteNumber"    # I

    .line 184
    iget v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->channelIndex:I

    shl-int/lit8 v0, v0, 0x8

    add-int/2addr v0, p1

    return v0
.end method


# virtual methods
.method noteOff(ID)V
    .locals 1
    .param p1, "noteNumber"    # I
    .param p2, "amplitude"    # D

    .line 188
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$000(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/Synthesizer;

    move-result-object v0

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->noteOff(IDLcom/softsynth/shared/time/TimeStamp;)V

    .line 189
    return-void
.end method

.method noteOff(IDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 2
    .param p1, "noteNumber"    # I
    .param p2, "amplitude"    # D
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 192
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->groupContext:Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->access$500(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;)Lcom/jsyn/util/VoiceAllocator;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->makeNoteTag(I)I

    move-result v1

    invoke-virtual {v0, v1, p4}, Lcom/jsyn/util/VoiceAllocator;->noteOff(ILcom/softsynth/shared/time/TimeStamp;)V

    .line 193
    return-void
.end method

.method noteOn(ID)V
    .locals 1
    .param p1, "noteNumber"    # I
    .param p2, "amplitude"    # D

    .line 196
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$000(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/Synthesizer;

    move-result-object v0

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->noteOn(IDLcom/softsynth/shared/time/TimeStamp;)V

    .line 197
    return-void
.end method

.method noteOn(IDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 10
    .param p1, "noteNumber"    # I
    .param p2, "amplitude"    # D
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 200
    int-to-double v0, p1

    invoke-static {v0, v1}, Lcom/softsynth/math/AudioMath;->pitchToFrequency(D)D

    move-result-wide v0

    .line 201
    .local v0, "frequency":D
    iget-object v2, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->groupContext:Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;

    invoke-static {v2}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->access$500(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;)Lcom/jsyn/util/VoiceAllocator;

    move-result-object v2

    invoke-direct {p0, p1}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->makeNoteTag(I)I

    move-result v3

    iget-object v8, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->voiceOperation:Lcom/jsyn/util/VoiceOperation;

    move-wide v4, v0

    move-wide v6, p2

    move-object v9, p4

    invoke-virtual/range {v2 .. v9}, Lcom/jsyn/util/VoiceAllocator;->noteOn(IDDLcom/jsyn/util/VoiceOperation;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 203
    return-void
.end method

.method programChange(I)V
    .locals 2
    .param p1, "program"    # I

    .line 168
    iget-boolean v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->rhythm:Z

    if-nez v0, :cond_0

    .line 169
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->groupContext:Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->access$400(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;)Lcom/jsyn/util/VoiceDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/util/VoiceDescription;->getPresetCount()I

    move-result v0

    rem-int v0, p1, v0

    .line 170
    .local v0, "programWrapped":I
    iget-object v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->groupContext:Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;

    invoke-static {v1}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->access$400(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;)Lcom/jsyn/util/VoiceDescription;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jsyn/util/VoiceDescription;->getPresetNames()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v0

    .line 172
    .local v1, "name":Ljava/lang/String;
    iput v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->presetIndex:I

    .line 174
    .end local v0    # "programWrapped":I
    .end local v1    # "name":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method public setBendRange(D)V
    .locals 2
    .param p1, "semitones"    # D

    .line 210
    const-wide/high16 v0, 0x4028000000000000L    # 12.0

    div-double v0, p1, v0

    iput-wide v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->bendRangeOctaves:D

    .line 211
    return-void
.end method

.method public setPan(D)V
    .locals 1
    .param p1, "pan"    # D

    .line 226
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->panner:Lcom/jsyn/unitgen/Pan;

    iget-object v0, v0, Lcom/jsyn/unitgen/Pan;->pan:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 227
    return-void
.end method

.method public setPitchBend(D)V
    .locals 3
    .param p1, "offset"    # D

    .line 206
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pitchToLinear:Lcom/jsyn/unitgen/PowerOfTwo;

    iget-object v0, v0, Lcom/jsyn/unitgen/PowerOfTwo;->input:Lcom/jsyn/ports/UnitInputPort;

    iget-wide v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->bendRangeOctaves:D

    mul-double/2addr v1, p1

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 207
    return-void
.end method

.method public setPressure(D)V
    .locals 9
    .param p1, "pressure"    # D

    .line 243
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pressureRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v0, v0, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getMinimum()D

    move-result-wide v0

    .line 244
    .local v0, "min":D
    iget-object v2, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pressureRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v2, v2, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getMaximum()D

    move-result-wide v2

    .line 245
    .local v2, "max":D
    div-double v4, v2, v0

    .line 246
    .local v4, "ratio":D
    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    mul-double/2addr v6, v0

    .line 247
    .local v6, "value":D
    iget-object v8, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pressureRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v8, v8, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v8, v6, v7}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 248
    return-void
.end method

.method public setTimbre(D)V
    .locals 7
    .param p1, "timbre"    # D

    .line 233
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->timbreRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v0, v0, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getMinimum()D

    move-result-wide v0

    .line 234
    .local v0, "min":D
    iget-object v2, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->timbreRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v2, v2, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getMaximum()D

    move-result-wide v2

    .line 235
    .local v2, "max":D
    sub-double v4, v2, v0

    mul-double/2addr v4, p1

    add-double/2addr v4, v0

    .line 236
    .local v4, "value":D
    iget-object v6, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->timbreRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v6, v6, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6, v4, v5}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 237
    return-void
.end method

.method public setVibratoDepth(D)V
    .locals 1
    .param p1, "semitones"    # D

    .line 214
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->lfo:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v0, v0, Lcom/jsyn/unitgen/UnitOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 215
    return-void
.end method

.method public setVolume(D)V
    .locals 9
    .param p1, "volume"    # D

    .line 218
    const-wide v0, 0x3ef09e6a4f05e621L    # 1.5848931924611107E-5

    .line 219
    .local v0, "min":D
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 220
    .local v2, "max":D
    div-double v4, v2, v0

    .line 221
    .local v4, "ratio":D
    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    mul-double/2addr v6, v0

    .line 222
    .local v6, "value":D
    iget-object v8, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->volumeRamp:Lcom/jsyn/unitgen/ExponentialRamp;

    iget-object v8, v8, Lcom/jsyn/unitgen/ExponentialRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v8, v6, v7}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 223
    return-void
.end method

.method setup(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;)V
    .locals 5
    .param p1, "groupContext"    # Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;

    .line 113
    iput-object p1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->groupContext:Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;

    .line 114
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$000(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v1, Lcom/jsyn/unitgen/PowerOfTwo;

    invoke-direct {v1}, Lcom/jsyn/unitgen/PowerOfTwo;-><init>()V

    iput-object v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pitchToLinear:Lcom/jsyn/unitgen/PowerOfTwo;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 115
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$000(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v1, Lcom/jsyn/unitgen/SineOscillator;

    invoke-direct {v1}, Lcom/jsyn/unitgen/SineOscillator;-><init>()V

    iput-object v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->lfo:Lcom/jsyn/unitgen/UnitOscillator;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 119
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$000(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v1, Lcom/jsyn/unitgen/LinearRamp;

    invoke-direct {v1}, Lcom/jsyn/unitgen/LinearRamp;-><init>()V

    iput-object v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->timbreRamp:Lcom/jsyn/unitgen/LinearRamp;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 120
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->timbreRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v0, v0, Lcom/jsyn/unitgen/LinearRamp;->time:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x3f947ae147ae147bL    # 0.02

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 121
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$000(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v3, Lcom/jsyn/unitgen/LinearRamp;

    invoke-direct {v3}, Lcom/jsyn/unitgen/LinearRamp;-><init>()V

    iput-object v3, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pressureRamp:Lcom/jsyn/unitgen/LinearRamp;

    invoke-interface {v0, v3}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 122
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pressureRamp:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v0, v0, Lcom/jsyn/unitgen/LinearRamp;->time:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 123
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$000(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v3, Lcom/jsyn/unitgen/ExponentialRamp;

    invoke-direct {v3}, Lcom/jsyn/unitgen/ExponentialRamp;-><init>()V

    iput-object v3, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->volumeRamp:Lcom/jsyn/unitgen/ExponentialRamp;

    invoke-interface {v0, v3}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 124
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->volumeRamp:Lcom/jsyn/unitgen/ExponentialRamp;

    iget-object v0, v0, Lcom/jsyn/unitgen/ExponentialRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 125
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->volumeRamp:Lcom/jsyn/unitgen/ExponentialRamp;

    iget-object v0, v0, Lcom/jsyn/unitgen/ExponentialRamp;->time:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 126
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$000(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v1, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v1}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    iput-object v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->volumeMultiplier:Lcom/jsyn/unitgen/Multiply;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 127
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$000(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/Synthesizer;

    move-result-object v0

    new-instance v1, Lcom/jsyn/unitgen/Pan;

    invoke-direct {v1}, Lcom/jsyn/unitgen/Pan;-><init>()V

    iput-object v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->panner:Lcom/jsyn/unitgen/Pan;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 129
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pitchToLinear:Lcom/jsyn/unitgen/PowerOfTwo;

    iget-object v0, v0, Lcom/jsyn/unitgen/PowerOfTwo;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->setValueAdded(Z)V

    .line 130
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->lfo:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v0, v0, Lcom/jsyn/unitgen/UnitOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->pitchToLinear:Lcom/jsyn/unitgen/PowerOfTwo;

    iget-object v2, v2, Lcom/jsyn/unitgen/PowerOfTwo;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 131
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->lfo:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v0, v0, Lcom/jsyn/unitgen/UnitOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 132
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->lfo:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v0, v0, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    iget-wide v2, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->vibratoRate:D

    invoke-virtual {v0, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 134
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->volumeRamp:Lcom/jsyn/unitgen/ExponentialRamp;

    iget-object v0, v0, Lcom/jsyn/unitgen/ExponentialRamp;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->volumeMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v2, v2, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 135
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->volumeMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->panner:Lcom/jsyn/unitgen/Pan;

    iget-object v2, v2, Lcom/jsyn/unitgen/Pan;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 136
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->panner:Lcom/jsyn/unitgen/Pan;

    iget-object v0, v0, Lcom/jsyn/unitgen/Pan;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-static {v2}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$300(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/unitgen/TwoInDualOut;

    move-result-object v2

    iget-object v2, v2, Lcom/jsyn/unitgen/TwoInDualOut;->inputA:Lcom/jsyn/ports/UnitInputPort;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 137
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->panner:Lcom/jsyn/unitgen/Pan;

    iget-object v0, v0, Lcom/jsyn/unitgen/Pan;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-static {v2}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$300(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/unitgen/TwoInDualOut;

    move-result-object v2

    iget-object v2, v2, Lcom/jsyn/unitgen/TwoInDualOut;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 138
    return-void
.end method
