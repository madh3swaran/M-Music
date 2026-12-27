.class public Lcom/jsyn/unitgen/Subtract;
.super Lcom/jsyn/unitgen/UnitBinaryOperator;
.source "Subtract.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitBinaryOperator;-><init>()V

    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 8
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 34
    iget-object v0, p0, Lcom/jsyn/unitgen/Subtract;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 35
    .local v0, "aValues":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/Subtract;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 36
    .local v1, "bValues":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/Subtract;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 38
    .local v2, "outputs":[D
    move v3, p1

    .local v3, "i":I
    :goto_0
    if-ge v3, p2, :cond_0

    .line 39
    aget-wide v4, v0, v3

    aget-wide v6, v1, v3

    sub-double/2addr v4, v6

    aput-wide v4, v2, v3

    .line 38
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 41
    .end local v3    # "i":I
    :cond_0
    return-void
.end method
