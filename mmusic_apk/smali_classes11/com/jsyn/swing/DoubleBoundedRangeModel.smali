.class public Lcom/jsyn/swing/DoubleBoundedRangeModel;
.super Ljavax/swing/DefaultBoundedRangeModel;
.source "DoubleBoundedRangeModel.java"


# static fields
.field private static final serialVersionUID:J = 0x3f2418543d300d4L


# instance fields
.field private dmax:D

.field private dmin:D

.field protected name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;IDDD)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "resolution"    # I
    .param p3, "dmin"    # D
    .param p5, "dmax"    # D
    .param p7, "dval"    # D

    .line 33
    invoke-direct {p0}, Ljavax/swing/DefaultBoundedRangeModel;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/jsyn/swing/DoubleBoundedRangeModel;->name:Ljava/lang/String;

    .line 35
    iput-wide p3, p0, Lcom/jsyn/swing/DoubleBoundedRangeModel;->dmin:D

    .line 36
    iput-wide p5, p0, Lcom/jsyn/swing/DoubleBoundedRangeModel;->dmax:D

    .line 37
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->setMinimum(I)V

    .line 38
    invoke-virtual {p0, p2}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->setMaximum(I)V

    .line 39
    invoke-virtual {p0, p7, p8}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->setDoubleValue(D)V

    .line 40
    return-void
.end method


# virtual methods
.method public doubleToSlider(D)I
    .locals 6
    .param p1, "dval"    # D

    .line 72
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getDoubleMinimum()D

    move-result-wide v0

    .line 74
    .local v0, "doubleMin":D
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getMaximum()I

    move-result v2

    int-to-double v2, v2

    sub-double v4, p1, v0

    mul-double/2addr v2, v4

    .line 75
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getDoubleMaximum()D

    move-result-wide v4

    sub-double/2addr v4, v0

    div-double/2addr v2, v4

    .line 74
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    return v2
.end method

.method public equivalentTo(Ljava/lang/Object;)Z
    .locals 4
    .param p1, "other"    # Ljava/lang/Object;

    .line 43
    instance-of v0, p1, Lcom/jsyn/swing/DoubleBoundedRangeModel;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 44
    return v1

    .line 45
    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/jsyn/swing/DoubleBoundedRangeModel;

    .line 46
    .local v0, "otherModel":Lcom/jsyn/swing/DoubleBoundedRangeModel;
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getValue()I

    move-result v2

    invoke-virtual {v0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getValue()I

    move-result v3

    if-ne v2, v3, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public getDoubleMaximum()D
    .locals 2

    .line 63
    iget-wide v0, p0, Lcom/jsyn/swing/DoubleBoundedRangeModel;->dmax:D

    return-wide v0
.end method

.method public getDoubleMinimum()D
    .locals 2

    .line 59
    iget-wide v0, p0, Lcom/jsyn/swing/DoubleBoundedRangeModel;->dmin:D

    return-wide v0
.end method

.method public getDoubleValue()D
    .locals 2

    .line 79
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->sliderToDouble(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/jsyn/swing/DoubleBoundedRangeModel;->name:Ljava/lang/String;

    return-object v0
.end method

.method public setDoubleValue(D)V
    .locals 1
    .param p1, "dval"    # D

    .line 83
    invoke-virtual {p0, p1, p2}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->doubleToSlider(D)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->setValue(I)V

    .line 84
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .line 51
    iput-object p1, p0, Lcom/jsyn/swing/DoubleBoundedRangeModel;->name:Ljava/lang/String;

    .line 52
    return-void
.end method

.method public sliderToDouble(I)D
    .locals 6
    .param p1, "sliderValue"    # I

    .line 67
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getDoubleMinimum()D

    move-result-wide v0

    .line 68
    .local v0, "doubleMin":D
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getDoubleMaximum()D

    move-result-wide v2

    sub-double/2addr v2, v0

    int-to-double v4, p1

    mul-double/2addr v2, v4

    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getMaximum()I

    move-result v4

    int-to-double v4, v4

    div-double/2addr v2, v4

    add-double/2addr v2, v0

    return-wide v2
.end method
