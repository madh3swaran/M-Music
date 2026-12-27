.class public Lcom/jsyn/ports/UnitGatePort;
.super Lcom/jsyn/ports/UnitInputPort;
.source "UnitGatePort.java"


# static fields
.field public static final THRESHOLD:D = 0.01


# instance fields
.field private autoDisableEnabled:Z

.field private gatedUnit:Lcom/jsyn/unitgen/UnitGenerator;

.field private off:Z

.field private triggered:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 31
    invoke-direct {p0, p1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    .line 24
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/ports/UnitGatePort;->autoDisableEnabled:Z

    .line 25
    iput-boolean v0, p0, Lcom/jsyn/ports/UnitGatePort;->triggered:Z

    .line 26
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/ports/UnitGatePort;->off:Z

    .line 32
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/ports/UnitGatePort;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/ports/UnitGatePort;
    .param p1, "x1"    # Z

    .line 23
    invoke-direct {p0, p1}, Lcom/jsyn/ports/UnitGatePort;->setOnInternal(Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/jsyn/ports/UnitGatePort;)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/ports/UnitGatePort;

    .line 23
    invoke-direct {p0}, Lcom/jsyn/ports/UnitGatePort;->triggerInternal()V

    return-void
.end method

.method private getGatedUnit()Lcom/jsyn/unitgen/UnitGenerator;
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/jsyn/ports/UnitGatePort;->gatedUnit:Lcom/jsyn/unitgen/UnitGenerator;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitGatePort;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jsyn/ports/UnitGatePort;->gatedUnit:Lcom/jsyn/unitgen/UnitGenerator;

    :goto_0
    return-object v0
.end method

.method private setOn(Z)V
    .locals 1
    .param p1, "on"    # Z

    .line 51
    new-instance v0, Lcom/jsyn/ports/UnitGatePort$1;

    invoke-direct {v0, p0, p1}, Lcom/jsyn/ports/UnitGatePort$1;-><init>(Lcom/jsyn/ports/UnitGatePort;Z)V

    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitGatePort;->queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 57
    return-void
.end method

.method private setOn(ZLcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "on"    # Z
    .param p2, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 60
    new-instance v0, Lcom/jsyn/ports/UnitGatePort$2;

    invoke-direct {v0, p0, p1}, Lcom/jsyn/ports/UnitGatePort$2;-><init>(Lcom/jsyn/ports/UnitGatePort;Z)V

    invoke-virtual {p0, p2, v0}, Lcom/jsyn/ports/UnitGatePort;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 66
    return-void
.end method

.method private setOnInternal(Z)V
    .locals 2
    .param p1, "on"    # Z

    .line 69
    if-eqz p1, :cond_0

    .line 70
    invoke-direct {p0}, Lcom/jsyn/ports/UnitGatePort;->triggerInternal()V

    .line 72
    :cond_0
    if-eqz p1, :cond_1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0, v1}, Lcom/jsyn/ports/UnitGatePort;->setValueInternal(D)V

    .line 73
    return-void
.end method

.method private triggerInternal()V
    .locals 2

    .line 76
    invoke-direct {p0}, Lcom/jsyn/ports/UnitGatePort;->getGatedUnit()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/UnitGenerator;->setEnabled(Z)V

    .line 77
    iput-boolean v1, p0, Lcom/jsyn/ports/UnitGatePort;->triggered:Z

    .line 78
    return-void
.end method


# virtual methods
.method public checkAutoDisable()V
    .locals 2

    .line 143
    iget-boolean v0, p0, Lcom/jsyn/ports/UnitGatePort;->autoDisableEnabled:Z

    if-eqz v0, :cond_0

    .line 144
    invoke-direct {p0}, Lcom/jsyn/ports/UnitGatePort;->getGatedUnit()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/UnitGenerator;->setEnabled(Z)V

    .line 146
    :cond_0
    return-void
.end method

.method public checkGate(I)Z
    .locals 8
    .param p1, "i"    # I

    .line 105
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitGatePort;->getValues()[D

    move-result-object v0

    .line 106
    .local v0, "inputs":[D
    iget-boolean v1, p0, Lcom/jsyn/ports/UnitGatePort;->triggered:Z

    .line 107
    .local v1, "result":Z
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/jsyn/ports/UnitGatePort;->triggered:Z

    .line 108
    iget-boolean v3, p0, Lcom/jsyn/ports/UnitGatePort;->off:Z

    const-wide v4, 0x3f847ae147ae147bL    # 0.01

    if-eqz v3, :cond_0

    .line 109
    aget-wide v6, v0, p1

    cmpl-double v3, v6, v4

    if-ltz v3, :cond_1

    .line 110
    const/4 v1, 0x1

    .line 111
    iput-boolean v2, p0, Lcom/jsyn/ports/UnitGatePort;->off:Z

    goto :goto_0

    .line 114
    :cond_0
    aget-wide v2, v0, p1

    cmpg-double v2, v2, v4

    if-gez v2, :cond_1

    .line 115
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/jsyn/ports/UnitGatePort;->off:Z

    .line 118
    :cond_1
    :goto_0
    return v1
.end method

.method public isAutoDisableEnabled()Z
    .locals 1

    .line 126
    iget-boolean v0, p0, Lcom/jsyn/ports/UnitGatePort;->autoDisableEnabled:Z

    return v0
.end method

.method public isOff()Z
    .locals 1

    .line 122
    iget-boolean v0, p0, Lcom/jsyn/ports/UnitGatePort;->off:Z

    return v0
.end method

.method public off()V
    .locals 1

    .line 39
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/jsyn/ports/UnitGatePort;->setOn(Z)V

    .line 40
    return-void
.end method

.method public off(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 43
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/jsyn/ports/UnitGatePort;->setOn(ZLcom/softsynth/shared/time/TimeStamp;)V

    .line 44
    return-void
.end method

.method public on()V
    .locals 1

    .line 35
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jsyn/ports/UnitGatePort;->setOn(Z)V

    .line 36
    return-void
.end method

.method public on(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 47
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/jsyn/ports/UnitGatePort;->setOn(ZLcom/softsynth/shared/time/TimeStamp;)V

    .line 48
    return-void
.end method

.method public setAutoDisableEnabled(Z)V
    .locals 0
    .param p1, "autoDisableEnabled"    # Z

    .line 136
    iput-boolean p1, p0, Lcom/jsyn/ports/UnitGatePort;->autoDisableEnabled:Z

    .line 137
    return-void
.end method

.method public setupAutoDisable(Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 2
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 153
    iput-object p1, p0, Lcom/jsyn/ports/UnitGatePort;->gatedUnit:Lcom/jsyn/unitgen/UnitGenerator;

    .line 154
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitGatePort;->setAutoDisableEnabled(Z)V

    .line 156
    iget-object v0, p0, Lcom/jsyn/ports/UnitGatePort;->gatedUnit:Lcom/jsyn/unitgen/UnitGenerator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/UnitGenerator;->setEnabled(Z)V

    .line 157
    return-void
.end method

.method public trigger()V
    .locals 1

    .line 81
    new-instance v0, Lcom/jsyn/ports/UnitGatePort$3;

    invoke-direct {v0, p0}, Lcom/jsyn/ports/UnitGatePort$3;-><init>(Lcom/jsyn/ports/UnitGatePort;)V

    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitGatePort;->queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 87
    return-void
.end method

.method public trigger(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 90
    new-instance v0, Lcom/jsyn/ports/UnitGatePort$4;

    invoke-direct {v0, p0}, Lcom/jsyn/ports/UnitGatePort$4;-><init>(Lcom/jsyn/ports/UnitGatePort;)V

    invoke-virtual {p0, p1, v0}, Lcom/jsyn/ports/UnitGatePort;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 96
    return-void
.end method
