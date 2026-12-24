.class public Lcom/jsyn/swing/DoubleBoundedRangeSlider;
.super Ljavax/swing/JSlider;
.source "DoubleBoundedRangeSlider.java"


# static fields
.field private static final serialVersionUID:J = -0x61c94aa45430bd6L


# instance fields
.field private places:I


# direct methods
.method public constructor <init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;)V
    .locals 1
    .param p1, "model"    # Lcom/jsyn/swing/DoubleBoundedRangeModel;

    .line 45
    const/4 v0, 0x5

    invoke-direct {p0, p1, v0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;-><init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V

    .line 46
    return-void
.end method

.method public constructor <init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V
    .locals 1
    .param p1, "model"    # Lcom/jsyn/swing/DoubleBoundedRangeModel;
    .param p2, "places"    # I

    .line 49
    invoke-direct {p0, p1}, Ljavax/swing/JSlider;-><init>(Ljavax/swing/BoundedRangeModel;)V

    .line 50
    iput p2, p0, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->places:I

    .line 51
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->generateTitleText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljavax/swing/BorderFactory;->createTitledBorder(Ljava/lang/String;)Ljavax/swing/border/TitledBorder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->setBorder(Ljavax/swing/border/Border;)V

    .line 52
    new-instance v0, Lcom/jsyn/swing/DoubleBoundedRangeSlider$1;

    invoke-direct {v0, p0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider$1;-><init>(Lcom/jsyn/swing/DoubleBoundedRangeSlider;)V

    invoke-virtual {p1, v0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->addChangeListener(Ljavax/swing/event/ChangeListener;)V

    .line 58
    return-void
.end method


# virtual methods
.method generateTitleText()Ljava/lang/String;
    .locals 6

    .line 69
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->getModel()Ljavax/swing/BoundedRangeModel;

    move-result-object v0

    check-cast v0, Lcom/jsyn/swing/DoubleBoundedRangeModel;

    .line 70
    .local v0, "model":Lcom/jsyn/swing/DoubleBoundedRangeModel;
    invoke-virtual {v0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getDoubleValue()D

    move-result-wide v1

    .line 71
    .local v1, "val":D
    const/4 v3, 0x0

    iget v4, p0, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->places:I

    invoke-static {v1, v2, v3, v4}, Lcom/jsyn/util/NumericOutput;->doubleToString(DII)Ljava/lang/String;

    move-result-object v3

    .line 72
    .local v3, "valText":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method public makeLabels(DDI)V
    .locals 8
    .param p1, "start"    # D
    .param p3, "delta"    # D
    .param p5, "places"    # I

    .line 87
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->getModel()Ljavax/swing/BoundedRangeModel;

    move-result-object v0

    check-cast v0, Lcom/jsyn/swing/DoubleBoundedRangeModel;

    .line 89
    .local v0, "model":Lcom/jsyn/swing/DoubleBoundedRangeModel;
    new-instance v1, Ljava/util/Hashtable;

    invoke-direct {v1}, Ljava/util/Hashtable;-><init>()V

    .line 90
    .local v1, "labelTable":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/Integer;Ljavax/swing/JLabel;>;"
    move-wide v2, p1

    .line 91
    .local v2, "dval":D
    :goto_0
    invoke-virtual {v0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getDoubleMaximum()D

    move-result-wide v4

    cmpg-double v4, v2, v4

    if-gtz v4, :cond_0

    .line 92
    invoke-virtual {v0, v2, v3}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->doubleToSlider(D)I

    move-result v4

    .line 93
    .local v4, "sliderValue":I
    const/4 v5, 0x0

    invoke-static {v2, v3, v5, p5}, Lcom/jsyn/util/NumericOutput;->doubleToString(DII)Ljava/lang/String;

    move-result-object v5

    .line 94
    .local v5, "text":Ljava/lang/String;
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Ljavax/swing/JLabel;

    invoke-direct {v7, v5}, Ljavax/swing/JLabel;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6, v7}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    invoke-virtual {p0, v2, v3, p3, p4}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->nextLabelValue(DD)D

    move-result-wide v2

    .line 96
    .end local v4    # "sliderValue":I
    .end local v5    # "text":Ljava/lang/String;
    goto :goto_0

    .line 97
    :cond_0
    invoke-virtual {p0, v1}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->setLabelTable(Ljava/util/Dictionary;)V

    .line 98
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->setPaintLabels(Z)V

    .line 99
    return-void
.end method

.method public makeStandardLabels(I)V
    .locals 1
    .param p1, "labelSpacing"    # I

    .line 76
    div-int/lit8 v0, p1, 0x2

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->setMajorTickSpacing(I)V

    .line 77
    invoke-virtual {p0, p1}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->createStandardLabels(I)Ljava/util/Hashtable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->setLabelTable(Ljava/util/Dictionary;)V

    .line 78
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->setPaintTicks(Z)V

    .line 79
    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->setPaintLabels(Z)V

    .line 80
    return-void
.end method

.method public nextLabelValue(DD)D
    .locals 2
    .param p1, "current"    # D
    .param p3, "delta"    # D

    .line 83
    add-double v0, p1, p3

    return-wide v0
.end method

.method protected updateTitle()V
    .locals 2

    .line 61
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->getBorder()Ljavax/swing/border/Border;

    move-result-object v0

    check-cast v0, Ljavax/swing/border/TitledBorder;

    .line 62
    .local v0, "border":Ljavax/swing/border/TitledBorder;
    if-eqz v0, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->generateTitleText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljavax/swing/border/TitledBorder;->setTitle(Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->repaint()V

    .line 66
    :cond_0
    return-void
.end method
