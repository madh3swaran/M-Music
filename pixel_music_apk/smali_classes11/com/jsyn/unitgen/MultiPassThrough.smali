.class public Lcom/jsyn/unitgen/MultiPassThrough;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "MultiPassThrough.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSink;
.implements Lcom/jsyn/unitgen/UnitSource;


# instance fields
.field public input:Lcom/jsyn/ports/UnitInputPort;

.field private final mNumParts:I

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/jsyn/unitgen/MultiPassThrough;-><init>(I)V

    .line 47
    return-void
.end method

.method public constructor <init>(I)V
    .locals 2
    .param p1, "numParts"    # I

    .line 39
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 40
    iput p1, p0, Lcom/jsyn/unitgen/MultiPassThrough;->mNumParts:I

    .line 41
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, p1, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MultiPassThrough;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MultiPassThrough;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 42
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, p1, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MultiPassThrough;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MultiPassThrough;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 43
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 6
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 61
    const/4 v0, 0x0

    .local v0, "partIndex":I
    :goto_0
    iget v1, p0, Lcom/jsyn/unitgen/MultiPassThrough;->mNumParts:I

    if-ge v0, v1, :cond_1

    .line 62
    iget-object v1, p0, Lcom/jsyn/unitgen/MultiPassThrough;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v0}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v1

    .line 63
    .local v1, "inputs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/MultiPassThrough;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2, v0}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v2

    .line 65
    .local v2, "outputs":[D
    move v3, p1

    .local v3, "i":I
    :goto_1
    if-ge v3, p2, :cond_0

    .line 66
    aget-wide v4, v1, v3

    aput-wide v4, v2, v3

    .line 65
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 61
    .end local v1    # "inputs":[D
    .end local v2    # "outputs":[D
    .end local v3    # "i":I
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 69
    .end local v0    # "partIndex":I
    :cond_1
    return-void
.end method

.method public getInput()Lcom/jsyn/ports/UnitInputPort;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/jsyn/unitgen/MultiPassThrough;->input:Lcom/jsyn/ports/UnitInputPort;

    return-object v0
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/jsyn/unitgen/MultiPassThrough;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method
