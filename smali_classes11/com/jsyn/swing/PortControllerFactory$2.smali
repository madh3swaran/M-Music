.class final Lcom/jsyn/swing/PortControllerFactory$2;
.super Ljava/lang/Object;
.source "PortControllerFactory.java"

# interfaces
.implements Ljavax/swing/event/ChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/PortControllerFactory;->createExponentialPortSlider(Lcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/DoubleBoundedRangeSlider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$port:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method constructor <init>(Lcom/jsyn/ports/UnitInputPort;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/jsyn/swing/PortControllerFactory$2;->val$port:Lcom/jsyn/ports/UnitInputPort;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public stateChanged(Ljavax/swing/event/ChangeEvent;)V
    .locals 4
    .param p1, "e"    # Ljavax/swing/event/ChangeEvent;

    .line 53
    invoke-virtual {p1}, Ljavax/swing/event/ChangeEvent;->getSource()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/swing/ExponentialRangeModel;

    .line 54
    .local v0, "model":Lcom/jsyn/swing/ExponentialRangeModel;
    invoke-virtual {v0}, Lcom/jsyn/swing/ExponentialRangeModel;->getDoubleValue()D

    move-result-wide v1

    .line 55
    .local v1, "value":D
    iget-object v3, p0, Lcom/jsyn/swing/PortControllerFactory$2;->val$port:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 56
    return-void
.end method
