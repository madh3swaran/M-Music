.class public Lcom/jsyn/unitgen/SampleGrainFarm;
.super Lcom/jsyn/unitgen/GrainFarm;
.source "SampleGrainFarm.java"


# instance fields
.field public position:Lcom/jsyn/ports/UnitInputPort;

.field public positionRange:Lcom/jsyn/ports/UnitInputPort;

.field private sample:Lcom/jsyn/data/FloatSample;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 44
    invoke-direct {p0}, Lcom/jsyn/unitgen/GrainFarm;-><init>()V

    .line 45
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Position"

    const-wide/16 v2, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SampleGrainFarm;->position:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SampleGrainFarm;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 46
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "PositionRange"

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SampleGrainFarm;->positionRange:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SampleGrainFarm;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 47
    return-void
.end method


# virtual methods
.method public allocate(I)V
    .locals 5
    .param p1, "numGrains"    # I

    .line 51
    new-array v0, p1, [Lcom/jsyn/unitgen/Grain;

    .line 52
    .local v0, "grainArray":[Lcom/jsyn/unitgen/Grain;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, p1, :cond_0

    .line 53
    new-instance v2, Lcom/jsyn/unitgen/Grain;

    new-instance v3, Lcom/jsyn/unitgen/SampleGrainSource;

    invoke-direct {v3}, Lcom/jsyn/unitgen/SampleGrainSource;-><init>()V

    new-instance v4, Lcom/jsyn/unitgen/RaisedCosineEnvelope;

    invoke-direct {v4}, Lcom/jsyn/unitgen/RaisedCosineEnvelope;-><init>()V

    invoke-direct {v2, v3, v4}, Lcom/jsyn/unitgen/Grain;-><init>(Lcom/jsyn/unitgen/GrainSource;Lcom/jsyn/unitgen/GrainEnvelope;)V

    .line 54
    .local v2, "grain":Lcom/jsyn/unitgen/Grain;
    aput-object v2, v0, v1

    .line 52
    .end local v2    # "grain":Lcom/jsyn/unitgen/Grain;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 56
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SampleGrainFarm;->setGrainArray([Lcom/jsyn/unitgen/Grain;)V

    .line 57
    return-void
.end method

.method public setSample(Lcom/jsyn/data/FloatSample;)V
    .locals 0
    .param p1, "sample"    # Lcom/jsyn/data/FloatSample;

    .line 69
    iput-object p1, p0, Lcom/jsyn/unitgen/SampleGrainFarm;->sample:Lcom/jsyn/data/FloatSample;

    .line 70
    return-void
.end method

.method public setupGrain(Lcom/jsyn/unitgen/Grain;I)V
    .locals 4
    .param p1, "grain"    # Lcom/jsyn/unitgen/Grain;
    .param p2, "i"    # I

    .line 61
    invoke-virtual {p1}, Lcom/jsyn/unitgen/Grain;->getSource()Lcom/jsyn/unitgen/GrainSource;

    move-result-object v0

    check-cast v0, Lcom/jsyn/unitgen/SampleGrainSource;

    .line 62
    .local v0, "sampleGrainSource":Lcom/jsyn/unitgen/SampleGrainSource;
    iget-object v1, p0, Lcom/jsyn/unitgen/SampleGrainFarm;->sample:Lcom/jsyn/data/FloatSample;

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/SampleGrainSource;->setSample(Lcom/jsyn/data/FloatSample;)V

    .line 63
    iget-object v1, p0, Lcom/jsyn/unitgen/SampleGrainFarm;->position:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    aget-wide v2, v1, p2

    invoke-virtual {v0, v2, v3}, Lcom/jsyn/unitgen/SampleGrainSource;->setPosition(D)V

    .line 64
    iget-object v1, p0, Lcom/jsyn/unitgen/SampleGrainFarm;->positionRange:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    aget-wide v2, v1, p2

    invoke-virtual {v0, v2, v3}, Lcom/jsyn/unitgen/SampleGrainSource;->setPositionRange(D)V

    .line 65
    invoke-super {p0, p1, p2}, Lcom/jsyn/unitgen/GrainFarm;->setupGrain(Lcom/jsyn/unitgen/Grain;I)V

    .line 66
    return-void
.end method
