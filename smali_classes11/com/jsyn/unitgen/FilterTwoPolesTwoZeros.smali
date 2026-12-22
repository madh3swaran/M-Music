.class public Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "FilterTwoPolesTwoZeros.java"


# instance fields
.field public a0:Lcom/jsyn/ports/UnitVariablePort;

.field public a1:Lcom/jsyn/ports/UnitVariablePort;

.field public a2:Lcom/jsyn/ports/UnitVariablePort;

.field public b1:Lcom/jsyn/ports/UnitVariablePort;

.field public b2:Lcom/jsyn/ports/UnitVariablePort;

.field private x1:D

.field private x2:D

.field private y1:D

.field private y2:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 52
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 53
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "A0"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->a0:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 54
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "A1"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->a1:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 55
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "A2"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->a2:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 56
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "B1"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->b1:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 57
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "B2"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->b2:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 58
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 20
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 62
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 63
    .local v1, "inputs":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 64
    .local v2, "outputs":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->a0:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v3

    .line 65
    .local v3, "a0v":D
    iget-object v5, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->a1:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v5

    .line 66
    .local v5, "a1v":D
    iget-object v7, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->a2:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v7}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v7

    .line 67
    .local v7, "a2v":D
    iget-object v9, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->b1:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v9}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v9

    .line 68
    .local v9, "b1v":D
    iget-object v11, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->b2:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v11}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v11

    .line 70
    .local v11, "b2v":D
    move/from16 v13, p1

    .local v13, "i":I
    :goto_0
    move/from16 v14, p2

    if-ge v13, v14, :cond_0

    .line 71
    aget-wide v14, v1, v13

    .line 72
    .local v14, "x0":D
    mul-double v16, v3, v14

    move-wide/from16 v18, v3

    .end local v3    # "a0v":D
    .local v18, "a0v":D
    iget-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->x1:D

    mul-double/2addr v3, v5

    add-double v16, v16, v3

    iget-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->x2:D

    mul-double/2addr v3, v7

    add-double v16, v16, v3

    iget-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->y1:D

    mul-double/2addr v3, v9

    add-double v16, v16, v3

    iget-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->y2:D

    mul-double/2addr v3, v11

    add-double v16, v16, v3

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    mul-double v3, v3, v16

    iput-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->y1:D

    aput-wide v3, v2, v13

    .line 73
    iget-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->x1:D

    iput-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->x2:D

    .line 74
    iput-wide v14, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->x1:D

    .line 75
    iget-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->y1:D

    iput-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPolesTwoZeros;->y2:D

    .line 70
    .end local v14    # "x0":D
    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v3, v18

    goto :goto_0

    .line 78
    .end local v13    # "i":I
    .end local v18    # "a0v":D
    .restart local v3    # "a0v":D
    :cond_0
    return-void
.end method
