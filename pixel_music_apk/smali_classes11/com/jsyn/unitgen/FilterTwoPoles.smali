.class public Lcom/jsyn/unitgen/FilterTwoPoles;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "FilterTwoPoles.java"


# instance fields
.field public a0:Lcom/jsyn/ports/UnitVariablePort;

.field public b1:Lcom/jsyn/ports/UnitVariablePort;

.field public b2:Lcom/jsyn/ports/UnitVariablePort;

.field private y1:D

.field private y2:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 45
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 46
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "A0"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterTwoPoles;->a0:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterTwoPoles;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 47
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "B1"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterTwoPoles;->b1:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterTwoPoles;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 48
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "B2"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterTwoPoles;->b2:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterTwoPoles;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 49
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 17
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 53
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/FilterTwoPoles;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 54
    .local v1, "inputs":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/FilterTwoPoles;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 55
    .local v2, "outputs":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/FilterTwoPoles;->a0:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v3

    .line 56
    .local v3, "a0v":D
    iget-object v5, v0, Lcom/jsyn/unitgen/FilterTwoPoles;->b1:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v5

    .line 57
    .local v5, "b1v":D
    iget-object v7, v0, Lcom/jsyn/unitgen/FilterTwoPoles;->b2:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v7}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v7

    .line 59
    .local v7, "b2v":D
    move/from16 v9, p1

    .local v9, "i":I
    :goto_0
    move/from16 v10, p2

    if-ge v9, v10, :cond_0

    .line 60
    aget-wide v11, v1, v9

    .line 61
    .local v11, "x0":D
    mul-double v13, v3, v11

    move-wide v15, v3

    .end local v3    # "a0v":D
    .local v15, "a0v":D
    iget-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPoles;->y1:D

    mul-double/2addr v3, v5

    add-double/2addr v13, v3

    iget-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPoles;->y2:D

    mul-double/2addr v3, v7

    add-double/2addr v13, v3

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    mul-double/2addr v13, v3

    iput-wide v13, v0, Lcom/jsyn/unitgen/FilterTwoPoles;->y1:D

    aput-wide v13, v2, v9

    .line 62
    iget-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPoles;->y1:D

    iput-wide v3, v0, Lcom/jsyn/unitgen/FilterTwoPoles;->y2:D

    .line 59
    .end local v11    # "x0":D
    add-int/lit8 v9, v9, 0x1

    move-wide v3, v15

    goto :goto_0

    .line 65
    .end local v9    # "i":I
    .end local v15    # "a0v":D
    .restart local v3    # "a0v":D
    :cond_0
    return-void
.end method
