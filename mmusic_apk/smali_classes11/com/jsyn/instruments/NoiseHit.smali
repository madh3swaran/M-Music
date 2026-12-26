.class public Lcom/jsyn/instruments/NoiseHit;
.super Lcom/jsyn/unitgen/Circuit;
.source "NoiseHit.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitVoice;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/instruments/NoiseHit$MyVoiceDescription;
    }
.end annotation


# static fields
.field private static final NUM_PRESETS:I = 0x3


# instance fields
.field ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

.field noise:Lcom/jsyn/unitgen/PinkNoise;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Lcom/jsyn/unitgen/Circuit;-><init>()V

    .line 37
    new-instance v0, Lcom/jsyn/unitgen/PinkNoise;

    invoke-direct {v0}, Lcom/jsyn/unitgen/PinkNoise;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/NoiseHit;->noise:Lcom/jsyn/unitgen/PinkNoise;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/NoiseHit;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 38
    new-instance v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    invoke-direct {v0}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;-><init>()V

    iput-object v0, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/NoiseHit;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 39
    iget-object v0, p0, Lcom/jsyn/instruments/NoiseHit;->noise:Lcom/jsyn/unitgen/PinkNoise;

    iget-object v0, v0, Lcom/jsyn/unitgen/PinkNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 41
    iget-object v0, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    const-string v1, "Amp"

    invoke-virtual {v0, p0, v1}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V

    .line 44
    iget-object v0, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    invoke-virtual {v0, p0}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->setupAutoDisable(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 46
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jsyn/instruments/NoiseHit;->usePreset(I)V

    .line 47
    return-void
.end method

.method public static getVoiceDescription()Lcom/jsyn/util/VoiceDescription;
    .locals 1

    .line 112
    new-instance v0, Lcom/jsyn/instruments/NoiseHit$MyVoiceDescription;

    invoke-direct {v0}, Lcom/jsyn/instruments/NoiseHit$MyVoiceDescription;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public noteOff(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 0
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 51
    return-void
.end method

.method public noteOn(DDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "freq"    # D
    .param p3, "ampl"    # D
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 55
    iget-object v0, p0, Lcom/jsyn/instruments/NoiseHit;->noise:Lcom/jsyn/unitgen/PinkNoise;

    iget-object v0, v0, Lcom/jsyn/unitgen/PinkNoise;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, p3, p4, p5}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 56
    iget-object v0, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v0, v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitGatePort;->trigger()V

    .line 57
    return-void
.end method

.method public usePreset(I)V
    .locals 4
    .param p1, "presetIndex"    # I

    .line 66
    rem-int/lit8 v0, p1, 0x3

    .line 67
    .local v0, "n":I
    packed-switch v0, :pswitch_data_0

    .line 77
    iget-object v1, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 78
    iget-object v1, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v2, 0x3fd3333333333333L    # 0.3

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    goto :goto_0

    .line 73
    :pswitch_0
    iget-object v1, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v2, 0x3f9eb851eb851eb8L    # 0.03

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 74
    iget-object v1, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v2, 0x3ff6666666666666L    # 1.4

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 75
    goto :goto_0

    .line 69
    :pswitch_1
    iget-object v1, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v2, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 70
    iget-object v1, p0, Lcom/jsyn/instruments/NoiseHit;->ampEnv:Lcom/jsyn/unitgen/EnvelopeAttackDecay;

    iget-object v1, v1, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v2, 0x3fb999999999999aL    # 0.1

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 71
    nop

    .line 81
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
