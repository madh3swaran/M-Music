.class public Lcom/jsyn/swing/ExponentialRangeModel;
.super Lcom/jsyn/swing/DoubleBoundedRangeModel;
.source "ExponentialRangeModel.java"


# static fields
.field private static final serialVersionUID:J = -0x1fb46c4f2bce350L


# instance fields
.field a:D

.field b:D

.field root:D

.field span:D


# direct methods
.method public constructor <init>(Ljava/lang/String;IDDD)V
    .locals 11
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "resolution"    # I
    .param p3, "dmin"    # D
    .param p5, "dmax"    # D
    .param p7, "dval"    # D

    .line 49
    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-wide v3, p3

    move-wide/from16 v5, p5

    move-wide/from16 v7, p7

    invoke-direct/range {v0 .. v10}, Lcom/jsyn/swing/ExponentialRangeModel;-><init>(Ljava/lang/String;IDDDD)V

    .line 50
    return-void
.end method

.method constructor <init>(Ljava/lang/String;IDDDD)V
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "resolution"    # I
    .param p3, "dmin"    # D
    .param p5, "dmax"    # D
    .param p7, "dval"    # D
    .param p9, "span"    # D

    .line 55
    invoke-direct/range {p0 .. p8}, Lcom/jsyn/swing/DoubleBoundedRangeModel;-><init>(Ljava/lang/String;IDDD)V

    .line 42
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jsyn/swing/ExponentialRangeModel;->a:D

    .line 43
    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    iput-wide v2, p0, Lcom/jsyn/swing/ExponentialRangeModel;->b:D

    .line 44
    iput-wide v0, p0, Lcom/jsyn/swing/ExponentialRangeModel;->span:D

    .line 45
    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    iput-wide v0, p0, Lcom/jsyn/swing/ExponentialRangeModel;->root:D

    .line 56
    invoke-direct {p0, v0, v1}, Lcom/jsyn/swing/ExponentialRangeModel;->setRoot(D)V

    .line 57
    invoke-virtual {p0, p9, p10}, Lcom/jsyn/swing/ExponentialRangeModel;->setSpan(D)V

    .line 59
    invoke-virtual {p0, p7, p8}, Lcom/jsyn/swing/ExponentialRangeModel;->setDoubleValue(D)V

    .line 60
    return-void
.end method

.method private setRoot(D)V
    .locals 0
    .param p1, "w"    # D

    .line 68
    iput-wide p1, p0, Lcom/jsyn/swing/ExponentialRangeModel;->root:D

    .line 69
    invoke-direct {p0}, Lcom/jsyn/swing/ExponentialRangeModel;->updateCoefficients()V

    .line 70
    return-void
.end method

.method private updateCoefficients()V
    .locals 6

    .line 63
    invoke-virtual {p0}, Lcom/jsyn/swing/ExponentialRangeModel;->getDoubleMaximum()D

    move-result-wide v0

    invoke-virtual {p0}, Lcom/jsyn/swing/ExponentialRangeModel;->getDoubleMinimum()D

    move-result-wide v2

    sub-double/2addr v0, v2

    iget-wide v2, p0, Lcom/jsyn/swing/ExponentialRangeModel;->root:D

    iget-wide v4, p0, Lcom/jsyn/swing/ExponentialRangeModel;->span:D

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v4

    div-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/swing/ExponentialRangeModel;->a:D

    .line 64
    invoke-virtual {p0}, Lcom/jsyn/swing/ExponentialRangeModel;->getDoubleMinimum()D

    move-result-wide v0

    iget-wide v2, p0, Lcom/jsyn/swing/ExponentialRangeModel;->a:D

    sub-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/swing/ExponentialRangeModel;->b:D

    .line 65
    return-void
.end method


# virtual methods
.method public doubleToSlider(D)I
    .locals 8
    .param p1, "dval"    # D

    .line 94
    invoke-direct {p0}, Lcom/jsyn/swing/ExponentialRangeModel;->updateCoefficients()V

    .line 95
    iget-wide v0, p0, Lcom/jsyn/swing/ExponentialRangeModel;->b:D

    sub-double v0, p1, v0

    iget-wide v2, p0, Lcom/jsyn/swing/ExponentialRangeModel;->a:D

    div-double/2addr v0, v2

    .line 96
    .local v0, "z":D
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    iget-wide v4, p0, Lcom/jsyn/swing/ExponentialRangeModel;->span:D

    iget-wide v6, p0, Lcom/jsyn/swing/ExponentialRangeModel;->root:D

    invoke-static {v6, v7}, Ljava/lang/Math;->log(D)D

    move-result-wide v6

    mul-double/2addr v4, v6

    div-double/2addr v2, v4

    .line 97
    .local v2, "x":D
    invoke-virtual {p0}, Lcom/jsyn/swing/ExponentialRangeModel;->getMaximum()I

    move-result v4

    int-to-double v4, v4

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v4, v4

    return v4
.end method

.method public getRoot()D
    .locals 2

    .line 73
    iget-wide v0, p0, Lcom/jsyn/swing/ExponentialRangeModel;->root:D

    return-wide v0
.end method

.method public getSpan()D
    .locals 2

    .line 82
    iget-wide v0, p0, Lcom/jsyn/swing/ExponentialRangeModel;->span:D

    return-wide v0
.end method

.method public setSpan(D)V
    .locals 0
    .param p1, "c"    # D

    .line 77
    iput-wide p1, p0, Lcom/jsyn/swing/ExponentialRangeModel;->span:D

    .line 78
    invoke-direct {p0}, Lcom/jsyn/swing/ExponentialRangeModel;->updateCoefficients()V

    .line 79
    return-void
.end method

.method public sliderToDouble(I)D
    .locals 8
    .param p1, "sliderValue"    # I

    .line 87
    invoke-direct {p0}, Lcom/jsyn/swing/ExponentialRangeModel;->updateCoefficients()V

    .line 88
    int-to-double v0, p1

    invoke-virtual {p0}, Lcom/jsyn/swing/ExponentialRangeModel;->getMaximum()I

    move-result v2

    int-to-double v2, v2

    div-double/2addr v0, v2

    .line 89
    .local v0, "x":D
    iget-wide v2, p0, Lcom/jsyn/swing/ExponentialRangeModel;->a:D

    iget-wide v4, p0, Lcom/jsyn/swing/ExponentialRangeModel;->root:D

    iget-wide v6, p0, Lcom/jsyn/swing/ExponentialRangeModel;->span:D

    mul-double/2addr v6, v0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lcom/jsyn/swing/ExponentialRangeModel;->b:D

    add-double/2addr v2, v4

    return-wide v2
.end method

.method public test(I)V
    .locals 3
    .param p1, "sliderValue"    # I

    .line 101
    invoke-virtual {p0, p1}, Lcom/jsyn/swing/ExponentialRangeModel;->sliderToDouble(I)D

    move-result-wide v0

    .line 102
    .local v0, "dval":D
    invoke-virtual {p0, v0, v1}, Lcom/jsyn/swing/ExponentialRangeModel;->doubleToSlider(D)I

    move-result v2

    .line 103
    .local v2, "ival":I
    return-void
.end method
