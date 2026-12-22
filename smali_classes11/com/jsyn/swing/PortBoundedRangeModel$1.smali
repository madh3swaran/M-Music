.class Lcom/jsyn/swing/PortBoundedRangeModel$1;
.super Ljava/lang/Object;
.source "PortBoundedRangeModel.java"

# interfaces
.implements Ljavax/swing/event/ChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/PortBoundedRangeModel;-><init>(Lcom/jsyn/ports/UnitInputPort;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/swing/PortBoundedRangeModel;


# direct methods
.method constructor <init>(Lcom/jsyn/swing/PortBoundedRangeModel;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/swing/PortBoundedRangeModel;

    .line 37
    iput-object p1, p0, Lcom/jsyn/swing/PortBoundedRangeModel$1;->this$0:Lcom/jsyn/swing/PortBoundedRangeModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public stateChanged(Ljavax/swing/event/ChangeEvent;)V
    .locals 3
    .param p1, "e"    # Ljavax/swing/event/ChangeEvent;

    .line 40
    iget-object v0, p0, Lcom/jsyn/swing/PortBoundedRangeModel$1;->this$0:Lcom/jsyn/swing/PortBoundedRangeModel;

    invoke-static {v0}, Lcom/jsyn/swing/PortBoundedRangeModel;->access$000(Lcom/jsyn/swing/PortBoundedRangeModel;)Lcom/jsyn/ports/UnitInputPort;

    move-result-object v0

    iget-object v1, p0, Lcom/jsyn/swing/PortBoundedRangeModel$1;->this$0:Lcom/jsyn/swing/PortBoundedRangeModel;

    invoke-virtual {v1}, Lcom/jsyn/swing/PortBoundedRangeModel;->getDoubleValue()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 41
    return-void
.end method
