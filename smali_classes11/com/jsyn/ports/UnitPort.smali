.class public Lcom/jsyn/ports/UnitPort;
.super Ljava/lang/Object;
.source "UnitPort.java"


# instance fields
.field private name:Ljava/lang/String;

.field private unit:Lcom/jsyn/unitgen/UnitGenerator;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/jsyn/ports/UnitPort;->name:Ljava/lang/String;

    .line 35
    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/jsyn/ports/UnitPort;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNumParts()I
    .locals 1

    .line 65
    const/4 v0, 0x1

    return v0
.end method

.method getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/jsyn/ports/UnitPort;->unit:Lcom/jsyn/unitgen/UnitGenerator;

    if-nez v0, :cond_0

    .line 59
    const/4 v0, 0x0

    return-object v0

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/jsyn/ports/UnitPort;->unit:Lcom/jsyn/unitgen/UnitGenerator;

    invoke-virtual {v0}, Lcom/jsyn/unitgen/UnitGenerator;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    return-object v0
.end method

.method public getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/jsyn/ports/UnitPort;->unit:Lcom/jsyn/unitgen/UnitGenerator;

    return-object v0
.end method

.method public queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V
    .locals 2
    .param p1, "scheduledCommand"    # Lcom/softsynth/shared/time/ScheduledCommand;

    .line 77
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitPort;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    if-nez v0, :cond_0

    .line 78
    invoke-interface {p1}, Lcom/softsynth/shared/time/ScheduledCommand;->run()V

    goto :goto_0

    .line 80
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitPort;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    invoke-virtual {p0}, Lcom/jsyn/ports/UnitPort;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jsyn/engine/SynthesisEngine;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/jsyn/engine/SynthesisEngine;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 83
    :goto_0
    return-void
.end method

.method public scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V
    .locals 1
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;
    .param p2, "scheduledCommand"    # Lcom/softsynth/shared/time/ScheduledCommand;

    .line 69
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitPort;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    if-nez v0, :cond_0

    .line 70
    invoke-interface {p2}, Lcom/softsynth/shared/time/ScheduledCommand;->run()V

    goto :goto_0

    .line 72
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitPort;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/engine/SynthesisEngine;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 74
    :goto_0
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lcom/jsyn/ports/UnitPort;->name:Ljava/lang/String;

    .line 39
    return-void
.end method

.method public setUnitGenerator(Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 1
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 48
    iget-object v0, p0, Lcom/jsyn/ports/UnitPort;->unit:Lcom/jsyn/unitgen/UnitGenerator;

    if-nez v0, :cond_0

    .line 49
    iput-object p1, p0, Lcom/jsyn/ports/UnitPort;->unit:Lcom/jsyn/unitgen/UnitGenerator;

    .line 51
    :cond_0
    return-void
.end method
