.class public Lcom/jsyn/swing/XYController;
.super Ljavax/swing/JPanel;
.source "XYController.java"


# instance fields
.field maxWorldX:D

.field maxWorldY:D

.field minWorldX:D

.field minWorldY:D


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 34
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 29
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/swing/XYController;->minWorldX:D

    .line 30
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    iput-wide v2, p0, Lcom/jsyn/swing/XYController;->maxWorldX:D

    .line 31
    iput-wide v0, p0, Lcom/jsyn/swing/XYController;->minWorldY:D

    .line 32
    iput-wide v2, p0, Lcom/jsyn/swing/XYController;->maxWorldY:D

    .line 35
    return-void
.end method

.method public constructor <init>(DDDD)V
    .locals 4
    .param p1, "minWX"    # D
    .param p3, "minWY"    # D
    .param p5, "maxWX"    # D
    .param p7, "maxWY"    # D

    .line 37
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 29
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/swing/XYController;->minWorldX:D

    .line 30
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    iput-wide v2, p0, Lcom/jsyn/swing/XYController;->maxWorldX:D

    .line 31
    iput-wide v0, p0, Lcom/jsyn/swing/XYController;->minWorldY:D

    .line 32
    iput-wide v2, p0, Lcom/jsyn/swing/XYController;->maxWorldY:D

    .line 38
    invoke-virtual {p0, p1, p2}, Lcom/jsyn/swing/XYController;->setMinWorldX(D)V

    .line 39
    invoke-virtual {p0, p5, p6}, Lcom/jsyn/swing/XYController;->setMaxWorldX(D)V

    .line 40
    invoke-virtual {p0, p3, p4}, Lcom/jsyn/swing/XYController;->setMinWorldY(D)V

    .line 41
    invoke-virtual {p0, p7, p8}, Lcom/jsyn/swing/XYController;->setMaxWorldY(D)V

    .line 42
    return-void
.end method


# virtual methods
.method public clipWorldX(D)D
    .locals 2
    .param p1, "wx"    # D

    .line 116
    iget-wide v0, p0, Lcom/jsyn/swing/XYController;->minWorldX:D

    cmpg-double v0, p1, v0

    if-gez v0, :cond_0

    .line 117
    iget-wide p1, p0, Lcom/jsyn/swing/XYController;->minWorldX:D

    goto :goto_0

    .line 118
    :cond_0
    iget-wide v0, p0, Lcom/jsyn/swing/XYController;->maxWorldX:D

    cmpl-double v0, p1, v0

    if-lez v0, :cond_1

    .line 119
    iget-wide p1, p0, Lcom/jsyn/swing/XYController;->maxWorldX:D

    .line 120
    :cond_1
    :goto_0
    return-wide p1
.end method

.method public clipWorldY(D)D
    .locals 2
    .param p1, "wy"    # D

    .line 125
    iget-wide v0, p0, Lcom/jsyn/swing/XYController;->minWorldY:D

    cmpg-double v0, p1, v0

    if-gez v0, :cond_0

    .line 126
    iget-wide p1, p0, Lcom/jsyn/swing/XYController;->minWorldY:D

    goto :goto_0

    .line 127
    :cond_0
    iget-wide v0, p0, Lcom/jsyn/swing/XYController;->maxWorldY:D

    cmpl-double v0, p1, v0

    if-lez v0, :cond_1

    .line 128
    iget-wide p1, p0, Lcom/jsyn/swing/XYController;->maxWorldY:D

    .line 129
    :cond_1
    :goto_0
    return-wide p1
.end method

.method public convertGXtoWX(I)D
    .locals 7
    .param p1, "gx"    # I

    .line 94
    invoke-virtual {p0}, Lcom/jsyn/swing/XYController;->getWidth()I

    move-result v0

    .line 95
    .local v0, "width":I
    iget-wide v1, p0, Lcom/jsyn/swing/XYController;->minWorldX:D

    iget-wide v3, p0, Lcom/jsyn/swing/XYController;->maxWorldX:D

    iget-wide v5, p0, Lcom/jsyn/swing/XYController;->minWorldX:D

    sub-double/2addr v3, v5

    int-to-double v5, p1

    mul-double/2addr v3, v5

    int-to-double v5, v0

    div-double/2addr v3, v5

    add-double/2addr v1, v3

    return-wide v1
.end method

.method public convertGYtoWY(I)D
    .locals 7
    .param p1, "gy"    # I

    .line 99
    invoke-virtual {p0}, Lcom/jsyn/swing/XYController;->getHeight()I

    move-result v0

    .line 100
    .local v0, "height":I
    iget-wide v1, p0, Lcom/jsyn/swing/XYController;->minWorldY:D

    iget-wide v3, p0, Lcom/jsyn/swing/XYController;->maxWorldY:D

    iget-wide v5, p0, Lcom/jsyn/swing/XYController;->minWorldY:D

    sub-double/2addr v3, v5

    sub-int v5, v0, p1

    int-to-double v5, v5

    mul-double/2addr v3, v5

    int-to-double v5, v0

    div-double/2addr v3, v5

    add-double/2addr v1, v3

    return-wide v1
.end method

.method public convertWXtoGX(D)I
    .locals 7
    .param p1, "wx"    # D

    .line 105
    invoke-virtual {p0}, Lcom/jsyn/swing/XYController;->getWidth()I

    move-result v0

    .line 106
    .local v0, "width":I
    iget-wide v1, p0, Lcom/jsyn/swing/XYController;->minWorldX:D

    sub-double v1, p1, v1

    int-to-double v3, v0

    mul-double/2addr v1, v3

    iget-wide v3, p0, Lcom/jsyn/swing/XYController;->maxWorldX:D

    iget-wide v5, p0, Lcom/jsyn/swing/XYController;->minWorldX:D

    sub-double/2addr v3, v5

    div-double/2addr v1, v3

    double-to-int v1, v1

    return v1
.end method

.method public convertWYtoGY(D)I
    .locals 7
    .param p1, "wy"    # D

    .line 110
    invoke-virtual {p0}, Lcom/jsyn/swing/XYController;->getHeight()I

    move-result v0

    .line 111
    .local v0, "height":I
    iget-wide v1, p0, Lcom/jsyn/swing/XYController;->minWorldY:D

    sub-double v1, p1, v1

    int-to-double v3, v0

    mul-double/2addr v1, v3

    iget-wide v3, p0, Lcom/jsyn/swing/XYController;->maxWorldY:D

    iget-wide v5, p0, Lcom/jsyn/swing/XYController;->minWorldY:D

    sub-double/2addr v3, v5

    div-double/2addr v1, v3

    double-to-int v1, v1

    sub-int v1, v0, v1

    return v1
.end method

.method public getMaxWorldX()D
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/jsyn/swing/XYController;->maxWorldX:D

    return-wide v0
.end method

.method public getMaxWorldY()D
    .locals 2

    .line 89
    iget-wide v0, p0, Lcom/jsyn/swing/XYController;->maxWorldY:D

    return-wide v0
.end method

.method public getMinWorldX()D
    .locals 2

    .line 53
    iget-wide v0, p0, Lcom/jsyn/swing/XYController;->minWorldX:D

    return-wide v0
.end method

.method public getMinWorldY()D
    .locals 2

    .line 77
    iget-wide v0, p0, Lcom/jsyn/swing/XYController;->minWorldY:D

    return-wide v0
.end method

.method public setMaxWorldX(D)V
    .locals 0
    .param p1, "maxWX"    # D

    .line 61
    iput-wide p1, p0, Lcom/jsyn/swing/XYController;->maxWorldX:D

    .line 62
    return-void
.end method

.method public setMaxWorldY(D)V
    .locals 0
    .param p1, "maxWY"    # D

    .line 85
    iput-wide p1, p0, Lcom/jsyn/swing/XYController;->maxWorldY:D

    .line 86
    return-void
.end method

.method public setMinWorldX(D)V
    .locals 0
    .param p1, "minWX"    # D

    .line 49
    iput-wide p1, p0, Lcom/jsyn/swing/XYController;->minWorldX:D

    .line 50
    return-void
.end method

.method public setMinWorldY(D)V
    .locals 0
    .param p1, "minWY"    # D

    .line 73
    iput-wide p1, p0, Lcom/jsyn/swing/XYController;->minWorldY:D

    .line 74
    return-void
.end method
