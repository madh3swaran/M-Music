.class public Lcom/jsyn/unitgen/LineOut;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "LineOut.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSink;


# instance fields
.field public input:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 29
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 30
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x2

    const-string v2, "Input"

    invoke-direct {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/LineOut;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/LineOut;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 31
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 9
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 35
    iget-object v0, p0, Lcom/jsyn/unitgen/LineOut;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v0

    .line 36
    .local v0, "inputs0":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/LineOut;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v2

    .line 37
    .local v2, "inputs1":[D
    iget-object v4, p0, Lcom/jsyn/unitgen/LineOut;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v4, v1}, Lcom/jsyn/engine/SynthesisEngine;->getOutputBuffer(I)[D

    move-result-object v1

    .line 38
    .local v1, "buffer0":[D
    iget-object v4, p0, Lcom/jsyn/unitgen/LineOut;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v4, v3}, Lcom/jsyn/engine/SynthesisEngine;->getOutputBuffer(I)[D

    move-result-object v3

    .line 39
    .local v3, "buffer1":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_0

    .line 40
    aget-wide v5, v1, v4

    aget-wide v7, v0, v4

    add-double/2addr v5, v7

    aput-wide v5, v1, v4

    .line 41
    aget-wide v5, v3, v4

    aget-wide v7, v2, v4

    add-double/2addr v5, v7

    aput-wide v5, v3, v4

    .line 39
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 43
    .end local v4    # "i":I
    :cond_0
    return-void
.end method

.method public getInput()Lcom/jsyn/ports/UnitInputPort;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/jsyn/unitgen/LineOut;->input:Lcom/jsyn/ports/UnitInputPort;

    return-object v0
.end method

.method public isStartRequired()Z
    .locals 1

    .line 50
    const/4 v0, 0x1

    return v0
.end method
