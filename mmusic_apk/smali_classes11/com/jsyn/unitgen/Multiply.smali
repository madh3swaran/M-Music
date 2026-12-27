.class public Lcom/jsyn/unitgen/Multiply;
.super Lcom/jsyn/unitgen/UnitBinaryOperator;
.source "Multiply.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitBinaryOperator;-><init>()V

    .line 40
    return-void
.end method

.method public constructor <init>(Lcom/jsyn/ports/UnitOutputPort;Lcom/jsyn/ports/UnitOutputPort;)V
    .locals 1
    .param p1, "a"    # Lcom/jsyn/ports/UnitOutputPort;
    .param p2, "b"    # Lcom/jsyn/ports/UnitOutputPort;

    .line 43
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitBinaryOperator;-><init>()V

    .line 44
    iget-object v0, p0, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p1, v0}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 45
    iget-object v0, p0, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p2, v0}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 46
    return-void
.end method

.method public constructor <init>(Lcom/jsyn/ports/UnitOutputPort;Lcom/jsyn/ports/UnitOutputPort;Lcom/jsyn/ports/UnitInputPort;)V
    .locals 1
    .param p1, "a"    # Lcom/jsyn/ports/UnitOutputPort;
    .param p2, "b"    # Lcom/jsyn/ports/UnitOutputPort;
    .param p3, "c"    # Lcom/jsyn/ports/UnitInputPort;

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/jsyn/unitgen/Multiply;-><init>(Lcom/jsyn/ports/UnitOutputPort;Lcom/jsyn/ports/UnitOutputPort;)V

    .line 51
    iget-object v0, p0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v0, p3}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 52
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 8
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 56
    iget-object v0, p0, Lcom/jsyn/unitgen/Multiply;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 57
    .local v0, "aValues":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/Multiply;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 58
    .local v1, "bValues":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/Multiply;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 59
    .local v2, "outputs":[D
    move v3, p1

    .local v3, "i":I
    :goto_0
    if-ge v3, p2, :cond_0

    .line 60
    aget-wide v4, v0, v3

    aget-wide v6, v1, v3

    mul-double/2addr v4, v6

    aput-wide v4, v2, v3

    .line 59
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 62
    .end local v3    # "i":I
    :cond_0
    return-void
.end method
