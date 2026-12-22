.class public Lcom/jsyn/unitgen/MorphingOscillatorBL;
.super Lcom/jsyn/unitgen/PulseOscillatorBL;
.source "MorphingOscillatorBL.java"


# instance fields
.field public shape:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 35
    invoke-direct {p0}, Lcom/jsyn/unitgen/PulseOscillatorBL;-><init>()V

    .line 36
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Shape"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MorphingOscillatorBL;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 37
    iget-object v0, p0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->setMinimum(D)V

    .line 38
    iget-object v0, p0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;->setMaximum(D)V

    .line 39
    return-void
.end method


# virtual methods
.method protected generateBL(Lcom/jsyn/engine/MultiTable;DDDI)D
    .locals 20
    .param p1, "multiTable"    # Lcom/jsyn/engine/MultiTable;
    .param p2, "currentPhase"    # D
    .param p4, "positivePhaseIncrement"    # D
    .param p6, "flevel"    # D
    .param p8, "i"    # I

    .line 44
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->shape:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v8

    .line 45
    .local v8, "shapes":[D
    aget-wide v9, v8, p8

    .line 47
    .local v9, "shape":D
    const-wide/16 v1, 0x0

    cmpg-double v1, v9, v1

    if-gez v1, :cond_0

    .line 49
    mul-double v1, p6, v9

    add-double v1, p6, v1

    .line 50
    .end local p6    # "flevel":D
    .local v1, "flevel":D
    move-object/from16 v11, p1

    move-wide/from16 v12, p2

    move-wide/from16 v14, p4

    move-wide/from16 v16, v1

    invoke-virtual/range {v11 .. v17}, Lcom/jsyn/engine/MultiTable;->calculateSawtooth(DDD)D

    move-result-wide v3

    return-wide v3

    .line 52
    .end local v1    # "flevel":D
    .restart local p6    # "flevel":D
    :cond_0
    iget-object v1, v0, Lcom/jsyn/unitgen/MorphingOscillatorBL;->width:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v11

    .line 53
    .local v11, "widths":[D
    aget-wide v1, v11, p8

    .line 54
    .local v1, "width":D
    const-wide v3, 0x3feff7ced916872bL    # 0.999

    cmpl-double v5, v1, v3

    if-lez v5, :cond_1

    :goto_0
    goto :goto_1

    :cond_1
    const-wide v3, -0x4010083126e978d5L    # -0.999

    cmpg-double v5, v1, v3

    if-gez v5, :cond_2

    goto :goto_0

    :cond_2
    move-wide v3, v1

    :goto_1
    move-wide v12, v3

    .line 56
    .end local v1    # "width":D
    .local v12, "width":D
    invoke-virtual/range {p1 .. p7}, Lcom/jsyn/engine/MultiTable;->calculateSawtooth(DDD)D

    move-result-wide v14

    .line 58
    .local v14, "val1":D
    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    add-double v1, p2, v16

    sub-double/2addr v1, v12

    .line 59
    .local v1, "phase2":D
    cmpl-double v3, v1, v16

    if-ltz v3, :cond_3

    .line 60
    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    sub-double/2addr v1, v3

    move-wide/from16 v18, v1

    goto :goto_2

    .line 59
    :cond_3
    move-wide/from16 v18, v1

    .line 62
    .end local v1    # "phase2":D
    .local v18, "phase2":D
    :goto_2
    move-object/from16 v1, p1

    move-wide/from16 v2, v18

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    invoke-virtual/range {v1 .. v7}, Lcom/jsyn/engine/MultiTable;->calculateSawtooth(DDD)D

    move-result-wide v1

    .line 68
    .local v1, "val2":D
    sub-double v16, v16, p4

    .line 69
    .local v16, "scale":D
    add-double v3, v1, v12

    mul-double/2addr v3, v9

    sub-double v3, v14, v3

    mul-double v3, v3, v16

    return-wide v3
.end method
