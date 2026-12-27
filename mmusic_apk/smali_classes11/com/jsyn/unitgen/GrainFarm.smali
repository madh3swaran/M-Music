.class public Lcom/jsyn/unitgen/GrainFarm;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "GrainFarm.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/unitgen/GrainFarm$GrainState;
    }
.end annotation


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public amplitudeRange:Lcom/jsyn/ports/UnitInputPort;

.field private countScaler:D

.field public density:Lcom/jsyn/ports/UnitInputPort;

.field public duration:Lcom/jsyn/ports/UnitInputPort;

.field public durationRange:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field randomizer:Lcom/jsyn/util/PseudoRandom;

.field public rate:Lcom/jsyn/ports/UnitInputPort;

.field public rateRange:Lcom/jsyn/ports/UnitInputPort;

.field private final scheduler:Lcom/jsyn/unitgen/GrainScheduler;

.field private states:[Lcom/jsyn/unitgen/GrainFarm$GrainState;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 55
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 52
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/GrainFarm;->countScaler:D

    .line 53
    new-instance v2, Lcom/jsyn/unitgen/StochasticGrainScheduler;

    invoke-direct {v2}, Lcom/jsyn/unitgen/StochasticGrainScheduler;-><init>()V

    iput-object v2, p0, Lcom/jsyn/unitgen/GrainFarm;->scheduler:Lcom/jsyn/unitgen/GrainScheduler;

    .line 56
    new-instance v2, Lcom/jsyn/util/PseudoRandom;

    invoke-direct {v2}, Lcom/jsyn/util/PseudoRandom;-><init>()V

    iput-object v2, p0, Lcom/jsyn/unitgen/GrainFarm;->randomizer:Lcom/jsyn/util/PseudoRandom;

    .line 57
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Rate"

    invoke-direct {v2, v3, v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v2, p0, Lcom/jsyn/unitgen/GrainFarm;->rate:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/GrainFarm;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 58
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Amplitude"

    invoke-direct {v2, v3, v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v2, p0, Lcom/jsyn/unitgen/GrainFarm;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/GrainFarm;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 59
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Duration"

    const-wide v2, 0x3f847ae147ae147bL    # 0.01

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->duration:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/GrainFarm;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 60
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "RateRange"

    const-wide/16 v2, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->rateRange:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/GrainFarm;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 61
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "AmplitudeRange"

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->amplitudeRange:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/GrainFarm;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 62
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "DurationRange"

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->durationRange:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/GrainFarm;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 63
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Density"

    const-wide v2, 0x3fb999999999999aL    # 0.1

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->density:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/GrainFarm;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 64
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    invoke-direct {v0}, Lcom/jsyn/ports/UnitOutputPort;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/GrainFarm;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 65
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/unitgen/GrainFarm;)Lcom/jsyn/unitgen/GrainScheduler;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/unitgen/GrainFarm;

    .line 39
    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->scheduler:Lcom/jsyn/unitgen/GrainScheduler;

    return-object v0
.end method

.method private calculateOctaveScaler(D)D
    .locals 4
    .param p1, "rangeValue"    # D

    .line 157
    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->randomizer:Lcom/jsyn/util/PseudoRandom;

    invoke-virtual {v0}, Lcom/jsyn/util/PseudoRandom;->nextRandomDouble()D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v2

    mul-double/2addr v0, p1

    .line 158
    .local v0, "octaveRange":D
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    return-wide v2
.end method


# virtual methods
.method public allocate(I)V
    .locals 5
    .param p1, "numGrains"    # I

    .line 143
    new-array v0, p1, [Lcom/jsyn/unitgen/Grain;

    .line 144
    .local v0, "grainArray":[Lcom/jsyn/unitgen/Grain;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, p1, :cond_0

    .line 145
    new-instance v2, Lcom/jsyn/unitgen/Grain;

    new-instance v3, Lcom/jsyn/unitgen/GrainSourceSine;

    invoke-direct {v3}, Lcom/jsyn/unitgen/GrainSourceSine;-><init>()V

    new-instance v4, Lcom/jsyn/unitgen/RaisedCosineEnvelope;

    invoke-direct {v4}, Lcom/jsyn/unitgen/RaisedCosineEnvelope;-><init>()V

    invoke-direct {v2, v3, v4}, Lcom/jsyn/unitgen/Grain;-><init>(Lcom/jsyn/unitgen/GrainSource;Lcom/jsyn/unitgen/GrainEnvelope;)V

    .line 146
    .local v2, "grain":Lcom/jsyn/unitgen/Grain;
    aput-object v2, v0, v1

    .line 144
    .end local v2    # "grain":Lcom/jsyn/unitgen/Grain;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 148
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/GrainFarm;->setGrainArray([Lcom/jsyn/unitgen/Grain;)V

    .line 149
    return-void
.end method

.method public generate(II)V
    .locals 11
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 163
    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v0

    .line 164
    .local v0, "outputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/GrainFarm;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 166
    .local v1, "amplitudes":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_1

    .line 167
    const-wide/16 v3, 0x0

    .line 170
    .local v3, "result":D
    iget-object v5, p0, Lcom/jsyn/unitgen/GrainFarm;->states:[Lcom/jsyn/unitgen/GrainFarm$GrainState;

    array-length v6, v5

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_0

    aget-object v8, v5, v7

    .line 171
    .local v8, "grainState":Lcom/jsyn/unitgen/GrainFarm$GrainState;
    invoke-virtual {v8, v2}, Lcom/jsyn/unitgen/GrainFarm$GrainState;->next(I)D

    move-result-wide v9

    add-double/2addr v3, v9

    .line 170
    .end local v8    # "grainState":Lcom/jsyn/unitgen/GrainFarm$GrainState;
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 174
    :cond_0
    aget-wide v5, v1, v2

    mul-double/2addr v5, v3

    iget-wide v7, p0, Lcom/jsyn/unitgen/GrainFarm;->countScaler:D

    mul-double/2addr v5, v7

    aput-wide v5, v0, v2

    .line 166
    .end local v3    # "result":D
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 177
    .end local v2    # "i":I
    :cond_1
    return-void
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public setGrainArray([Lcom/jsyn/unitgen/Grain;)V
    .locals 4
    .param p1, "grains"    # [Lcom/jsyn/unitgen/Grain;

    .line 122
    array-length v0, p1

    int-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    div-double/2addr v2, v0

    iput-wide v2, p0, Lcom/jsyn/unitgen/GrainFarm;->countScaler:D

    .line 123
    array-length v0, p1

    new-array v0, v0, [Lcom/jsyn/unitgen/GrainFarm$GrainState;

    iput-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->states:[Lcom/jsyn/unitgen/GrainFarm$GrainState;

    .line 124
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/jsyn/unitgen/GrainFarm;->states:[Lcom/jsyn/unitgen/GrainFarm$GrainState;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 125
    iget-object v1, p0, Lcom/jsyn/unitgen/GrainFarm;->states:[Lcom/jsyn/unitgen/GrainFarm$GrainState;

    new-instance v2, Lcom/jsyn/unitgen/GrainFarm$GrainState;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/jsyn/unitgen/GrainFarm$GrainState;-><init>(Lcom/jsyn/unitgen/GrainFarm;Lcom/jsyn/unitgen/GrainFarm$1;)V

    aput-object v2, v1, v0

    .line 126
    iget-object v1, p0, Lcom/jsyn/unitgen/GrainFarm;->states:[Lcom/jsyn/unitgen/GrainFarm$GrainState;

    aget-object v1, v1, v0

    aget-object v2, p1, v0

    iput-object v2, v1, Lcom/jsyn/unitgen/GrainFarm$GrainState;->grain:Lcom/jsyn/unitgen/Grain;

    .line 127
    aget-object v1, p1, v0

    invoke-virtual {p0}, Lcom/jsyn/unitgen/GrainFarm;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jsyn/engine/SynthesisEngine;->getFrameRate()I

    move-result v2

    int-to-double v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/unitgen/Grain;->setFrameRate(D)V

    .line 124
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 129
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public setupGrain(Lcom/jsyn/unitgen/Grain;I)V
    .locals 9
    .param p1, "grain"    # Lcom/jsyn/unitgen/Grain;
    .param p2, "i"    # I

    .line 132
    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->rate:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    aget-wide v1, v0, p2

    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->rateRange:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    aget-wide v3, v0, p2

    invoke-direct {p0, v3, v4}, Lcom/jsyn/unitgen/GrainFarm;->calculateOctaveScaler(D)D

    move-result-wide v3

    mul-double/2addr v1, v3

    .line 133
    .local v1, "temp":D
    invoke-virtual {p1, v1, v2}, Lcom/jsyn/unitgen/Grain;->setRate(D)V

    .line 137
    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    aget-wide v3, v0, p2

    .line 138
    .local v3, "base":D
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v5

    mul-double/2addr v5, v3

    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm;->amplitudeRange:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    aget-wide v7, v0, p2

    mul-double/2addr v5, v7

    .line 139
    .local v5, "offset":D
    sub-double v7, v3, v5

    invoke-virtual {p1, v7, v8}, Lcom/jsyn/unitgen/Grain;->setAmplitude(D)V

    .line 140
    return-void
.end method
