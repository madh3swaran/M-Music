.class public Lcom/jsyn/unitgen/PinkNoise;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "PinkNoise.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSource;


# instance fields
.field private final NUM_ROWS:I

.field private final RANDOM_BITS:I

.field private final RANDOM_SHIFT:I

.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field protected currNoise:D

.field private index:I

.field private indexMask:I

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field protected prevNoise:D

.field private randomNum:Lcom/jsyn/util/PseudoRandom;

.field private rows:[J

.field private runningSum:I

.field private scalar:D


# direct methods
.method public constructor <init>()V
    .locals 7

    .line 59
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 45
    const/16 v0, 0x10

    iput v0, p0, Lcom/jsyn/unitgen/PinkNoise;->NUM_ROWS:I

    .line 46
    const/16 v1, 0x18

    iput v1, p0, Lcom/jsyn/unitgen/PinkNoise;->RANDOM_BITS:I

    .line 47
    const/16 v1, 0x8

    iput v1, p0, Lcom/jsyn/unitgen/PinkNoise;->RANDOM_SHIFT:I

    .line 52
    new-array v1, v0, [J

    iput-object v1, p0, Lcom/jsyn/unitgen/PinkNoise;->rows:[J

    .line 60
    new-instance v1, Lcom/jsyn/ports/UnitInputPort;

    const-string v2, "Amplitude"

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    invoke-direct {v1, v2, v3, v4}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v1, p0, Lcom/jsyn/unitgen/PinkNoise;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/PinkNoise;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 61
    new-instance v1, Lcom/jsyn/ports/UnitOutputPort;

    const-string v2, "Output"

    invoke-direct {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/jsyn/unitgen/PinkNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/PinkNoise;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 63
    new-instance v1, Lcom/jsyn/util/PseudoRandom;

    invoke-direct {v1}, Lcom/jsyn/util/PseudoRandom;-><init>()V

    iput-object v1, p0, Lcom/jsyn/unitgen/PinkNoise;->randomNum:Lcom/jsyn/util/PseudoRandom;

    .line 66
    const/4 v1, 0x0

    iput v1, p0, Lcom/jsyn/unitgen/PinkNoise;->index:I

    .line 67
    const v2, 0xffff

    iput v2, p0, Lcom/jsyn/unitgen/PinkNoise;->indexMask:I

    .line 71
    const/high16 v2, 0x8800000

    .line 72
    .local v2, "pmax":I
    int-to-double v5, v2

    div-double/2addr v3, v5

    iput-wide v3, p0, Lcom/jsyn/unitgen/PinkNoise;->scalar:D

    .line 75
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v0, :cond_0

    .line 76
    iget-object v4, p0, Lcom/jsyn/unitgen/PinkNoise;->rows:[J

    const-wide/16 v5, 0x0

    aput-wide v5, v4, v3

    .line 75
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 79
    .end local v3    # "i":I
    :cond_0
    iput v1, p0, Lcom/jsyn/unitgen/PinkNoise;->runningSum:I

    .line 80
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 7
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 84
    iget-object v0, p0, Lcom/jsyn/unitgen/PinkNoise;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 85
    .local v0, "amplitudes":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/PinkNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 87
    .local v1, "outputs":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_0

    .line 88
    invoke-virtual {p0}, Lcom/jsyn/unitgen/PinkNoise;->generatePinkNoise()D

    move-result-wide v3

    aget-wide v5, v0, v2

    mul-double/2addr v3, v5

    aput-wide v3, v1, v2

    .line 87
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 90
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method public generatePinkNoise()D
    .locals 7

    .line 93
    iget v0, p0, Lcom/jsyn/unitgen/PinkNoise;->index:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/jsyn/unitgen/PinkNoise;->indexMask:I

    and-int/2addr v0, v1

    iput v0, p0, Lcom/jsyn/unitgen/PinkNoise;->index:I

    .line 96
    iget v0, p0, Lcom/jsyn/unitgen/PinkNoise;->index:I

    if-eqz v0, :cond_1

    .line 99
    const/4 v0, 0x0

    .line 100
    .local v0, "numZeros":I
    iget v1, p0, Lcom/jsyn/unitgen/PinkNoise;->index:I

    .line 102
    .local v1, "n":I
    :goto_0
    and-int/lit8 v2, v1, 0x1

    if-nez v2, :cond_0

    .line 103
    shr-int/lit8 v1, v1, 0x1

    .line 104
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 110
    :cond_0
    iget v2, p0, Lcom/jsyn/unitgen/PinkNoise;->runningSum:I

    int-to-long v2, v2

    iget-object v4, p0, Lcom/jsyn/unitgen/PinkNoise;->rows:[J

    aget-wide v5, v4, v0

    sub-long/2addr v2, v5

    long-to-int v2, v2

    iput v2, p0, Lcom/jsyn/unitgen/PinkNoise;->runningSum:I

    .line 111
    iget-object v2, p0, Lcom/jsyn/unitgen/PinkNoise;->randomNum:Lcom/jsyn/util/PseudoRandom;

    invoke-virtual {v2}, Lcom/jsyn/util/PseudoRandom;->nextRandomInteger()I

    move-result v2

    shr-int/lit8 v2, v2, 0x8

    .line 112
    .local v2, "newRandom":I
    iget v3, p0, Lcom/jsyn/unitgen/PinkNoise;->runningSum:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/jsyn/unitgen/PinkNoise;->runningSum:I

    .line 113
    iget-object v3, p0, Lcom/jsyn/unitgen/PinkNoise;->rows:[J

    int-to-long v4, v2

    aput-wide v4, v3, v0

    .line 117
    .end local v0    # "numZeros":I
    .end local v1    # "n":I
    .end local v2    # "newRandom":I
    :cond_1
    iget-object v0, p0, Lcom/jsyn/unitgen/PinkNoise;->randomNum:Lcom/jsyn/util/PseudoRandom;

    invoke-virtual {v0}, Lcom/jsyn/util/PseudoRandom;->nextRandomInteger()I

    move-result v0

    shr-int/lit8 v0, v0, 0x8

    .line 118
    .local v0, "newRandom":I
    iget v1, p0, Lcom/jsyn/unitgen/PinkNoise;->runningSum:I

    add-int/2addr v1, v0

    .line 121
    .local v1, "sum":I
    iget-wide v2, p0, Lcom/jsyn/unitgen/PinkNoise;->scalar:D

    int-to-double v4, v1

    mul-double/2addr v2, v4

    return-wide v2
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/jsyn/unitgen/PinkNoise;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method
