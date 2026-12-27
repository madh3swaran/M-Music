.class public abstract Lcom/jsyn/unitgen/VariableRateDataReader;
.super Lcom/jsyn/unitgen/SequentialDataReader;
.source "VariableRateDataReader.java"


# instance fields
.field public rate:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 26
    invoke-direct {p0}, Lcom/jsyn/unitgen/SequentialDataReader;-><init>()V

    .line 27
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Rate"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/VariableRateDataReader;->rate:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/VariableRateDataReader;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 28
    return-void
.end method
