.class Lcom/jsyn/scope/swing/ScopeProbePanel$1;
.super Ljava/lang/Object;
.source "ScopeProbePanel.java"

# interfaces
.implements Ljava/awt/event/ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/scope/swing/ScopeProbePanel;-><init>(Lcom/jsyn/scope/swing/AudioScopeProbeView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/scope/swing/ScopeProbePanel;


# direct methods
.method constructor <init>(Lcom/jsyn/scope/swing/ScopeProbePanel;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/scope/swing/ScopeProbePanel;

    .line 65
    iput-object p1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel$1;->this$0:Lcom/jsyn/scope/swing/ScopeProbePanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public actionPerformed(Ljava/awt/event/ActionEvent;)V
    .locals 4
    .param p1, "e"    # Ljava/awt/event/ActionEvent;

    .line 68
    invoke-virtual {p1}, Ljava/awt/event/ActionEvent;->getSource()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/swing/JToggleButton$ToggleButtonModel;

    .line 69
    .local v0, "model":Ljavax/swing/JToggleButton$ToggleButtonModel;
    invoke-virtual {v0}, Ljavax/swing/JToggleButton$ToggleButtonModel;->isSelected()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 70
    .local v1, "enabled":Z
    iget-object v2, p0, Lcom/jsyn/scope/swing/ScopeProbePanel$1;->this$0:Lcom/jsyn/scope/swing/ScopeProbePanel;

    invoke-static {v2}, Lcom/jsyn/scope/swing/ScopeProbePanel;->access$000(Lcom/jsyn/scope/swing/ScopeProbePanel;)Lcom/jsyn/swing/RotaryTextController;

    move-result-object v2

    invoke-virtual {v0}, Ljavax/swing/JToggleButton$ToggleButtonModel;->isSelected()Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Lcom/jsyn/swing/RotaryTextController;->setEnabled(Z)V

    .line 71
    return-void
.end method
