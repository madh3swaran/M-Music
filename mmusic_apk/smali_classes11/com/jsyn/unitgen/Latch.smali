.class public Lcom/jsyn/unitgen/Latch;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "Latch.java"


# instance fields
.field public gate:Lcom/jsyn/ports/UnitInputPort;

.field private held:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 37
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Gate"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Latch;->gate:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Latch;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 38
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 8
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 42
    iget-object v0, p0, Lcom/jsyn/unitgen/Latch;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 43
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/Latch;->gate:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 44
    .local v1, "gates":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/Latch;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 46
    .local v2, "outputs":[D
    move v3, p1

    .local v3, "i":I
    :goto_0
    if-ge v3, p2, :cond_1

    .line 47
    aget-wide v4, v1, v3

    const-wide/16 v6, 0x0

    cmpl-double v4, v4, v6

    if-lez v4, :cond_0

    .line 48
    aget-wide v4, v0, v3

    iput-wide v4, p0, Lcom/jsyn/unitgen/Latch;->held:D

    .line 50
    :cond_0
    iget-wide v4, p0, Lcom/jsyn/unitgen/Latch;->held:D

    aput-wide v4, v2, v3

    .line 46
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 52
    .end local v3    # "i":I
    :cond_1
    return-void
.end method
