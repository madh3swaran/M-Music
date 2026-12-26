.class public abstract Lcom/jsyn/unitgen/UnitFilter;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "UnitFilter.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSink;
.implements Lcom/jsyn/unitgen/UnitSource;


# instance fields
.field public input:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 33
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitFilter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitFilter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 34
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitFilter;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitFilter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 35
    return-void
.end method


# virtual methods
.method public getInput()Lcom/jsyn/ports/UnitInputPort;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitFilter;->input:Lcom/jsyn/ports/UnitInputPort;

    return-object v0
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitFilter;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method
