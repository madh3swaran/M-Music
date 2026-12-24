.class public Lcom/jsyn/unitgen/MultiplyAdd;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "MultiplyAdd.java"


# instance fields
.field public inputA:Lcom/jsyn/ports/UnitInputPort;

.field public inputB:Lcom/jsyn/ports/UnitInputPort;

.field public inputC:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 39
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 40
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "InputA"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MultiplyAdd;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MultiplyAdd;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 41
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "InputB"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MultiplyAdd;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MultiplyAdd;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 42
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "InputC"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MultiplyAdd;->inputC:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MultiplyAdd;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 43
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MultiplyAdd;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MultiplyAdd;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 9
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 48
    iget-object v0, p0, Lcom/jsyn/unitgen/MultiplyAdd;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 49
    .local v0, "aValues":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/MultiplyAdd;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 50
    .local v1, "bValues":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/MultiplyAdd;->inputC:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 51
    .local v2, "cValues":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/MultiplyAdd;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 52
    .local v3, "outputs":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_0

    .line 53
    aget-wide v5, v0, v4

    aget-wide v7, v1, v4

    mul-double/2addr v5, v7

    aget-wide v7, v2, v4

    add-double/2addr v5, v7

    aput-wide v5, v3, v4

    .line 52
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 55
    .end local v4    # "i":I
    :cond_0
    return-void
.end method
