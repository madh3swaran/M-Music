.class public Lcom/jsyn/ports/InputMixingBlockPart;
.super Lcom/jsyn/ports/PortBlockPart;
.source "InputMixingBlockPart.java"


# instance fields
.field private current:D

.field private mixer:[D

.field private unitInputPort:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method constructor <init>(Lcom/jsyn/ports/UnitInputPort;D)V
    .locals 1
    .param p1, "unitInputPort"    # Lcom/jsyn/ports/UnitInputPort;
    .param p2, "defaultValue"    # D

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lcom/jsyn/ports/PortBlockPart;-><init>(Lcom/jsyn/ports/UnitBlockPort;D)V

    .line 31
    const/16 v0, 0x8

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/jsyn/ports/InputMixingBlockPart;->mixer:[D

    .line 37
    iput-object p1, p0, Lcom/jsyn/ports/InputMixingBlockPart;->unitInputPort:Lcom/jsyn/ports/UnitInputPort;

    .line 38
    return-void
.end method

.method private portToString(Lcom/jsyn/ports/UnitBlockPort;)Ljava/lang/String;
    .locals 3
    .param p1, "port"    # Lcom/jsyn/ports/UnitBlockPort;

    .line 98
    invoke-virtual {p1}, Lcom/jsyn/ports/UnitBlockPort;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    .line 99
    .local v0, "ugen":Lcom/jsyn/unitgen/UnitGenerator;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/jsyn/ports/UnitBlockPort;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private printIndentation(Ljava/io/PrintStream;I)V
    .locals 2
    .param p1, "out"    # Ljava/io/PrintStream;
    .param p2, "level"    # I

    .line 92
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p2, :cond_0

    .line 93
    const-string v1, "    "

    invoke-virtual {p1, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 92
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 95
    .end local v0    # "i":I
    :cond_0
    return-void
.end method


# virtual methods
.method public getValue()D
    .locals 2

    .line 42
    iget-wide v0, p0, Lcom/jsyn/ports/InputMixingBlockPart;->current:D

    return-wide v0
.end method

.method public getValues()[D
    .locals 10

    .line 54
    invoke-virtual {p0}, Lcom/jsyn/ports/InputMixingBlockPart;->getConnectionCount()I

    move-result v0

    .line 57
    .local v0, "numConnections":I
    if-nez v0, :cond_0

    .line 59
    invoke-super {p0}, Lcom/jsyn/ports/PortBlockPart;->getValues()[D

    move-result-object v1

    .local v1, "result":[D
    goto :goto_4

    .line 63
    .end local v1    # "result":[D
    :cond_0
    const/4 v1, 0x0

    .line 66
    .local v1, "jCon":I
    iget-object v2, p0, Lcom/jsyn/ports/InputMixingBlockPart;->unitInputPort:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->isValueAdded()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 67
    invoke-super {p0}, Lcom/jsyn/ports/PortBlockPart;->getValues()[D

    move-result-object v2

    .line 68
    .local v2, "inputs":[D
    const/4 v1, 0x0

    goto :goto_0

    .line 70
    .end local v2    # "inputs":[D
    :cond_1
    invoke-virtual {p0, v1}, Lcom/jsyn/ports/InputMixingBlockPart;->getConnection(I)Lcom/jsyn/ports/PortBlockPart;

    move-result-object v2

    .line 71
    .local v2, "otherPart":Lcom/jsyn/ports/PortBlockPart;
    invoke-virtual {v2}, Lcom/jsyn/ports/PortBlockPart;->getValues()[D

    move-result-object v3

    .line 72
    .local v3, "inputs":[D
    const/4 v1, 0x1

    move-object v2, v3

    .line 74
    .end local v3    # "inputs":[D
    .local v2, "inputs":[D
    :goto_0
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    iget-object v4, p0, Lcom/jsyn/ports/InputMixingBlockPart;->mixer:[D

    array-length v4, v4

    if-ge v3, v4, :cond_2

    .line 75
    iget-object v4, p0, Lcom/jsyn/ports/InputMixingBlockPart;->mixer:[D

    aget-wide v5, v2, v3

    aput-wide v5, v4, v3

    .line 74
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 78
    .end local v3    # "i":I
    :cond_2
    :goto_2
    if-ge v1, v0, :cond_4

    .line 79
    invoke-virtual {p0, v1}, Lcom/jsyn/ports/InputMixingBlockPart;->getConnection(I)Lcom/jsyn/ports/PortBlockPart;

    move-result-object v3

    .line 80
    .local v3, "otherPart":Lcom/jsyn/ports/PortBlockPart;
    invoke-virtual {v3}, Lcom/jsyn/ports/PortBlockPart;->getValues()[D

    move-result-object v2

    .line 81
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3
    iget-object v5, p0, Lcom/jsyn/ports/InputMixingBlockPart;->mixer:[D

    array-length v5, v5

    if-ge v4, v5, :cond_3

    .line 82
    iget-object v5, p0, Lcom/jsyn/ports/InputMixingBlockPart;->mixer:[D

    aget-wide v6, v5, v4

    aget-wide v8, v2, v4

    add-double/2addr v6, v8

    aput-wide v6, v5, v4

    .line 81
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 78
    .end local v4    # "i":I
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 85
    .end local v3    # "otherPart":Lcom/jsyn/ports/PortBlockPart;
    :cond_4
    iget-object v3, p0, Lcom/jsyn/ports/InputMixingBlockPart;->mixer:[D

    move-object v1, v3

    .line 87
    .end local v2    # "inputs":[D
    .local v1, "result":[D
    :goto_4
    const/4 v2, 0x0

    aget-wide v2, v1, v2

    iput-wide v2, p0, Lcom/jsyn/ports/InputMixingBlockPart;->current:D

    .line 88
    return-object v1
.end method

.method public printConnections(Ljava/io/PrintStream;I)V
    .locals 4
    .param p1, "out"    # Ljava/io/PrintStream;
    .param p2, "level"    # I

    .line 103
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/jsyn/ports/InputMixingBlockPart;->getConnectionCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 104
    invoke-virtual {p0, v0}, Lcom/jsyn/ports/InputMixingBlockPart;->getConnection(I)Lcom/jsyn/ports/PortBlockPart;

    move-result-object v1

    .line 106
    .local v1, "part":Lcom/jsyn/ports/PortBlockPart;
    invoke-direct {p0, p1, p2}, Lcom/jsyn/ports/InputMixingBlockPart;->printIndentation(Ljava/io/PrintStream;I)V

    .line 107
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/jsyn/ports/InputMixingBlockPart;->getPort()Lcom/jsyn/ports/UnitBlockPort;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/jsyn/ports/InputMixingBlockPart;->portToString(Lcom/jsyn/ports/UnitBlockPort;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " <--- "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lcom/jsyn/ports/PortBlockPart;->getPort()Lcom/jsyn/ports/UnitBlockPort;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/jsyn/ports/InputMixingBlockPart;->portToString(Lcom/jsyn/ports/UnitBlockPort;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 109
    invoke-virtual {v1}, Lcom/jsyn/ports/PortBlockPart;->getPort()Lcom/jsyn/ports/UnitBlockPort;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitBlockPort;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    invoke-virtual {v2, p1, v3}, Lcom/jsyn/unitgen/UnitGenerator;->printConnections(Ljava/io/PrintStream;I)V

    .line 103
    .end local v1    # "part":Lcom/jsyn/ports/PortBlockPart;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 111
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method protected setValue(D)V
    .locals 0
    .param p1, "value"    # D

    .line 47
    iput-wide p1, p0, Lcom/jsyn/ports/InputMixingBlockPart;->current:D

    .line 48
    invoke-super {p0, p1, p2}, Lcom/jsyn/ports/PortBlockPart;->setValue(D)V

    .line 49
    return-void
.end method
