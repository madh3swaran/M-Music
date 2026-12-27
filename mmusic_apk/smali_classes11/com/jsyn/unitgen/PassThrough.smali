.class public Lcom/jsyn/unitgen/PassThrough;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "PassThrough.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 5
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 30
    iget-object v0, p0, Lcom/jsyn/unitgen/PassThrough;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 31
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/PassThrough;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 33
    .local v1, "outputs":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_0

    .line 34
    aget-wide v3, v0, v2

    aput-wide v3, v1, v2

    .line 33
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 37
    .end local v2    # "i":I
    :cond_0
    return-void
.end method
