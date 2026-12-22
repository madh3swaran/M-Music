.class public Lcom/jsyn/unitgen/EdgeDetector;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "EdgeDetector.java"


# instance fields
.field private previous:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 28
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/EdgeDetector;->previous:D

    .line 31
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 9
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 35
    iget-object v0, p0, Lcom/jsyn/unitgen/EdgeDetector;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 36
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/EdgeDetector;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 38
    .local v1, "outputs":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_1

    .line 39
    aget-wide v3, v0, v2

    .line 40
    .local v3, "in":D
    iget-wide v5, p0, Lcom/jsyn/unitgen/EdgeDetector;->previous:D

    const-wide/16 v7, 0x0

    cmpg-double v5, v5, v7

    if-gtz v5, :cond_0

    cmpl-double v5, v3, v7

    if-lez v5, :cond_0

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    :cond_0
    aput-wide v7, v1, v2

    .line 41
    iput-wide v3, p0, Lcom/jsyn/unitgen/EdgeDetector;->previous:D

    .line 38
    .end local v3    # "in":D
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 43
    .end local v2    # "i":I
    :cond_1
    return-void
.end method
