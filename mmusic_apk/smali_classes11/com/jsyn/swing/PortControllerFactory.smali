.class public Lcom/jsyn/swing/PortControllerFactory;
.super Ljava/lang/Object;
.source "PortControllerFactory.java"


# static fields
.field private static final RESOLUTION:I = 0x186a0


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createExponentialPortSlider(Lcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/DoubleBoundedRangeSlider;
    .locals 10
    .param p0, "port"    # Lcom/jsyn/ports/UnitInputPort;

    .line 48
    new-instance v9, Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v1

    .line 49
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getMinimum()D

    move-result-wide v3

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getMaximum()D

    move-result-wide v5

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->get()D

    move-result-wide v7

    const v2, 0x186a0

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/jsyn/swing/ExponentialRangeModel;-><init>(Ljava/lang/String;IDDD)V

    .line 50
    .local v0, "rangeModel":Lcom/jsyn/swing/ExponentialRangeModel;
    new-instance v1, Lcom/jsyn/swing/PortControllerFactory$2;

    invoke-direct {v1, p0}, Lcom/jsyn/swing/PortControllerFactory$2;-><init>(Lcom/jsyn/ports/UnitInputPort;)V

    invoke-virtual {v0, v1}, Lcom/jsyn/swing/ExponentialRangeModel;->addChangeListener(Ljavax/swing/event/ChangeListener;)V

    .line 58
    new-instance v1, Lcom/jsyn/swing/DoubleBoundedRangeSlider;

    const/4 v2, 0x4

    invoke-direct {v1, v0, v2}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;-><init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V

    return-object v1
.end method

.method public static createPortSlider(Lcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/DoubleBoundedRangeSlider;
    .locals 10
    .param p0, "port"    # Lcom/jsyn/ports/UnitInputPort;

    .line 34
    new-instance v9, Lcom/jsyn/swing/DoubleBoundedRangeModel;

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v1

    .line 35
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getMinimum()D

    move-result-wide v3

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getMaximum()D

    move-result-wide v5

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->get()D

    move-result-wide v7

    const v2, 0x186a0

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/jsyn/swing/DoubleBoundedRangeModel;-><init>(Ljava/lang/String;IDDD)V

    .line 36
    .local v0, "rangeModel":Lcom/jsyn/swing/DoubleBoundedRangeModel;
    new-instance v1, Lcom/jsyn/swing/PortControllerFactory$1;

    invoke-direct {v1, p0}, Lcom/jsyn/swing/PortControllerFactory$1;-><init>(Lcom/jsyn/ports/UnitInputPort;)V

    invoke-virtual {v0, v1}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->addChangeListener(Ljavax/swing/event/ChangeListener;)V

    .line 44
    new-instance v1, Lcom/jsyn/swing/DoubleBoundedRangeSlider;

    const/4 v2, 0x4

    invoke-direct {v1, v0, v2}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;-><init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V

    return-object v1
.end method
