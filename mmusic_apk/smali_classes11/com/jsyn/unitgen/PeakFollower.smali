.class public Lcom/jsyn/unitgen/PeakFollower;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "PeakFollower.java"


# instance fields
.field public current:Lcom/jsyn/ports/UnitVariablePort;

.field private decayScalar:D

.field public halfLife:Lcom/jsyn/ports/UnitInputPort;

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field private previousHalfLife:D


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 41
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 37
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/PeakFollower;->previousHalfLife:D

    .line 38
    const-wide v0, 0x3fefae147ae147aeL    # 0.99

    iput-wide v0, p0, Lcom/jsyn/unitgen/PeakFollower;->decayScalar:D

    .line 42
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PeakFollower;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PeakFollower;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 43
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "HalfLife"

    const-wide v2, 0x3fb999999999999aL    # 0.1

    const/4 v4, 0x1

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PeakFollower;->halfLife:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PeakFollower;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "Current"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PeakFollower;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PeakFollower;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 45
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PeakFollower;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PeakFollower;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 46
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 13
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 50
    iget-object v0, p0, Lcom/jsyn/unitgen/PeakFollower;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 51
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/PeakFollower;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 52
    .local v1, "outputs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/PeakFollower;->halfLife:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    const/4 v3, 0x0

    aget-wide v3, v2, v3

    .line 53
    .local v3, "currentHalfLife":D
    iget-object v2, p0, Lcom/jsyn/unitgen/PeakFollower;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v5

    .line 55
    .local v5, "currentValue":D
    iget-wide v7, p0, Lcom/jsyn/unitgen/PeakFollower;->previousHalfLife:D

    cmpl-double v2, v3, v7

    if-eqz v2, :cond_0

    .line 56
    invoke-virtual {p0, v3, v4}, Lcom/jsyn/unitgen/PeakFollower;->convertHalfLifeToMultiplier(D)D

    move-result-wide v7

    iput-wide v7, p0, Lcom/jsyn/unitgen/PeakFollower;->decayScalar:D

    .line 57
    iput-wide v3, p0, Lcom/jsyn/unitgen/PeakFollower;->previousHalfLife:D

    .line 60
    :cond_0
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    iget-wide v9, p0, Lcom/jsyn/unitgen/PeakFollower;->decayScalar:D

    sub-double/2addr v7, v9

    .line 62
    .local v7, "scalar":D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_3

    .line 63
    aget-wide v9, v0, v2

    .line 64
    .local v9, "inputValue":D
    const-wide/16 v11, 0x0

    cmpg-double v11, v9, v11

    if-gez v11, :cond_1

    .line 65
    neg-double v9, v9

    .line 68
    :cond_1
    cmpl-double v11, v9, v5

    if-ltz v11, :cond_2

    .line 69
    move-wide v5, v9

    goto :goto_1

    .line 71
    :cond_2
    mul-double/2addr v5, v7

    .line 74
    :goto_1
    aput-wide v5, v1, v2

    .line 62
    .end local v9    # "inputValue":D
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 81
    .end local v2    # "i":I
    :cond_3
    const-wide v9, 0x3a88c240c4aecb14L    # 1.0E-26

    cmpg-double v2, v5, v9

    if-gez v2, :cond_4

    .line 82
    const-wide/16 v5, 0x0

    .line 85
    :cond_4
    iget-object v2, p0, Lcom/jsyn/unitgen/PeakFollower;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v2, v5, v6}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 86
    return-void
.end method
