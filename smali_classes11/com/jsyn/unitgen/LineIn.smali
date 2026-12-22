.class public Lcom/jsyn/unitgen/LineIn;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "LineIn.java"


# instance fields
.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 35
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 36
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const/4 v1, 0x2

    const-string v2, "Output"

    invoke-direct {v0, v1, v2}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/LineIn;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/LineIn;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 37
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 7
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 41
    iget-object v0, p0, Lcom/jsyn/unitgen/LineIn;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v0

    .line 42
    .local v0, "outputs0":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/LineIn;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v2

    .line 43
    .local v2, "outputs1":[D
    iget-object v4, p0, Lcom/jsyn/unitgen/LineIn;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v4, v1}, Lcom/jsyn/engine/SynthesisEngine;->getInputBuffer(I)[D

    move-result-object v1

    .line 44
    .local v1, "buffer0":[D
    iget-object v4, p0, Lcom/jsyn/unitgen/LineIn;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v4, v3}, Lcom/jsyn/engine/SynthesisEngine;->getInputBuffer(I)[D

    move-result-object v3

    .line 45
    .local v3, "buffer1":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_0

    .line 46
    aget-wide v5, v1, v4

    aput-wide v5, v0, v4

    .line 47
    aget-wide v5, v3, v4

    aput-wide v5, v2, v4

    .line 45
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 49
    .end local v4    # "i":I
    :cond_0
    return-void
.end method
