.class public Lcom/jsyn/scope/AudioScope;
.super Ljava/lang/Object;
.source "AudioScope.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/scope/AudioScope$ViewMode;,
        Lcom/jsyn/scope/AudioScope$TriggerMode;
    }
.end annotation


# instance fields
.field private audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

.field private audioScopeView:Lcom/jsyn/scope/swing/AudioScopeView;


# direct methods
.method public constructor <init>(Lcom/jsyn/Synthesizer;)V
    .locals 1
    .param p1, "synth"    # Lcom/jsyn/Synthesizer;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeView:Lcom/jsyn/scope/swing/AudioScopeView;

    .line 46
    new-instance v0, Lcom/jsyn/scope/AudioScopeModel;

    invoke-direct {v0, p1}, Lcom/jsyn/scope/AudioScopeModel;-><init>(Lcom/jsyn/Synthesizer;)V

    iput-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    .line 47
    return-void
.end method


# virtual methods
.method public addProbe(Lcom/jsyn/ports/UnitOutputPort;)Lcom/jsyn/scope/AudioScopeProbe;
    .locals 1
    .param p1, "output"    # Lcom/jsyn/ports/UnitOutputPort;

    .line 50
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jsyn/scope/AudioScope;->addProbe(Lcom/jsyn/ports/UnitOutputPort;I)Lcom/jsyn/scope/AudioScopeProbe;

    move-result-object v0

    return-object v0
.end method

.method public addProbe(Lcom/jsyn/ports/UnitOutputPort;I)Lcom/jsyn/scope/AudioScopeProbe;
    .locals 1
    .param p1, "output"    # Lcom/jsyn/ports/UnitOutputPort;
    .param p2, "partIndex"    # I

    .line 54
    iget-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/scope/AudioScopeModel;->addProbe(Lcom/jsyn/ports/UnitOutputPort;I)Lcom/jsyn/scope/AudioScopeProbe;

    move-result-object v0

    return-object v0
.end method

.method public getModel()Lcom/jsyn/scope/AudioScopeModel;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    return-object v0
.end method

.method public getTriggerLevel()D
    .locals 2

    .line 90
    invoke-virtual {p0}, Lcom/jsyn/scope/AudioScope;->getModel()Lcom/jsyn/scope/AudioScopeModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/scope/AudioScopeModel;->getTriggerModel()Lcom/jsyn/scope/TriggerModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/scope/TriggerModel;->getLevelModel()Lcom/jsyn/swing/ExponentialRangeModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/swing/ExponentialRangeModel;->getDoubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public getView()Lcom/jsyn/scope/swing/AudioScopeView;
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeView:Lcom/jsyn/scope/swing/AudioScopeView;

    if-nez v0, :cond_0

    .line 71
    new-instance v0, Lcom/jsyn/scope/swing/AudioScopeView;

    invoke-direct {v0}, Lcom/jsyn/scope/swing/AudioScopeView;-><init>()V

    iput-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeView:Lcom/jsyn/scope/swing/AudioScopeView;

    .line 72
    iget-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeView:Lcom/jsyn/scope/swing/AudioScopeView;

    iget-object v1, p0, Lcom/jsyn/scope/AudioScope;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    invoke-virtual {v0, v1}, Lcom/jsyn/scope/swing/AudioScopeView;->setModel(Lcom/jsyn/scope/AudioScopeModel;)V

    .line 74
    :cond_0
    iget-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeView:Lcom/jsyn/scope/swing/AudioScopeView;

    return-object v0
.end method

.method public setTriggerLevel(D)V
    .locals 1
    .param p1, "level"    # D

    .line 86
    invoke-virtual {p0}, Lcom/jsyn/scope/AudioScope;->getModel()Lcom/jsyn/scope/AudioScopeModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/scope/AudioScopeModel;->getTriggerModel()Lcom/jsyn/scope/TriggerModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/scope/TriggerModel;->getLevelModel()Lcom/jsyn/swing/ExponentialRangeModel;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/swing/ExponentialRangeModel;->setDoubleValue(D)V

    .line 87
    return-void
.end method

.method public setTriggerMode(Lcom/jsyn/scope/AudioScope$TriggerMode;)V
    .locals 1
    .param p1, "triggerMode"    # Lcom/jsyn/scope/AudioScope$TriggerMode;

    .line 78
    iget-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    invoke-virtual {v0, p1}, Lcom/jsyn/scope/AudioScopeModel;->setTriggerMode(Lcom/jsyn/scope/AudioScope$TriggerMode;)V

    .line 79
    return-void
.end method

.method public setTriggerSource(Lcom/jsyn/scope/AudioScopeProbe;)V
    .locals 1
    .param p1, "probe"    # Lcom/jsyn/scope/AudioScopeProbe;

    .line 82
    iget-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    invoke-virtual {v0, p1}, Lcom/jsyn/scope/AudioScopeModel;->setTriggerSource(Lcom/jsyn/scope/AudioScopeProbe;)V

    .line 83
    return-void
.end method

.method public setViewMode(Lcom/jsyn/scope/AudioScope$ViewMode;)V
    .locals 0
    .param p1, "viewMode"    # Lcom/jsyn/scope/AudioScope$ViewMode;

    .line 99
    return-void
.end method

.method public start()V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    invoke-virtual {v0}, Lcom/jsyn/scope/AudioScopeModel;->start()V

    .line 59
    return-void
.end method

.method public stop()V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/jsyn/scope/AudioScope;->audioScopeModel:Lcom/jsyn/scope/AudioScopeModel;

    invoke-virtual {v0}, Lcom/jsyn/scope/AudioScopeModel;->stop()V

    .line 63
    return-void
.end method
