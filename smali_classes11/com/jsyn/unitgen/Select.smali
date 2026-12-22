.class public Lcom/jsyn/unitgen/Select;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "Select.java"


# instance fields
.field public inputA:Lcom/jsyn/ports/UnitInputPort;

.field public inputB:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field public select:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 38
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 39
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "InputA"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Select;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Select;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 40
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "InputB"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Select;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Select;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 41
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Select"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Select;->select:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Select;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 42
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Select;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Select;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 43
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 9
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 47
    iget-object v0, p0, Lcom/jsyn/unitgen/Select;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 48
    .local v0, "inputAs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/Select;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 49
    .local v1, "inputBs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/Select;->select:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 50
    .local v2, "selects":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/Select;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 52
    .local v3, "outputs":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_1

    .line 53
    aget-wide v5, v2, v4

    const-wide/16 v7, 0x0

    cmpl-double v5, v5, v7

    if-lez v5, :cond_0

    aget-wide v5, v1, v4

    goto :goto_1

    :cond_0
    aget-wide v5, v0, v4

    :goto_1
    aput-wide v5, v3, v4

    .line 52
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 55
    .end local v4    # "i":I
    :cond_1
    return-void
.end method
