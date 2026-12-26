.class public Lcom/jsyn/instruments/DrumWoodFM;
.super Lcom/jsyn/unitgen/Circuit;
.source "DrumWoodFM.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitVoice;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/instruments/DrumWoodFM$MyVoiceDescription;
    }
.end annotation


# static fields
.field private static final NUM_PRESETS:I = 0x3


# instance fields
.field ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

.field carrierOsc:Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;

.field freqDistributor:Lcom/jsyn/unitgen/PassThrough;

.field public frequency:Lcom/jsyn/ports/UnitInputPort;

.field frequencyMultiplier:Lcom/jsyn/unitgen/Multiply;

.field public index:Lcom/jsyn/ports/UnitInputPort;

.field public mcratio:Lcom/jsyn/ports/UnitInputPort;

.field modEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

.field modOsc:Lcom/jsyn/unitgen/SineOscillator;

.field public modRange:Lcom/jsyn/ports/UnitInputPort;

.field modSummer:Lcom/jsyn/unitgen/Add;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Lcom/jsyn/unitgen/Circuit;-><init>()V

    .line 55
    new-instance v0, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;

    invoke-direct {v0}, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->carrierOsc:Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DrumWoodFM;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 56
    new-instance v0, Lcom/jsyn/unitgen/PassThrough;

    invoke-direct {v0}, Lcom/jsyn/unitgen/PassThrough;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->freqDistributor:Lcom/jsyn/unitgen/PassThrough;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DrumWoodFM;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 57
    new-instance v0, Lcom/jsyn/unitgen/Add;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Add;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->modSummer:Lcom/jsyn/unitgen/Add;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DrumWoodFM;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 58
    new-instance v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    invoke-direct {v0}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DrumWoodFM;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 59
    new-instance v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    invoke-direct {v0}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->modEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DrumWoodFM;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 60
    new-instance v0, Lcom/jsyn/unitgen/SineOscillator;

    invoke-direct {v0}, Lcom/jsyn/unitgen/SineOscillator;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->modOsc:Lcom/jsyn/unitgen/SineOscillator;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DrumWoodFM;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 61
    new-instance v0, Lcom/jsyn/unitgen/Multiply;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Multiply;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->frequencyMultiplier:Lcom/jsyn/unitgen/Multiply;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DrumWoodFM;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 63
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->frequencyMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->mcratio:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "MCRatio"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DrumWoodFM;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 64
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->modSummer:Lcom/jsyn/unitgen/Add;

    iget-object v0, v0, Lcom/jsyn/unitgen/Add;->inputA:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->index:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Index"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DrumWoodFM;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 65
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->modEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->modRange:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "ModRange"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DrumWoodFM;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 66
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->freqDistributor:Lcom/jsyn/unitgen/PassThrough;

    iget-object v0, v0, Lcom/jsyn/unitgen/PassThrough;->input:Lcom/jsyn/ports/UnitInputPort;

    iput-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Frequency"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/instruments/DrumWoodFM;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 68
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    const-string v1, "Amp"

    invoke-virtual {v0, p0, v1}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V

    .line 69
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->modEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    const-string v1, "Mod"

    invoke-virtual {v0, p0, v1}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V

    .line 71
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->freqDistributor:Lcom/jsyn/unitgen/PassThrough;

    iget-object v0, v0, Lcom/jsyn/unitgen/PassThrough;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DrumWoodFM;->carrierOsc:Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;

    iget-object v1, v1, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 72
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->freqDistributor:Lcom/jsyn/unitgen/PassThrough;

    iget-object v0, v0, Lcom/jsyn/unitgen/PassThrough;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DrumWoodFM;->frequencyMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v1, v1, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 74
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->carrierOsc:Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;

    iget-object v0, v0, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DrumWoodFM;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 75
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->modEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DrumWoodFM;->modSummer:Lcom/jsyn/unitgen/Add;

    iget-object v1, v1, Lcom/jsyn/unitgen/Add;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 76
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->modSummer:Lcom/jsyn/unitgen/Add;

    iget-object v0, v0, Lcom/jsyn/unitgen/Add;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DrumWoodFM;->modOsc:Lcom/jsyn/unitgen/SineOscillator;

    iget-object v1, v1, Lcom/jsyn/unitgen/SineOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 77
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->modOsc:Lcom/jsyn/unitgen/SineOscillator;

    iget-object v0, v0, Lcom/jsyn/unitgen/SineOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DrumWoodFM;->carrierOsc:Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;

    iget-object v1, v1, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->modulation:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 78
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->frequencyMultiplier:Lcom/jsyn/unitgen/Multiply;

    iget-object v0, v0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/DrumWoodFM;->modOsc:Lcom/jsyn/unitgen/SineOscillator;

    iget-object v1, v1, Lcom/jsyn/unitgen/SineOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 81
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    invoke-virtual {v0, p0}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->setupAutoDisable(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 83
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/DrumWoodFM;->usePreset(I)V

    .line 84
    return-void
.end method

.method public static getVoiceDescription()Lcom/jsyn/util/VoiceDescription;
    .locals 1

    .line 157
    new-instance v0, Lcom/jsyn/instruments/DrumWoodFM$MyVoiceDescription;

    invoke-direct {v0}, Lcom/jsyn/instruments/DrumWoodFM$MyVoiceDescription;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public noteOff(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 0
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 88
    return-void
.end method

.method public noteOn(DDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "freq"    # D
    .param p3, "ampl"    # D
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 92
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->carrierOsc:Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;

    iget-object v0, v0, Lcom/jsyn/unitgen/SineOscillatorPhaseModulated;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p3, p4, p5}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 93
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p5}, Lcom/jsyn/ports/UnitGatePort;->trigger(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 94
    iget-object v0, p0, Lcom/jsyn/instruments/DrumWoodFM;->modEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p5}, Lcom/jsyn/ports/UnitGatePort;->trigger(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 95
    return-void
.end method

.method public usePreset(I)V
    .locals 17
    .param p1, "presetIndex"    # I

    .line 104
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/instruments/DrumWoodFM;->mcratio:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v4, 0x3fe6000000000000L    # 0.6875

    const-wide/high16 v6, 0x4034000000000000L    # 20.0

    const-wide v2, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-virtual/range {v1 .. v7}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 105
    iget-object v1, v0, Lcom/jsyn/instruments/DrumWoodFM;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v2, v1, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v5, 0x3f747ae147ae147bL    # 0.005

    const-wide/high16 v7, 0x4020000000000000L    # 8.0

    const-wide v3, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 106
    iget-object v1, v0, Lcom/jsyn/instruments/DrumWoodFM;->modEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v2, v1, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 108
    rem-int/lit8 v1, p1, 0x3

    .line 109
    .local v1, "n":I
    packed-switch v1, :pswitch_data_0

    .line 119
    iget-object v2, v0, Lcom/jsyn/instruments/DrumWoodFM;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v3, v2, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v6, 0x3fbeb851eb851eb8L    # 0.12

    const-wide/high16 v8, 0x4020000000000000L    # 8.0

    const-wide v4, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-virtual/range {v3 .. v9}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 120
    iget-object v2, v0, Lcom/jsyn/instruments/DrumWoodFM;->modEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v3, v2, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v6, 0x3faeb851eb851eb8L    # 0.06

    invoke-virtual/range {v3 .. v9}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 121
    iget-object v10, v0, Lcom/jsyn/instruments/DrumWoodFM;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-wide v13, 0x4095e00000000000L    # 1400.0

    const-wide v15, 0x40a7700000000000L    # 3000.0

    const-wide/16 v11, 0x0

    invoke-virtual/range {v10 .. v16}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 122
    iget-object v2, v0, Lcom/jsyn/instruments/DrumWoodFM;->index:Lcom/jsyn/ports/UnitInputPort;

    const-wide v5, 0x3fc47ae147ae147bL    # 0.16

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    const-wide v3, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 123
    iget-object v9, v0, Lcom/jsyn/instruments/DrumWoodFM;->modRange:Lcom/jsyn/ports/UnitInputPort;

    const-wide v12, 0x3fc5c28f5c28f5c3L    # 0.17

    const-wide/high16 v14, 0x4024000000000000L    # 10.0

    const-wide v10, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-virtual/range {v9 .. v15}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    goto :goto_0

    .line 111
    :pswitch_0
    iget-object v2, v0, Lcom/jsyn/instruments/DrumWoodFM;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v3, v2, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v6, 0x3fd2c083126e978dL    # 0.293

    const-wide/high16 v8, 0x4020000000000000L    # 8.0

    const-wide v4, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-virtual/range {v3 .. v9}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 112
    iget-object v2, v0, Lcom/jsyn/instruments/DrumWoodFM;->modEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v3, v2, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v6, 0x3fb1eb851eb851ecL    # 0.07

    invoke-virtual/range {v3 .. v9}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 113
    iget-object v10, v0, Lcom/jsyn/instruments/DrumWoodFM;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-wide v13, 0x4075d00000000000L    # 349.0

    const-wide v15, 0x40a7700000000000L    # 3000.0

    const-wide/16 v11, 0x0

    invoke-virtual/range {v10 .. v16}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 114
    iget-object v2, v0, Lcom/jsyn/instruments/DrumWoodFM;->index:Lcom/jsyn/ports/UnitInputPort;

    const-wide v5, 0x3fa999999999999aL    # 0.05

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    const-wide v3, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 115
    iget-object v9, v0, Lcom/jsyn/instruments/DrumWoodFM;->modRange:Lcom/jsyn/ports/UnitInputPort;

    const-wide v12, 0x3fd999999999999aL    # 0.4

    const-wide/high16 v14, 0x4024000000000000L    # 10.0

    const-wide v10, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-virtual/range {v9 .. v15}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 116
    nop

    .line 126
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
