.class public Lcom/jsyn/unitgen/Grain;
.super Ljava/lang/Object;
.source "Grain.java"

# interfaces
.implements Lcom/jsyn/unitgen/GrainEnvelope;


# instance fields
.field private amplitude:D

.field private envelope:Lcom/jsyn/unitgen/GrainEnvelope;

.field private frameRate:D

.field private source:Lcom/jsyn/unitgen/GrainSource;


# direct methods
.method public constructor <init>(Lcom/jsyn/unitgen/GrainSource;Lcom/jsyn/unitgen/GrainEnvelope;)V
    .locals 2
    .param p1, "source"    # Lcom/jsyn/unitgen/GrainSource;
    .param p2, "envelope"    # Lcom/jsyn/unitgen/GrainEnvelope;

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/Grain;->amplitude:D

    .line 32
    iput-object p1, p0, Lcom/jsyn/unitgen/Grain;->source:Lcom/jsyn/unitgen/GrainSource;

    .line 33
    iput-object p2, p0, Lcom/jsyn/unitgen/Grain;->envelope:Lcom/jsyn/unitgen/GrainEnvelope;

    .line 34
    return-void
.end method


# virtual methods
.method public getAmplitude()D
    .locals 2

    .line 79
    iget-wide v0, p0, Lcom/jsyn/unitgen/Grain;->amplitude:D

    return-wide v0
.end method

.method public getFrameRate()D
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/jsyn/unitgen/Grain;->frameRate:D

    return-wide v0
.end method

.method public getSource()Lcom/jsyn/unitgen/GrainSource;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/jsyn/unitgen/Grain;->source:Lcom/jsyn/unitgen/GrainSource;

    return-object v0
.end method

.method public hasMoreValues()Z
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/jsyn/unitgen/Grain;->envelope:Lcom/jsyn/unitgen/GrainEnvelope;

    invoke-interface {v0}, Lcom/jsyn/unitgen/GrainEnvelope;->hasMoreValues()Z

    move-result v0

    return v0
.end method

.method public next()D
    .locals 6

    .line 38
    iget-object v0, p0, Lcom/jsyn/unitgen/Grain;->envelope:Lcom/jsyn/unitgen/GrainEnvelope;

    invoke-interface {v0}, Lcom/jsyn/unitgen/GrainEnvelope;->hasMoreValues()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 39
    iget-object v0, p0, Lcom/jsyn/unitgen/Grain;->envelope:Lcom/jsyn/unitgen/GrainEnvelope;

    invoke-interface {v0}, Lcom/jsyn/unitgen/GrainEnvelope;->next()D

    move-result-wide v0

    .line 40
    .local v0, "env":D
    iget-object v2, p0, Lcom/jsyn/unitgen/Grain;->source:Lcom/jsyn/unitgen/GrainSource;

    invoke-interface {v2}, Lcom/jsyn/unitgen/GrainSource;->next()D

    move-result-wide v2

    mul-double/2addr v2, v0

    iget-wide v4, p0, Lcom/jsyn/unitgen/Grain;->amplitude:D

    mul-double/2addr v2, v4

    return-wide v2

    .line 42
    .end local v0    # "env":D
    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public reset()V
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/jsyn/unitgen/Grain;->source:Lcom/jsyn/unitgen/GrainSource;

    invoke-interface {v0}, Lcom/jsyn/unitgen/GrainSource;->reset()V

    .line 54
    iget-object v0, p0, Lcom/jsyn/unitgen/Grain;->envelope:Lcom/jsyn/unitgen/GrainEnvelope;

    invoke-interface {v0}, Lcom/jsyn/unitgen/GrainEnvelope;->reset()V

    .line 55
    return-void
.end method

.method public setAmplitude(D)V
    .locals 0
    .param p1, "amplitude"    # D

    .line 83
    iput-wide p1, p0, Lcom/jsyn/unitgen/Grain;->amplitude:D

    .line 84
    return-void
.end method

.method public setDuration(D)V
    .locals 1
    .param p1, "duration"    # D

    .line 63
    iget-object v0, p0, Lcom/jsyn/unitgen/Grain;->envelope:Lcom/jsyn/unitgen/GrainEnvelope;

    invoke-interface {v0, p1, p2}, Lcom/jsyn/unitgen/GrainEnvelope;->setDuration(D)V

    .line 64
    return-void
.end method

.method public setFrameRate(D)V
    .locals 1
    .param p1, "frameRate"    # D

    .line 73
    iput-wide p1, p0, Lcom/jsyn/unitgen/Grain;->frameRate:D

    .line 74
    iget-object v0, p0, Lcom/jsyn/unitgen/Grain;->source:Lcom/jsyn/unitgen/GrainSource;

    invoke-interface {v0, p1, p2}, Lcom/jsyn/unitgen/GrainSource;->setFrameRate(D)V

    .line 75
    iget-object v0, p0, Lcom/jsyn/unitgen/Grain;->envelope:Lcom/jsyn/unitgen/GrainEnvelope;

    invoke-interface {v0, p1, p2}, Lcom/jsyn/unitgen/GrainEnvelope;->setFrameRate(D)V

    .line 76
    return-void
.end method

.method public setRate(D)V
    .locals 1
    .param p1, "rate"    # D

    .line 58
    iget-object v0, p0, Lcom/jsyn/unitgen/Grain;->source:Lcom/jsyn/unitgen/GrainSource;

    invoke-interface {v0, p1, p2}, Lcom/jsyn/unitgen/GrainSource;->setRate(D)V

    .line 59
    return-void
.end method
