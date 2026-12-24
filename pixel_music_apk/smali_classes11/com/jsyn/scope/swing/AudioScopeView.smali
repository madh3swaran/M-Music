.class public Lcom/jsyn/scope/swing/AudioScopeView;
.super Ljavax/swing/JPanel;
.source "AudioScopeView.java"


# static fields
.field private static final serialVersionUID:J = -0x6831ba4301b9ddf5L


# instance fields
.field private audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

.field private controlPanel:Lcom/jsyn/scope/swing/ScopeControlPanel;

.field private multipleWaveDisplay:Lcom/jsyn/scope/swing/MultipleWaveDisplay;

.field private probeViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/scope/swing/AudioScopeProbeView;",
            ">;"
        }
    .end annotation
.end field

.field private showControls:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->probeViews:Ljava/util/ArrayList;

    .line 36
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->showControls:Z

    .line 37
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->controlPanel:Lcom/jsyn/scope/swing/ScopeControlPanel;

    .line 40
    sget-object v0, Ljava/awt/Color;->GREEN:Ljava/awt/Color;

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/AudioScopeView;->setBackground(Ljava/awt/Color;)V

    .line 41
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/scope/swing/AudioScopeView;)Lcom/jsyn/scope/swing/MultipleWaveDisplay;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/scope/swing/AudioScopeView;

    .line 31
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->multipleWaveDisplay:Lcom/jsyn/scope/swing/MultipleWaveDisplay;

    return-object v0
.end method

.method private setupGUI()V
    .locals 4

    .line 64
    invoke-virtual {p0}, Lcom/jsyn/scope/swing/AudioScopeView;->removeAll()V

    .line 65
    new-instance v0, Ljava/awt/BorderLayout;

    invoke-direct {v0}, Ljava/awt/BorderLayout;-><init>()V

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/AudioScopeView;->setLayout(Ljava/awt/LayoutManager;)V

    .line 66
    new-instance v0, Lcom/jsyn/scope/swing/MultipleWaveDisplay;

    invoke-direct {v0}, Lcom/jsyn/scope/swing/MultipleWaveDisplay;-><init>()V

    iput-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->multipleWaveDisplay:Lcom/jsyn/scope/swing/MultipleWaveDisplay;

    .line 68
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->probeViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/scope/swing/AudioScopeProbeView;

    .line 69
    .local v1, "probeView":Lcom/jsyn/scope/swing/AudioScopeProbeView;
    iget-object v2, p0, Lcom/jsyn/scope/swing/AudioScopeView;->multipleWaveDisplay:Lcom/jsyn/scope/swing/MultipleWaveDisplay;

    invoke-virtual {v1}, Lcom/jsyn/scope/swing/AudioScopeProbeView;->getWaveTraceView()Lcom/jsyn/scope/swing/WaveTraceView;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->addWaveTrace(Lcom/jsyn/scope/swing/WaveTraceView;)V

    .line 70
    invoke-virtual {v1}, Lcom/jsyn/scope/swing/AudioScopeProbeView;->getModel()Lcom/jsyn/scope/AudioScopeProbe;

    move-result-object v2

    invoke-virtual {v1}, Lcom/jsyn/scope/swing/AudioScopeProbeView;->getWaveTraceView()Lcom/jsyn/scope/swing/WaveTraceView;

    move-result-object v3

    invoke-virtual {v3}, Lcom/jsyn/scope/swing/WaveTraceView;->getColor()Ljava/awt/Color;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/jsyn/scope/AudioScopeProbe;->setColor(Ljava/awt/Color;)V

    .line 71
    .end local v1    # "probeView":Lcom/jsyn/scope/swing/AudioScopeProbeView;
    goto :goto_0

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->multipleWaveDisplay:Lcom/jsyn/scope/swing/MultipleWaveDisplay;

    const-string v1, "Center"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/scope/swing/AudioScopeView;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 75
    new-instance v0, Ljava/awt/Dimension;

    const/16 v1, 0x190

    const/16 v2, 0xc8

    invoke-direct {v0, v1, v2}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/AudioScopeView;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 76
    new-instance v0, Ljava/awt/Dimension;

    const/16 v1, 0x258

    const/16 v2, 0xfa

    invoke-direct {v0, v1, v2}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/AudioScopeView;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 77
    new-instance v0, Ljava/awt/Dimension;

    const/16 v1, 0x4b0

    const/16 v2, 0x12c

    invoke-direct {v0, v1, v2}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/AudioScopeView;->setMaximumSize(Ljava/awt/Dimension;)V

    .line 78
    return-void
.end method


# virtual methods
.method public getModel()Lcom/jsyn/scope/AudioScopeModel;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    return-object v0
.end method

.method public getProbeViews()[Lcom/jsyn/scope/swing/AudioScopeProbeView;
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->probeViews:Ljava/util/ArrayList;

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/jsyn/scope/swing/AudioScopeProbeView;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jsyn/scope/swing/AudioScopeProbeView;

    return-object v0
.end method

.method public setControlsVisible(Z)V
    .locals 2
    .param p1, "show"    # Z

    .line 87
    iget-boolean v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->showControls:Z

    if-eqz v0, :cond_0

    .line 88
    if-nez p1, :cond_2

    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->controlPanel:Lcom/jsyn/scope/swing/ScopeControlPanel;

    if-eqz v0, :cond_2

    .line 89
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->controlPanel:Lcom/jsyn/scope/swing/ScopeControlPanel;

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/AudioScopeView;->remove(Ljava/awt/Component;)V

    goto :goto_0

    .line 92
    :cond_0
    if-eqz p1, :cond_2

    .line 93
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->controlPanel:Lcom/jsyn/scope/swing/ScopeControlPanel;

    if-nez v0, :cond_1

    .line 94
    new-instance v0, Lcom/jsyn/scope/swing/ScopeControlPanel;

    invoke-direct {v0, p0}, Lcom/jsyn/scope/swing/ScopeControlPanel;-><init>(Lcom/jsyn/scope/swing/AudioScopeView;)V

    iput-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->controlPanel:Lcom/jsyn/scope/swing/ScopeControlPanel;

    .line 96
    :cond_1
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->controlPanel:Lcom/jsyn/scope/swing/ScopeControlPanel;

    const-string v1, "East"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/scope/swing/AudioScopeView;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 97
    invoke-virtual {p0}, Lcom/jsyn/scope/swing/AudioScopeView;->validate()V

    .line 101
    :cond_2
    :goto_0
    iput-boolean p1, p0, Lcom/jsyn/scope/swing/AudioScopeView;->showControls:Z

    .line 102
    return-void
.end method

.method public setModel(Lcom/jsyn/scope/AudioScopeModel;)V
    .locals 6
    .param p1, "audioScopeModel"    # Lcom/jsyn/scope/AudioScopeModel;

    .line 44
    iput-object p1, p0, Lcom/jsyn/scope/swing/AudioScopeView;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    .line 46
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeView;->probeViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 47
    invoke-virtual {p1}, Lcom/jsyn/scope/AudioScopeModel;->getProbes()[Lcom/jsyn/scope/AudioScopeProbe;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 48
    .local v3, "probeModel":Lcom/jsyn/scope/AudioScopeProbe;
    new-instance v4, Lcom/jsyn/scope/swing/AudioScopeProbeView;

    invoke-direct {v4, v3}, Lcom/jsyn/scope/swing/AudioScopeProbeView;-><init>(Lcom/jsyn/scope/AudioScopeProbe;)V

    .line 49
    .local v4, "audioScopeProbeView":Lcom/jsyn/scope/swing/AudioScopeProbeView;
    iget-object v5, p0, Lcom/jsyn/scope/swing/AudioScopeView;->probeViews:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 47
    .end local v3    # "probeModel":Lcom/jsyn/scope/AudioScopeProbe;
    .end local v4    # "audioScopeProbeView":Lcom/jsyn/scope/swing/AudioScopeProbeView;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 51
    :cond_0
    invoke-direct {p0}, Lcom/jsyn/scope/swing/AudioScopeView;->setupGUI()V

    .line 54
    new-instance v0, Lcom/jsyn/scope/swing/AudioScopeView$1;

    invoke-direct {v0, p0}, Lcom/jsyn/scope/swing/AudioScopeView$1;-><init>(Lcom/jsyn/scope/swing/AudioScopeView;)V

    invoke-virtual {p1, v0}, Lcom/jsyn/scope/AudioScopeModel;->addChangeListener(Ljavax/swing/event/ChangeListener;)V

    .line 61
    return-void
.end method

.method public setShowControls(Z)V
    .locals 0
    .param p1, "show"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 83
    invoke-virtual {p0, p1}, Lcom/jsyn/scope/swing/AudioScopeView;->setControlsVisible(Z)V

    .line 84
    return-void
.end method
