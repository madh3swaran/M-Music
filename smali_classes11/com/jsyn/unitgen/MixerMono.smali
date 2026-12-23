.class public Lcom/jsyn/unitgen/MixerMono;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "MixerMono.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSink;
.implements Lcom/jsyn/unitgen/UnitSource;


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public gain:Lcom/jsyn/ports/UnitInputPort;

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>(I)V
    .locals 4
    .param p1, "numInputs"    # I

    .line 41
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 42
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, p1, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MixerMono;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MixerMono;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 43
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Gain"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, p1, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MixerMono;->gain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MixerMono;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MixerMono;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MixerMono;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 45
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0}, Lcom/jsyn/unitgen/MixerMono;->getNumOutputs()I

    move-result v1

    const-string v2, "Output"

    invoke-direct {v0, v1, v2}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MixerMono;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MixerMono;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 46
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 12
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 54
    iget-object v0, p0, Lcom/jsyn/unitgen/MixerMono;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v0

    .line 55
    .local v0, "amplitudes":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/MixerMono;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2, v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v1

    .line 56
    .local v1, "outputs":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_1

    .line 57
    const-wide/16 v3, 0x0

    .line 58
    .local v3, "sum":D
    const/4 v5, 0x0

    .local v5, "n":I
    :goto_1
    iget-object v6, p0, Lcom/jsyn/unitgen/MixerMono;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6}, Lcom/jsyn/ports/UnitInputPort;->getNumParts()I

    move-result v6

    if-ge v5, v6, :cond_0

    .line 59
    iget-object v6, p0, Lcom/jsyn/unitgen/MixerMono;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6, v5}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v6

    .line 60
    .local v6, "inputs":[D
    iget-object v7, p0, Lcom/jsyn/unitgen/MixerMono;->gain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v7, v5}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v7

    .line 61
    .local v7, "gains":[D
    aget-wide v8, v6, v2

    aget-wide v10, v7, v2

    mul-double/2addr v8, v10

    add-double/2addr v3, v8

    .line 58
    .end local v6    # "inputs":[D
    .end local v7    # "gains":[D
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 63
    .end local v5    # "n":I
    :cond_0
    aget-wide v5, v0, v2

    mul-double/2addr v5, v3

    aput-wide v5, v1, v2

    .line 56
    .end local v3    # "sum":D
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 65
    .end local v2    # "i":I
    :cond_1
    return-void
.end method

.method public getInput()Lcom/jsyn/ports/UnitInputPort;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/jsyn/unitgen/MixerMono;->input:Lcom/jsyn/ports/UnitInputPort;

    return-object v0
.end method

.method public getNumOutputs()I
    .locals 1

    .line 49
    const/4 v0, 0x1

    return v0
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/jsyn/unitgen/MixerMono;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method
