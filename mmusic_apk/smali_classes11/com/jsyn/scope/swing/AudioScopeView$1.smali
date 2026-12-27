.class Lcom/jsyn/scope/swing/AudioScopeView$1;
.super Ljava/lang/Object;
.source "AudioScopeView.java"

# interfaces
.implements Ljavax/swing/event/ChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/scope/swing/AudioScopeView;->setModel(Lcom/jsyn/scope/AudioScopeModel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/scope/swing/AudioScopeView;


# direct methods
.method constructor <init>(Lcom/jsyn/scope/swing/AudioScopeView;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/scope/swing/AudioScopeView;

    .line 54
    iput-object p1, p0, Lcom/jsyn/scope/swing/AudioScopeView$1;->this$0:Lcom/jsyn/scope/swing/AudioScopeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public stateChanged(Ljavax/swing/event/ChangeEvent;)V
    .locals 1
    .param p1, "e"    # Ljavax/swing/event/ChangeEvent;

    .line 57
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView$1;->this$0:Lcom/jsyn/scope/swing/AudioScopeView;

    invoke-static {v0}, Lcom/jsyn/scope/swing/AudioScopeView;->access$000(Lcom/jsyn/scope/swing/AudioScopeView;)Lcom/jsyn/scope/swing/MultipleWaveDisplay;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->repaint()V

    .line 58
    return-void
.end method
