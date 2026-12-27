.class public Lcom/jsyn/unitgen/FilterOneZero;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "FilterOneZero.java"


# instance fields
.field public a0:Lcom/jsyn/ports/UnitVariablePort;

.field public a1:Lcom/jsyn/ports/UnitVariablePort;

.field private x1:D


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 46
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 47
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "A0"

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterOneZero;->a0:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterOneZero;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 48
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort;

    const-string v1, "A1"

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitVariablePort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterOneZero;->a1:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterOneZero;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 49
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 13
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 53
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterOneZero;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 54
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/FilterOneZero;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 55
    .local v1, "outputs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/FilterOneZero;->a0:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v2

    .line 56
    .local v2, "a0v":D
    iget-object v4, p0, Lcom/jsyn/unitgen/FilterOneZero;->a1:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v4

    .line 58
    .local v4, "a1v":D
    move v6, p1

    .local v6, "i":I
    :goto_0
    if-ge v6, p2, :cond_0

    .line 59
    aget-wide v7, v0, v6

    .line 60
    .local v7, "x0":D
    mul-double v9, v2, v7

    iget-wide v11, p0, Lcom/jsyn/unitgen/FilterOneZero;->x1:D

    mul-double/2addr v11, v4

    add-double/2addr v9, v11

    aput-wide v9, v1, v6

    .line 61
    iput-wide v7, p0, Lcom/jsyn/unitgen/FilterOneZero;->x1:D

    .line 58
    .end local v7    # "x0":D
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 64
    .end local v6    # "i":I
    :cond_0
    return-void
.end method
