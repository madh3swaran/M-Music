.class public Lcom/jsyn/instruments/DualOscillatorSynthVoice;
.super Lcom/jsyn/unitgen/Circuit;
.source "DualOscillatorSynthVoice.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitVoice;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/instruments/DualOscillatorSynthVoice$MyVoiceDescription;
    }
.end annotation


# static fields
.field private static final presetNames:[Ljava/lang/String;

.field private static voiceDescription:Lcom/jsyn/instruments/DualOscillatorSynthVoice$MyVoiceDescription;


# instance fields
.field public Q:Lcom/jsyn/ports/UnitInputPort;

.field private ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field private amplitudeBoost:Lcom/jsyn/unitgen/Multiply;

.field private amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

.field public cutoff:Lcom/jsyn/ports/UnitInputPort;

.field private cutoffAdder:Lcom/jsyn/unitgen/Add;

.field private detuneScaler1:Lcom/jsyn/unitgen/Multiply;

.field private detuneScaler2:Lcom/jsyn/unitgen/Multiply;

.field private filter:Lcom/jsyn/unitgen/FilterFourPoles;

.field private filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

.field public filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

.field public frequency:Lcom/jsyn/ports/UnitInputPort;

.field private frequencyMultiplier:Lcom/jsyn/unitgen/Multiply;

.field public frequencyScaler:Lcom/jsyn/ports/UnitInputPort;

.field private osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

.field private osc2:Lcom/jsyn/unitgen/MorphingOscillatorBL;

.field public oscShape1:Lcom/jsyn/ports/UnitInputPort;

.field public oscShape2:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 262
    const/4 v0, 0x7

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

    const/4 v1, 0x3

    const-string v2, "SoftSine"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "SquareSaw"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "SquareFifth"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Blip"

    aput-object v2, v0, v1

    sput-object v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->presetNames:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 9

    .line 66
    invoke-direct {p0}, Lcom/jsyn/unitgen/Circuit;-><init>()V

    .line 67
    new-instance v0, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->frequencyMultiplier:Lcom/jsyn/unitgen/Multiply;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 68
    new-instance v0, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 69
    new-instance v0, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitudeBoost:Lcom/jsyn/unitgen/Multiply;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 70
    new-instance v0, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->detuneScaler1:Lcom/jsyn/unitgen/Multiply;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 71
    new-instance v0, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->detuneScaler2:Lcom/jsyn/unitgen/Multiply;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 73
    new-instance v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;

    invoke-direct {v0}, Lcom/jsyn/unitgen/MorphingOscillatorBL;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 74
    new-instance v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;

    invoke-direct {v0}, Lcom/jsyn/unitgen/MorphingOscillatorBL;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc2:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 77
    new-instance v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-direct {v0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 80
    new-instance v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-direct {v0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 81
    new-instance v0, Lcom/jsyn/unitgen/FilterFourPoles;

    invoke-direct {v0}, Lcom/jsyn/unitgen/FilterFourPoles;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 82
    new-instance v0, Lcom/jsyn/unitgen/Add;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Add;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoffAdder:Lcom/jsyn/unitgen/Add;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 84
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoffAdder:Lcom/jsyn/unitgen/Add;

    iget-object v1, v1, Lcom/jsyn/unitgen/Add;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 85
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoffAdder:Lcom/jsyn/unitgen/Add;

    iget-object v0, v0, Lcom/jsyn/unitgen/Add;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    iget-object v1, v1, Lcom/jsyn/unitgen/FilterFourPoles;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 86
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->frequencyMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->detuneScaler1:Lcom/jsyn/unitgen/Multiply;

    iget-object v1, v1, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 87
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->frequencyMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->detuneScaler2:Lcom/jsyn/unitgen/Multiply;

    iget-object v1, v1, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 88
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->detuneScaler1:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v1, v1, Lcom/jsyn/unitgen/MorphingOscillatorBL;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 89
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->detuneScaler2:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc2:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v1, v1, Lcom/jsyn/unitgen/MorphingOscillatorBL;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 90
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v0, v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v1, v1, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 91
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc2:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v0, v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v1, v1, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 92
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    iget-object v1, v1, Lcom/jsyn/unitgen/FilterFourPoles;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 93
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    iget-object v0, v0, Lcom/jsyn/unitgen/FilterFourPoles;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitudeBoost:Lcom/jsyn/unitgen/Multiply;

    iget-object v1, v1, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 94
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitudeBoost:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 96
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 97
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->frequencyMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Frequency"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 98
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v0, v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->oscShape1:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "OscShape1"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 99
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc2:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v0, v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->oscShape2:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "OscShape2"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 102
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoffAdder:Lcom/jsyn/unitgen/Add;

    iget-object v0, v0, Lcom/jsyn/unitgen/Add;->inputB:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Cutoff"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 103
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Timbre"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->addPortAlias(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 104
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    iget-object v0, v0, Lcom/jsyn/unitgen/FilterFourPoles;->Q:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->Q:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 105
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->frequencyMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->frequencyScaler:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "FreqScaler"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "FilterEnvDepth"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    const-string v1, "Filter"

    invoke-virtual {v0, p0, v1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    const-string v1, "Amp"

    invoke-virtual {v0, p0, v1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V

    .line 111
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v1, v1, Lcom/jsyn/unitgen/MorphingOscillatorBL;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->setup(Lcom/jsyn/ports/UnitInputPort;)V

    .line 112
    iget-object v2, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->frequencyScaler:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v7, 0x4010000000000000L    # 4.0

    const-wide v3, 0x3fc999999999999aL    # 0.2

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 113
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    iget-object v1, v1, Lcom/jsyn/unitgen/FilterFourPoles;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->setup(Lcom/jsyn/ports/UnitInputPort;)V

    .line 115
    iget-object v2, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    const-wide v5, 0x409f400000000000L    # 2000.0

    const-wide v7, 0x40af400000000000L    # 4000.0

    const-wide v3, -0x3f50c00000000000L    # -4000.0

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 118
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v0, v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 119
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc2:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v0, v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x3fd999999999999aL    # 0.4

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 121
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {v0, p0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->setupAutoDisable(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 123
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitudeBoost:Lcom/jsyn/unitgen/Multiply;

    iget-object v1, v0, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v6, 0x4010000000000000L    # 4.0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v1 .. v7}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 124
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitudeBoost:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Pressure"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->addPortAlias(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 126
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->usePreset(I)V

    .line 127
    return-void
.end method

.method static synthetic access$000()[Ljava/lang/String;
    .locals 1

    .line 36
    sget-object v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->presetNames:[Ljava/lang/String;

    return-object v0
.end method

.method public static getVoiceDescription()Lcom/jsyn/util/VoiceDescription;
    .locals 1

    .line 294
    sget-object v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->voiceDescription:Lcom/jsyn/instruments/DualOscillatorSynthVoice$MyVoiceDescription;

    if-nez v0, :cond_0

    .line 295
    new-instance v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice$MyVoiceDescription;

    invoke-direct {v0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice$MyVoiceDescription;-><init>()V

    sput-object v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->voiceDescription:Lcom/jsyn/instruments/DualOscillatorSynthVoice$MyVoiceDescription;

    .line 297
    :cond_0
    sget-object v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->voiceDescription:Lcom/jsyn/instruments/DualOscillatorSynthVoice$MyVoiceDescription;

    return-object v0
.end method

.method private setDetunePitch(D)V
    .locals 4
    .param p1, "semitoneOffset"    # D

    .line 135
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, p1

    .line 136
    .local v0, "halfOffset":D
    invoke-direct {p0, v0, v1}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->setDetunePitch1(D)V

    .line 137
    neg-double v2, v0

    invoke-direct {p0, v2, v3}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->setDetunePitch2(D)V

    .line 138
    return-void
.end method

.method private setDetunePitch1(D)V
    .locals 3
    .param p1, "semitoneOffset"    # D

    .line 145
    invoke-static {p1, p2}, Lcom/softsynth/math/AudioMath;->semitonesToFrequencyScaler(D)D

    move-result-wide v0

    .line 146
    .local v0, "scale":D
    iget-object v2, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->detuneScaler1:Lcom/jsyn/unitgen/Multiply;

    iget-object v2, v2, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v0, v1}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 147
    return-void
.end method

.method private setDetunePitch2(D)V
    .locals 3
    .param p1, "semitoneOffset"    # D

    .line 154
    invoke-static {p1, p2}, Lcom/softsynth/math/AudioMath;->semitonesToFrequencyScaler(D)D

    move-result-wide v0

    .line 155
    .local v0, "scale":D
    iget-object v2, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->detuneScaler2:Lcom/jsyn/unitgen/Multiply;

    iget-object v2, v2, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v0, v1}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 156
    return-void
.end method


# virtual methods
.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public noteOff(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 160
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p1}, Lcom/jsyn/ports/UnitGatePort;->off(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 161
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p1}, Lcom/jsyn/ports/UnitGatePort;->off(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 162
    return-void
.end method

.method public noteOn(DDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "freq"    # D
    .param p3, "ampl"    # D
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 166
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p1, p2, p5}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 167
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p3, p4, p5}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 168
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p5}, Lcom/jsyn/ports/UnitGatePort;->on(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 169
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p5}, Lcom/jsyn/ports/UnitGatePort;->on(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 170
    return-void
.end method

.method public reset()V
    .locals 5

    .line 179
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v0, v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 180
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc2:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v0, v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 181
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x3f747ae147ae147bL    # 0.005

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 182
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x3fc999999999999aL    # 0.2

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 183
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 184
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 185
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v3, 0x3f847ae147ae147bL    # 0.01

    invoke-virtual {v0, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 186
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v3, 0x3fe3333333333333L    # 0.6

    invoke-virtual {v0, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 187
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    const-wide v3, 0x3fd999999999999aL    # 0.4

    invoke-virtual {v0, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 188
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 189
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x407f400000000000L    # 500.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 190
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x40a7700000000000L    # 3000.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 191
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    invoke-virtual {v0}, Lcom/jsyn/unitgen/FilterFourPoles;->reset()V

    .line 192
    iget-object v0, p0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    iget-object v0, v0, Lcom/jsyn/unitgen/FilterFourPoles;->Q:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x400f333333333333L    # 3.9

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 193
    const-wide v0, 0x3f947ae147ae147bL    # 0.02

    invoke-direct {p0, v0, v1}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->setDetunePitch(D)V

    .line 194
    return-void
.end method

.method public usePreset(I)V
    .locals 16
    .param p1, "presetIndex"    # I

    .line 198
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->reset()V

    .line 199
    sget-object v1, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->presetNames:[Ljava/lang/String;

    array-length v1, v1

    rem-int v1, p1, v1

    .line 200
    .local v1, "n":I
    const-wide v2, 0x409f400000000000L    # 2000.0

    const-wide v4, 0x3fd3333333333333L    # 0.3

    const-wide v8, 0x3feccccccccccccdL    # 0.9

    const-wide/16 v10, 0x0

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    const-wide v14, 0x407f400000000000L    # 500.0

    const-wide v6, 0x3fb999999999999aL    # 0.1

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_0

    .line 242
    :pswitch_0
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v4, v4, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    const-wide v8, 0x3fe3333333333333L    # 0.6

    invoke-virtual {v4, v8, v9}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 243
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc2:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v4, v4, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    const-wide v8, -0x4036666666666666L    # -0.2

    invoke-virtual {v4, v8, v9}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 244
    const-wide v4, 0x3f847ae147ae147bL    # 0.01

    invoke-direct {v0, v4, v5}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->setDetunePitch1(D)V

    .line 245
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v4, v4, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v8, 0x3f747ae147ae147bL    # 0.005

    invoke-virtual {v4, v8, v9}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 246
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v4, v4, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v14, 0x3fb70a3d70a3d70aL    # 0.09

    invoke-virtual {v4, v14, v15}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 247
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v4, v4, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4, v10, v11}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 248
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v4, v4, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4, v12, v13}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 249
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v4, v4, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4, v8, v9}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 250
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v4, v4, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4, v6, v7}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 251
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v4, v4, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    const-wide v5, 0x3fd999999999999aL    # 0.4

    invoke-virtual {v4, v5, v6}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 252
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v4, v4, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4, v12, v13}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 253
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 254
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    const-wide v3, 0x40b3880000000000L    # 5000.0

    invoke-virtual {v2, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 255
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    iget-object v2, v2, Lcom/jsyn/unitgen/FilterFourPoles;->Q:Lcom/jsyn/ports/UnitInputPort;

    const-wide v3, 0x401c147ae147ae14L    # 7.02

    invoke-virtual {v2, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 256
    goto/16 :goto_0

    .line 236
    :pswitch_1
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v2, v2, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v12, v13}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 237
    invoke-direct {v0, v10, v11}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->setDetunePitch1(D)V

    .line 238
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc2:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v2, v2, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v8, v9}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 239
    const-wide/high16 v2, 0x401c000000000000L    # 7.0

    invoke-direct {v0, v2, v3}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->setDetunePitch1(D)V

    .line 240
    goto/16 :goto_0

    .line 232
    :pswitch_2
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v2, v2, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v12, v13}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 233
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc2:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v2, v2, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v10, v11}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 234
    goto/16 :goto_0

    .line 221
    :pswitch_3
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc1:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v2, v2, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    const-wide v6, -0x4013333333333333L    # -0.9

    invoke-virtual {v2, v6, v7}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 222
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->osc2:Lcom/jsyn/unitgen/MorphingOscillatorBL;

    iget-object v2, v2, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    const-wide v6, -0x4016666666666666L    # -0.8

    invoke-virtual {v2, v6, v7}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 223
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v2, v2, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v4, v5}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 224
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v2, v2, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v3, 0x3fe999999999999aL    # 0.8

    invoke-virtual {v2, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 225
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v2, v2, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    const-wide v3, 0x3fc999999999999aL    # 0.2

    invoke-virtual {v2, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 226
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v2, v2, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    const-wide v3, 0x3fe6666666666666L    # 0.7

    invoke-virtual {v2, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 227
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v14, v15}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 228
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v14, v15}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 229
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    iget-object v2, v2, Lcom/jsyn/unitgen/FilterFourPoles;->Q:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v3, 0x4008000000000000L    # 3.0

    invoke-virtual {v2, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 230
    goto :goto_0

    .line 213
    :pswitch_4
    iget-object v8, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v8, v8, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v8, v6, v7}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 214
    iget-object v6, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v6, v6, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6, v4, v5}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 215
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v4, v4, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    invoke-virtual {v4, v5, v6}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 216
    iget-object v4, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 217
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v14, v15}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 218
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    iget-object v2, v2, Lcom/jsyn/unitgen/FilterFourPoles;->Q:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    invoke-virtual {v2, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 219
    goto :goto_0

    .line 204
    :pswitch_5
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v2, v2, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v6, v7}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 205
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v2, v2, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v8, v9}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 206
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v2, v2, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v6, v7}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 207
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v2, v2, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v6, v7}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 208
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v14, v15}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 209
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v14, v15}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 210
    iget-object v2, v0, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->filter:Lcom/jsyn/unitgen/FilterFourPoles;

    iget-object v2, v2, Lcom/jsyn/unitgen/FilterFourPoles;->Q:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v3, 0x4008000000000000L    # 3.0

    invoke-virtual {v2, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 211
    goto :goto_0

    .line 202
    :pswitch_6
    nop

    .line 260
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
