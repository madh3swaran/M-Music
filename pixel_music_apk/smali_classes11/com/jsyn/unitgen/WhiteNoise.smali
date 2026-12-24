.class public Lcom/jsyn/unitgen/WhiteNoise;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "WhiteNoise.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSource;


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field private randomNum:Lcom/jsyn/util/PseudoRandom;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 36
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 37
    new-instance v0, Lcom/jsyn/util/PseudoRandom;

    invoke-direct {v0}, Lcom/jsyn/util/PseudoRandom;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/WhiteNoise;->randomNum:Lcom/jsyn/util/PseudoRandom;

    .line 38
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/WhiteNoise;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/WhiteNoise;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 39
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/WhiteNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/WhiteNoise;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 40
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 7
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 44
    iget-object v0, p0, Lcom/jsyn/unitgen/WhiteNoise;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 45
    .local v0, "amplitudes":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/WhiteNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 47
    .local v1, "outputs":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_0

    .line 48
    iget-object v3, p0, Lcom/jsyn/unitgen/WhiteNoise;->randomNum:Lcom/jsyn/util/PseudoRandom;

    invoke-virtual {v3}, Lcom/jsyn/util/PseudoRandom;->nextRandomDouble()D

    move-result-wide v3

    aget-wide v5, v0, v2

    mul-double/2addr v3, v5

    aput-wide v3, v1, v2

    .line 47
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 50
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/jsyn/unitgen/WhiteNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method
