.class public abstract Lcom/jsyn/unitgen/UnitGate;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "UnitGate.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSource;


# instance fields
.field public input:Lcom/jsyn/ports/UnitGatePort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 36
    new-instance v0, Lcom/jsyn/ports/UnitGatePort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitGatePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitGate;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitGate;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 37
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitGate;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitGate;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 38
    return-void
.end method


# virtual methods
.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGate;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public setupAutoDisable(Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 1
    .param p1, "unit"    # Lcom/jsyn/unitgen/UnitGenerator;

    .line 51
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGate;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v0, p1}, Lcom/jsyn/ports/UnitGatePort;->setupAutoDisable(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 52
    return-void
.end method
