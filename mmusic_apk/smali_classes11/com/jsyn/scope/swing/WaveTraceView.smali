.class public Lcom/jsyn/scope/swing/WaveTraceView;
.super Ljava/lang/Object;
.source "WaveTraceView.java"


# static fields
.field private static final AUTO_DECAY:D = 0.95


# instance fields
.field private autoScaleButtonModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

.field private centerY:I

.field private color:Ljava/awt/Color;

.field private verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

.field private waveTraceModel:Lcom/jsyn/scope/WaveTraceModel;

.field private xScaler:D

.field private yScalar:D


# direct methods
.method public constructor <init>(Ljavax/swing/JToggleButton$ToggleButtonModel;Lcom/jsyn/swing/ExponentialRangeModel;)V
    .locals 0
    .param p1, "autoButtonModel"    # Ljavax/swing/JToggleButton$ToggleButtonModel;
    .param p2, "verticalRangeModel"    # Lcom/jsyn/swing/ExponentialRangeModel;

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p2, p0, Lcom/jsyn/scope/swing/WaveTraceView;->verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

    .line 40
    iput-object p1, p0, Lcom/jsyn/scope/swing/WaveTraceView;->autoScaleButtonModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

    .line 41
    return-void
.end method

.method private autoScaleRange(D)V
    .locals 8
    .param p1, "sampleMax"    # D

    .line 106
    iget-object v0, p0, Lcom/jsyn/scope/swing/WaveTraceView;->autoScaleButtonModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

    invoke-virtual {v0}, Ljavax/swing/JToggleButton$ToggleButtonModel;->isSelected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 107
    const-wide v0, 0x3ff199999999999aL    # 1.1

    mul-double/2addr v0, p1

    .line 108
    .local v0, "scaledMax":D
    iget-object v2, p0, Lcom/jsyn/scope/swing/WaveTraceView;->verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-virtual {v2}, Lcom/jsyn/swing/ExponentialRangeModel;->getDoubleValue()D

    move-result-wide v2

    .line 109
    .local v2, "current":D
    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    .line 110
    iget-object v4, p0, Lcom/jsyn/scope/swing/WaveTraceView;->verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-virtual {v4, v0, v1}, Lcom/jsyn/swing/ExponentialRangeModel;->setDoubleValue(D)V

    goto :goto_0

    .line 112
    :cond_0
    const-wide v4, 0x3fee666666666666L    # 0.95

    mul-double/2addr v4, v2

    .line 113
    .local v4, "decayed":D
    iget-object v6, p0, Lcom/jsyn/scope/swing/WaveTraceView;->verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-virtual {v6}, Lcom/jsyn/swing/ExponentialRangeModel;->getMinimum()I

    move-result v6

    int-to-double v6, v6

    cmpl-double v6, v4, v6

    if-lez v6, :cond_1

    .line 114
    cmpg-double v6, v0, v4

    if-gez v6, :cond_1

    .line 115
    iget-object v6, p0, Lcom/jsyn/scope/swing/WaveTraceView;->verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-virtual {v6, v4, v5}, Lcom/jsyn/swing/ExponentialRangeModel;->setDoubleValue(D)V

    .line 120
    .end local v0    # "scaledMax":D
    .end local v2    # "current":D
    .end local v4    # "decayed":D
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public convertRealToY(D)I
    .locals 3
    .param p1, "r"    # D

    .line 64
    iget v0, p0, Lcom/jsyn/scope/swing/WaveTraceView;->centerY:I

    iget-wide v1, p0, Lcom/jsyn/scope/swing/WaveTraceView;->yScalar:D

    mul-double/2addr v1, p1

    double-to-int v1, v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public drawWave(Ljava/awt/Graphics;II)V
    .locals 18
    .param p1, "g"    # Ljava/awt/Graphics;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 68
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    const-wide/16 v3, 0x0

    .line 69
    .local v3, "sampleMax":D
    const-wide/16 v5, 0x0

    .line 70
    .local v5, "sampleMin":D
    iget-object v7, v0, Lcom/jsyn/scope/swing/WaveTraceView;->color:Ljava/awt/Color;

    invoke-virtual {v1, v7}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 71
    iget-object v7, v0, Lcom/jsyn/scope/swing/WaveTraceView;->waveTraceModel:Lcom/jsyn/scope/WaveTraceModel;

    invoke-interface {v7}, Lcom/jsyn/scope/WaveTraceModel;->getVisibleSize()I

    move-result v7

    .line 72
    .local v7, "numSamples":I
    if-lez v7, :cond_3

    .line 73
    move/from16 v8, p2

    int-to-double v9, v8

    int-to-double v11, v7

    div-double/2addr v9, v11

    iput-wide v9, v0, Lcom/jsyn/scope/swing/WaveTraceView;->xScaler:D

    .line 75
    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    int-to-double v11, v2

    mul-double/2addr v11, v9

    iget-object v9, v0, Lcom/jsyn/scope/swing/WaveTraceView;->verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-virtual {v9}, Lcom/jsyn/swing/ExponentialRangeModel;->getDoubleValue()D

    move-result-wide v9

    div-double/2addr v11, v9

    iput-wide v11, v0, Lcom/jsyn/scope/swing/WaveTraceView;->yScalar:D

    .line 76
    div-int/lit8 v9, v2, 0x2

    iput v9, v0, Lcom/jsyn/scope/swing/WaveTraceView;->centerY:I

    .line 79
    const/4 v9, 0x0

    .line 80
    .local v9, "x1":I
    iget-object v10, v0, Lcom/jsyn/scope/swing/WaveTraceView;->waveTraceModel:Lcom/jsyn/scope/WaveTraceModel;

    invoke-interface {v10}, Lcom/jsyn/scope/WaveTraceModel;->getStartIndex()I

    move-result v10

    .line 81
    .local v10, "offset":I
    iget-object v11, v0, Lcom/jsyn/scope/swing/WaveTraceView;->waveTraceModel:Lcom/jsyn/scope/WaveTraceModel;

    invoke-interface {v11, v10}, Lcom/jsyn/scope/WaveTraceModel;->getSample(I)D

    move-result-wide v11

    .line 82
    .local v11, "value":D
    invoke-virtual {v0, v11, v12}, Lcom/jsyn/scope/swing/WaveTraceView;->convertRealToY(D)I

    move-result v13

    .line 85
    .local v13, "y1":I
    const/4 v14, 0x1

    .local v14, "i":I
    :goto_0
    if-ge v14, v7, :cond_2

    .line 86
    move v15, v7

    .end local v7    # "numSamples":I
    .local v15, "numSamples":I
    int-to-double v7, v14

    move-wide/from16 v16, v11

    .end local v11    # "value":D
    .local v16, "value":D
    iget-wide v11, v0, Lcom/jsyn/scope/swing/WaveTraceView;->xScaler:D

    mul-double/2addr v7, v11

    double-to-int v7, v7

    .line 87
    .local v7, "x2":I
    iget-object v8, v0, Lcom/jsyn/scope/swing/WaveTraceView;->waveTraceModel:Lcom/jsyn/scope/WaveTraceModel;

    add-int v11, v10, v14

    invoke-interface {v8, v11}, Lcom/jsyn/scope/WaveTraceModel;->getSample(I)D

    move-result-wide v11

    .line 88
    .end local v16    # "value":D
    .restart local v11    # "value":D
    invoke-virtual {v0, v11, v12}, Lcom/jsyn/scope/swing/WaveTraceView;->convertRealToY(D)I

    move-result v8

    .line 89
    .local v8, "y2":I
    invoke-virtual {v1, v9, v13, v7, v8}, Ljava/awt/Graphics;->drawLine(IIII)V

    .line 90
    move v9, v7

    .line 91
    move v13, v8

    .line 93
    cmpl-double v16, v11, v3

    if-lez v16, :cond_0

    .line 94
    move-wide v3, v11

    goto :goto_1

    .line 95
    :cond_0
    cmpg-double v16, v11, v5

    if-gez v16, :cond_1

    .line 96
    move-wide v5, v11

    .line 85
    .end local v7    # "x2":I
    .end local v8    # "y2":I
    :cond_1
    :goto_1
    add-int/lit8 v14, v14, 0x1

    move/from16 v8, p2

    move v7, v15

    goto :goto_0

    .end local v15    # "numSamples":I
    .local v7, "numSamples":I
    :cond_2
    move v15, v7

    move-wide/from16 v16, v11

    .line 100
    .end local v7    # "numSamples":I
    .end local v11    # "value":D
    .end local v14    # "i":I
    .restart local v15    # "numSamples":I
    .restart local v16    # "value":D
    invoke-direct {v0, v3, v4}, Lcom/jsyn/scope/swing/WaveTraceView;->autoScaleRange(D)V

    goto :goto_2

    .line 72
    .end local v9    # "x1":I
    .end local v10    # "offset":I
    .end local v13    # "y1":I
    .end local v15    # "numSamples":I
    .end local v16    # "value":D
    .restart local v7    # "numSamples":I
    :cond_3
    move v15, v7

    .line 102
    .end local v7    # "numSamples":I
    .restart local v15    # "numSamples":I
    :goto_2
    return-void
.end method

.method public getAutoButtonModel()Ljavax/swing/JToggleButton$ToggleButtonModel;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/jsyn/scope/swing/WaveTraceView;->autoScaleButtonModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

    return-object v0
.end method

.method public getColor()Ljava/awt/Color;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/jsyn/scope/swing/WaveTraceView;->color:Ljava/awt/Color;

    return-object v0
.end method

.method public getVerticalRangeModel()Lcom/jsyn/swing/ExponentialRangeModel;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/jsyn/scope/swing/WaveTraceView;->verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

    return-object v0
.end method

.method public setColor(Ljava/awt/Color;)V
    .locals 0
    .param p1, "color"    # Ljava/awt/Color;

    .line 48
    iput-object p1, p0, Lcom/jsyn/scope/swing/WaveTraceView;->color:Ljava/awt/Color;

    .line 49
    return-void
.end method

.method public setModel(Lcom/jsyn/scope/WaveTraceModel;)V
    .locals 0
    .param p1, "waveTraceModel"    # Lcom/jsyn/scope/WaveTraceModel;

    .line 60
    iput-object p1, p0, Lcom/jsyn/scope/swing/WaveTraceView;->waveTraceModel:Lcom/jsyn/scope/WaveTraceModel;

    .line 61
    return-void
.end method
