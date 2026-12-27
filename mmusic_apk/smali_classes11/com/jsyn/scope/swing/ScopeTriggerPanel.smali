.class public Lcom/jsyn/scope/swing/ScopeTriggerPanel;
.super Ljavax/swing/JPanel;
.source "ScopeTriggerPanel.java"


# static fields
.field private static final serialVersionUID:J = 0x3e9c6272a7cb2cf4L


# instance fields
.field private triggerLevelKnob:Lcom/jsyn/swing/RotaryTextController;

.field private triggerModeComboBox:Ljavax/swing/JComboBox;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/swing/JComboBox<",
            "Ljavax/swing/DefaultComboBoxModel<",
            "Lcom/jsyn/scope/AudioScope$TriggerMode;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/jsyn/scope/AudioScopeModel;)V
    .locals 4
    .param p1, "audioScopeModel"    # Lcom/jsyn/scope/AudioScopeModel;

    .line 35
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 36
    new-instance v0, Ljava/awt/BorderLayout;

    invoke-direct {v0}, Ljava/awt/BorderLayout;-><init>()V

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/ScopeTriggerPanel;->setLayout(Ljava/awt/LayoutManager;)V

    .line 37
    invoke-virtual {p1}, Lcom/jsyn/scope/AudioScopeModel;->getTriggerModel()Lcom/jsyn/scope/TriggerModel;

    move-result-object v0

    .line 38
    .local v0, "triggerModel":Lcom/jsyn/scope/TriggerModel;
    new-instance v1, Ljavax/swing/JComboBox;

    invoke-virtual {v0}, Lcom/jsyn/scope/TriggerModel;->getModeModel()Ljavax/swing/DefaultComboBoxModel;

    move-result-object v2

    invoke-direct {v1, v2}, Ljavax/swing/JComboBox;-><init>(Ljavax/swing/ComboBoxModel;)V

    iput-object v1, p0, Lcom/jsyn/scope/swing/ScopeTriggerPanel;->triggerModeComboBox:Ljavax/swing/JComboBox;

    .line 39
    iget-object v1, p0, Lcom/jsyn/scope/swing/ScopeTriggerPanel;->triggerModeComboBox:Ljavax/swing/JComboBox;

    const-string v2, "North"

    invoke-virtual {p0, v1, v2}, Lcom/jsyn/scope/swing/ScopeTriggerPanel;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 41
    new-instance v1, Lcom/jsyn/swing/RotaryTextController;

    invoke-virtual {v0}, Lcom/jsyn/scope/TriggerModel;->getLevelModel()Lcom/jsyn/swing/ExponentialRangeModel;

    move-result-object v2

    const/4 v3, 0x5

    invoke-direct {v1, v2, v3}, Lcom/jsyn/swing/RotaryTextController;-><init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V

    iput-object v1, p0, Lcom/jsyn/scope/swing/ScopeTriggerPanel;->triggerLevelKnob:Lcom/jsyn/swing/RotaryTextController;

    .line 43
    iget-object v1, p0, Lcom/jsyn/scope/swing/ScopeTriggerPanel;->triggerLevelKnob:Lcom/jsyn/swing/RotaryTextController;

    const-string v2, "Center"

    invoke-virtual {p0, v1, v2}, Lcom/jsyn/scope/swing/ScopeTriggerPanel;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 44
    iget-object v1, p0, Lcom/jsyn/scope/swing/ScopeTriggerPanel;->triggerLevelKnob:Lcom/jsyn/swing/RotaryTextController;

    const-string v2, "Trigger Level"

    invoke-virtual {v1, v2}, Lcom/jsyn/swing/RotaryTextController;->setTitle(Ljava/lang/String;)V

    .line 45
    return-void
.end method
