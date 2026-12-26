.class public Lcom/jsyn/unitgen/SchmidtTrigger;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "SchmidtTrigger.java"


# instance fields
.field public outputPulse:Lcom/jsyn/ports/UnitOutputPort;

.field public resetLevel:Lcom/jsyn/ports/UnitInputPort;

.field public setLevel:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 50
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "SetLevel"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SchmidtTrigger;->setLevel:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SchmidtTrigger;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 51
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "ResetLevel"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SchmidtTrigger;->resetLevel:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SchmidtTrigger;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 52
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "OutputPulse"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SchmidtTrigger;->outputPulse:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SchmidtTrigger;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 53
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 17
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 57
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/SchmidtTrigger;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 58
    .local v1, "inPtr":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/SchmidtTrigger;->outputPulse:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 59
    .local v2, "pulsePtr":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/SchmidtTrigger;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 60
    .local v3, "outPtr":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/SchmidtTrigger;->setLevel:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v4

    .line 61
    .local v4, "setPtr":[D
    iget-object v5, v0, Lcom/jsyn/unitgen/SchmidtTrigger;->resetLevel:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v5

    .line 63
    .local v5, "resetPtr":[D
    const/4 v6, 0x0

    aget-wide v7, v3, v6

    .line 64
    .local v7, "outputValue":D
    const-wide/16 v9, 0x0

    cmpl-double v11, v7, v9

    if-lez v11, :cond_0

    const/4 v6, 0x1

    .line 65
    .local v6, "state":Z
    :cond_0
    move/from16 v11, p1

    .local v11, "i":I
    :goto_0
    move/from16 v12, p2

    if-ge v11, v12, :cond_3

    .line 66
    aput-wide v9, v2, v11

    .line 67
    if-eqz v6, :cond_1

    .line 68
    aget-wide v13, v1, v11

    aget-wide v15, v5, v11

    cmpg-double v13, v13, v15

    if-gtz v13, :cond_2

    .line 69
    const/4 v6, 0x0

    .line 70
    const-wide/16 v7, 0x0

    goto :goto_1

    .line 73
    :cond_1
    aget-wide v13, v1, v11

    aget-wide v15, v4, v11

    cmpl-double v13, v13, v15

    if-lez v13, :cond_2

    .line 74
    const/4 v6, 0x1

    .line 75
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    .line 76
    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    aput-wide v13, v2, v11

    .line 79
    :cond_2
    :goto_1
    aput-wide v7, v3, v11

    .line 65
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 81
    .end local v11    # "i":I
    :cond_3
    return-void
.end method
