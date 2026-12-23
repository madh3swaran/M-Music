.class public Lcom/jsyn/ports/PortBlockPart;
.super Ljava/lang/Object;
.source "PortBlockPart.java"

# interfaces
.implements Lcom/jsyn/ports/ConnectableOutput;
.implements Lcom/jsyn/ports/ConnectableInput;


# instance fields
.field private connections:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/ports/PortBlockPart;",
            ">;"
        }
    .end annotation
.end field

.field private unitBlockPort:Lcom/jsyn/ports/UnitBlockPort;

.field private values:[D


# direct methods
.method protected constructor <init>(Lcom/jsyn/ports/UnitBlockPort;D)V
    .locals 1
    .param p1, "unitBlockPort"    # Lcom/jsyn/ports/UnitBlockPort;
    .param p2, "defaultValue"    # D

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const/16 v0, 0x8

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->values:[D

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->connections:Ljava/util/ArrayList;

    .line 38
    iput-object p1, p0, Lcom/jsyn/ports/PortBlockPart;->unitBlockPort:Lcom/jsyn/ports/UnitBlockPort;

    .line 39
    invoke-virtual {p0, p2, p3}, Lcom/jsyn/ports/PortBlockPart;->setValue(D)V

    .line 40
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/ports/PortBlockPart;Lcom/jsyn/ports/PortBlockPart;)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/ports/PortBlockPart;
    .param p1, "x1"    # Lcom/jsyn/ports/PortBlockPart;

    .line 31
    invoke-direct {p0, p1}, Lcom/jsyn/ports/PortBlockPart;->connectNow(Lcom/jsyn/ports/PortBlockPart;)V

    return-void
.end method

.method static synthetic access$100(Lcom/jsyn/ports/PortBlockPart;Lcom/jsyn/ports/PortBlockPart;)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/ports/PortBlockPart;
    .param p1, "x1"    # Lcom/jsyn/ports/PortBlockPart;

    .line 31
    invoke-direct {p0, p1}, Lcom/jsyn/ports/PortBlockPart;->disconnectNow(Lcom/jsyn/ports/PortBlockPart;)V

    return-void
.end method

.method static synthetic access$200(Lcom/jsyn/ports/PortBlockPart;)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/ports/PortBlockPart;

    .line 31
    invoke-direct {p0}, Lcom/jsyn/ports/PortBlockPart;->disconnectAllNow()V

    return-void
.end method

.method private addConnection(Lcom/jsyn/ports/PortBlockPart;)V
    .locals 1
    .param p1, "otherPart"    # Lcom/jsyn/ports/PortBlockPart;

    .line 65
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 66
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    :cond_0
    return-void
.end method

.method private checkConnection(Lcom/jsyn/ports/PortBlockPart;)V
    .locals 4
    .param p1, "destination"    # Lcom/jsyn/ports/PortBlockPart;

    .line 112
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->unitBlockPort:Lcom/jsyn/ports/UnitBlockPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitBlockPort;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    .line 113
    .local v0, "sourceSynth":Lcom/jsyn/engine/SynthesisEngine;
    iget-object v1, p1, Lcom/jsyn/ports/PortBlockPart;->unitBlockPort:Lcom/jsyn/ports/UnitBlockPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitBlockPort;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v1

    .line 114
    .local v1, "destSynth":Lcom/jsyn/engine/SynthesisEngine;
    if-eq v0, v1, :cond_1

    if-eqz v0, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    .line 115
    :cond_0
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Connection between units on different synths."

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 117
    :cond_1
    :goto_0
    return-void
.end method

.method private connectNow(Lcom/jsyn/ports/PortBlockPart;)V
    .locals 0
    .param p1, "otherPart"    # Lcom/jsyn/ports/PortBlockPart;

    .line 75
    invoke-direct {p0, p1}, Lcom/jsyn/ports/PortBlockPart;->addConnection(Lcom/jsyn/ports/PortBlockPart;)V

    .line 76
    invoke-direct {p1, p0}, Lcom/jsyn/ports/PortBlockPart;->addConnection(Lcom/jsyn/ports/PortBlockPart;)V

    .line 77
    return-void
.end method

.method private disconnectAllNow()V
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/ports/PortBlockPart;

    .line 86
    .local v1, "part":Lcom/jsyn/ports/PortBlockPart;
    invoke-direct {v1, p0}, Lcom/jsyn/ports/PortBlockPart;->removeConnection(Lcom/jsyn/ports/PortBlockPart;)V

    .line 87
    .end local v1    # "part":Lcom/jsyn/ports/PortBlockPart;
    goto :goto_0

    .line 88
    :cond_0
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 89
    return-void
.end method

.method private disconnectNow(Lcom/jsyn/ports/PortBlockPart;)V
    .locals 0
    .param p1, "otherPart"    # Lcom/jsyn/ports/PortBlockPart;

    .line 80
    invoke-direct {p0, p1}, Lcom/jsyn/ports/PortBlockPart;->removeConnection(Lcom/jsyn/ports/PortBlockPart;)V

    .line 81
    invoke-direct {p1, p0}, Lcom/jsyn/ports/PortBlockPart;->removeConnection(Lcom/jsyn/ports/PortBlockPart;)V

    .line 82
    return-void
.end method

.method private removeConnection(Lcom/jsyn/ports/PortBlockPart;)V
    .locals 1
    .param p1, "otherPart"    # Lcom/jsyn/ports/PortBlockPart;

    .line 71
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 72
    return-void
.end method


# virtual methods
.method public connect(Lcom/jsyn/ports/ConnectableInput;)V
    .locals 1
    .param p1, "other"    # Lcom/jsyn/ports/ConnectableInput;

    .line 167
    invoke-interface {p1}, Lcom/jsyn/ports/ConnectableInput;->getPortBlockPart()Lcom/jsyn/ports/PortBlockPart;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jsyn/ports/PortBlockPart;->connect(Lcom/jsyn/ports/PortBlockPart;)V

    .line 168
    return-void
.end method

.method public connect(Lcom/jsyn/ports/ConnectableOutput;)V
    .locals 0
    .param p1, "other"    # Lcom/jsyn/ports/ConnectableOutput;

    .line 172
    invoke-interface {p1, p0}, Lcom/jsyn/ports/ConnectableOutput;->connect(Lcom/jsyn/ports/ConnectableInput;)V

    .line 173
    return-void
.end method

.method protected connect(Lcom/jsyn/ports/PortBlockPart;)V
    .locals 2
    .param p1, "destination"    # Lcom/jsyn/ports/PortBlockPart;

    .line 120
    invoke-direct {p0, p1}, Lcom/jsyn/ports/PortBlockPart;->checkConnection(Lcom/jsyn/ports/PortBlockPart;)V

    .line 121
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->unitBlockPort:Lcom/jsyn/ports/UnitBlockPort;

    new-instance v1, Lcom/jsyn/ports/PortBlockPart$1;

    invoke-direct {v1, p0, p1}, Lcom/jsyn/ports/PortBlockPart$1;-><init>(Lcom/jsyn/ports/PortBlockPart;Lcom/jsyn/ports/PortBlockPart;)V

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitBlockPort;->queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 127
    return-void
.end method

.method protected connect(Lcom/jsyn/ports/PortBlockPart;Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 2
    .param p1, "destination"    # Lcom/jsyn/ports/PortBlockPart;
    .param p2, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 130
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->unitBlockPort:Lcom/jsyn/ports/UnitBlockPort;

    new-instance v1, Lcom/jsyn/ports/PortBlockPart$2;

    invoke-direct {v1, p0, p1}, Lcom/jsyn/ports/PortBlockPart$2;-><init>(Lcom/jsyn/ports/PortBlockPart;Lcom/jsyn/ports/PortBlockPart;)V

    invoke-virtual {v0, p2, v1}, Lcom/jsyn/ports/UnitBlockPort;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 136
    return-void
.end method

.method public disconnect(Lcom/jsyn/ports/ConnectableInput;)V
    .locals 1
    .param p1, "other"    # Lcom/jsyn/ports/ConnectableInput;

    .line 182
    invoke-interface {p1}, Lcom/jsyn/ports/ConnectableInput;->getPortBlockPart()Lcom/jsyn/ports/PortBlockPart;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jsyn/ports/PortBlockPart;->disconnect(Lcom/jsyn/ports/PortBlockPart;)V

    .line 183
    return-void
.end method

.method public disconnect(Lcom/jsyn/ports/ConnectableOutput;)V
    .locals 0
    .param p1, "other"    # Lcom/jsyn/ports/ConnectableOutput;

    .line 177
    invoke-interface {p1, p0}, Lcom/jsyn/ports/ConnectableOutput;->disconnect(Lcom/jsyn/ports/ConnectableInput;)V

    .line 178
    return-void
.end method

.method protected disconnect(Lcom/jsyn/ports/PortBlockPart;)V
    .locals 2
    .param p1, "destination"    # Lcom/jsyn/ports/PortBlockPart;

    .line 139
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->unitBlockPort:Lcom/jsyn/ports/UnitBlockPort;

    new-instance v1, Lcom/jsyn/ports/PortBlockPart$3;

    invoke-direct {v1, p0, p1}, Lcom/jsyn/ports/PortBlockPart$3;-><init>(Lcom/jsyn/ports/PortBlockPart;Lcom/jsyn/ports/PortBlockPart;)V

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitBlockPort;->queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 145
    return-void
.end method

.method protected disconnect(Lcom/jsyn/ports/PortBlockPart;Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 2
    .param p1, "destination"    # Lcom/jsyn/ports/PortBlockPart;
    .param p2, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 148
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->unitBlockPort:Lcom/jsyn/ports/UnitBlockPort;

    new-instance v1, Lcom/jsyn/ports/PortBlockPart$4;

    invoke-direct {v1, p0, p1}, Lcom/jsyn/ports/PortBlockPart$4;-><init>(Lcom/jsyn/ports/PortBlockPart;Lcom/jsyn/ports/PortBlockPart;)V

    invoke-virtual {v0, p2, v1}, Lcom/jsyn/ports/UnitBlockPort;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 154
    return-void
.end method

.method protected disconnectAll()V
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->unitBlockPort:Lcom/jsyn/ports/UnitBlockPort;

    new-instance v1, Lcom/jsyn/ports/PortBlockPart$5;

    invoke-direct {v1, p0}, Lcom/jsyn/ports/PortBlockPart$5;-><init>(Lcom/jsyn/ports/PortBlockPart;)V

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitBlockPort;->queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 163
    return-void
.end method

.method protected flatten()V
    .locals 4

    .line 101
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->values:[D

    iget-object v1, p0, Lcom/jsyn/ports/PortBlockPart;->values:[D

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget-wide v1, v0, v1

    .line 102
    .local v1, "lastValue":D
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v3, p0, Lcom/jsyn/ports/PortBlockPart;->values:[D

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    if-ge v0, v3, :cond_0

    .line 103
    iget-object v3, p0, Lcom/jsyn/ports/PortBlockPart;->values:[D

    aput-wide v1, v3, v0

    .line 102
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 105
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public get()D
    .locals 3

    .line 51
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->values:[D

    const/4 v1, 0x0

    aget-wide v1, v0, v1

    return-wide v1
.end method

.method public getConnection(I)Lcom/jsyn/ports/PortBlockPart;
    .locals 1
    .param p1, "i"    # I

    .line 92
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/ports/PortBlockPart;

    return-object v0
.end method

.method public getConnectionCount()I
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method protected getPort()Lcom/jsyn/ports/UnitBlockPort;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->unitBlockPort:Lcom/jsyn/ports/UnitBlockPort;

    return-object v0
.end method

.method public getPortBlockPart()Lcom/jsyn/ports/PortBlockPart;
    .locals 0

    .line 188
    return-object p0
.end method

.method public getValue()D
    .locals 3

    .line 47
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->values:[D

    const/4 v1, 0x0

    aget-wide v1, v0, v1

    return-wide v1
.end method

.method public getValues()[D
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->values:[D

    return-object v0
.end method

.method protected isConnected()Z
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public pullData(JII)V
    .locals 3
    .param p1, "frameCount"    # J
    .param p3, "start"    # I
    .param p4, "limit"    # I

    .line 193
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/jsyn/ports/PortBlockPart;->getConnectionCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 194
    invoke-virtual {p0, v0}, Lcom/jsyn/ports/PortBlockPart;->getConnection(I)Lcom/jsyn/ports/PortBlockPart;

    move-result-object v1

    .line 195
    .local v1, "part":Lcom/jsyn/ports/PortBlockPart;
    invoke-virtual {v1}, Lcom/jsyn/ports/PortBlockPart;->getPort()Lcom/jsyn/ports/UnitBlockPort;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitBlockPort;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v2

    invoke-virtual {v2, p1, p2, p3, p4}, Lcom/jsyn/unitgen/UnitGenerator;->pullData(JII)V

    .line 193
    .end local v1    # "part":Lcom/jsyn/ports/PortBlockPart;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 197
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method protected setValue(D)V
    .locals 2
    .param p1, "value"    # D

    .line 55
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/jsyn/ports/PortBlockPart;->values:[D

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 56
    iget-object v1, p0, Lcom/jsyn/ports/PortBlockPart;->values:[D

    aput-wide p1, v1, v0

    .line 55
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 58
    .end local v0    # "i":I
    :cond_0
    return-void
.end method
