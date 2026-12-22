.class public Lcom/jsyn/scope/TriggerModel;
.super Ljava/lang/Object;
.source "TriggerModel.java"


# instance fields
.field private levelModel:Lcom/jsyn/swing/ExponentialRangeModel;

.field private modeModel:Ljavax/swing/DefaultComboBoxModel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/swing/DefaultComboBoxModel<",
            "Lcom/jsyn/scope/AudioScope$TriggerMode;",
            ">;"
        }
    .end annotation
.end field

.field private source:Lcom/jsyn/scope/AudioScopeProbe;


# direct methods
.method public constructor <init>()V
    .locals 11

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljavax/swing/DefaultComboBoxModel;

    invoke-direct {v0}, Ljavax/swing/DefaultComboBoxModel;-><init>()V

    iput-object v0, p0, Lcom/jsyn/scope/TriggerModel;->modeModel:Ljavax/swing/DefaultComboBoxModel;

    .line 31
    iget-object v0, p0, Lcom/jsyn/scope/TriggerModel;->modeModel:Ljavax/swing/DefaultComboBoxModel;

    sget-object v1, Lcom/jsyn/scope/AudioScope$TriggerMode;->AUTO:Lcom/jsyn/scope/AudioScope$TriggerMode;

    invoke-virtual {v0, v1}, Ljavax/swing/DefaultComboBoxModel;->addElement(Ljava/lang/Object;)V

    .line 32
    iget-object v0, p0, Lcom/jsyn/scope/TriggerModel;->modeModel:Ljavax/swing/DefaultComboBoxModel;

    sget-object v1, Lcom/jsyn/scope/AudioScope$TriggerMode;->NORMAL:Lcom/jsyn/scope/AudioScope$TriggerMode;

    invoke-virtual {v0, v1}, Ljavax/swing/DefaultComboBoxModel;->addElement(Ljava/lang/Object;)V

    .line 33
    new-instance v0, Lcom/jsyn/swing/ExponentialRangeModel;

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    const-wide v9, 0x3fa47ae147ae147bL    # 0.04

    const-string v3, "TriggerLevel"

    const/16 v4, 0x3e8

    const-wide v5, 0x3f847ae147ae147bL    # 0.01

    move-object v2, v0

    invoke-direct/range {v2 .. v10}, Lcom/jsyn/swing/ExponentialRangeModel;-><init>(Ljava/lang/String;IDDD)V

    iput-object v0, p0, Lcom/jsyn/scope/TriggerModel;->levelModel:Lcom/jsyn/swing/ExponentialRangeModel;

    .line 34
    return-void
.end method


# virtual methods
.method public getLevelModel()Lcom/jsyn/swing/ExponentialRangeModel;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/jsyn/scope/TriggerModel;->levelModel:Lcom/jsyn/swing/ExponentialRangeModel;

    return-object v0
.end method

.method public getMode()Lcom/jsyn/scope/AudioScope$TriggerMode;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/jsyn/scope/TriggerModel;->modeModel:Ljavax/swing/DefaultComboBoxModel;

    invoke-virtual {v0}, Ljavax/swing/DefaultComboBoxModel;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/scope/AudioScope$TriggerMode;

    return-object v0
.end method

.method public getModeModel()Ljavax/swing/DefaultComboBoxModel;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljavax/swing/DefaultComboBoxModel<",
            "Lcom/jsyn/scope/AudioScope$TriggerMode;",
            ">;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lcom/jsyn/scope/TriggerModel;->modeModel:Ljavax/swing/DefaultComboBoxModel;

    return-object v0
.end method

.method public getSource()Lcom/jsyn/scope/AudioScopeProbe;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/jsyn/scope/TriggerModel;->source:Lcom/jsyn/scope/AudioScopeProbe;

    return-object v0
.end method

.method public getTriggerLevel()D
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/jsyn/scope/TriggerModel;->levelModel:Lcom/jsyn/swing/ExponentialRangeModel;

    invoke-virtual {v0}, Lcom/jsyn/swing/ExponentialRangeModel;->getDoubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public setLevelModel(Lcom/jsyn/swing/ExponentialRangeModel;)V
    .locals 0
    .param p1, "levelModel"    # Lcom/jsyn/swing/ExponentialRangeModel;

    .line 49
    iput-object p1, p0, Lcom/jsyn/scope/TriggerModel;->levelModel:Lcom/jsyn/swing/ExponentialRangeModel;

    .line 50
    return-void
.end method

.method public setModeModel(Ljavax/swing/DefaultComboBoxModel;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/swing/DefaultComboBoxModel<",
            "Lcom/jsyn/scope/AudioScope$TriggerMode;",
            ">;)V"
        }
    .end annotation

    .line 57
    .local p1, "modeModel":Ljavax/swing/DefaultComboBoxModel;, "Ljavax/swing/DefaultComboBoxModel<Lcom/jsyn/scope/AudioScope$TriggerMode;>;"
    iput-object p1, p0, Lcom/jsyn/scope/TriggerModel;->modeModel:Ljavax/swing/DefaultComboBoxModel;

    .line 58
    return-void
.end method

.method public setSource(Lcom/jsyn/scope/AudioScopeProbe;)V
    .locals 0
    .param p1, "source"    # Lcom/jsyn/scope/AudioScopeProbe;

    .line 41
    iput-object p1, p0, Lcom/jsyn/scope/TriggerModel;->source:Lcom/jsyn/scope/AudioScopeProbe;

    .line 42
    return-void
.end method
