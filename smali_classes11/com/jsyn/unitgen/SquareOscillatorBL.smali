.class public Lcom/jsyn/unitgen/SquareOscillatorBL;
.super Lcom/jsyn/unitgen/SawtoothOscillatorBL;
.source "SquareOscillatorBL.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/jsyn/unitgen/SawtoothOscillatorBL;-><init>()V

    return-void
.end method


# virtual methods
.method protected generateBL(Lcom/jsyn/engine/MultiTable;DDDI)D
    .locals 13
    .param p1, "multiTable"    # Lcom/jsyn/engine/MultiTable;
    .param p2, "currentPhase"    # D
    .param p4, "positivePhaseIncrement"    # D
    .param p6, "flevel"    # D
    .param p8, "i"    # I

    .line 31
    invoke-virtual/range {p1 .. p7}, Lcom/jsyn/engine/MultiTable;->calculateSawtooth(DDD)D

    move-result-wide v0

    .line 34
    .local v0, "val1":D
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double v4, p2, v2

    .line 35
    .local v4, "phase2":D
    cmpl-double v2, v4, v2

    if-ltz v2, :cond_0

    .line 36
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    sub-double/2addr v4, v2

    .line 38
    :cond_0
    move-object v6, p1

    move-wide v7, v4

    move-wide/from16 v9, p4

    move-wide/from16 v11, p6

    invoke-virtual/range {v6 .. v12}, Lcom/jsyn/engine/MultiTable;->calculateSawtooth(DDD)D

    move-result-wide v2

    .line 44
    .local v2, "val2":D
    const-wide v6, 0x3fed70a3d70a3d71L    # 0.92

    .line 45
    .local v6, "STARTAMP":D
    const-wide v8, 0x3fed70a3d70a3d71L    # 0.92

    sub-double v8, v8, p4

    .line 46
    .local v8, "scale":D
    sub-double v10, v0, v2

    mul-double/2addr v10, v8

    return-wide v10
.end method
