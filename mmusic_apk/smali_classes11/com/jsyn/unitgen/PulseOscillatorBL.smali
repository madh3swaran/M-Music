.class public Lcom/jsyn/unitgen/PulseOscillatorBL;
.super Lcom/jsyn/unitgen/SawtoothOscillatorBL;
.source "PulseOscillatorBL.java"


# instance fields
.field public width:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Lcom/jsyn/unitgen/SawtoothOscillatorBL;-><init>()V

    .line 35
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Width"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PulseOscillatorBL;->width:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PulseOscillatorBL;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 36
    return-void
.end method


# virtual methods
.method protected generateBL(Lcom/jsyn/engine/MultiTable;DDDI)D
    .locals 17
    .param p1, "multiTable"    # Lcom/jsyn/engine/MultiTable;
    .param p2, "currentPhase"    # D
    .param p4, "positivePhaseIncrement"    # D
    .param p6, "flevel"    # D
    .param p8, "i"    # I

    .line 41
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/PulseOscillatorBL;->width:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 42
    .local v1, "widths":[D
    aget-wide v2, v1, p8

    .line 43
    .local v2, "width":D
    const-wide v4, 0x3feff7ced916872bL    # 0.999

    cmpl-double v6, v2, v4

    if-lez v6, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    const-wide v4, -0x4010083126e978d5L    # -0.999

    cmpg-double v6, v2, v4

    if-gez v6, :cond_1

    goto :goto_0

    :cond_1
    move-wide v4, v2

    :goto_1
    move-wide v2, v4

    .line 45
    invoke-virtual/range {p1 .. p7}, Lcom/jsyn/engine/MultiTable;->calculateSawtooth(DDD)D

    move-result-wide v4

    .line 48
    .local v4, "val1":D
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    add-double v8, p2, v6

    sub-double/2addr v8, v2

    .line 49
    .local v8, "phase2":D
    cmpl-double v10, v8, v6

    if-ltz v10, :cond_2

    .line 50
    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    sub-double/2addr v8, v10

    .line 52
    :cond_2
    move-object/from16 v10, p1

    move-wide v11, v8

    move-wide/from16 v13, p4

    move-wide/from16 v15, p6

    invoke-virtual/range {v10 .. v16}, Lcom/jsyn/engine/MultiTable;->calculateSawtooth(DDD)D

    move-result-wide v10

    .line 58
    .local v10, "val2":D
    sub-double v6, v6, p4

    .line 59
    .local v6, "scale":D
    sub-double v12, v4, v10

    sub-double/2addr v12, v2

    mul-double/2addr v12, v6

    return-wide v12
.end method
