.class final Landroidx/media3/decoder/midi/SonivoxSynthVoice;
.super Lcom/jsyn/unitgen/Circuit;
.source "SonivoxSynthVoice.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitVoice;


# static fields
.field private static final AMPLITUDE_SCALER:D = 10.0

.field private static final DEFAULT_FILTER_CUTOFF:D = 4000.0

.field private static final FILTER_ENABLED:Z = false


# instance fields
.field private final ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

.field private final amplitude:Lcom/jsyn/ports/UnitInputPort;

.field private final amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

.field private final cutoff:Lcom/jsyn/ports/UnitInputPort;

.field private final filter:Lcom/jsyn/unitgen/FilterLowPass;

.field private final filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

.field private final filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

.field private final frequency:Lcom/jsyn/ports/UnitInputPort;

.field private presetIndex:I

.field private region:Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

.field private final sonivoxSample:Lcom/jsyn/data/ShortSample;

.field private waveOffset:I

.field private final waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

.field private waveSize:I

.field private final whiteNoise:Lcom/jsyn/unitgen/WhiteNoise;


# direct methods
.method public constructor <init>([S)V
    .locals 20
    .param p1, "waveData"    # [S

    .line 71
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/jsyn/unitgen/Circuit;-><init>()V

    .line 72
    new-instance v1, Lcom/jsyn/data/ShortSample;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Lcom/jsyn/data/ShortSample;-><init>([S)V

    iput-object v1, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->sonivoxSample:Lcom/jsyn/data/ShortSample;

    .line 73
    new-instance v1, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v1}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    iput-object v1, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

    .line 74
    new-instance v1, Lcom/jsyn/unitgen/VariableRateMonoReader;

    invoke-direct {v1}, Lcom/jsyn/unitgen/VariableRateMonoReader;-><init>()V

    iput-object v1, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    .line 75
    new-instance v1, Lcom/jsyn/unitgen/WhiteNoise;

    invoke-direct {v1}, Lcom/jsyn/unitgen/WhiteNoise;-><init>()V

    iput-object v1, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->whiteNoise:Lcom/jsyn/unitgen/WhiteNoise;

    .line 76
    new-instance v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-direct {v1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;-><init>()V

    iput-object v1, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    .line 77
    new-instance v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-direct {v1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;-><init>()V

    iput-object v1, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    .line 78
    iget-object v1, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    .line 79
    new-instance v1, Lcom/jsyn/unitgen/FilterLowPass;

    invoke-direct {v1}, Lcom/jsyn/unitgen/FilterLowPass;-><init>()V

    iput-object v1, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    .line 80
    iget-object v1, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v1, v1, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    .line 81
    new-instance v1, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v1}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    .line 82
    .local v1, "frequencyMultiplier":Lcom/jsyn/unitgen/Multiply;
    iget-object v3, v1, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    iput-object v3, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    .line 83
    new-instance v3, Lcom/jsyn/unitgen/Add;

    invoke-direct {v3}, Lcom/jsyn/unitgen/Add;-><init>()V

    .line 84
    .local v3, "cutoffAdder":Lcom/jsyn/unitgen/Add;
    iget-object v4, v3, Lcom/jsyn/unitgen/Add;->inputB:Lcom/jsyn/ports/UnitInputPort;

    iput-object v4, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    .line 88
    iget-object v4, v1, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    .line 89
    .local v4, "frequencyScaler":Lcom/jsyn/ports/UnitInputPort;
    new-instance v5, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v5}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    move-object v12, v5

    .line 90
    .local v12, "amplitudeBoost":Lcom/jsyn/unitgen/Multiply;
    invoke-virtual {v0, v1}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 91
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

    invoke-virtual {v0, v5}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 92
    invoke-virtual {v0, v12}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 93
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    invoke-virtual {v0, v5}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 94
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->whiteNoise:Lcom/jsyn/unitgen/WhiteNoise;

    invoke-virtual {v0, v5}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 96
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {v0, v5}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 98
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {v0, v5}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 99
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    invoke-virtual {v0, v5}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 100
    invoke-virtual {v0, v3}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 102
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v5, v5, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v6, v3, Lcom/jsyn/unitgen/Add;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v6}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 103
    iget-object v5, v3, Lcom/jsyn/unitgen/Add;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v6, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v6, v6, Lcom/jsyn/unitgen/FilterLowPass;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v6}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 104
    iget-object v5, v1, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v6, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    iget-object v6, v6, Lcom/jsyn/unitgen/VariableRateDataReader;->rate:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v6}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 109
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v5, v5, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v6, v12, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v6}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 111
    iget-object v5, v12, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v6, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v6, v6, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v6}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 113
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-string v6, "Amplitude"

    invoke-virtual {v0, v5, v6}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 114
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-string v6, "Frequency"

    invoke-virtual {v0, v5, v6}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 115
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    const-string v6, "Cutoff"

    invoke-virtual {v0, v5, v6}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 116
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    const-string v6, "Timbre"

    invoke-virtual {v0, v5, v6}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->addPortAlias(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 117
    const-string v5, "FreqScaler"

    invoke-virtual {v0, v4, v5}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 118
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    const-string v6, "FilterEnvDepth"

    invoke-virtual {v0, v5, v6}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 120
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    const-string v6, "Filter"

    invoke-virtual {v5, v0, v6}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V

    .line 121
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    const-string v6, "Amp"

    invoke-virtual {v5, v0, v6}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V

    .line 122
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    iget-object v6, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    iget-object v6, v6, Lcom/jsyn/unitgen/VariableRateDataReader;->rate:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v6}, Lcom/jsyn/ports/UnitInputPort;->setup(Lcom/jsyn/ports/UnitInputPort;)V

    .line 123
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v10, 0x4010000000000000L    # 4.0

    const-wide v6, 0x3fc999999999999aL    # 0.2

    move-object v5, v4

    invoke-virtual/range {v5 .. v11}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 124
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    iget-object v6, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v6, v6, Lcom/jsyn/unitgen/FilterLowPass;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v6}, Lcom/jsyn/ports/UnitInputPort;->setup(Lcom/jsyn/ports/UnitInputPort;)V

    .line 126
    iget-object v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    const-wide v16, 0x409f400000000000L    # 2000.0

    const-wide v18, 0x40af400000000000L    # 4000.0

    const-wide v14, -0x3f50c00000000000L    # -4000.0

    invoke-virtual/range {v13 .. v19}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 127
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    iget-object v5, v5, Lcom/jsyn/unitgen/VariableRateDataReader;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    invoke-virtual {v5, v6, v7}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 129
    iget-object v5, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-virtual {v5, v0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->setupAutoDisable(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 131
    iget-object v13, v12, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v18, 0x4010000000000000L    # 4.0

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v13 .. v19}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 132
    iget-object v5, v12, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    const-string v6, "Pressure"

    invoke-virtual {v0, v5, v6}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->addPortAlias(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 134
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->usePreset(I)V

    .line 135
    return-void
.end method

.method private static applyToEnvelope(Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;Lcom/jsyn/unitgen/EnvelopeDAHDSR;Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 3
    .param p0, "eg"    # Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;
    .param p1, "dahdsr"    # Lcom/jsyn/unitgen/EnvelopeDAHDSR;
    .param p2, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 282
    iget-object v0, p1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0}, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->getAttackTimeInSeconds()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p2}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 283
    iget-object v0, p1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0}, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->getDecayTimeInSeconds()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p2}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 284
    iget-object v0, p1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0}, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->getSustainLevel()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p2}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 285
    iget-object v0, p1, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0}, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->getReleaseTimeInSeconds()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p2}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 286
    return-void
.end method

.method private static calculateRateScaler(Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;D)D
    .locals 6
    .param p0, "region"    # Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    .param p1, "pitch"    # D

    .line 277
    iget-short v0, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->tuning:S

    int-to-double v0, v0

    const-wide v2, 0x3f847ae147ae147bL    # 0.01

    mul-double/2addr v0, v2

    add-double/2addr v0, p1

    .line 278
    .local v0, "detuneSemitones":D
    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    div-double v2, v0, v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    return-wide v2
.end method

.method private reset()V
    .locals 5

    .line 262
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x3fb999999999999aL    # 0.1

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 263
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v3, 0x3feccccccccccccdL    # 0.9

    invoke-virtual {v0, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 264
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 265
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 266
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x3f847ae147ae147bL    # 0.01

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 267
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x3fe3333333333333L    # 0.6

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 268
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x3fd999999999999aL    # 0.4

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 269
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 270
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v0, v0, Lcom/jsyn/unitgen/FilterLowPass;->Q:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 271
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x40b3880000000000L    # 5000.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 272
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x407f400000000000L    # 500.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 273
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->region:Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    .line 274
    return-void
.end method

.method private selectRegionByNoteNumber(Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;ILcom/softsynth/shared/time/TimeStamp;)Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    .locals 7
    .param p1, "region"    # Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    .param p2, "noteNumber"    # I
    .param p3, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 202
    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->isNoteInRange(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 203
    :cond_0
    iget v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->presetIndex:I

    invoke-static {v0}, Landroidx/media3/decoder/midi/SonivoxWaveData;->getProgramRegion(I)I

    move-result v0

    .line 204
    .local v0, "regionIndex":I
    invoke-static {v0}, Landroidx/media3/decoder/midi/SonivoxWaveData;->extractRegion(I)Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    move-result-object p1

    .line 205
    :goto_0
    invoke-virtual {p1, p2}, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->isNoteInRange(I)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->isLast()Z

    move-result v1

    if-nez v1, :cond_1

    .line 206
    add-int/lit8 v0, v0, 0x1

    .line 207
    invoke-static {v0}, Landroidx/media3/decoder/midi/SonivoxWaveData;->extractRegion(I)Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    move-result-object p1

    goto :goto_0

    .line 211
    .end local v0    # "regionIndex":I
    :cond_1
    iget v0, p1, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->waveIndex:I

    .line 212
    .local v0, "waveIndex":I
    invoke-virtual {p1}, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->useNoise()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 213
    const/4 v1, -0x1

    iput v1, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOffset:I

    .line 214
    const/4 v1, 0x0

    iput v1, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveSize:I

    goto :goto_1

    .line 216
    :cond_2
    invoke-static {}, Landroidx/media3/decoder/midi/SonivoxWaveData;->getWaveCount()I

    move-result v1

    if-lt v0, v1, :cond_3

    .line 217
    const/4 v1, 0x0

    return-object v1

    .line 219
    :cond_3
    invoke-static {v0}, Landroidx/media3/decoder/midi/SonivoxWaveData;->getWaveOffset(I)I

    move-result v1

    iput v1, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOffset:I

    .line 220
    invoke-static {v0}, Landroidx/media3/decoder/midi/SonivoxWaveData;->getWaveSize(I)I

    move-result v1

    iput v1, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveSize:I

    .line 222
    :goto_1
    iget v1, p1, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->artIndex:I

    .line 223
    invoke-static {v1}, Landroidx/media3/decoder/midi/SonivoxWaveData;->extractArticulation(I)Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;

    move-result-object v1

    .line 224
    .local v1, "articulation":Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;
    iget-object v2, v1, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->eg1:Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;

    iget-object v3, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-static {v2, v3, p3}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->applyToEnvelope(Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;Lcom/jsyn/unitgen/EnvelopeDAHDSR;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 225
    iget-object v2, v1, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->eg2:Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;

    iget-object v3, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    invoke-static {v2, v3, p3}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->applyToEnvelope(Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;Lcom/jsyn/unitgen/EnvelopeDAHDSR;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 227
    iget-short v2, v1, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->filterCutoff:S

    .line 228
    .local v2, "cutoffCents":I
    if-lez v2, :cond_4

    .line 229
    int-to-double v3, v2

    const-wide v5, 0x3f847ae147ae147bL    # 0.01

    mul-double/2addr v3, v5

    invoke-static {v3, v4}, Lcom/softsynth/math/AudioMath;->pitchToFrequency(D)D

    move-result-wide v3

    .line 230
    .local v3, "filterCutoffHertz":D
    iget-object v5, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 231
    .end local v3    # "filterCutoffHertz":D
    goto :goto_2

    .line 232
    :cond_4
    iget-object v3, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    const-wide v4, 0x40af400000000000L    # 4000.0

    invoke-virtual {v3, v4, v5}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 235
    :goto_2
    return-object p1
.end method


# virtual methods
.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 240
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public noteOff(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 5
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 139
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->region:Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    if-nez v0, :cond_0

    .line 140
    return-void

    .line 142
    :cond_0
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p1}, Lcom/jsyn/ports/UnitGatePort;->off(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 143
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p1}, Lcom/jsyn/ports/UnitGatePort;->off(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 144
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->region:Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    .line 145
    .local v0, "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    invoke-virtual {v0}, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->useNoise()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 146
    invoke-virtual {v0}, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->isLooped()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 147
    iget v1, v0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->loopEnd:I

    add-int/lit8 v1, v1, 0x1

    iget v2, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveSize:I

    if-ge v1, v2, :cond_1

    .line 148
    iget v1, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOffset:I

    iget v2, v0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->loopEnd:I

    add-int/2addr v1, v2

    .line 149
    .local v1, "releaseStart":I
    iget v2, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveSize:I

    sub-int/2addr v2, v1

    .line 151
    .local v2, "releaseSize":I
    iget-object v3, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    iget-object v3, v3, Lcom/jsyn/unitgen/VariableRateDataReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    iget-object v4, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->sonivoxSample:Lcom/jsyn/data/ShortSample;

    invoke-virtual {v3, v4, v1, v2, p1}, Lcom/jsyn/ports/UnitDataQueuePort;->queue(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    .line 155
    .end local v1    # "releaseStart":I
    .end local v2    # "releaseSize":I
    :cond_1
    return-void
.end method

.method public noteOn(DDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 19
    .param p1, "freq"    # D
    .param p3, "ampl"    # D
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 160
    move-object/from16 v0, p0

    move-object/from16 v1, p5

    invoke-static/range {p1 .. p2}, Lcom/softsynth/math/AudioMath;->frequencyToPitch(D)D

    move-result-wide v2

    .line 161
    .local v2, "pitch":D
    iget-object v4, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->region:Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    add-double/2addr v5, v2

    double-to-int v5, v5

    invoke-direct {v0, v4, v5, v1}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->selectRegionByNoteNumber(Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;ILcom/softsynth/shared/time/TimeStamp;)Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    move-result-object v4

    iput-object v4, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->region:Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    .line 162
    iget-object v4, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->region:Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    if-nez v4, :cond_0

    .line 163
    return-void

    .line 166
    :cond_0
    iget-object v4, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->region:Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    invoke-static {v4}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;

    .line 167
    .local v4, "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    const-wide v5, 0x40d5888000000000L    # 22050.0

    invoke-static {v4, v2, v3}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->calculateRateScaler(Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;D)D

    move-result-wide v7

    mul-double/2addr v7, v5

    .line 168
    .local v7, "rate":D
    mul-double v5, p3, p3

    .line 169
    .local v5, "velocityGain":D
    iget-short v9, v4, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->gain:S

    int-to-double v9, v9

    const-wide/high16 v11, 0x3f00000000000000L    # 3.0517578125E-5

    mul-double/2addr v9, v11

    .line 170
    .local v9, "regionGain":D
    mul-double v11, v5, v9

    const-wide/high16 v13, 0x4024000000000000L    # 10.0

    mul-double/2addr v11, v13

    .line 171
    .local v11, "gain":D
    iget-object v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v13, v7, v8, v1}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 172
    iget-object v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v13, v11, v12, v1}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 173
    iget-object v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v13, v13, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v13, v1}, Lcom/jsyn/ports/UnitGatePort;->on(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 174
    iget-object v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v13, v13, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v13, v1}, Lcom/jsyn/ports/UnitGatePort;->on(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 175
    iget-object v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    iget-object v13, v13, Lcom/jsyn/unitgen/VariableRateDataReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v13}, Lcom/jsyn/ports/UnitOutputPort;->disconnectAll()V

    .line 176
    iget-object v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->whiteNoise:Lcom/jsyn/unitgen/WhiteNoise;

    iget-object v13, v13, Lcom/jsyn/unitgen/WhiteNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v13}, Lcom/jsyn/ports/UnitOutputPort;->disconnectAll()V

    .line 178
    invoke-virtual {v4}, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->useNoise()Z

    move-result v13

    if-eqz v13, :cond_1

    .line 180
    iget-object v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->whiteNoise:Lcom/jsyn/unitgen/WhiteNoise;

    iget-object v13, v13, Lcom/jsyn/unitgen/WhiteNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v14, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v14, v14, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v13, v14}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    move-wide/from16 v16, v2

    move-object/from16 v18, v4

    goto :goto_1

    .line 182
    :cond_1
    iget-object v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    iget-object v13, v13, Lcom/jsyn/unitgen/VariableRateDataReader;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v14, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->amplitudeMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v14, v14, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v13, v14}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 183
    iget-object v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    iget-object v13, v13, Lcom/jsyn/unitgen/VariableRateDataReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v13, v1}, Lcom/jsyn/ports/UnitDataQueuePort;->clear(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 184
    invoke-virtual {v4}, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->isLooped()Z

    move-result v13

    if-eqz v13, :cond_3

    .line 185
    iget v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOffset:I

    iget v14, v4, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->loopStart:I

    add-int/2addr v13, v14

    .line 186
    .local v13, "loopStart":I
    iget v14, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOffset:I

    iget v15, v4, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->loopEnd:I

    add-int/2addr v14, v15

    sub-int/2addr v14, v13

    .line 188
    .local v14, "loopSize":I
    iget v15, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOffset:I

    if-le v13, v15, :cond_2

    .line 189
    iget-object v15, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    iget-object v15, v15, Lcom/jsyn/unitgen/VariableRateDataReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    move-wide/from16 v16, v2

    .end local v2    # "pitch":D
    .local v16, "pitch":D
    iget-object v2, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->sonivoxSample:Lcom/jsyn/data/ShortSample;

    iget v3, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOffset:I

    move-object/from16 v18, v4

    .end local v4    # "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    .local v18, "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    iget v4, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOffset:I

    sub-int v4, v13, v4

    invoke-virtual {v15, v2, v3, v4, v1}, Lcom/jsyn/ports/UnitDataQueuePort;->queue(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    goto :goto_0

    .line 188
    .end local v16    # "pitch":D
    .end local v18    # "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    .restart local v2    # "pitch":D
    .restart local v4    # "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    :cond_2
    move-wide/from16 v16, v2

    move-object/from16 v18, v4

    .line 192
    .end local v2    # "pitch":D
    .end local v4    # "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    .restart local v16    # "pitch":D
    .restart local v18    # "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    :goto_0
    iget-object v2, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    iget-object v2, v2, Lcom/jsyn/unitgen/VariableRateDataReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    iget-object v3, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->sonivoxSample:Lcom/jsyn/data/ShortSample;

    invoke-virtual {v2, v3, v13, v14, v1}, Lcom/jsyn/ports/UnitDataQueuePort;->queueLoop(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    .line 193
    .end local v13    # "loopStart":I
    .end local v14    # "loopSize":I
    goto :goto_1

    .line 194
    .end local v16    # "pitch":D
    .end local v18    # "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    .restart local v2    # "pitch":D
    .restart local v4    # "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    :cond_3
    move-wide/from16 v16, v2

    move-object/from16 v18, v4

    .end local v2    # "pitch":D
    .end local v4    # "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    .restart local v16    # "pitch":D
    .restart local v18    # "region":Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
    iget-object v2, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOscillator:Lcom/jsyn/unitgen/VariableRateDataReader;

    iget-object v2, v2, Lcom/jsyn/unitgen/VariableRateDataReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    iget-object v3, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->sonivoxSample:Lcom/jsyn/data/ShortSample;

    iget v4, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveOffset:I

    iget v13, v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->waveSize:I

    invoke-virtual {v2, v3, v4, v13, v1}, Lcom/jsyn/ports/UnitDataQueuePort;->queue(Lcom/jsyn/data/SequentialData;IILcom/softsynth/shared/time/TimeStamp;)V

    .line 197
    :goto_1
    return-void
.end method

.method public usePreset(I)V
    .locals 5
    .param p1, "presetIndex"    # I

    .line 245
    iget v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->presetIndex:I

    if-ne v0, p1, :cond_0

    .line 246
    return-void

    .line 248
    :cond_0
    invoke-direct {p0}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->reset()V

    .line 249
    iput p1, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->presetIndex:I

    .line 250
    if-nez p1, :cond_1

    .line 251
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x3fb999999999999aL    # 0.1

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 252
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v3, 0x3feccccccccccccdL    # 0.9

    invoke-virtual {v0, v3, v4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 253
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 254
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->ampEnv:Lcom/jsyn/unitgen/EnvelopeDAHDSR;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 255
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->cutoff:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x4072c00000000000L    # 300.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 256
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filterEnvDepth:Lcom/jsyn/ports/UnitInputPort;

    const-wide v1, 0x407f400000000000L    # 500.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 257
    iget-object v0, p0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;->filter:Lcom/jsyn/unitgen/FilterLowPass;

    iget-object v0, v0, Lcom/jsyn/unitgen/FilterLowPass;->Q:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v1, 0x4008000000000000L    # 3.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 259
    :cond_1
    return-void
.end method
