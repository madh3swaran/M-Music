.class public Lcom/jsyn/instruments/WaveShapingVoice;
.super Lcom/jsyn/unitgen/Circuit;
.source "WaveShapingVoice.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitVoice;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/instruments/WaveShapingVoice$MyVoiceDescription;
    }
.end annotation


# static fields
.field private static final CHEBYSHEV_ORDER:I = 0xb

.field private static final NUM_PRESETS:I = 0x3

.field private static chebyshevTable:Lcom/jsyn/data/DoubleTable; = null

.field private static final serialVersionUID:J = -0x258753c853134439L


# instance fields
.field private ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public frequency:Lcom/jsyn/ports/UnitInputPort;

.field private frequencyScaler:Lcom/jsyn/unitgen/Multiply;

.field public function:Lcom/jsyn/ports/UnitFunctionPort;

.field private osc:Lcom/jsyn/unitgen/UnitOscillator;

.field public pitchModulation:Lcom/jsyn/ports/UnitInputPort;

.field public range:Lcom/jsyn/ports/UnitInputPort;

.field private rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

.field private waveShaper:Lcom/jsyn/unitgen/FunctionEvaluator;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 61
    new-instance v0, Lcom/softsynth/math/PolynomialTableData;

    .line 62
    const/16 v1, 0xb

    invoke-static {v1}, Lcom/softsynth/math/ChebyshevPolynomial;->T(I)Lcom/softsynth/math/Polynomial;

    move-result-object v1

    const/16 v2, 0x400

    invoke-direct {v0, v1, v2}, Lcom/softsynth/math/PolynomialTableData;-><init>(Lcom/softsynth/math/Polynomial;I)V

    .line 63
    .local v0, "chebData":Lcom/softsynth/math/PolynomialTableData;
    new-instance v1, Lcom/jsyn/data/DoubleTable;

    invoke-virtual {v0}, Lcom/softsynth/math/PolynomialTableData;->getData()[D

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/jsyn/data/DoubleTable;-><init>([D)V

    sput-object v1, Lcom/jsyn/instruments/WaveShapingVoice;->chebyshevTable:Lcom/jsyn/data/DoubleTable;

    .line 64
    .end local v0    # "chebData":Lcom/softsynth/math/PolynomialTableData;
    return-void
.end method

.method public constructor <init>()V
    .locals 17

    .line 66
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/jsyn/unitgen/Circuit;-><init>()V

    .line 67
    new-instance v1, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v1}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    iput-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->frequencyScaler:Lcom/jsyn/unitgen/Multiply;

    invoke-virtual {v0, v1}, Lcom/jsyn/instruments/WaveShapingVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 68
    new-instance v1, Lcom/jsyn/unitgen/SineOscillator;

    invoke-direct {v1}, Lcom/jsyn/unitgen/SineOscillator;-><init>()V

    iput-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->osc:Lcom/jsyn/unitgen/UnitOscillator;

    invoke-virtual {v0, v1}, Lcom/jsyn/instruments/WaveShapingVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 69
    new-instance v1, Lcom/jsyn/unitgen/FunctionEvaluator;

    invoke-direct {v1}, Lcom/jsyn/unitgen/FunctionEvaluator;-><init>()V

    iput-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->waveShaper:Lcom/jsyn/unitgen/FunctionEvaluator;

    invoke-virtual {v0, v1}, Lcom/jsyn/instruments/WaveShapingVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 70
    new-instance v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-direct {v1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;-><init>()V

    iput-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {v0, v1}, Lcom/jsyn/instruments/WaveShapingVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 71
    new-instance v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-direct {v1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;-><init>()V

    iput-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {v0, v1}, Lcom/jsyn/instruments/WaveShapingVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 73
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/instruments/WaveShapingVoice;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 74
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->osc:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v1, v1, Lcom/jsyn/unitgen/UnitOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->range:Lcom/jsyn/ports/UnitInputPort;

    const-string v2, "Range"

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/instruments/WaveShapingVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 75
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->waveShaper:Lcom/jsyn/unitgen/FunctionEvaluator;

    iget-object v1, v1, Lcom/jsyn/unitgen/FunctionEvaluator;->function:Lcom/jsyn/ports/UnitFunctionPort;

    iput-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->function:Lcom/jsyn/ports/UnitFunctionPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/instruments/WaveShapingVoice;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 76
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->frequencyScaler:Lcom/jsyn/unitgen/Multiply;

    iget-object v1, v1, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Frequency"

    invoke-virtual {v0, v1, v3}, Lcom/jsyn/instruments/WaveShapingVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 77
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->frequencyScaler:Lcom/jsyn/unitgen/Multiply;

    iget-object v1, v1, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->pitchModulation:Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "PitchMod"

    invoke-virtual {v0, v1, v3}, Lcom/jsyn/instruments/WaveShapingVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 79
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    const-string v3, "Amp"

    invoke-virtual {v1, v0, v3}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V

    .line 80
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {v1, v0, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V

    .line 82
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->function:Lcom/jsyn/ports/UnitFunctionPort;

    sget-object v2, Lcom/jsyn/instruments/WaveShapingVoice;->chebyshevTable:Lcom/jsyn/data/DoubleTable;

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitFunctionPort;->set(Lcom/jsyn/data/Function;)V

    .line 85
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->osc:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v1, v1, Lcom/jsyn/unitgen/UnitOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, v0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v2, v2, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 86
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, v0, Lcom/jsyn/instruments/WaveShapingVoice;->waveShaper:Lcom/jsyn/unitgen/FunctionEvaluator;

    iget-object v2, v2, Lcom/jsyn/unitgen/FunctionEvaluator;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 87
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, v0, Lcom/jsyn/instruments/WaveShapingVoice;->waveShaper:Lcom/jsyn/unitgen/FunctionEvaluator;

    iget-object v2, v2, Lcom/jsyn/unitgen/FunctionEvaluator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 88
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->frequencyScaler:Lcom/jsyn/unitgen/Multiply;

    iget-object v1, v1, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, v0, Lcom/jsyn/instruments/WaveShapingVoice;->osc:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v2, v2, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 91
    iget-object v3, v0, Lcom/jsyn/instruments/WaveShapingVoice;->pitchModulation:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    const-wide v4, 0x3fb999999999999aL    # 0.1

    invoke-virtual/range {v3 .. v9}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 92
    iget-object v10, v0, Lcom/jsyn/instruments/WaveShapingVoice;->range:Lcom/jsyn/ports/UnitInputPort;

    const-wide v13, 0x3fe999999999999aL    # 0.8

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    const-wide v11, 0x3fb999999999999aL    # 0.1

    invoke-virtual/range {v10 .. v16}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 93
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    iget-object v2, v0, Lcom/jsyn/instruments/WaveShapingVoice;->osc:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v2, v2, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitInputPort;->setup(Lcom/jsyn/ports/UnitInputPort;)V

    .line 94
    iget-object v3, v0, Lcom/jsyn/instruments/WaveShapingVoice;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    const-wide/16 v4, 0x0

    invoke-virtual/range {v3 .. v9}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 97
    iget-object v1, v0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {v1, v0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->setupAutoDisable(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 99
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/jsyn/instruments/WaveShapingVoice;->usePreset(I)V

    .line 100
    return-void
.end method

.method public static getVoiceDescription()Lcom/jsyn/util/VoiceDescription;
    .locals 1

    .line 184
    new-instance v0, Lcom/jsyn/instruments/WaveShapingVoice$MyVoiceDescription;

    invoke-direct {v0}, Lcom/jsyn/instruments/WaveShapingVoice$MyVoiceDescription;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/jsyn/instruments/WaveShapingVoice;->waveShaper:Lcom/jsyn/unitgen/FunctionEvaluator;

    iget-object v0, v0, Lcom/jsyn/unitgen/FunctionEvaluator;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public noteOff(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 117
    iget-object v0, p0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p1}, Lcom/jsyn/ports/UnitGatePort;->off(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 118
    iget-object v0, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p1}, Lcom/jsyn/ports/UnitGatePort;->off(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 119
    return-void
.end method

.method public noteOn(DDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "freq"    # D
    .param p3, "amp"    # D
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 109
    iget-object v0, p0, Lcom/jsyn/instruments/WaveShapingVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p1, p2, p5}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 110
    iget-object v0, p0, Lcom/jsyn/instruments/WaveShapingVoice;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p3, p4, p5}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 111
    iget-object v0, p0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p5}, Lcom/jsyn/ports/UnitGatePort;->on(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 112
    iget-object v0, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p5}, Lcom/jsyn/ports/UnitGatePort;->on(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 113
    return-void
.end method

.method public usePreset(I)V
    .locals 14
    .param p1, "presetIndex"    # I

    .line 123
    rem-int/lit8 v0, p1, 0x3

    .line 124
    .local v0, "n":I
    const-wide v1, 0x3fd3333333333333L    # 0.3

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    const-wide v5, 0x3f847ae147ae147bL    # 0.01

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    const-wide v9, 0x3fc999999999999aL    # 0.2

    packed-switch v0, :pswitch_data_0

    .line 144
    iget-object v11, p0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v11, v11, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v12, 0x3fb999999999999aL    # 0.1

    invoke-virtual {v11, v12, v13}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 145
    iget-object v11, p0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v11, v11, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v11, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 146
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 147
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v5, v6}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 148
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v9, v10}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 149
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 150
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v7, v8}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    goto :goto_0

    .line 135
    :pswitch_0
    iget-object v5, p0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v5, v5, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 136
    iget-object v5, p0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v5, v5, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 137
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v9, v10}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 138
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v5, 0x3f9eb851eb851eb8L    # 0.03

    invoke-virtual {v1, v5, v6}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 139
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v9, v10}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 140
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 141
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v7, v8}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 142
    goto :goto_0

    .line 126
    :pswitch_1
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v5, v6}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 127
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v9, v10}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 128
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v7, v8}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 129
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v5, v6}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 130
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v9, v10}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 131
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    const-wide v2, 0x3fd999999999999aL    # 0.4

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 132
    iget-object v1, p0, Lcom/jsyn/instruments/WaveShapingVoice;->rangeEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v7, v8}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 133
    nop

    .line 153
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
