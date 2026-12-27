.class public abstract Lcom/jsyn/unitgen/UnitBinaryOperator;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "UnitBinaryOperator.java"


# instance fields
.field public inputA:Lcom/jsyn/ports/UnitInputPort;

.field public inputB:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 34
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "InputA"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitBinaryOperator;->inputA:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitBinaryOperator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 35
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "InputB"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitBinaryOperator;->inputB:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitBinaryOperator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 36
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitBinaryOperator;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitBinaryOperator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 37
    return-void
.end method


# virtual methods
.method public abstract generate(II)V
.end method
