.class Lcom/jsyn/swing/RotaryController$1;
.super Ljava/lang/Object;
.source "RotaryController.java"

# interfaces
.implements Ljavax/swing/event/ChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/RotaryController;-><init>(Ljavax/swing/BoundedRangeModel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/swing/RotaryController;


# direct methods
.method constructor <init>(Lcom/jsyn/swing/RotaryController;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/swing/RotaryController;

    .line 69
    iput-object p1, p0, Lcom/jsyn/swing/RotaryController$1;->this$0:Lcom/jsyn/swing/RotaryController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public stateChanged(Ljavax/swing/event/ChangeEvent;)V
    .locals 1
    .param p1, "e"    # Ljavax/swing/event/ChangeEvent;

    .line 72
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController$1;->this$0:Lcom/jsyn/swing/RotaryController;

    invoke-virtual {v0}, Lcom/jsyn/swing/RotaryController;->safeRepaint()V

    .line 73
    return-void
.end method
