.class public Lcom/jsyn/unitgen/PhaseShifter;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "PhaseShifter.java"


# instance fields
.field public depth:Lcom/jsyn/ports/UnitInputPort;

.field public feedback:Lcom/jsyn/ports/UnitInputPort;

.field public offset:Lcom/jsyn/ports/UnitInputPort;

.field private xs:[D

.field private ys:[D

.field private zm1:D


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/jsyn/unitgen/PhaseShifter;-><init>(I)V

    .line 49
    return-void
.end method

.method public constructor <init>(I)V
    .locals 4
    .param p1, "numStages"    # I

    .line 51
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 52
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Offset"

    const-wide v2, 0x3fb999999999999aL    # 0.1

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PhaseShifter;->offset:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PhaseShifter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 53
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Feedback"

    const-wide v2, 0x3fe6666666666666L    # 0.7

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PhaseShifter;->feedback:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PhaseShifter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 54
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Depth"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PhaseShifter;->depth:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PhaseShifter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 56
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/unitgen/PhaseShifter;->xs:[D

    .line 57
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/unitgen/PhaseShifter;->ys:[D

    .line 58
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 21
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 62
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/PhaseShifter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 63
    .local v1, "inputs":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/PhaseShifter;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 64
    .local v2, "outputs":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/PhaseShifter;->feedback:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v3

    .line 65
    .local v3, "feedbacks":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/PhaseShifter;->depth:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v4

    .line 66
    .local v4, "depths":[D
    iget-object v5, v0, Lcom/jsyn/unitgen/PhaseShifter;->offset:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v5

    .line 69
    .local v5, "offsets":[D
    move/from16 v6, p1

    .local v6, "i":I
    :goto_0
    move/from16 v7, p2

    if-ge v6, v7, :cond_2

    .line 71
    aget-wide v8, v5, v6

    .line 74
    .local v8, "currentOffset":D
    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    mul-double v12, v8, v8

    sub-double/2addr v10, v12

    .line 75
    .local v10, "gain":D
    const-wide/high16 v12, -0x4010000000000000L    # -1.0

    cmpg-double v12, v10, v12

    if-gez v12, :cond_0

    .line 76
    const-wide/high16 v10, -0x4010000000000000L    # -1.0

    .line 79
    :cond_0
    aget-wide v12, v1, v6

    iget-wide v14, v0, Lcom/jsyn/unitgen/PhaseShifter;->zm1:D

    aget-wide v16, v3, v6

    mul-double v14, v14, v16

    add-double/2addr v12, v14

    .line 81
    .local v12, "x":D
    const/4 v14, 0x0

    .local v14, "stage":I
    :goto_1
    iget-object v15, v0, Lcom/jsyn/unitgen/PhaseShifter;->xs:[D

    array-length v15, v15

    if-ge v14, v15, :cond_1

    .line 82
    iget-object v15, v0, Lcom/jsyn/unitgen/PhaseShifter;->ys:[D

    move-object/from16 v16, v3

    .end local v3    # "feedbacks":[D
    .local v16, "feedbacks":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/PhaseShifter;->ys:[D

    aget-wide v17, v3, v14

    sub-double v17, v17, v12

    mul-double v17, v17, v10

    iget-object v3, v0, Lcom/jsyn/unitgen/PhaseShifter;->xs:[D

    aget-wide v19, v3, v14

    add-double v17, v17, v19

    aput-wide v17, v15, v14

    .line 83
    .local v17, "temp":D
    iget-object v3, v0, Lcom/jsyn/unitgen/PhaseShifter;->xs:[D

    aput-wide v12, v3, v14

    .line 84
    move-wide/from16 v12, v17

    .line 81
    .end local v17    # "temp":D
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v3, v16

    goto :goto_1

    .end local v16    # "feedbacks":[D
    .restart local v3    # "feedbacks":[D
    :cond_1
    move-object/from16 v16, v3

    .line 86
    .end local v3    # "feedbacks":[D
    .end local v14    # "stage":I
    .restart local v16    # "feedbacks":[D
    iput-wide v12, v0, Lcom/jsyn/unitgen/PhaseShifter;->zm1:D

    .line 87
    aget-wide v14, v1, v6

    aget-wide v17, v4, v6

    mul-double v17, v17, v12

    add-double v14, v14, v17

    aput-wide v14, v2, v6

    .line 69
    .end local v8    # "currentOffset":D
    .end local v12    # "x":D
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 89
    .end local v6    # "i":I
    .end local v10    # "gain":D
    .end local v16    # "feedbacks":[D
    .restart local v3    # "feedbacks":[D
    :cond_2
    return-void
.end method
