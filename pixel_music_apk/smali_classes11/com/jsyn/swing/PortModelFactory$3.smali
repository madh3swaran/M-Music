.class final Lcom/jsyn/swing/PortModelFactory$3;
.super Ljava/lang/Object;
.source "PortModelFactory.java"

# interfaces
.implements Ljavax/swing/event/ChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/PortModelFactory;->createExponentialModel(ILcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/ExponentialRangeModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$model:Lcom/jsyn/swing/ExponentialRangeModel;

.field final synthetic val$pPort:Lcom/jsyn/ports/UnitInputPort;

.field final synthetic val$partNum:I


# direct methods
.method constructor <init>(Lcom/jsyn/ports/UnitInputPort;ILcom/jsyn/swing/ExponentialRangeModel;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/jsyn/swing/PortModelFactory$3;->val$pPort:Lcom/jsyn/ports/UnitInputPort;

    iput p2, p0, Lcom/jsyn/swing/PortModelFactory$3;->val$partNum:I

    iput-object p3, p0, Lcom/jsyn/swing/PortModelFactory$3;->val$model:Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public stateChanged(Ljavax/swing/event/ChangeEvent;)V
    .locals 4
    .param p1, "e"    # Ljavax/swing/event/ChangeEvent;

    .line 58
    iget-object v0, p0, Lcom/jsyn/swing/PortModelFactory$3;->val$pPort:Lcom/jsyn/ports/UnitInputPort;

    iget v1, p0, Lcom/jsyn/swing/PortModelFactory$3;->val$partNum:I

    iget-object v2, p0, Lcom/jsyn/swing/PortModelFactory$3;->val$model:Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-virtual {v2}, Lcom/jsyn/swing/ExponentialRangeModel;->getDoubleValue()D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(ID)V

    .line 59
    return-void
.end method
