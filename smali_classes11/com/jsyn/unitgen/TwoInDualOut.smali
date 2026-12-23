.class public Lcom/jsyn/unitgen/TwoInDualOut;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "TwoInDualOut.java"


# instance fields
.field public inputA:Lcom/jsyn/ports/UnitInputPort;

.field public inputB:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 38
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 39
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "InputA"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/TwoInDualOut;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/TwoInDualOut;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 40
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "InputB"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/TwoInDualOut;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/TwoInDualOut;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 41
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const/4 v1, 0x2

    const-string v2, "OutputB"

    invoke-direct {v0, v1, v2}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/TwoInDualOut;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/TwoInDualOut;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 42
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 7
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 46
    iget-object v0, p0, Lcom/jsyn/unitgen/TwoInDualOut;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 47
    .local v0, "inputAs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/TwoInDualOut;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 48
    .local v1, "inputBs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/TwoInDualOut;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v2

    .line 49
    .local v2, "output0s":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/TwoInDualOut;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v3

    .line 51
    .local v3, "output1s":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_0

    .line 52
    aget-wide v5, v0, v4

    aput-wide v5, v2, v4

    .line 53
    aget-wide v5, v1, v4

    aput-wide v5, v3, v4

    .line 51
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 55
    .end local v4    # "i":I
    :cond_0
    return-void
.end method
