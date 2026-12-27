.class Lcom/jsyn/swing/DoubleBoundedRangeSlider$1;
.super Ljava/lang/Object;
.source "DoubleBoundedRangeSlider.java"

# interfaces
.implements Ljavax/swing/event/ChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/DoubleBoundedRangeSlider;-><init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/swing/DoubleBoundedRangeSlider;


# direct methods
.method constructor <init>(Lcom/jsyn/swing/DoubleBoundedRangeSlider;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/swing/DoubleBoundedRangeSlider;

    .line 52
    iput-object p1, p0, Lcom/jsyn/swing/DoubleBoundedRangeSlider$1;->this$0:Lcom/jsyn/swing/DoubleBoundedRangeSlider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public stateChanged(Ljavax/swing/event/ChangeEvent;)V
    .locals 1
    .param p1, "e"    # Ljavax/swing/event/ChangeEvent;

    .line 55
    iget-object v0, p0, Lcom/jsyn/swing/DoubleBoundedRangeSlider$1;->this$0:Lcom/jsyn/swing/DoubleBoundedRangeSlider;

    invoke-virtual {v0}, Lcom/jsyn/swing/DoubleBoundedRangeSlider;->updateTitle()V

    .line 56
    return-void
.end method
