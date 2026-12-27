.class public Lcom/jsyn/scope/swing/ScopeControlPanel;
.super Ljavax/swing/JPanel;
.source "ScopeControlPanel.java"


# static fields
.field private static final serialVersionUID:J = 0x6b63fb80f633b9dcL


# instance fields
.field private audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

.field private probeRows:Ljavax/swing/JPanel;

.field private triggerPanel:Lcom/jsyn/scope/swing/ScopeTriggerPanel;


# direct methods
.method public constructor <init>(Lcom/jsyn/scope/swing/AudioScopeView;)V
    .locals 6
    .param p1, "audioScopeView"    # Lcom/jsyn/scope/swing/AudioScopeView;

    .line 31
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 32
    new-instance v0, Ljava/awt/GridLayout;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/awt/GridLayout;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/ScopeControlPanel;->setLayout(Ljava/awt/LayoutManager;)V

    .line 33
    invoke-virtual {p1}, Lcom/jsyn/scope/swing/AudioScopeView;->getModel()Lcom/jsyn/scope/AudioScopeModel;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/scope/swing/ScopeControlPanel;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    .line 34
    new-instance v0, Lcom/jsyn/scope/swing/ScopeTriggerPanel;

    iget-object v3, p0, Lcom/jsyn/scope/swing/ScopeControlPanel;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    invoke-direct {v0, v3}, Lcom/jsyn/scope/swing/ScopeTriggerPanel;-><init>(Lcom/jsyn/scope/AudioScopeModel;)V

    iput-object v0, p0, Lcom/jsyn/scope/swing/ScopeControlPanel;->triggerPanel:Lcom/jsyn/scope/swing/ScopeTriggerPanel;

    .line 35
    iget-object v0, p0, Lcom/jsyn/scope/swing/ScopeControlPanel;->triggerPanel:Lcom/jsyn/scope/swing/ScopeTriggerPanel;

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/ScopeControlPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 37
    new-instance v0, Ljavax/swing/JPanel;

    invoke-direct {v0}, Ljavax/swing/JPanel;-><init>()V

    iput-object v0, p0, Lcom/jsyn/scope/swing/ScopeControlPanel;->probeRows:Ljavax/swing/JPanel;

    .line 38
    iget-object v0, p0, Lcom/jsyn/scope/swing/ScopeControlPanel;->probeRows:Ljavax/swing/JPanel;

    new-instance v3, Ljava/awt/GridLayout;

    invoke-direct {v3, v2, v1}, Ljava/awt/GridLayout;-><init>(II)V

    invoke-virtual {v0, v3}, Ljavax/swing/JPanel;->setLayout(Ljava/awt/LayoutManager;)V

    .line 39
    iget-object v0, p0, Lcom/jsyn/scope/swing/ScopeControlPanel;->probeRows:Ljavax/swing/JPanel;

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/ScopeControlPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 40
    invoke-virtual {p1}, Lcom/jsyn/scope/swing/AudioScopeView;->getProbeViews()[Lcom/jsyn/scope/swing/AudioScopeProbeView;

    move-result-object v0

    array-length v2, v0

    :goto_0
    if-ge v1, v2, :cond_0

    aget-object v3, v0, v1

    .line 41
    .local v3, "probeView":Lcom/jsyn/scope/swing/AudioScopeProbeView;
    new-instance v4, Lcom/jsyn/scope/swing/ScopeProbePanel;

    invoke-direct {v4, v3}, Lcom/jsyn/scope/swing/ScopeProbePanel;-><init>(Lcom/jsyn/scope/swing/AudioScopeProbeView;)V

    .line 42
    .local v4, "probePanel":Lcom/jsyn/scope/swing/ScopeProbePanel;
    iget-object v5, p0, Lcom/jsyn/scope/swing/ScopeControlPanel;->probeRows:Ljavax/swing/JPanel;

    invoke-virtual {v5, v4}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 40
    .end local v3    # "probeView":Lcom/jsyn/scope/swing/AudioScopeProbeView;
    .end local v4    # "probePanel":Lcom/jsyn/scope/swing/ScopeProbePanel;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 44
    :cond_0
    return-void
.end method
