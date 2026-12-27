.class public Lcom/jsyn/scope/AudioScopeProbe;
.super Ljava/lang/Object;
.source "AudioScopeProbe.java"


# instance fields
.field private MAX_RANGE:D

.field private MIN_RANGE:D

.field private audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

.field private autoScaleButtonModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

.field private color:Ljava/awt/Color;

.field private partIndex:I

.field private source:Lcom/jsyn/ports/UnitOutputPort;

.field private verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

.field private waveTraceModel:Lcom/jsyn/scope/WaveTraceModel;


# direct methods
.method public constructor <init>(Lcom/jsyn/scope/AudioScopeModel;Lcom/jsyn/ports/UnitOutputPort;I)V
    .locals 11
    .param p1, "audioScopeModel"    # Lcom/jsyn/scope/AudioScopeModel;
    .param p2, "source"    # Lcom/jsyn/ports/UnitOutputPort;
    .param p3, "partIndex"    # I

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    const-wide v0, 0x3f847ae147ae147bL    # 0.01

    iput-wide v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->MIN_RANGE:D

    .line 41
    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    iput-wide v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->MAX_RANGE:D

    .line 44
    iput-object p1, p0, Lcom/jsyn/scope/AudioScopeProbe;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    .line 45
    iput-object p2, p0, Lcom/jsyn/scope/AudioScopeProbe;->source:Lcom/jsyn/ports/UnitOutputPort;

    .line 46
    iput p3, p0, Lcom/jsyn/scope/AudioScopeProbe;->partIndex:I

    .line 48
    new-instance v0, Lcom/jsyn/swing/ExponentialRangeModel;

    iget-wide v5, p0, Lcom/jsyn/scope/AudioScopeProbe;->MIN_RANGE:D

    iget-wide v7, p0, Lcom/jsyn/scope/AudioScopeProbe;->MAX_RANGE:D

    iget-wide v9, p0, Lcom/jsyn/scope/AudioScopeProbe;->MIN_RANGE:D

    const-string v3, "VScale"

    const/16 v4, 0x3e8

    move-object v2, v0

    invoke-direct/range {v2 .. v10}, Lcom/jsyn/swing/ExponentialRangeModel;-><init>(Ljava/lang/String;IDDD)V

    iput-object v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

    .line 50
    new-instance v0, Ljavax/swing/JToggleButton$ToggleButtonModel;

    invoke-direct {v0}, Ljavax/swing/JToggleButton$ToggleButtonModel;-><init>()V

    iput-object v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->autoScaleButtonModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

    .line 51
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->autoScaleButtonModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljavax/swing/JToggleButton$ToggleButtonModel;->setSelected(Z)V

    .line 52
    return-void
.end method


# virtual methods
.method public getAutoScaleButtonModel()Ljavax/swing/JToggleButton$ToggleButtonModel;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->autoScaleButtonModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

    return-object v0
.end method

.method public getColor()Ljava/awt/Color;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->color:Ljava/awt/Color;

    return-object v0
.end method

.method public getPartIndex()I
    .locals 1

    .line 67
    iget v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->partIndex:I

    return v0
.end method

.method public getSource()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->source:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public getVerticalScaleModel()Lcom/jsyn/swing/ExponentialRangeModel;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

    return-object v0
.end method

.method public getWaveTraceModel()Lcom/jsyn/scope/WaveTraceModel;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->waveTraceModel:Lcom/jsyn/scope/WaveTraceModel;

    return-object v0
.end method

.method public setAutoScaleEnabled(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .line 79
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->autoScaleButtonModel:Ljavax/swing/JToggleButton$ToggleButtonModel;

    invoke-virtual {v0, p1}, Ljavax/swing/JToggleButton$ToggleButtonModel;->setSelected(Z)V

    .line 80
    return-void
.end method

.method public setColor(Ljava/awt/Color;)V
    .locals 0
    .param p1, "color"    # Ljava/awt/Color;

    .line 75
    iput-object p1, p0, Lcom/jsyn/scope/AudioScopeProbe;->color:Ljava/awt/Color;

    .line 76
    return-void
.end method

.method public setVerticalScale(D)V
    .locals 1
    .param p1, "max"    # D

    .line 83
    iget-object v0, p0, Lcom/jsyn/scope/AudioScopeProbe;->verticalScaleModel:Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/swing/ExponentialRangeModel;->setDoubleValue(D)V

    .line 84
    return-void
.end method

.method public setWaveTraceModel(Lcom/jsyn/scope/WaveTraceModel;)V
    .locals 0
    .param p1, "waveTraceModel"    # Lcom/jsyn/scope/WaveTraceModel;

    .line 59
    iput-object p1, p0, Lcom/jsyn/scope/AudioScopeProbe;->waveTraceModel:Lcom/jsyn/scope/WaveTraceModel;

    .line 60
    return-void
.end method
