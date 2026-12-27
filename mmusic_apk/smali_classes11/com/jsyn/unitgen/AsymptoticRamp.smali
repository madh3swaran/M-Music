.class public Lcom/jsyn/unitgen/AsymptoticRamp;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "AsymptoticRamp.java"


# instance fields
.field public current:Lcom/jsyn/ports/UnitVariablePort;

.field private decayScalar:D

.field public halfLife:Lcom/jsyn/ports/UnitInputPort;

.field private previousHalfLife:D


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 47
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 43
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->previousHalfLife:D

    .line 44
    const-wide v0, 0x3fefae147ae147aeL    # 0.99

    iput-wide v0, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->decayScalar:D

    .line 48
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "HalfLife"

    const-wide v2, 0x3fb999999999999aL    # 0.1

    const/4 v4, 0x1

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->halfLife:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/AsymptoticRamp;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 49
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "Current"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/AsymptoticRamp;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 50
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 13
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 54
    iget-object v0, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v0

    .line 55
    .local v0, "outputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 56
    .local v1, "inputs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->halfLife:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    const/4 v3, 0x0

    aget-wide v3, v2, v3

    .line 57
    .local v3, "currentHalfLife":D
    iget-object v2, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v5

    .line 58
    .local v5, "currentValue":D
    move-wide v7, v5

    .line 60
    .local v7, "inputValue":D
    iget-wide v9, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->previousHalfLife:D

    cmpl-double v2, v3, v9

    if-eqz v2, :cond_0

    .line 61
    invoke-virtual {p0, v3, v4}, Lcom/jsyn/unitgen/AsymptoticRamp;->convertHalfLifeToMultiplier(D)D

    move-result-wide v9

    iput-wide v9, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->decayScalar:D

    .line 62
    iput-wide v3, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->previousHalfLife:D

    .line 65
    :cond_0
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_1

    .line 66
    aget-wide v7, v1, v2

    .line 67
    iget-wide v9, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->decayScalar:D

    sub-double v11, v7, v5

    mul-double/2addr v9, v11

    add-double/2addr v5, v9

    .line 68
    aput-wide v5, v0, v2

    .line 65
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 75
    .end local v2    # "i":I
    :cond_1
    sub-double v9, v7, v5

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    const-wide v11, 0x3a88c240c4aecb14L    # 1.0E-26

    cmpg-double v2, v9, v11

    if-gez v2, :cond_2

    .line 76
    move-wide v5, v7

    .line 79
    :cond_2
    iget-object v2, p0, Lcom/jsyn/unitgen/AsymptoticRamp;->current:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v2, v5, v6}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 80
    return-void
.end method
