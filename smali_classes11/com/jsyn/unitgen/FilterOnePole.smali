.class public Lcom/jsyn/unitgen/FilterOnePole;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "FilterOnePole.java"


# instance fields
.field public a0:Lcom/jsyn/ports/UnitVariablePort;

.field public b1:Lcom/jsyn/ports/UnitVariablePort;

.field private y1:D


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 44
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 45
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "A0"

    const-wide v2, 0x3fe3333333333333L    # 0.6

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterOnePole;->a0:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterOnePole;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 46
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "B1"

    const-wide v2, -0x402ccccccccccccdL    # -0.3

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterOnePole;->b1:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterOnePole;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 47
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 13
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 51
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterOnePole;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 52
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/FilterOnePole;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 53
    .local v1, "outputs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/FilterOnePole;->a0:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v2

    .line 54
    .local v2, "a0v":D
    iget-object v4, p0, Lcom/jsyn/unitgen/FilterOnePole;->b1:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v4

    .line 56
    .local v4, "b1v":D
    move v6, p1

    .local v6, "i":I
    :goto_0
    if-ge v6, p2, :cond_0

    .line 57
    aget-wide v7, v0, v6

    .line 58
    .local v7, "x0":D
    mul-double v9, v2, v7

    iget-wide v11, p0, Lcom/jsyn/unitgen/FilterOnePole;->y1:D

    mul-double/2addr v11, v4

    sub-double/2addr v9, v11

    iput-wide v9, p0, Lcom/jsyn/unitgen/FilterOnePole;->y1:D

    aput-wide v9, v1, v6

    .line 56
    .end local v7    # "x0":D
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 61
    .end local v6    # "i":I
    :cond_0
    return-void
.end method
