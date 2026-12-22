.class public Lcom/jsyn/swing/PortModelFactory;
.super Ljava/lang/Object;
.source "PortModelFactory.java"


# static fields
.field private static final RESOLUTION:I = 0xf4240


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createExponentialModel(ILcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/ExponentialRangeModel;
    .locals 10
    .param p0, "partNum"    # I
    .param p1, "pPort"    # Lcom/jsyn/ports/UnitInputPort;

    .line 53
    new-instance v9, Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-virtual {p1}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v1

    .line 54
    invoke-virtual {p1}, Lcom/jsyn/ports/UnitInputPort;->getMinimum()D

    move-result-wide v3

    invoke-virtual {p1}, Lcom/jsyn/ports/UnitInputPort;->getMaximum()D

    move-result-wide v5

    invoke-virtual {p1}, Lcom/jsyn/ports/UnitInputPort;->get()D

    move-result-wide v7

    const v2, 0xf4240

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/jsyn/swing/ExponentialRangeModel;-><init>(Ljava/lang/String;IDDD)V

    .line 55
    .local v0, "model":Lcom/jsyn/swing/ExponentialRangeModel;
    new-instance v1, Lcom/jsyn/swing/PortModelFactory$3;

    invoke-direct {v1, p1, p0, v0}, Lcom/jsyn/swing/PortModelFactory$3;-><init>(Lcom/jsyn/ports/UnitInputPort;ILcom/jsyn/swing/ExponentialRangeModel;)V

    invoke-virtual {v0, v1}, Lcom/jsyn/swing/ExponentialRangeModel;->addChangeListener(Ljavax/swing/event/ChangeListener;)V

    .line 61
    return-object v0
.end method

.method public static createExponentialModel(Lcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/ExponentialRangeModel;
    .locals 10
    .param p0, "pPort"    # Lcom/jsyn/ports/UnitInputPort;

    .line 40
    new-instance v9, Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v1

    .line 41
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getMinimum()D

    move-result-wide v3

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getMaximum()D

    move-result-wide v5

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->get()D

    move-result-wide v7

    const v2, 0xf4240

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/jsyn/swing/ExponentialRangeModel;-><init>(Ljava/lang/String;IDDD)V

    .line 42
    .local v0, "model":Lcom/jsyn/swing/ExponentialRangeModel;
    new-instance v1, Lcom/jsyn/swing/PortModelFactory$2;

    invoke-direct {v1, p0, v0}, Lcom/jsyn/swing/PortModelFactory$2;-><init>(Lcom/jsyn/ports/UnitInputPort;Lcom/jsyn/swing/ExponentialRangeModel;)V

    invoke-virtual {v0, v1}, Lcom/jsyn/swing/ExponentialRangeModel;->addChangeListener(Ljavax/swing/event/ChangeListener;)V

    .line 48
    return-object v0
.end method

.method public static createLinearModel(Lcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/DoubleBoundedRangeModel;
    .locals 10
    .param p0, "pPort"    # Lcom/jsyn/ports/UnitInputPort;

    .line 28
    new-instance v9, Lcom/jsyn/swing/DoubleBoundedRangeModel;

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v1

    .line 29
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getMinimum()D

    move-result-wide v3

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->getMaximum()D

    move-result-wide v5

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitInputPort;->get()D

    move-result-wide v7

    const v2, 0xf4240

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/jsyn/swing/DoubleBoundedRangeModel;-><init>(Ljava/lang/String;IDDD)V

    .line 30
    .local v0, "model":Lcom/jsyn/swing/DoubleBoundedRangeModel;
    new-instance v1, Lcom/jsyn/swing/PortModelFactory$1;

    invoke-direct {v1, p0, v0}, Lcom/jsyn/swing/PortModelFactory$1;-><init>(Lcom/jsyn/ports/UnitInputPort;Lcom/jsyn/swing/DoubleBoundedRangeModel;)V

    invoke-virtual {v0, v1}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->addChangeListener(Ljavax/swing/event/ChangeListener;)V

    .line 36
    return-object v0
.end method
