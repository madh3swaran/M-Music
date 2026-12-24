.class Lcom/jsyn/swing/DoubleBoundedTextField$2;
.super Ljava/lang/Object;
.source "DoubleBoundedTextField.java"

# interfaces
.implements Ljavax/swing/event/ChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/DoubleBoundedTextField;-><init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/swing/DoubleBoundedTextField;


# direct methods
.method constructor <init>(Lcom/jsyn/swing/DoubleBoundedTextField;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/swing/DoubleBoundedTextField;

    .line 57
    iput-object p1, p0, Lcom/jsyn/swing/DoubleBoundedTextField$2;->this$0:Lcom/jsyn/swing/DoubleBoundedTextField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public stateChanged(Ljavax/swing/event/ChangeEvent;)V
    .locals 3
    .param p1, "e"    # Ljavax/swing/event/ChangeEvent;

    .line 60
    iget-object v0, p0, Lcom/jsyn/swing/DoubleBoundedTextField$2;->this$0:Lcom/jsyn/swing/DoubleBoundedTextField;

    iget-object v1, p0, Lcom/jsyn/swing/DoubleBoundedTextField$2;->this$0:Lcom/jsyn/swing/DoubleBoundedTextField;

    invoke-static {v1}, Lcom/jsyn/swing/DoubleBoundedTextField;->access$100(Lcom/jsyn/swing/DoubleBoundedTextField;)Lcom/jsyn/swing/DoubleBoundedRangeModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getDoubleValue()D

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/jsyn/swing/DoubleBoundedTextField;->access$300(Lcom/jsyn/swing/DoubleBoundedTextField;D)V

    .line 61
    return-void
.end method
