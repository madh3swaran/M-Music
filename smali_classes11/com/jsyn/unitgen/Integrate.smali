.class public Lcom/jsyn/unitgen/Integrate;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "Integrate.java"


# instance fields
.field private accum:D

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field public lowerLimit:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field public upperLimit:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 56
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 57
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Integrate;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Integrate;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 58
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "LowerLimit"

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Integrate;->lowerLimit:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Integrate;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 59
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "UpperLimit"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Integrate;->upperLimit:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Integrate;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 60
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Integrate;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Integrate;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 61
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 9
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 65
    iget-object v0, p0, Lcom/jsyn/unitgen/Integrate;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 66
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/Integrate;->lowerLimit:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 67
    .local v1, "lowerLimits":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/Integrate;->upperLimit:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 68
    .local v2, "upperLimits":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/Integrate;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 70
    .local v3, "outputs":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_2

    .line 71
    iget-wide v5, p0, Lcom/jsyn/unitgen/Integrate;->accum:D

    aget-wide v7, v0, v4

    add-double/2addr v5, v7

    iput-wide v5, p0, Lcom/jsyn/unitgen/Integrate;->accum:D

    .line 74
    iget-wide v5, p0, Lcom/jsyn/unitgen/Integrate;->accum:D

    aget-wide v7, v2, v4

    cmpl-double v5, v5, v7

    if-lez v5, :cond_0

    .line 75
    aget-wide v5, v2, v4

    iput-wide v5, p0, Lcom/jsyn/unitgen/Integrate;->accum:D

    goto :goto_1

    .line 76
    :cond_0
    iget-wide v5, p0, Lcom/jsyn/unitgen/Integrate;->accum:D

    aget-wide v7, v1, v4

    cmpg-double v5, v5, v7

    if-gez v5, :cond_1

    .line 77
    aget-wide v5, v1, v4

    iput-wide v5, p0, Lcom/jsyn/unitgen/Integrate;->accum:D

    .line 79
    :cond_1
    :goto_1
    iget-wide v5, p0, Lcom/jsyn/unitgen/Integrate;->accum:D

    aput-wide v5, v3, v4

    .line 70
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 81
    .end local v4    # "i":I
    :cond_2
    return-void
.end method
