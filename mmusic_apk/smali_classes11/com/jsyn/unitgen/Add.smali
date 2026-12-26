.class public Lcom/jsyn/unitgen/Add;
.super Lcom/jsyn/unitgen/UnitBinaryOperator;
.source "Add.java"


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
    iget-object v0, p0, Lcom/jsyn/unitgen/Add;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 40
    .local v0, "aValues":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/Add;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 41
    .local v1, "bValues":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/Add;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 45
    .local v2, "outputs":[D
    move v3, p1

    .local v3, "i":I
    :goto_0
    if-ge v3, p2, :cond_0

    .line 46
    aget-wide v4, v0, v3

    aget-wide v6, v1, v3

    add-double/2addr v4, v6

    aput-wide v4, v2, v3

    .line 45
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 49
    .end local v3    # "i":I
    :cond_0
    return-void
.end method
