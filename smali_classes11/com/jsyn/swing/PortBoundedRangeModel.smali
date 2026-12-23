.class public Lcom/jsyn/swing/PortBoundedRangeModel;
.super Lcom/jsyn/swing/DoubleBoundedRangeModel;
.source "PortBoundedRangeModel.java"


# static fields
.field private static final serialVersionUID:J = -0x6f2fdeb89a597a90L


# instance fields
.field private port:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>(Lcom/jsyn/ports/UnitInputPort;)V
    .locals 9
    .param p1, "pPort"    # Lcom/jsyn/ports/UnitInputPort;

    .line 35
    invoke-virtual {p1}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/jsyn/ports/UnitInputPort;->getMinimum()D

    move-result-wide v3

    invoke-virtual {p1}, Lcom/jsyn/ports/UnitInputPort;->getMaximum()D

    move-result-wide v5

    invoke-virtual {p1}, Lcom/jsyn/ports/UnitInputPort;->getValue()D

    move-result-wide v7

    const/16 v2, 0x2710

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/jsyn/swing/DoubleBoundedRangeModel;-><init>(Ljava/lang/String;IDDD)V

    .line 36
    iput-object p1, p0, Lcom/jsyn/swing/PortBoundedRangeModel;->port:Lcom/jsyn/ports/UnitInputPort;

    .line 37
    new-instance v0, Lcom/jsyn/swing/PortBoundedRangeModel$1;

    invoke-direct {v0, p0}, Lcom/jsyn/swing/PortBoundedRangeModel$1;-><init>(Lcom/jsyn/swing/PortBoundedRangeModel;)V

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/PortBoundedRangeModel;->addChangeListener(Ljavax/swing/event/ChangeListener;)V

    .line 43
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/swing/PortBoundedRangeModel;)Lcom/jsyn/ports/UnitInputPort;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/swing/PortBoundedRangeModel;

    .line 30
    iget-object v0, p0, Lcom/jsyn/swing/PortBoundedRangeModel;->port:Lcom/jsyn/ports/UnitInputPort;

    return-object v0
.end method
