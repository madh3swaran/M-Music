.class public Lcom/jsyn/scope/swing/ScopeProbePanel;
.super Ljavax/swing/JPanel;
.source "ScopeProbePanel.java"


# static fields
.field private static final serialVersionUID:J = 0x3e9c6272a7cb2cf4L


# instance fields
.field private audioScopeProbe:Lcom/jsyn/scope/AudioScopeProbe;

.field private audioScopeProbeView:Lcom/jsyn/scope/swing/AudioScopeProbeView;

.field private autoBox:Ljavax/swing/JCheckBox;

.field private autoScaleModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

.field private verticalScaleKnob:Lcom/jsyn/swing/RotaryTextController;


# direct methods
.method public constructor <init>(Lcom/jsyn/scope/swing/AudioScopeProbeView;)V
    .locals 4
    .param p1, "probeView"    # Lcom/jsyn/scope/swing/AudioScopeProbeView;

    .line 43
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->audioScopeProbeView:Lcom/jsyn/scope/swing/AudioScopeProbeView;

    .line 45
    new-instance v0, Ljava/awt/BorderLayout;

    invoke-direct {v0}, Ljava/awt/BorderLayout;-><init>()V

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/ScopeProbePanel;->setLayout(Ljava/awt/LayoutManager;)V

    .line 47
    sget-object v0, Ljava/awt/Color;->GRAY:Ljava/awt/Color;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Ljavax/swing/BorderFactory;->createLineBorder(Ljava/awt/Color;I)Ljavax/swing/border/Border;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/ScopeProbePanel;->setBorder(Ljavax/swing/border/Border;)V

    .line 50
    new-instance v0, Ljavax/swing/JPanel;

    invoke-direct {v0}, Ljavax/swing/JPanel;-><init>()V

    .line 51
    .local v0, "colorPanel":Ljavax/swing/JPanel;
    new-instance v1, Ljava/awt/Dimension;

    const/16 v2, 0x28

    invoke-direct {v1, v2, v2}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v0, v1}, Ljavax/swing/JPanel;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 52
    invoke-virtual {p1}, Lcom/jsyn/scope/swing/AudioScopeProbeView;->getModel()Lcom/jsyn/scope/AudioScopeProbe;

    move-result-object v1

    iput-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->audioScopeProbe:Lcom/jsyn/scope/AudioScopeProbe;

    .line 53
    iget-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->audioScopeProbe:Lcom/jsyn/scope/AudioScopeProbe;

    invoke-virtual {v1}, Lcom/jsyn/scope/AudioScopeProbe;->getColor()Ljava/awt/Color;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljavax/swing/JPanel;->setBackground(Ljava/awt/Color;)V

    .line 54
    const-string v1, "North"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/scope/swing/ScopeProbePanel;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 57
    new-instance v1, Lcom/jsyn/swing/RotaryTextController;

    iget-object v2, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->audioScopeProbeView:Lcom/jsyn/scope/swing/AudioScopeProbeView;

    invoke-virtual {v2}, Lcom/jsyn/scope/swing/AudioScopeProbeView;->getWaveTraceView()Lcom/jsyn/scope/swing/WaveTraceView;

    move-result-object v2

    .line 58
    invoke-virtual {v2}, Lcom/jsyn/scope/swing/WaveTraceView;->getVerticalRangeModel()Lcom/jsyn/swing/ExponentialRangeModel;

    move-result-object v2

    const/4 v3, 0x5

    invoke-direct {v1, v2, v3}, Lcom/jsyn/swing/RotaryTextController;-><init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V

    iput-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->verticalScaleKnob:Lcom/jsyn/swing/RotaryTextController;

    .line 59
    iget-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->verticalScaleKnob:Lcom/jsyn/swing/RotaryTextController;

    const-string v2, "Center"

    invoke-virtual {p0, v1, v2}, Lcom/jsyn/scope/swing/ScopeProbePanel;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 60
    iget-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->verticalScaleKnob:Lcom/jsyn/swing/RotaryTextController;

    const-string v2, "YScale"

    invoke-virtual {v1, v2}, Lcom/jsyn/swing/RotaryTextController;->setTitle(Ljava/lang/String;)V

    .line 63
    new-instance v1, Ljavax/swing/JCheckBox;

    const-string v2, "Auto"

    invoke-direct {v1, v2}, Ljavax/swing/JCheckBox;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->autoBox:Ljavax/swing/JCheckBox;

    .line 64
    iget-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->audioScopeProbeView:Lcom/jsyn/scope/swing/AudioScopeProbeView;

    invoke-virtual {v1}, Lcom/jsyn/scope/swing/AudioScopeProbeView;->getWaveTraceView()Lcom/jsyn/scope/swing/WaveTraceView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jsyn/scope/swing/WaveTraceView;->getAutoButtonModel()Ljavax/swing/JToggleButton$ToggleButtonModel;

    move-result-object v1

    iput-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->autoScaleModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

    .line 65
    iget-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->autoScaleModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

    new-instance v2, Lcom/jsyn/scope/swing/ScopeProbePanel$1;

    invoke-direct {v2, p0}, Lcom/jsyn/scope/swing/ScopeProbePanel$1;-><init>(Lcom/jsyn/scope/swing/ScopeProbePanel;)V

    invoke-virtual {v1, v2}, Ljavax/swing/JToggleButton$ToggleButtonModel;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 73
    iget-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->autoBox:Ljavax/swing/JCheckBox;

    iget-object v2, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->autoScaleModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

    invoke-virtual {v1, v2}, Ljavax/swing/JCheckBox;->setModel(Ljavax/swing/ButtonModel;)V

    .line 74
    iget-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->autoBox:Ljavax/swing/JCheckBox;

    const-string v2, "South"

    invoke-virtual {p0, v1, v2}, Lcom/jsyn/scope/swing/ScopeProbePanel;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 76
    iget-object v1, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->verticalScaleKnob:Lcom/jsyn/swing/RotaryTextController;

    iget-object v2, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->autoScaleModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

    invoke-virtual {v2}, Ljavax/swing/JToggleButton$ToggleButtonModel;->isSelected()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/jsyn/swing/RotaryTextController;->setEnabled(Z)V

    .line 78
    new-instance v1, Ljava/awt/Dimension;

    const/16 v2, 0x64

    const/16 v3, 0x50

    invoke-direct {v1, v3, v2}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {p0, v1}, Lcom/jsyn/scope/swing/ScopeProbePanel;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 79
    new-instance v1, Ljava/awt/Dimension;

    const/16 v2, 0x96

    invoke-direct {v1, v3, v2}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {p0, v1}, Lcom/jsyn/scope/swing/ScopeProbePanel;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 80
    new-instance v1, Ljava/awt/Dimension;

    const/16 v2, 0x78

    const/16 v3, 0xc8

    invoke-direct {v1, v2, v3}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {p0, v1}, Lcom/jsyn/scope/swing/ScopeProbePanel;->setMaximumSize(Ljava/awt/Dimension;)V

    .line 81
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/scope/swing/ScopeProbePanel;)Lcom/jsyn/swing/RotaryTextController;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/scope/swing/ScopeProbePanel;

    .line 33
    iget-object v0, p0, Lcom/jsyn/scope/swing/ScopeProbePanel;->verticalScaleKnob:Lcom/jsyn/swing/RotaryTextController;

    return-object v0
.end method
