.class public Lcom/jsyn/unitgen/PitchDetector;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "PitchDetector.java"


# static fields
.field private static final CYCLES_NEEDED:I = 0x2

.field private static final HIGHEST_RATE:I = 0xbb80

.field private static final LOWEST_FREQUENCY:I = 0x28


# instance fields
.field public confidence:Lcom/jsyn/ports/UnitOutputPort;

.field public frequency:Lcom/jsyn/ports/UnitOutputPort;

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field private lastConfidence:D

.field private lastFrequency:D

.field private lastPeriod:D

.field public period:Lcom/jsyn/ports/UnitOutputPort;

.field protected signalCorrelator:Lcom/jsyn/util/SignalCorrelator;

.field public updated:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 55
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 46
    const-wide v0, 0x407b800000000000L    # 440.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/PitchDetector;->lastFrequency:D

    .line 47
    const-wide v0, 0x40e5888000000000L    # 44100.0

    iget-wide v2, p0, Lcom/jsyn/unitgen/PitchDetector;->lastFrequency:D

    div-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/PitchDetector;->lastPeriod:D

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/PitchDetector;->lastConfidence:D

    .line 56
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PitchDetector;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PitchDetector;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 58
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Period"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PitchDetector;->period:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PitchDetector;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 59
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Confidence"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PitchDetector;->confidence:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PitchDetector;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 60
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Frequency"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PitchDetector;->frequency:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PitchDetector;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 61
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Updated"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PitchDetector;->updated:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PitchDetector;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 62
    invoke-virtual {p0}, Lcom/jsyn/unitgen/PitchDetector;->createSignalCorrelator()Lcom/jsyn/util/SignalCorrelator;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/unitgen/PitchDetector;->signalCorrelator:Lcom/jsyn/util/SignalCorrelator;

    .line 63
    return-void
.end method


# virtual methods
.method public createSignalCorrelator()Lcom/jsyn/util/SignalCorrelator;
    .locals 2

    .line 66
    const/16 v0, 0x960

    .line 67
    .local v0, "framesNeeded":I
    new-instance v1, Lcom/jsyn/util/AutoCorrelator;

    invoke-direct {v1, v0}, Lcom/jsyn/util/AutoCorrelator;-><init>(I)V

    return-object v1
.end method

.method public generate(II)V
    .locals 23
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 72
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/PitchDetector;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 73
    .local v1, "inputs":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/PitchDetector;->period:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 74
    .local v2, "periods":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/PitchDetector;->confidence:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 75
    .local v3, "confidences":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/PitchDetector;->frequency:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v4

    .line 76
    .local v4, "frequencies":[D
    iget-object v5, v0, Lcom/jsyn/unitgen/PitchDetector;->updated:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v5

    .line 78
    .local v5, "updateds":[D
    move/from16 v6, p1

    .local v6, "i":I
    :goto_0
    move/from16 v7, p2

    if-ge v6, v7, :cond_2

    .line 79
    aget-wide v8, v1, v6

    .line 80
    .local v8, "current":D
    iget-object v10, v0, Lcom/jsyn/unitgen/PitchDetector;->signalCorrelator:Lcom/jsyn/util/SignalCorrelator;

    invoke-interface {v10, v8, v9}, Lcom/jsyn/util/SignalCorrelator;->addSample(D)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 81
    iget-object v10, v0, Lcom/jsyn/unitgen/PitchDetector;->signalCorrelator:Lcom/jsyn/util/SignalCorrelator;

    invoke-interface {v10}, Lcom/jsyn/util/SignalCorrelator;->getPeriod()D

    move-result-wide v13

    const-wide v11, 0x3fb999999999999aL    # 0.1

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->max(DD)D

    move-result-wide v13

    iput-wide v13, v0, Lcom/jsyn/unitgen/PitchDetector;->lastPeriod:D

    .line 82
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/unitgen/PitchDetector;->getFrameRate()I

    move-result v10

    int-to-double v13, v10

    iget-wide v11, v0, Lcom/jsyn/unitgen/PitchDetector;->lastPeriod:D

    const-wide/16 v15, 0x0

    add-double/2addr v11, v15

    div-double/2addr v13, v11

    .line 83
    .local v13, "currentFrequency":D
    iget-object v10, v0, Lcom/jsyn/unitgen/PitchDetector;->signalCorrelator:Lcom/jsyn/util/SignalCorrelator;

    invoke-interface {v10}, Lcom/jsyn/util/SignalCorrelator;->getConfidence()D

    move-result-wide v10

    .line 84
    .local v10, "confidence":D
    const-wide v15, 0x3fb999999999999aL    # 0.1

    cmpl-double v12, v10, v15

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    if-lez v12, :cond_0

    .line 86
    const-wide v17, 0x3fc999999999999aL    # 0.2

    mul-double v17, v17, v10

    .line 88
    .local v17, "coefficient":D
    move-wide/from16 v19, v8

    .end local v8    # "current":D
    .local v19, "current":D
    iget-wide v7, v0, Lcom/jsyn/unitgen/PitchDetector;->lastFrequency:D

    sub-double v21, v15, v17

    mul-double v7, v7, v21

    mul-double v21, v13, v17

    add-double v7, v7, v21

    iput-wide v7, v0, Lcom/jsyn/unitgen/PitchDetector;->lastFrequency:D

    goto :goto_1

    .line 84
    .end local v17    # "coefficient":D
    .end local v19    # "current":D
    .restart local v8    # "current":D
    :cond_0
    move-wide/from16 v19, v8

    .line 94
    .end local v8    # "current":D
    .restart local v19    # "current":D
    :goto_1
    iput-wide v10, v0, Lcom/jsyn/unitgen/PitchDetector;->lastConfidence:D

    .line 95
    aput-wide v15, v5, v6

    .line 96
    .end local v10    # "confidence":D
    .end local v13    # "currentFrequency":D
    goto :goto_2

    .line 97
    .end local v19    # "current":D
    .restart local v8    # "current":D
    :cond_1
    move-wide/from16 v19, v8

    .end local v8    # "current":D
    .restart local v19    # "current":D
    const-wide/16 v7, 0x0

    aput-wide v7, v5, v6

    .line 99
    :goto_2
    iget-wide v7, v0, Lcom/jsyn/unitgen/PitchDetector;->lastPeriod:D

    aput-wide v7, v2, v6

    .line 100
    iget-wide v7, v0, Lcom/jsyn/unitgen/PitchDetector;->lastConfidence:D

    aput-wide v7, v3, v6

    .line 101
    iget-wide v7, v0, Lcom/jsyn/unitgen/PitchDetector;->lastFrequency:D

    aput-wide v7, v4, v6

    .line 78
    .end local v19    # "current":D
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 103
    .end local v6    # "i":I
    :cond_2
    return-void
.end method

.method public getDiffs()[F
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/jsyn/unitgen/PitchDetector;->signalCorrelator:Lcom/jsyn/util/SignalCorrelator;

    invoke-interface {v0}, Lcom/jsyn/util/SignalCorrelator;->getDiffs()[F

    move-result-object v0

    return-object v0
.end method
