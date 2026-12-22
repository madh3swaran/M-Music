.class public Lcom/jsyn/unitgen/ImpulseOscillatorBL;
.super Lcom/jsyn/unitgen/SawtoothOscillatorBL;
.source "ImpulseOscillatorBL.java"


# instance fields
.field private previous:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Lcom/jsyn/unitgen/SawtoothOscillatorBL;-><init>()V

    .line 28
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/ImpulseOscillatorBL;->previous:D

    return-void
.end method


# virtual methods
.method protected generateBL(Lcom/jsyn/engine/MultiTable;DDDI)D
    .locals 4
    .param p1, "multiTable"    # Lcom/jsyn/engine/MultiTable;
    .param p2, "currentPhase"    # D
    .param p4, "positivePhaseIncrement"    # D
    .param p6, "flevel"    # D
    .param p8, "i"    # I

    .line 33
    invoke-virtual/range {p1 .. p7}, Lcom/jsyn/engine/MultiTable;->calculateSawtooth(DDD)D

    move-result-wide v0

    .line 34
    .local v0, "saw":D
    iget-wide v2, p0, Lcom/jsyn/unitgen/ImpulseOscillatorBL;->previous:D

    sub-double/2addr v2, v0

    .line 35
    .local v2, "result":D
    iput-wide v0, p0, Lcom/jsyn/unitgen/ImpulseOscillatorBL;->previous:D

    .line 36
    return-wide v2
.end method
