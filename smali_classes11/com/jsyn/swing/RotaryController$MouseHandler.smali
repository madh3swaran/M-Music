.class Lcom/jsyn/swing/RotaryController$MouseHandler;
.super Ljava/awt/event/MouseAdapter;
.source "RotaryController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/swing/RotaryController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MouseHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/swing/RotaryController;


# direct methods
.method private constructor <init>(Lcom/jsyn/swing/RotaryController;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/jsyn/swing/RotaryController$MouseHandler;->this$0:Lcom/jsyn/swing/RotaryController;

    invoke-direct {p0}, Ljava/awt/event/MouseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/jsyn/swing/RotaryController;Lcom/jsyn/swing/RotaryController$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/jsyn/swing/RotaryController;
    .param p2, "x1"    # Lcom/jsyn/swing/RotaryController$1;

    .line 87
    invoke-direct {p0, p1}, Lcom/jsyn/swing/RotaryController$MouseHandler;-><init>(Lcom/jsyn/swing/RotaryController;)V

    return-void
.end method


# virtual methods
.method public mousePressed(Ljava/awt/event/MouseEvent;)V
    .locals 2
    .param p1, "e"    # Ljava/awt/event/MouseEvent;

    .line 91
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController$MouseHandler;->this$0:Lcom/jsyn/swing/RotaryController;

    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->getY()I

    move-result v1

    invoke-static {v0, v1}, Lcom/jsyn/swing/RotaryController;->access$202(Lcom/jsyn/swing/RotaryController;I)I

    .line 92
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController$MouseHandler;->this$0:Lcom/jsyn/swing/RotaryController;

    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->getX()I

    move-result v1

    invoke-static {v0, v1}, Lcom/jsyn/swing/RotaryController;->access$302(Lcom/jsyn/swing/RotaryController;I)I

    .line 93
    return-void
.end method

.method public mouseReleased(Ljava/awt/event/MouseEvent;)V
    .locals 3
    .param p1, "e"    # Ljava/awt/event/MouseEvent;

    .line 97
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController$MouseHandler;->this$0:Lcom/jsyn/swing/RotaryController;

    invoke-virtual {v0}, Lcom/jsyn/swing/RotaryController;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController$MouseHandler;->this$0:Lcom/jsyn/swing/RotaryController;

    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->getX()I

    move-result v1

    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->getY()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/jsyn/swing/RotaryController;->access$400(Lcom/jsyn/swing/RotaryController;II)V

    .line 100
    :cond_0
    return-void
.end method
