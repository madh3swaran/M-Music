.class final Lcom/jsyn/swing/PortModelFactory$1;
.super Ljava/lang/Object;
.source "PortModelFactory.java"

# interfaces
.implements Ljavax/swing/event/ChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/PortModelFactory;->createLinearModel(Lcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/DoubleBoundedRangeModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$model:Lcom/jsyn/swing/DoubleBoundedRangeModel;

.field final synthetic val$pPort:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method constructor <init>(Lcom/jsyn/ports/UnitInputPort;Lcom/jsyn/swing/DoubleBoundedRangeModel;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/jsyn/swing/PortModelFactory$1;->val$pPort:Lcom/jsyn/ports/UnitInputPort;

    iput-object p2, p0, Lcom/jsyn/swing/PortModelFactory$1;->val$model:Lcom/jsyn/swing/DoubleBoundedRangeModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public stateChanged(Ljavax/swing/event/ChangeEvent;)V
    .locals 3
    .param p1, "e"    # Ljavax/swing/event/ChangeEvent;

    .line 33
    iget-object v0, p0, Lcom/jsyn/swing/PortModelFactory$1;->val$pPort:Lcom/jsyn/ports/UnitInputPort;

    iget-object v1, p0, Lcom/jsyn/swing/PortModelFactory$1;->val$model:Lcom/jsyn/swing/DoubleBoundedRangeModel;

    invoke-virtual {v1}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getDoubleValue()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 34
    return-void
.end method
