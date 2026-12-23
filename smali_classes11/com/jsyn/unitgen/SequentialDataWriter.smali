.class public abstract Lcom/jsyn/unitgen/SequentialDataWriter;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "SequentialDataWriter.java"


# instance fields
.field public dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

.field public input:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 34
    new-instance v0, Lcom/jsyn/ports/UnitDataQueuePort;

    const-string v1, "Data"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitDataQueuePort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SequentialDataWriter;->dataQueue:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SequentialDataWriter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 35
    return-void
.end method


# virtual methods
.method public isStartRequired()Z
    .locals 1

    .line 42
    const/4 v0, 0x1

    return v0
.end method
