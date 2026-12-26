.class public Lcom/jsyn/ports/UnitBlockPort;
.super Lcom/jsyn/ports/UnitPort;
.source "UnitBlockPort.java"


# instance fields
.field parts:[Lcom/jsyn/ports/PortBlockPart;


# direct methods
.method public constructor <init>(ILjava/lang/String;D)V
    .locals 0
    .param p1, "numParts"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "defaultValue"    # D

    .line 28
    invoke-direct {p0, p2}, Lcom/jsyn/ports/UnitPort;-><init>(Ljava/lang/String;)V

    .line 29
    invoke-virtual {p0, p1, p3, p4}, Lcom/jsyn/ports/UnitBlockPort;->makeParts(ID)V

    .line 30
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .line 33
    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    invoke-direct {p0, v0, p1, v1, v2}, Lcom/jsyn/ports/UnitBlockPort;-><init>(ILjava/lang/String;D)V

    .line 34
    return-void
.end method


# virtual methods
.method public disconnectAll()V
    .locals 1

    .line 108
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitBlockPort;->disconnectAll(I)V

    .line 109
    return-void
.end method

.method public disconnectAll(I)V
    .locals 1
    .param p1, "partNum"    # I

    .line 104
    iget-object v0, p0, Lcom/jsyn/ports/UnitBlockPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/jsyn/ports/PortBlockPart;->disconnectAll()V

    .line 105
    return-void
.end method

.method public get()D
    .locals 2

    .line 54
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitBlockPort;->get(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public get(I)D
    .locals 2
    .param p1, "partNum"    # I

    .line 82
    iget-object v0, p0, Lcom/jsyn/ports/UnitBlockPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/jsyn/ports/PortBlockPart;->get()D

    move-result-wide v0

    return-wide v0
.end method

.method public getNumParts()I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/jsyn/ports/UnitBlockPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    array-length v0, v0

    return v0
.end method

.method public getValue()D
    .locals 2

    .line 58
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitBlockPort;->getValue(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public getValue(I)D
    .locals 2
    .param p1, "partNum"    # I

    .line 78
    iget-object v0, p0, Lcom/jsyn/ports/UnitBlockPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/jsyn/ports/PortBlockPart;->getValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public getValues()[D
    .locals 2

    .line 68
    iget-object v0, p0, Lcom/jsyn/ports/UnitBlockPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/jsyn/ports/PortBlockPart;->getValues()[D

    move-result-object v0

    return-object v0
.end method

.method public getValues(I)[D
    .locals 1
    .param p1, "partNum"    # I

    .line 73
    iget-object v0, p0, Lcom/jsyn/ports/UnitBlockPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/jsyn/ports/PortBlockPart;->getValues()[D

    move-result-object v0

    return-object v0
.end method

.method public isConnected()Z
    .locals 1

    .line 96
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jsyn/ports/UnitBlockPort;->isConnected(I)Z

    move-result v0

    return v0
.end method

.method public isConnected(I)Z
    .locals 1
    .param p1, "partNum"    # I

    .line 100
    iget-object v0, p0, Lcom/jsyn/ports/UnitBlockPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/jsyn/ports/PortBlockPart;->isConnected()Z

    move-result v0

    return v0
.end method

.method protected makeParts(ID)V
    .locals 3
    .param p1, "numParts"    # I
    .param p2, "defaultValue"    # D

    .line 37
    new-array v0, p1, [Lcom/jsyn/ports/PortBlockPart;

    iput-object v0, p0, Lcom/jsyn/ports/UnitBlockPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    .line 38
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 39
    iget-object v1, p0, Lcom/jsyn/ports/UnitBlockPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    new-instance v2, Lcom/jsyn/ports/PortBlockPart;

    invoke-direct {v2, p0, p2, p3}, Lcom/jsyn/ports/PortBlockPart;-><init>(Lcom/jsyn/ports/UnitBlockPort;D)V

    aput-object v2, v1, v0

    .line 38
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 41
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public setValueInternal(D)V
    .locals 1
    .param p1, "value"    # D

    .line 92
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/jsyn/ports/UnitBlockPort;->setValueInternal(ID)V

    .line 93
    return-void
.end method

.method protected setValueInternal(ID)V
    .locals 1
    .param p1, "partNum"    # I
    .param p2, "value"    # D

    .line 87
    iget-object v0, p0, Lcom/jsyn/ports/UnitBlockPort;->parts:[Lcom/jsyn/ports/PortBlockPart;

    aget-object v0, v0, p1

    invoke-virtual {v0, p2, p3}, Lcom/jsyn/ports/PortBlockPart;->setValue(D)V

    .line 88
    return-void
.end method
