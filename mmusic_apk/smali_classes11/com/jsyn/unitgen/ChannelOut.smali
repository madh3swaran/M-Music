.class public Lcom/jsyn/unitgen/ChannelOut;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "ChannelOut.java"


# instance fields
.field private channelIndex:I

.field public input:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 34
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/ChannelOut;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ChannelOut;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 35
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 7
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 55
    iget-object v0, p0, Lcom/jsyn/unitgen/ChannelOut;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v0

    .line 56
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/ChannelOut;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    iget v2, p0, Lcom/jsyn/unitgen/ChannelOut;->channelIndex:I

    invoke-virtual {v1, v2}, Lcom/jsyn/engine/SynthesisEngine;->getOutputBuffer(I)[D

    move-result-object v1

    .line 57
    .local v1, "buffer":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_0

    .line 58
    aget-wide v3, v1, v2

    aget-wide v5, v0, v2

    add-double/2addr v3, v5

    aput-wide v3, v1, v2

    .line 57
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 60
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method public getChannelIndex()I
    .locals 1

    .line 38
    iget v0, p0, Lcom/jsyn/unitgen/ChannelOut;->channelIndex:I

    return v0
.end method

.method public isStartRequired()Z
    .locals 1

    .line 50
    const/4 v0, 0x1

    return v0
.end method

.method public setChannelIndex(I)V
    .locals 0
    .param p1, "channelIndex"    # I

    .line 42
    iput p1, p0, Lcom/jsyn/unitgen/ChannelOut;->channelIndex:I

    .line 43
    return-void
.end method
