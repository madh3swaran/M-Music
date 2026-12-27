.class public Lcom/jsyn/ports/UnitVariablePort;
.super Lcom/jsyn/ports/UnitPort;
.source "UnitVariablePort.java"

# interfaces
.implements Lcom/jsyn/ports/SettablePort;


# instance fields
.field private value:D


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .line 31
    invoke-direct {p0, p1}, Lcom/jsyn/ports/UnitPort;-><init>(Ljava/lang/String;)V

    .line 32
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;D)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "defaultValue"    # D

    .line 26
    invoke-direct {p0, p1}, Lcom/jsyn/ports/UnitPort;-><init>(Ljava/lang/String;)V

    .line 27
    iput-wide p2, p0, Lcom/jsyn/ports/UnitVariablePort;->value:D

    .line 28
    return-void
.end method


# virtual methods
.method public get()D
    .locals 2

    .line 43
    iget-wide v0, p0, Lcom/jsyn/ports/UnitVariablePort;->value:D

    return-wide v0
.end method

.method public bridge synthetic getUnitGenerator()Ljava/lang/Object;
    .locals 1

    .line 22
    invoke-super {p0}, Lcom/jsyn/ports/UnitPort;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    return-object v0
.end method

.method public getValue()D
    .locals 2

    .line 47
    iget-wide v0, p0, Lcom/jsyn/ports/UnitVariablePort;->value:D

    return-wide v0
.end method

.method public getValue(I)D
    .locals 2
    .param p1, "partNum"    # I

    .line 52
    iget-wide v0, p0, Lcom/jsyn/ports/UnitVariablePort;->value:D

    return-wide v0
.end method

.method public set(D)V
    .locals 0
    .param p1, "value"    # D

    .line 39
    iput-wide p1, p0, Lcom/jsyn/ports/UnitVariablePort;->value:D

    .line 40
    return-void
.end method

.method public set(IDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "partNum"    # I
    .param p2, "value"    # D
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 57
    new-instance v0, Lcom/jsyn/ports/UnitVariablePort$1;

    invoke-direct {v0, p0, p2, p3}, Lcom/jsyn/ports/UnitVariablePort$1;-><init>(Lcom/jsyn/ports/UnitVariablePort;D)V

    invoke-virtual {p0, p4, v0}, Lcom/jsyn/ports/UnitVariablePort;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 63
    return-void
.end method

.method public setValue(D)V
    .locals 0
    .param p1, "value"    # D

    .line 35
    iput-wide p1, p0, Lcom/jsyn/ports/UnitVariablePort;->value:D

    .line 36
    return-void
.end method
