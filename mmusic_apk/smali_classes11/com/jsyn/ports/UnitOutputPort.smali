.class public Lcom/jsyn/ports/UnitOutputPort;
.super Lcom/jsyn/ports/UnitBlockPort;
.source "UnitOutputPort.java"

# interfaces
.implements Lcom/jsyn/ports/ConnectableOutput;
.implements Lcom/jsyn/ports/GettablePort;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    const-string v0, "Output"

    invoke-direct {p0, v0}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    .line 31
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 2
    .param p1, "numParts"    # I
    .param p2, "name"    # Ljava/lang/String;

    .line 38
    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;D)V

    .line 39
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;D)V
    .locals 0
    .param p1, "numParts"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "defaultValue"    # D

    .line 42
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/jsyn/ports/UnitBlockPort;-><init>(ILjava/lang/String;D)V

    .line 43
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .line 34
    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    invoke-direct {p0, v0, p1, v1, v2}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;D)V

    .line 35
    return-void
.end method


# virtual methods
.method public connect(ILcom/jsyn/ports/UnitInputPort;I)V
    .locals 2
    .param p1, "thisPartNum"    # I
    .param p2, "otherPort"    # Lcom/jsyn/ports/UnitInputPort;
    .param p3, "otherPartNum"    # I

    .line 52
    iget-object v0, p0, Lcom/jsyn/ports/UnitOutputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    .line 53
    .local v0, "source":Lcom/jsyn/ports/PortBlockPart;
    iget-object v1, p2, Lcom/jsyn/ports/UnitInputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v1, v1, p3

    .line 54
    .local v1, "destination":Lcom/jsyn/ports/PortBlockPart;
    invoke-virtual {v0, v1}, Lcom/jsyn/ports/PortBlockPart;->connect(Lcom/jsyn/ports/PortBlockPart;)V

    .line 55
    return-void
.end method

.method public connect(ILcom/jsyn/ports/UnitInputPort;ILcom/softsynth/shared/time/TimeStamp;)V
    .locals 2
    .param p1, "thisPartNum"    # I
    .param p2, "otherPort"    # Lcom/jsyn/ports/UnitInputPort;
    .param p3, "otherPartNum"    # I
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 59
    iget-object v0, p0, Lcom/jsyn/ports/UnitOutputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    .line 60
    .local v0, "source":Lcom/jsyn/ports/PortBlockPart;
    iget-object v1, p2, Lcom/jsyn/ports/UnitInputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v1, v1, p3

    .line 61
    .local v1, "destination":Lcom/jsyn/ports/PortBlockPart;
    invoke-virtual {v0, v1, p4}, Lcom/jsyn/ports/PortBlockPart;->connect(Lcom/jsyn/ports/PortBlockPart;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 62
    return-void
.end method

.method public connect(Lcom/jsyn/ports/ConnectableInput;)V
    .locals 2
    .param p1, "input"    # Lcom/jsyn/ports/ConnectableInput;

    .line 70
    iget-object v0, p0, Lcom/jsyn/ports/UnitOutputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Lcom/jsyn/ports/PortBlockPart;->connect(Lcom/jsyn/ports/ConnectableInput;)V

    .line 71
    return-void
.end method

.method public connect(Lcom/jsyn/ports/UnitInputPort;)V
    .locals 1
    .param p1, "input"    # Lcom/jsyn/ports/UnitInputPort;

    .line 65
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, v0}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 66
    return-void
.end method

.method public connect(Lcom/jsyn/unitgen/UnitSink;)V
    .locals 2
    .param p1, "sink"    # Lcom/jsyn/unitgen/UnitSink;

    .line 74
    const/4 v0, 0x0

    invoke-interface {p1}, Lcom/jsyn/unitgen/UnitSink;->getInput()Lcom/jsyn/ports/UnitInputPort;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v0}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 75
    return-void
.end method

.method public disconnect(ILcom/jsyn/ports/UnitInputPort;I)V
    .locals 2
    .param p1, "thisPartNum"    # I
    .param p2, "otherPort"    # Lcom/jsyn/ports/UnitInputPort;
    .param p3, "otherPartNum"    # I

    .line 78
    iget-object v0, p0, Lcom/jsyn/ports/UnitOutputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    .line 79
    .local v0, "source":Lcom/jsyn/ports/PortBlockPart;
    iget-object v1, p2, Lcom/jsyn/ports/UnitInputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v1, v1, p3

    .line 80
    .local v1, "destination":Lcom/jsyn/ports/PortBlockPart;
    invoke-virtual {v0, v1}, Lcom/jsyn/ports/PortBlockPart;->disconnect(Lcom/jsyn/ports/PortBlockPart;)V

    .line 81
    return-void
.end method

.method public disconnect(ILcom/jsyn/ports/UnitInputPort;ILcom/softsynth/shared/time/TimeStamp;)V
    .locals 2
    .param p1, "thisPartNum"    # I
    .param p2, "otherPort"    # Lcom/jsyn/ports/UnitInputPort;
    .param p3, "otherPartNum"    # I
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 85
    iget-object v0, p0, Lcom/jsyn/ports/UnitOutputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    .line 86
    .local v0, "source":Lcom/jsyn/ports/PortBlockPart;
    iget-object v1, p2, Lcom/jsyn/ports/UnitInputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v1, v1, p3

    .line 87
    .local v1, "destination":Lcom/jsyn/ports/PortBlockPart;
    invoke-virtual {v0, v1, p4}, Lcom/jsyn/ports/PortBlockPart;->disconnect(Lcom/jsyn/ports/PortBlockPart;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 88
    return-void
.end method

.method public disconnect(Lcom/jsyn/ports/ConnectableInput;)V
    .locals 2
    .param p1, "input"    # Lcom/jsyn/ports/ConnectableInput;

    .line 96
    iget-object v0, p0, Lcom/jsyn/ports/UnitOutputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Lcom/jsyn/ports/PortBlockPart;->disconnect(Lcom/jsyn/ports/ConnectableInput;)V

    .line 97
    return-void
.end method

.method public disconnect(Lcom/jsyn/ports/UnitInputPort;)V
    .locals 1
    .param p1, "otherPort"    # Lcom/jsyn/ports/UnitInputPort;

    .line 91
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, v0}, Lcom/jsyn/ports/UnitOutputPort;->disconnect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 92
    return-void
.end method

.method public flatten()V
    .locals 4

    .line 46
    iget-object v0, p0, Lcom/jsyn/ports/UnitOutputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 47
    .local v3, "part":Lcom/jsyn/ports/PortBlockPart;
    invoke-virtual {v3}, Lcom/jsyn/ports/PortBlockPart;->flatten()V

    .line 46
    .end local v3    # "part":Lcom/jsyn/ports/PortBlockPart;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 49
    :cond_0
    return-void
.end method

.method public getConnectablePart(I)Lcom/jsyn/ports/ConnectableOutput;
    .locals 1
    .param p1, "i"    # I

    .line 100
    iget-object v0, p0, Lcom/jsyn/ports/UnitOutputPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public bridge synthetic getUnitGenerator()Ljava/lang/Object;
    .locals 1

    .line 28
    invoke-super {p0}, Lcom/jsyn/ports/UnitBlockPort;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    return-object v0
.end method
