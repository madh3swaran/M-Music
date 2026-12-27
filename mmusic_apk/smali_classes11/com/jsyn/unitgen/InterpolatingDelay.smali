.class public Lcom/jsyn/unitgen/InterpolatingDelay;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "InterpolatingDelay.java"


# instance fields
.field private buffer:[F

.field private cursor:I

.field public delay:Lcom/jsyn/ports/UnitInputPort;

.field private numFrames:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 50
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Delay"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/InterpolatingDelay;->delay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/InterpolatingDelay;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 51
    return-void
.end method


# virtual methods
.method public allocate(I)V
    .locals 1
    .param p1, "numFrames"    # I

    .line 60
    iput p1, p0, Lcom/jsyn/unitgen/InterpolatingDelay;->numFrames:I

    .line 62
    add-int/lit8 v0, p1, 0x1

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jsyn/unitgen/InterpolatingDelay;->buffer:[F

    .line 63
    return-void
.end method

.method public generate(II)V
    .locals 20
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 67
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 68
    .local v1, "inputs":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 69
    .local v2, "outputs":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->delay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v3

    .line 71
    .local v3, "delays":[D
    move/from16 v4, p1

    .local v4, "i":I
    :goto_0
    move/from16 v5, p2

    if-ge v4, v5, :cond_4

    .line 74
    iget v6, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->cursor:I

    iget v7, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->numFrames:I

    if-ne v6, v7, :cond_0

    .line 76
    iget-object v6, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->buffer:[F

    iget v7, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->numFrames:I

    aget-wide v8, v1, v4

    double-to-float v8, v8

    aput v8, v6, v7

    .line 77
    const/4 v6, 0x0

    iput v6, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->cursor:I

    .line 80
    :cond_0
    iget-object v6, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->buffer:[F

    iget v7, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->cursor:I

    aget-wide v8, v1, v4

    double-to-float v8, v8

    aput v8, v6, v7

    .line 83
    aget-wide v6, v3, v4

    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/unitgen/InterpolatingDelay;->getFrameRate()I

    move-result v8

    int-to-double v8, v8

    mul-double/2addr v6, v8

    .line 86
    .local v6, "delayFrames":D
    const-wide/16 v8, 0x0

    cmpg-double v10, v6, v8

    if-gtz v10, :cond_1

    .line 87
    iget-object v8, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->buffer:[F

    iget v9, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->cursor:I

    aget v8, v8, v9

    float-to-double v8, v8

    aput-wide v8, v2, v4

    goto :goto_1

    .line 90
    :cond_1
    iget v10, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->numFrames:I

    int-to-double v10, v10

    cmpl-double v10, v6, v10

    if-ltz v10, :cond_2

    .line 91
    iget v10, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->numFrames:I

    add-int/lit8 v10, v10, -0x1

    int-to-double v6, v10

    .line 95
    :cond_2
    iget v10, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->cursor:I

    int-to-double v10, v10

    sub-double/2addr v10, v6

    .line 96
    .local v10, "readIndex":D
    cmpg-double v8, v10, v8

    if-gez v8, :cond_3

    .line 97
    iget v8, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->numFrames:I

    int-to-double v8, v8

    add-double/2addr v10, v8

    .line 101
    :cond_3
    double-to-int v8, v10

    .line 102
    .local v8, "iReadIndex":I
    int-to-double v12, v8

    sub-double v12, v10, v12

    .line 105
    .local v12, "frac":D
    iget-object v9, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->buffer:[F

    aget v9, v9, v8

    float-to-double v14, v9

    .line 106
    .local v14, "val0":D
    iget-object v9, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->buffer:[F

    add-int/lit8 v16, v8, 0x1

    aget v9, v9, v16

    move-wide/from16 v16, v6

    .end local v6    # "delayFrames":D
    .local v16, "delayFrames":D
    float-to-double v5, v9

    .line 109
    .local v5, "val1":D
    sub-double v18, v5, v14

    mul-double v18, v18, v12

    add-double v18, v14, v18

    aput-wide v18, v2, v4

    move-wide/from16 v6, v16

    .line 112
    .end local v5    # "val1":D
    .end local v8    # "iReadIndex":I
    .end local v10    # "readIndex":D
    .end local v12    # "frac":D
    .end local v14    # "val0":D
    .end local v16    # "delayFrames":D
    .restart local v6    # "delayFrames":D
    :goto_1
    iget v5, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->cursor:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lcom/jsyn/unitgen/InterpolatingDelay;->cursor:I

    .line 71
    .end local v6    # "delayFrames":D
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 115
    .end local v4    # "i":I
    :cond_4
    return-void
.end method
