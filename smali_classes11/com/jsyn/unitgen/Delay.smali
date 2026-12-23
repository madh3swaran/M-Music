.class public Lcom/jsyn/unitgen/Delay;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "Delay.java"


# instance fields
.field private buffer:[F

.field private cursor:I

.field private numSamples:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    return-void
.end method


# virtual methods
.method public allocate(I)V
    .locals 1
    .param p1, "numSamples"    # I

    .line 38
    iput p1, p0, Lcom/jsyn/unitgen/Delay;->numSamples:I

    .line 39
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/jsyn/unitgen/Delay;->buffer:[F

    .line 40
    return-void
.end method

.method public generate(II)V
    .locals 7
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 44
    iget-object v0, p0, Lcom/jsyn/unitgen/Delay;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 45
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/Delay;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 47
    .local v1, "outputs":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_1

    .line 48
    iget-object v3, p0, Lcom/jsyn/unitgen/Delay;->buffer:[F

    iget v4, p0, Lcom/jsyn/unitgen/Delay;->cursor:I

    aget v3, v3, v4

    float-to-double v3, v3

    aput-wide v3, v1, v2

    .line 49
    iget-object v3, p0, Lcom/jsyn/unitgen/Delay;->buffer:[F

    iget v4, p0, Lcom/jsyn/unitgen/Delay;->cursor:I

    aget-wide v5, v0, v2

    double-to-float v5, v5

    aput v5, v3, v4

    .line 50
    iget v3, p0, Lcom/jsyn/unitgen/Delay;->cursor:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/jsyn/unitgen/Delay;->cursor:I

    .line 51
    iget v3, p0, Lcom/jsyn/unitgen/Delay;->cursor:I

    iget v4, p0, Lcom/jsyn/unitgen/Delay;->numSamples:I

    if-lt v3, v4, :cond_0

    .line 52
    const/4 v3, 0x0

    iput v3, p0, Lcom/jsyn/unitgen/Delay;->cursor:I

    .line 47
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 55
    .end local v2    # "i":I
    :cond_1
    return-void
.end method
