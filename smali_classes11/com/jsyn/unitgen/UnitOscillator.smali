.class public abstract Lcom/jsyn/unitgen/UnitOscillator;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "UnitOscillator.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitVoice;


# static fields
.field public static final DEFAULT_AMPLITUDE:D = 1.0

.field public static final DEFAULT_FREQUENCY:D = 440.0


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public frequency:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field public phase:Lcom/jsyn/ports/UnitVariablePort;


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 40
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 41
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Frequency"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitOscillator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 42
    iget-object v2, p0, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-wide v5, 0x407b800000000000L    # 440.0

    const-wide v7, 0x40bf400000000000L    # 8000.0

    const-wide/high16 v3, 0x4044000000000000L    # 40.0

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 43
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitOscillator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "Phase"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitOscillator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 45
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitOscillator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 46
    return-void
.end method


# virtual methods
.method public convertFrequencyToPhaseIncrement(D)D
    .locals 5
    .param p1, "freq"    # D

    .line 54
    :try_start_0
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine;->getInverseNyquist()D

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    mul-double/2addr v0, p1

    .line 58
    .local v0, "phaseIncrement":D
    nop

    .line 60
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_1

    goto :goto_0

    :cond_1
    move-wide v2, v0

    :goto_1
    move-wide v0, v2

    .line 62
    return-wide v0

    .line 55
    .end local v0    # "phaseIncrement":D
    :catch_0
    move-exception v0

    .line 56
    .local v0, "e":Ljava/lang/NullPointerException;
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Null Synth! You probably forgot to add this unit to the Synthesizer!"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public noteOff()V
    .locals 3

    .line 76
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 77
    return-void
.end method

.method public noteOff(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 3
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 81
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 82
    return-void
.end method

.method public noteOn(DD)V
    .locals 1
    .param p1, "freq"    # D
    .param p3, "ampl"    # D

    .line 71
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 72
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p3, p4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 73
    return-void
.end method

.method public noteOn(DDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "freq"    # D
    .param p3, "ampl"    # D
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 86
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p1, p2, p5}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 87
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p3, p4, p5}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 88
    return-void
.end method

.method public usePreset(I)V
    .locals 0
    .param p1, "presetIndex"    # I

    .line 92
    return-void
.end method
