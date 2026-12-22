.class public abstract Lcom/jsyn/unitgen/SequentialDataReader;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "SequentialDataReader.java"


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 34
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 35
    new-instance v0, Lcom/jsyn/ports/UnitDataQueuePort;

    const-string v1, "Data"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitDataQueuePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SequentialDataReader;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SequentialDataReader;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 36
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SequentialDataReader;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SequentialDataReader;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 37
    return-void
.end method
