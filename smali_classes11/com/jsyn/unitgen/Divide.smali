.class public Lcom/jsyn/unitgen/Divide;
.super Lcom/jsyn/unitgen/UnitBinaryOperator;
.source "Divide.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitBinaryOperator;-><init>()V

    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 8
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 39
    iget-object v0, p0, Lcom/jsyn/unitgen/Divide;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 40
    .local v0, "aValues":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/Divide;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 41
    .local v1, "bValues":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/Divide;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 42
    .local v2, "outputs":[D
    move v3, p1

    .local v3, "i":I
    :goto_0
    if-ge v3, p2, :cond_1

    .line 44
    aget-wide v4, v1, v3

    .line 45
    .local v4, "b":D
    const-wide/16 v6, 0x0

    cmpl-double v6, v4, v6

    if-nez v6, :cond_0

    .line 46
    const-wide v4, 0x3e7ad7f29abcaf48L    # 1.0E-7

    .line 49
    :cond_0
    aget-wide v6, v0, v3

    div-double/2addr v6, v4

    aput-wide v6, v2, v3

    .line 42
    .end local v4    # "b":D
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 51
    .end local v3    # "i":I
    :cond_1
    return-void
.end method
