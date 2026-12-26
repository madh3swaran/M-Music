.class public Lcom/jsyn/instruments/SubtractiveSynthVoice;
.super Lcom/jsyn/unitgen/Circuit;
.source "SubtractiveSynthVoice.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitVoice;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/instruments/SubtractiveSynthVoice$MyVoiceDescription;
    }
.end annotation


# static fields
.field static presetNames:[Ljava/lang/String;


# instance fields
.field public Q:Lcom/jsyn/ports/UnitInputPort;

.field private ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public cutoff:Lcom/jsyn/ports/UnitInputPort;

.field private cutoffAdder:Lcom/jsyn/unitgen/Add;

.field public cutoffRange:Lcom/jsyn/ports/UnitInputPort;

.field private filter:Lcom/jsyn/unitgen/FilterLowPass;

.field private filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

.field public frequency:Lcom/jsyn/ports/UnitInputPort;

.field private frequencyScaler:Lcom/jsyn/unitgen/Multiply;

.field private osc:Lcom/jsyn/unitgen/UnitOscillator;

.field public pitchModulation:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 149
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "FastSaw"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "SlowSaw"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "BrightSaw"

    aput-object v2, v0, v1

    sput-object v0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->presetNames:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 9

    .line 57
    invoke-direct {p0}, Lcom/jsyn/unitgen/Circuit;-><init>()V

    .line 58
    new-instance v0, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->frequencyScaler:Lcom/jsyn/unitgen/Multiply;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 60
    new-instance v0, Lcom/jsyn/unitgen/SawtoothOscillatorBL;

    invoke-direct {v0}, Lcom/jsyn/unitgen/SawtoothOscillatorBL;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->osc:Lcom/jsyn/unitgen/UnitOscillator;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 63
    new-instance v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-direct {v0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 66
    new-instance v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-direct {v0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 67
    new-instance v0, Lcom/jsyn/unitgen/FilterLowPass;

    invoke-direct {v0}, Lcom/jsyn/unitgen/FilterLowPass;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 68
    new-instance v0, Lcom/jsyn/unitgen/Add;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Add;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoffAdder:Lcom/jsyn/unitgen/Add;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 70
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoffAdder:Lcom/jsyn/unitgen/Add;

    iget-object v1, v1, Lcom/jsyn/unitgen/Add;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 71
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoffAdder:Lcom/jsyn/unitgen/Add;

    iget-object v0, v0, Lcom/jsyn/unitgen/Add;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v1, v1, Lcom/jsyn/unitgen/FilterLowPass;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 72
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->frequencyScaler:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->osc:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v1, v1, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 73
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->osc:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v0, v0, Lcom/jsyn/unitgen/UnitOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v1, v1, Lcom/jsyn/unitgen/FilterLowPass;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 74
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v0, v0, Lcom/jsyn/unitgen/FilterLowPass;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 76
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->osc:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v0, v0, Lcom/jsyn/unitgen/UnitOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 77
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->frequencyScaler:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Frequency"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 78
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->frequencyScaler:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->pitchModulation:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "PitchMod"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 79
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoffAdder:Lcom/jsyn/unitgen/Add;

    iget-object v0, v0, Lcom/jsyn/unitgen/Add;->inputB:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Cutoff"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 80
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoffRange:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "CutoffRange"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 81
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v0, v0, Lcom/jsyn/unitgen/FilterLowPass;->Q:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->Q:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 83
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    const-string v1, "Amp"

    invoke-virtual {v0, p0, v1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V

    .line 84
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    const-string v1, "Filter"

    invoke-virtual {v0, p0, v1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V

    .line 86
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->osc:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v1, v1, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->setup(Lcom/jsyn/ports/UnitInputPort;)V

    .line 87
    iget-object v2, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->pitchModulation:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v7, 0x4010000000000000L    # 4.0

    const-wide v3, 0x3fc999999999999aL    # 0.2

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 88
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v1, v1, Lcom/jsyn/unitgen/FilterLowPass;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->setup(Lcom/jsyn/ports/UnitInputPort;)V

    .line 89
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoffRange:Lcom/jsyn/ports/UnitInputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v1, v1, Lcom/jsyn/unitgen/FilterLowPass;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->setup(Lcom/jsyn/ports/UnitInputPort;)V

    .line 92
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {v0, p0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->setupAutoDisable(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 94
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->usePreset(I)V

    .line 95
    return-void
.end method

.method public static getVoiceDescription()Lcom/jsyn/util/VoiceDescription;
    .locals 1

    .line 179
    new-instance v0, Lcom/jsyn/instruments/SubtractiveSynthVoice$MyVoiceDescription;

    invoke-direct {v0}, Lcom/jsyn/instruments/SubtractiveSynthVoice$MyVoiceDescription;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public noteOff(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 99
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p1}, Lcom/jsyn/ports/UnitGatePort;->off(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 100
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p1}, Lcom/jsyn/ports/UnitGatePort;->off(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 101
    return-void
.end method

.method public noteOn(DDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "freq"    # D
    .param p3, "ampl"    # D
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 105
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p1, p2, p5}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 106
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p3, p4, p5}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 108
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p5}, Lcom/jsyn/ports/UnitGatePort;->on(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 109
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p5}, Lcom/jsyn/ports/UnitGatePort;->on(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 110
    return-void
.end method

.method public usePreset(I)V
    .locals 11
    .param p1, "presetIndex"    # I

    .line 119
    sget-object v0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->presetNames:[Ljava/lang/String;

    array-length v0, v0

    rem-int v0, p1, v0

    .line 120
    .local v0, "n":I
    const-wide v1, 0x3fd3333333333333L    # 0.3

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    const-wide v5, 0x3fc999999999999aL    # 0.2

    const-wide v7, 0x407f400000000000L    # 500.0

    packed-switch v0, :pswitch_data_0

    .line 139
    iget-object v5, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v5, v5, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v9, 0x3fb999999999999aL    # 0.1

    invoke-virtual {v5, v9, v10}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 140
    iget-object v5, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v5, v5, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 141
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 142
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    const-wide v2, 0x409f400000000000L    # 2000.0

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 143
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoffRange:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v7, v8}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 144
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v1, v1, Lcom/jsyn/unitgen/FilterLowPass;->Q:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    goto :goto_0

    .line 130
    :pswitch_0
    iget-object v9, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v9, v9, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v9, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 131
    iget-object v3, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v3, v3, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 132
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v5, v6}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 133
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v7, v8}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 134
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoffRange:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v7, v8}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 135
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v1, v1, Lcom/jsyn/unitgen/FilterLowPass;->Q:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 136
    goto :goto_0

    .line 122
    :pswitch_1
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v2, 0x3f847ae147ae147bL    # 0.01

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 123
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v5, v6}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 124
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 125
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v7, v8}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 126
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->cutoffRange:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v7, v8}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 127
    iget-object v1, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v1, v1, Lcom/jsyn/unitgen/FilterLowPass;->Q:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 128
    nop

    .line 147
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
