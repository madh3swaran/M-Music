.class public Lcom/jsyn/unitgen/ChannelIn;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "ChannelIn.java"


# instance fields
.field private channelIndex:I

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/jsyn/unitgen/ChannelIn;-><init>(I)V

    .line 35
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "channelIndex"    # I

    .line 37
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 38
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    invoke-direct {v0}, Lcom/jsyn/ports/UnitOutputPort;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/ChannelIn;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ChannelIn;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 39
    invoke-virtual {p0, p1}, Lcom/jsyn/unitgen/ChannelIn;->setChannelIndex(I)V

    .line 40
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 5
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 52
    iget-object v0, p0, Lcom/jsyn/unitgen/ChannelIn;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v0

    .line 53
    .local v0, "outputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/ChannelIn;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    iget v2, p0, Lcom/jsyn/unitgen/ChannelIn;->channelIndex:I

    invoke-virtual {v1, v2}, Lcom/jsyn/engine/SynthesisEngine;->getInputBuffer(I)[D

    move-result-object v1

    .line 54
    .local v1, "buffer":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_0

    .line 55
    aget-wide v3, v1, v2

    aput-wide v3, v0, v2

    .line 54
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 57
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method public getChannelIndex()I
    .locals 1

    .line 43
    iget v0, p0, Lcom/jsyn/unitgen/ChannelIn;->channelIndex:I

    return v0
.end method

.method public setChannelIndex(I)V
    .locals 0
    .param p1, "channelIndex"    # I

    .line 47
    iput p1, p0, Lcom/jsyn/unitgen/ChannelIn;->channelIndex:I

    .line 48
    return-void
.end method
