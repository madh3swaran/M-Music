.class Lcom/jsyn/swing/DoubleBoundedTextField$1;
.super Ljava/awt/event/KeyAdapter;
.source "DoubleBoundedTextField.java"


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

    .line 47
    iput-object p1, p0, Lcom/jsyn/swing/DoubleBoundedTextField$1;->this$0:Lcom/jsyn/swing/DoubleBoundedTextField;

    invoke-direct {p0}, Ljava/awt/event/KeyAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public keyTyped(Ljava/awt/event/KeyEvent;)V
    .locals 3
    .param p1, "e"    # Ljava/awt/event/KeyEvent;

    .line 50
    invoke-virtual {p1}, Ljava/awt/event/KeyEvent;->getKeyChar()C

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    .line 51
    iget-object v0, p0, Lcom/jsyn/swing/DoubleBoundedTextField$1;->this$0:Lcom/jsyn/swing/DoubleBoundedTextField;

    invoke-static {v0}, Lcom/jsyn/swing/DoubleBoundedTextField;->access$100(Lcom/jsyn/swing/DoubleBoundedTextField;)Lcom/jsyn/swing/DoubleBoundedRangeModel;

    move-result-object v0

    iget-object v1, p0, Lcom/jsyn/swing/DoubleBoundedTextField$1;->this$0:Lcom/jsyn/swing/DoubleBoundedTextField;

    invoke-static {v1}, Lcom/jsyn/swing/DoubleBoundedTextField;->access$000(Lcom/jsyn/swing/DoubleBoundedTextField;)D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->setDoubleValue(D)V

    goto :goto_0

    .line 53
    :cond_0
    iget-object v0, p0, Lcom/jsyn/swing/DoubleBoundedTextField$1;->this$0:Lcom/jsyn/swing/DoubleBoundedTextField;

    invoke-static {v0}, Lcom/jsyn/swing/DoubleBoundedTextField;->access$200(Lcom/jsyn/swing/DoubleBoundedTextField;)V

    .line 55
    :goto_0
    return-void
.end method
