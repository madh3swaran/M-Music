.class public Lcom/jsyn/unitgen/FilterAllPass;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "FilterAllPass.java"


# instance fields
.field public gain:Lcom/jsyn/ports/UnitInputPort;

.field private x1:D

.field private y1:D


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 44
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 45
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Gain"

    const-wide v2, 0x3fe999999999999aL    # 0.8

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterAllPass;->gain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterAllPass;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 46
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 11
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 50
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterAllPass;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 51
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/FilterAllPass;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 52
    .local v1, "outputs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/FilterAllPass;->gain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValue()D

    move-result-wide v2

    .line 54
    .local v2, "g":D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_0

    .line 55
    aget-wide v5, v0, v4

    .line 56
    .local v5, "x0":D
    iget-wide v7, p0, Lcom/jsyn/unitgen/FilterAllPass;->y1:D

    sub-double/2addr v7, v5

    mul-double/2addr v7, v2

    iget-wide v9, p0, Lcom/jsyn/unitgen/FilterAllPass;->x1:D

    add-double/2addr v7, v9

    iput-wide v7, p0, Lcom/jsyn/unitgen/FilterAllPass;->y1:D

    .line 57
    iput-wide v5, p0, Lcom/jsyn/unitgen/FilterAllPass;->x1:D

    .line 58
    iget-wide v7, p0, Lcom/jsyn/unitgen/FilterAllPass;->y1:D

    aput-wide v7, v1, v4

    .line 54
    .end local v5    # "x0":D
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 61
    .end local v4    # "i":I
    :cond_0
    return-void
.end method
