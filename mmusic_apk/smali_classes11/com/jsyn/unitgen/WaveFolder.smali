.class public Lcom/jsyn/unitgen/WaveFolder;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "WaveFolder.java"


# static fields
.field private static final MAX_SCALE:D = 8.0


# instance fields
.field public amount:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 41
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 42
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amount"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/WaveFolder;->amount:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/WaveFolder;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 43
    iget-object v2, p0, Lcom/jsyn/unitgen/WaveFolder;->amount:Lcom/jsyn/ports/UnitInputPort;

    const-wide/16 v5, 0x0

    const-wide/high16 v7, 0x4020000000000000L    # 8.0

    const-wide/16 v3, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 44
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 18
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 49
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/WaveFolder;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 50
    .local v1, "inputs":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/WaveFolder;->amount:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 51
    .local v2, "scales":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/WaveFolder;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 53
    .local v3, "outputs":[D
    move/from16 v4, p1

    .local v4, "i":I
    :goto_0
    move/from16 v5, p2

    if-ge v4, v5, :cond_1

    .line 54
    aget-wide v6, v1, v4

    .line 55
    .local v6, "inputValue":D
    aget-wide v8, v2, v4

    .line 58
    .local v8, "scaleValue":D
    const-wide v10, 0x3ee4f8b588e368f1L    # 1.0E-5

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v8

    .line 59
    mul-double v10, v6, v8

    .line 64
    .local v10, "phase":D
    const-wide/high16 v12, 0x4070000000000000L    # 256.0

    add-double/2addr v12, v10

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    add-double/2addr v12, v14

    const-wide/high16 v16, 0x3fe0000000000000L    # 0.5

    mul-double v12, v12, v16

    .line 65
    .end local v10    # "phase":D
    .local v12, "phase":D
    invoke-static {v12, v13}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    sub-double/2addr v12, v10

    .line 66
    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double/2addr v10, v12

    sub-double/2addr v10, v14

    .line 69
    .end local v12    # "phase":D
    .restart local v10    # "phase":D
    invoke-static {v10, v11}, Lcom/jsyn/unitgen/SineOscillator;->fastSin(D)D

    move-result-wide v12

    .line 76
    .local v12, "folded":D
    cmpg-double v14, v8, v14

    if-gez v14, :cond_0

    .line 77
    const-wide v14, -0x3ffede04abbbd2e8L    # -2.141592653589793

    mul-double/2addr v14, v8

    const-wide v16, 0x400921fb54442d18L    # Math.PI

    add-double v14, v14, v16

    mul-double/2addr v14, v8

    div-double/2addr v12, v14

    .line 79
    :cond_0
    aput-wide v12, v3, v4

    .line 53
    .end local v6    # "inputValue":D
    .end local v8    # "scaleValue":D
    .end local v10    # "phase":D
    .end local v12    # "folded":D
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 81
    .end local v4    # "i":I
    :cond_1
    return-void
.end method
