.class public Lcom/jsyn/unitgen/Circuit;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "Circuit.java"


# instance fields
.field private final portAliases:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/jsyn/ports/UnitPort;",
            ">;"
        }
    .end annotation
.end field

.field private units:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/unitgen/UnitGenerator;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/Circuit;->units:Ljava/util/ArrayList;

    .line 33
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/Circuit;->portAliases:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public add(Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 1
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 87
    iget-object v0, p0, Lcom/jsyn/unitgen/Circuit;->units:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    invoke-virtual {p1, p0}, Lcom/jsyn/unitgen/UnitGenerator;->setCircuit(Lcom/jsyn/unitgen/Circuit;)V

    .line 90
    invoke-virtual {p0}, Lcom/jsyn/unitgen/Circuit;->isEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/jsyn/unitgen/UnitGenerator;->setEnabled(Z)V

    .line 91
    return-void
.end method

.method public addPortAlias(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V
    .locals 2
    .param p1, "port"    # Lcom/jsyn/ports/UnitPort;
    .param p2, "alias"    # Ljava/lang/String;

    .line 104
    iget-object v0, p0, Lcom/jsyn/unitgen/Circuit;->portAliases:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    return-void
.end method

.method public flattenOutputs()V
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/jsyn/unitgen/Circuit;->units:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/unitgen/UnitGenerator;

    .line 49
    .local v1, "unit":Lcom/jsyn/unitgen/UnitGenerator;
    invoke-virtual {v1}, Lcom/jsyn/unitgen/UnitGenerator;->flattenOutputs()V

    .line 50
    .end local v1    # "unit":Lcom/jsyn/unitgen/UnitGenerator;
    goto :goto_0

    .line 51
    :cond_0
    return-void
.end method

.method public generate(II)V
    .locals 2
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 37
    iget-object v0, p0, Lcom/jsyn/unitgen/Circuit;->units:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/unitgen/UnitGenerator;

    .line 38
    .local v1, "unit":Lcom/jsyn/unitgen/UnitGenerator;
    invoke-virtual {v1, p1, p2}, Lcom/jsyn/unitgen/UnitGenerator;->generate(II)V

    .line 39
    .end local v1    # "unit":Lcom/jsyn/unitgen/UnitGenerator;
    goto :goto_0

    .line 40
    :cond_0
    return-void
.end method

.method public getPortByName(Ljava/lang/String;)Lcom/jsyn/ports/UnitPort;
    .locals 3
    .param p1, "portName"    # Ljava/lang/String;

    .line 115
    invoke-super {p0, p1}, Lcom/jsyn/unitgen/UnitGenerator;->getPortByName(Ljava/lang/String;)Lcom/jsyn/ports/UnitPort;

    move-result-object v0

    .line 116
    .local v0, "port":Lcom/jsyn/ports/UnitPort;
    if-nez v0, :cond_0

    .line 117
    iget-object v1, p0, Lcom/jsyn/unitgen/Circuit;->portAliases:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/jsyn/ports/UnitPort;

    .line 119
    :cond_0
    return-object v0
.end method

.method getUnits()[Lcom/jsyn/unitgen/UnitGenerator;
    .locals 2

    .line 129
    iget-object v0, p0, Lcom/jsyn/unitgen/Circuit;->units:Ljava/util/ArrayList;

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/jsyn/unitgen/UnitGenerator;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jsyn/unitgen/UnitGenerator;

    return-object v0
.end method

.method public setEnabled(Z)V
    .locals 2
    .param p1, "enabled"    # Z

    .line 58
    invoke-super {p0, p1}, Lcom/jsyn/unitgen/UnitGenerator;->setEnabled(Z)V

    .line 59
    iget-object v0, p0, Lcom/jsyn/unitgen/Circuit;->units:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/unitgen/UnitGenerator;

    .line 60
    .local v1, "unit":Lcom/jsyn/unitgen/UnitGenerator;
    invoke-virtual {v1, p1}, Lcom/jsyn/unitgen/UnitGenerator;->setEnabled(Z)V

    .line 61
    .end local v1    # "unit":Lcom/jsyn/unitgen/UnitGenerator;
    goto :goto_0

    .line 62
    :cond_0
    return-void
.end method

.method public setFrameRate(I)V
    .locals 2
    .param p1, "frameRate"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 71
    invoke-super {p0, p1}, Lcom/jsyn/unitgen/UnitGenerator;->setFrameRate(I)V

    .line 72
    iget-object v0, p0, Lcom/jsyn/unitgen/Circuit;->units:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/unitgen/UnitGenerator;

    .line 73
    .local v1, "unit":Lcom/jsyn/unitgen/UnitGenerator;
    invoke-virtual {v1, p1}, Lcom/jsyn/unitgen/UnitGenerator;->setFrameRate(I)V

    .line 74
    .end local v1    # "unit":Lcom/jsyn/unitgen/UnitGenerator;
    goto :goto_0

    .line 75
    :cond_0
    return-void
.end method

.method public setSynthesisEngine(Lcom/jsyn/engine/SynthesisEngine;)V
    .locals 2
    .param p1, "engine"    # Lcom/jsyn/engine/SynthesisEngine;

    .line 79
    invoke-super {p0, p1}, Lcom/jsyn/unitgen/UnitGenerator;->setSynthesisEngine(Lcom/jsyn/engine/SynthesisEngine;)V

    .line 80
    iget-object v0, p0, Lcom/jsyn/unitgen/Circuit;->units:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/unitgen/UnitGenerator;

    .line 81
    .local v1, "unit":Lcom/jsyn/unitgen/UnitGenerator;
    invoke-virtual {v1, p1}, Lcom/jsyn/unitgen/UnitGenerator;->setSynthesisEngine(Lcom/jsyn/engine/SynthesisEngine;)V

    .line 82
    .end local v1    # "unit":Lcom/jsyn/unitgen/UnitGenerator;
    goto :goto_0

    .line 83
    :cond_0
    return-void
.end method

.method public usePreset(I)V
    .locals 0
    .param p1, "presetIndex"    # I

    .line 94
    return-void
.end method
