.class public Lcom/jsyn/unitgen/DualInTwoOut;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "DualInTwoOut.java"


# instance fields
.field public input:Lcom/jsyn/ports/UnitInputPort;

.field public outputA:Lcom/jsyn/ports/UnitOutputPort;

.field public outputB:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 41
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 42
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x2

    const-string v2, "Input"

    invoke-direct {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/DualInTwoOut;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/DualInTwoOut;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 43
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "OutputA"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/DualInTwoOut;->outputA:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/DualInTwoOut;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "OutputB"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/DualInTwoOut;->outputB:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/DualInTwoOut;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 45
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 7
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 49
    iget-object v0, p0, Lcom/jsyn/unitgen/DualInTwoOut;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v0

    .line 50
    .local v0, "input0s":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/DualInTwoOut;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v1

    .line 51
    .local v1, "input1s":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/DualInTwoOut;->outputA:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 52
    .local v2, "outputAs":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/DualInTwoOut;->outputB:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 54
    .local v3, "outputBs":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_0

    .line 55
    aget-wide v5, v0, v4

    aput-wide v5, v2, v4

    .line 56
    aget-wide v5, v1, v4

    aput-wide v5, v3, v4

    .line 54
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 58
    .end local v4    # "i":I
    :cond_0
    return-void
.end method
