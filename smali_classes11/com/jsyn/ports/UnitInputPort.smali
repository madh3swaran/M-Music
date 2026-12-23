.class public Lcom/jsyn/ports/UnitInputPort;
.super Lcom/jsyn/ports/UnitBlockPort;
.source "UnitInputPort.java"

# interfaces
.implements Lcom/jsyn/ports/ConnectableInput;
.implements Lcom/jsyn/ports/SettablePort;


# instance fields
.field private defaultValue:D

.field private maximum:D

.field private minimum:D

.field private setValues:[D

.field private valueAdded:Z


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 2
    .param p1, "numParts"    # I
    .param p2, "name"    # Ljava/lang/String;

    .line 59
    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;D)V

    .line 60
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;D)V
    .locals 4
    .param p1, "numParts"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "defaultValue"    # D

    .line 42
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/jsyn/ports/UnitBlockPort;-><init>(ILjava/lang/String;D)V

    .line 30
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/ports/UnitInputPort;->minimum:D

    .line 31
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    iput-wide v2, p0, Lcom/jsyn/ports/UnitInputPort;->maximum:D

    .line 32
    iput-wide v0, p0, Lcom/jsyn/ports/UnitInputPort;->defaultValue:D

    .line 34
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/ports/UnitInputPort;->valueAdded:Z

    .line 43
    invoke-virtual {p0, p3, p4}, Lcom/jsyn/ports/UnitInputPort;->setDefault(D)V

    .line 44
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/ports/UnitInputPort;->setValues:[D

    .line 45
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 46
    iget-object v1, p0, Lcom/jsyn/ports/UnitInputPort;->setValues:[D

    aput-wide p3, v1, v0

    .line 45
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 48
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .line 55
    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    invoke-direct {p0, v0, p1, v1, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;D)V

    .line 56
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;D)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "defaultValue"    # D

    .line 51
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;D)V

    .line 52
    return-void
.end method


# virtual methods
.method public connect(ILcom/jsyn/ports/UnitOutputPort;I)V
    .locals 0
    .param p1, "thisPartNum"    # I
    .param p2, "otherPort"    # Lcom/jsyn/ports/UnitOutputPort;
    .param p3, "otherPartNum"    # I

    .line 218
    invoke-virtual {p2, p3, p0, p1}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 219
    return-void
.end method

.method public connect(ILcom/jsyn/ports/UnitOutputPort;ILcom/softsynth/shared/time/TimeStamp;)V
    .locals 0
    .param p1, "thisPartNum"    # I
    .param p2, "otherPort"    # Lcom/jsyn/ports/UnitOutputPort;
    .param p3, "otherPartNum"    # I
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 211
    invoke-virtual {p2, p3, p0, p1, p4}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;ILcom/softsynth/shared/time/TimeStamp;)V

    .line 212
    return-void
.end method

.method public connect(Lcom/jsyn/ports/ConnectableOutput;)V
    .locals 0
    .param p1, "other"    # Lcom/jsyn/ports/ConnectableOutput;

    .line 227
    invoke-interface {p1, p0}, Lcom/jsyn/ports/ConnectableOutput;->connect(Lcom/jsyn/ports/ConnectableInput;)V

    .line 228
    return-void
.end method

.method public connect(Lcom/jsyn/ports/UnitOutputPort;)V
    .locals 1
    .param p1, "otherPort"    # Lcom/jsyn/ports/UnitOutputPort;

    .line 222
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, v0}, Lcom/jsyn/ports/UnitInputPort;->connect(ILcom/jsyn/ports/UnitOutputPort;I)V

    .line 223
    return-void
.end method

.method public disconnect(ILcom/jsyn/ports/UnitOutputPort;I)V
    .locals 0
    .param p1, "thisPartNum"    # I
    .param p2, "otherPort"    # Lcom/jsyn/ports/UnitOutputPort;
    .param p3, "otherPartNum"    # I

    .line 231
    invoke-virtual {p2, p3, p0, p1}, Lcom/jsyn/ports/UnitOutputPort;->disconnect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 232
    return-void
.end method

.method public disconnect(Lcom/jsyn/ports/ConnectableOutput;)V
    .locals 0
    .param p1, "other"    # Lcom/jsyn/ports/ConnectableOutput;

    .line 245
    invoke-interface {p1, p0}, Lcom/jsyn/ports/ConnectableOutput;->disconnect(Lcom/jsyn/ports/ConnectableInput;)V

    .line 246
    return-void
.end method

.method public get(I)D
    .locals 3
    .param p1, "partNum"    # I

    .line 137
    iget-object v0, p0, Lcom/jsyn/ports/UnitInputPort;->setValues:[D

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method public getConnectablePart(I)Lcom/jsyn/ports/ConnectableInput;
    .locals 1
    .param p1, "i"    # I

    .line 240
    iget-object v0, p0, Lcom/jsyn/ports/UnitInputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getDefault()D
    .locals 2

    .line 163
    iget-wide v0, p0, Lcom/jsyn/ports/UnitInputPort;->defaultValue:D

    return-wide v0
.end method

.method public getMaximum()D
    .locals 2

    .line 141
    iget-wide v0, p0, Lcom/jsyn/ports/UnitInputPort;->maximum:D

    return-wide v0
.end method

.method public getMinimum()D
    .locals 2

    .line 155
    iget-wide v0, p0, Lcom/jsyn/ports/UnitInputPort;->minimum:D

    return-wide v0
.end method

.method public getPortBlockPart()Lcom/jsyn/ports/PortBlockPart;
    .locals 2

    .line 236
    iget-object v0, p0, Lcom/jsyn/ports/UnitInputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method public bridge synthetic getUnitGenerator()Ljava/lang/Object;
    .locals 1

    .line 29
    invoke-super {p0}, Lcom/jsyn/ports/UnitBlockPort;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    return-object v0
.end method

.method public isValueAdded()Z
    .locals 1

    .line 191
    iget-boolean v0, p0, Lcom/jsyn/ports/UnitInputPort;->valueAdded:Z

    return v0
.end method

.method protected makeParts(ID)V
    .locals 3
    .param p1, "numParts"    # I
    .param p2, "defaultValue"    # D

    .line 64
    new-array v0, p1, [Lcom/jsyn/ports/InputMixingBlockPart;

    iput-object v0, p0, Lcom/jsyn/ports/UnitInputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    .line 65
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 66
    iget-object v1, p0, Lcom/jsyn/ports/UnitInputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    new-instance v2, Lcom/jsyn/ports/InputMixingBlockPart;

    invoke-direct {v2, p0, p2, p3}, Lcom/jsyn/ports/InputMixingBlockPart;-><init>(Lcom/jsyn/ports/UnitInputPort;D)V

    aput-object v2, v1, v0

    .line 65
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 68
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public printConnections(Ljava/io/PrintStream;I)V
    .locals 5
    .param p1, "out"    # Ljava/io/PrintStream;
    .param p2, "level"    # I

    .line 249
    iget-object v0, p0, Lcom/jsyn/ports/UnitInputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 250
    .local v3, "part":Lcom/jsyn/ports/PortBlockPart;
    move-object v4, v3

    check-cast v4, Lcom/jsyn/ports/InputMixingBlockPart;

    invoke-virtual {v4, p1, p2}, Lcom/jsyn/ports/InputMixingBlockPart;->printConnections(Ljava/io/PrintStream;I)V

    .line 249
    .end local v3    # "part":Lcom/jsyn/ports/PortBlockPart;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 252
    :cond_0
    return-void
.end method

.method public pullData(JII)V
    .locals 5
    .param p1, "frameCount"    # J
    .param p3, "start"    # I
    .param p4, "limit"    # I

    .line 79
    iget-object v0, p0, Lcom/jsyn/ports/UnitInputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 80
    .local v3, "part":Lcom/jsyn/ports/PortBlockPart;
    move-object v4, v3

    check-cast v4, Lcom/jsyn/ports/InputMixingBlockPart;

    invoke-virtual {v4, p1, p2, p3, p4}, Lcom/jsyn/ports/InputMixingBlockPart;->pullData(JII)V

    .line 79
    .end local v3    # "part":Lcom/jsyn/ports/PortBlockPart;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 82
    :cond_0
    return-void
.end method

.method public set(D)V
    .locals 1
    .param p1, "value"    # D

    .line 91
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/jsyn/ports/UnitInputPort;->set(ID)V

    .line 92
    return-void
.end method

.method public set(DD)V
    .locals 6
    .param p1, "value"    # D
    .param p3, "time"    # D

    .line 110
    const/4 v1, 0x0

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/jsyn/ports/UnitInputPort;->set(IDD)V

    .line 111
    return-void
.end method

.method public set(DLcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "value"    # D
    .param p3, "time"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 106
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/jsyn/ports/UnitInputPort;->set(IDLcom/softsynth/shared/time/TimeStamp;)V

    .line 107
    return-void
.end method

.method public set(ID)V
    .locals 1
    .param p1, "partNum"    # I
    .param p2, "value"    # D

    .line 96
    iget-object v0, p0, Lcom/jsyn/ports/UnitInputPort;->setValues:[D

    aput-wide p2, v0, p1

    .line 97
    new-instance v0, Lcom/jsyn/ports/UnitInputPort$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/jsyn/ports/UnitInputPort$1;-><init>(Lcom/jsyn/ports/UnitInputPort;ID)V

    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitInputPort;->queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 103
    return-void
.end method

.method public set(IDD)V
    .locals 1
    .param p1, "partNum"    # I
    .param p2, "value"    # D
    .param p4, "time"    # D

    .line 114
    new-instance v0, Lcom/softsynth/shared/time/TimeStamp;

    invoke-direct {v0, p4, p5}, Lcom/softsynth/shared/time/TimeStamp;-><init>(D)V

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/jsyn/ports/UnitInputPort;->set(IDLcom/softsynth/shared/time/TimeStamp;)V

    .line 115
    return-void
.end method

.method public set(IDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "partNum"    # I
    .param p2, "value"    # D
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 120
    invoke-virtual {p0, p1}, Lcom/jsyn/ports/UnitInputPort;->getValue(I)D

    .line 121
    new-instance v0, Lcom/jsyn/ports/UnitInputPort$2;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/jsyn/ports/UnitInputPort$2;-><init>(Lcom/jsyn/ports/UnitInputPort;ID)V

    invoke-virtual {p0, p4, v0}, Lcom/jsyn/ports/UnitInputPort;->scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V

    .line 127
    return-void
.end method

.method public setDefault(D)V
    .locals 0
    .param p1, "defaultValue"    # D

    .line 167
    iput-wide p1, p0, Lcom/jsyn/ports/UnitInputPort;->defaultValue:D

    .line 168
    return-void
.end method

.method public setMaximum(D)V
    .locals 0
    .param p1, "maximum"    # D

    .line 151
    iput-wide p1, p0, Lcom/jsyn/ports/UnitInputPort;->maximum:D

    .line 152
    return-void
.end method

.method public setMinimum(D)V
    .locals 0
    .param p1, "minimum"    # D

    .line 159
    iput-wide p1, p0, Lcom/jsyn/ports/UnitInputPort;->minimum:D

    .line 160
    return-void
.end method

.method public setValueAdded(Z)V
    .locals 0
    .param p1, "valueAdded"    # Z

    .line 206
    iput-boolean p1, p0, Lcom/jsyn/ports/UnitInputPort;->valueAdded:Z

    .line 207
    return-void
.end method

.method protected setValueInternal(ID)V
    .locals 1
    .param p1, "partNum"    # I
    .param p2, "value"    # D

    .line 86
    invoke-super {p0, p1, p2, p3}, Lcom/jsyn/ports/UnitBlockPort;->setValueInternal(ID)V

    .line 87
    iget-object v0, p0, Lcom/jsyn/ports/UnitInputPort;->setValues:[D

    aput-wide p2, v0, p1

    .line 88
    return-void
.end method

.method public setup(DDD)V
    .locals 0
    .param p1, "minimum"    # D
    .param p3, "value"    # D
    .param p5, "maximum"    # D

    .line 179
    invoke-virtual {p0, p1, p2}, Lcom/jsyn/ports/UnitInputPort;->setMinimum(D)V

    .line 180
    invoke-virtual {p0, p5, p6}, Lcom/jsyn/ports/UnitInputPort;->setMaximum(D)V

    .line 181
    invoke-virtual {p0, p3, p4}, Lcom/jsyn/ports/UnitInputPort;->setDefault(D)V

    .line 182
    invoke-virtual {p0, p3, p4}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 183
    return-void
.end method

.method public setup(Lcom/jsyn/ports/UnitInputPort;)V
    .locals 7
    .param p1, "other"    # Lcom/jsyn/ports/UnitInputPort;

    .line 187
    invoke-virtual {p1}, Lcom/jsyn/ports/UnitInputPort;->getMinimum()D

    move-result-wide v1

    invoke-virtual {p1}, Lcom/jsyn/ports/UnitInputPort;->getDefault()D

    move-result-wide v3

    invoke-virtual {p1}, Lcom/jsyn/ports/UnitInputPort;->getMaximum()D

    move-result-wide v5

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 188
    return-void
.end method
