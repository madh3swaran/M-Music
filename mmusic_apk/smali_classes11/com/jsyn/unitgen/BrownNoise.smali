.class public Lcom/jsyn/unitgen/BrownNoise;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "BrownNoise.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSource;


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public damping:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field private previous:D

.field private randomNum:Lcom/jsyn/util/PseudoRandom;


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 51
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 52
    new-instance v0, Lcom/jsyn/util/PseudoRandom;

    invoke-direct {v0}, Lcom/jsyn/util/PseudoRandom;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/BrownNoise;->randomNum:Lcom/jsyn/util/PseudoRandom;

    .line 53
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Damping"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/BrownNoise;->damping:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/BrownNoise;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 54
    iget-object v2, p0, Lcom/jsyn/unitgen/BrownNoise;->damping:Lcom/jsyn/ports/UnitInputPort;

    const-wide v5, 0x3f847ae147ae147bL    # 0.01

    const-wide v7, 0x3fb999999999999aL    # 0.1

    const-wide v3, 0x3f1a36e2eb1c432dL    # 1.0E-4

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 55
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/BrownNoise;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/BrownNoise;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 56
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/BrownNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/BrownNoise;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 57
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 9
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 61
    iget-object v0, p0, Lcom/jsyn/unitgen/BrownNoise;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 62
    .local v0, "amplitudes":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/BrownNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 63
    .local v1, "outputs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/BrownNoise;->damping:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    const/4 v3, 0x0

    aget-wide v3, v2, v3

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v5, v3

    .line 65
    .local v5, "damper":D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_0

    .line 66
    iget-object v3, p0, Lcom/jsyn/unitgen/BrownNoise;->randomNum:Lcom/jsyn/util/PseudoRandom;

    invoke-virtual {v3}, Lcom/jsyn/util/PseudoRandom;->nextRandomDouble()D

    move-result-wide v3

    aget-wide v7, v0, v2

    mul-double/2addr v3, v7

    .line 67
    .local v3, "r":D
    iget-wide v7, p0, Lcom/jsyn/unitgen/BrownNoise;->previous:D

    mul-double/2addr v7, v5

    add-double/2addr v7, v3

    iput-wide v7, p0, Lcom/jsyn/unitgen/BrownNoise;->previous:D

    aput-wide v7, v1, v2

    .line 65
    .end local v3    # "r":D
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 69
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/jsyn/unitgen/BrownNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method
