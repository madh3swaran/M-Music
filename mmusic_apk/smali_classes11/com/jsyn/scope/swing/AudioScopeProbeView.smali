.class public Lcom/jsyn/scope/swing/AudioScopeProbeView;
.super Ljava/lang/Object;
.source "AudioScopeProbeView.java"


# instance fields
.field private probeModel:Lcom/jsyn/scope/AudioScopeProbe;

.field private waveTrace:Lcom/jsyn/scope/swing/WaveTraceView;


# direct methods
.method public constructor <init>(Lcom/jsyn/scope/AudioScopeProbe;)V
    .locals 3
    .param p1, "probeModel"    # Lcom/jsyn/scope/AudioScopeProbe;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/jsyn/scope/swing/AudioScopeProbeView;->probeModel:Lcom/jsyn/scope/AudioScopeProbe;

    .line 32
    new-instance v0, Lcom/jsyn/scope/swing/WaveTraceView;

    invoke-virtual {p1}, Lcom/jsyn/scope/AudioScopeProbe;->getAutoScaleButtonModel()Ljavax/swing/JToggleButton$ToggleButtonModel;

    move-result-object v1

    .line 33
    invoke-virtual {p1}, Lcom/jsyn/scope/AudioScopeProbe;->getVerticalScaleModel()Lcom/jsyn/swing/ExponentialRangeModel;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/jsyn/scope/swing/WaveTraceView;-><init>(Ljavax/swing/JToggleButton$ToggleButtonModel;Lcom/jsyn/swing/ExponentialRangeModel;)V

    iput-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeProbeView;->waveTrace:Lcom/jsyn/scope/swing/WaveTraceView;

    .line 34
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeProbeView;->waveTrace:Lcom/jsyn/scope/swing/WaveTraceView;

    invoke-virtual {p1}, Lcom/jsyn/scope/AudioScopeProbe;->getWaveTraceModel()Lcom/jsyn/scope/WaveTraceModel;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jsyn/scope/swing/WaveTraceView;->setModel(Lcom/jsyn/scope/WaveTraceModel;)V

    .line 35
    return-void
.end method


# virtual methods
.method public getModel()Lcom/jsyn/scope/AudioScopeProbe;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeProbeView;->probeModel:Lcom/jsyn/scope/AudioScopeProbe;

    return-object v0
.end method

.method public getWaveTraceView()Lcom/jsyn/scope/swing/WaveTraceView;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/jsyn/scope/swing/AudioScopeProbeView;->waveTrace:Lcom/jsyn/scope/swing/WaveTraceView;

    return-object v0
.end method
