.class public Lcom/jsyn/unitgen/PowerOfTwo;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "PowerOfTwo.java"


# static fields
.field private static final NUM_VALUES:I = 0x800

.field private static table:[D


# instance fields
.field public input:Lcom/jsyn/ports/UnitInputPort;

.field private lastInput:D

.field private lastOutput:D

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 50
    const/16 v0, 0x802

    new-array v0, v0, [D

    sput-object v0, Lcom/jsyn/unitgen/PowerOfTwo;->table:[D

    .line 52
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v1, Lcom/jsyn/unitgen/PowerOfTwo;->table:[D

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 53
    int-to-double v1, v0

    const-wide/high16 v3, 0x40a0000000000000L    # 2048.0

    div-double/2addr v1, v3

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    .line 54
    .local v1, "value":D
    sget-object v3, Lcom/jsyn/unitgen/PowerOfTwo;->table:[D

    aput-wide v1, v3, v0

    .line 52
    .end local v1    # "value":D
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 56
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public constructor <init>()V
    .locals 9

    .line 58
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 43
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/PowerOfTwo;->lastInput:D

    .line 44
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/PowerOfTwo;->lastOutput:D

    .line 59
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PowerOfTwo;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PowerOfTwo;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 60
    iget-object v2, p0, Lcom/jsyn/unitgen/PowerOfTwo;->input:Lcom/jsyn/ports/UnitInputPort;

    const-wide/16 v5, 0x0

    const-wide/high16 v7, 0x4020000000000000L    # 8.0

    const-wide/high16 v3, -0x3fe0000000000000L    # -8.0

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 61
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PowerOfTwo;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PowerOfTwo;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 62
    return-void
.end method


# virtual methods
.method public adjustInput(D)D
    .locals 0
    .param p1, "in"    # D

    .line 102
    return-wide p1
.end method

.method public adjustOutput(D)D
    .locals 0
    .param p1, "out"    # D

    .line 106
    return-wide p1
.end method

.method public generate(II)V
    .locals 25
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 66
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/PowerOfTwo;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 67
    .local v1, "inputs":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/PowerOfTwo;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 69
    .local v2, "outputs":[D
    move/from16 v3, p1

    .local v3, "i":I
    :goto_0
    move/from16 v4, p2

    if-ge v3, v4, :cond_3

    .line 70
    aget-wide v5, v1, v3

    .line 72
    .local v5, "in":D
    iget-wide v7, v0, Lcom/jsyn/unitgen/PowerOfTwo;->lastInput:D

    cmpl-double v7, v5, v7

    if-nez v7, :cond_0

    .line 73
    iget-wide v7, v0, Lcom/jsyn/unitgen/PowerOfTwo;->lastOutput:D

    aput-wide v7, v2, v3

    goto :goto_3

    .line 75
    :cond_0
    iput-wide v5, v0, Lcom/jsyn/unitgen/PowerOfTwo;->lastInput:D

    .line 76
    invoke-virtual {v0, v5, v6}, Lcom/jsyn/unitgen/PowerOfTwo;->adjustInput(D)D

    move-result-wide v7

    .line 77
    .local v7, "adjustedInput":D
    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-int v9, v9

    .line 78
    .local v9, "octave":I
    int-to-double v10, v9

    sub-double v10, v7, v10

    .line 80
    .local v10, "normal":D
    const-wide/high16 v12, 0x40a0000000000000L    # 2048.0

    mul-double/2addr v12, v10

    .line 81
    .local v12, "findex":D
    double-to-int v14, v12

    .line 82
    .local v14, "index":I
    move-wide v15, v5

    .end local v5    # "in":D
    .local v15, "in":D
    int-to-double v4, v14

    sub-double v4, v12, v4

    .line 83
    .local v4, "fraction":D
    sget-object v6, Lcom/jsyn/unitgen/PowerOfTwo;->table:[D

    aget-wide v17, v6, v14

    sget-object v6, Lcom/jsyn/unitgen/PowerOfTwo;->table:[D

    add-int/lit8 v19, v14, 0x1

    aget-wide v19, v6, v19

    sget-object v6, Lcom/jsyn/unitgen/PowerOfTwo;->table:[D

    aget-wide v21, v6, v14

    sub-double v19, v19, v21

    mul-double v19, v19, v4

    add-double v17, v17, v19

    .line 86
    .local v17, "value":D
    :goto_1
    if-lez v9, :cond_1

    .line 87
    add-int/lit8 v9, v9, -0x1

    .line 88
    const-wide/high16 v19, 0x4000000000000000L    # 2.0

    mul-double v17, v17, v19

    goto :goto_1

    .line 86
    :cond_1
    move-wide/from16 v23, v4

    move-wide/from16 v4, v17

    move-wide/from16 v17, v23

    .line 90
    .local v4, "value":D
    .local v17, "fraction":D
    :goto_2
    if-gez v9, :cond_2

    .line 91
    add-int/lit8 v9, v9, 0x1

    .line 92
    const-wide/high16 v19, 0x3fe0000000000000L    # 0.5

    mul-double v4, v4, v19

    goto :goto_2

    .line 94
    :cond_2
    move-wide/from16 v19, v7

    .end local v7    # "adjustedInput":D
    .local v19, "adjustedInput":D
    invoke-virtual {v0, v4, v5}, Lcom/jsyn/unitgen/PowerOfTwo;->adjustOutput(D)D

    move-result-wide v6

    .line 95
    .local v6, "adjustedOutput":D
    aput-wide v6, v2, v3

    .line 96
    iput-wide v6, v0, Lcom/jsyn/unitgen/PowerOfTwo;->lastOutput:D

    .line 69
    .end local v4    # "value":D
    .end local v6    # "adjustedOutput":D
    .end local v9    # "octave":I
    .end local v10    # "normal":D
    .end local v12    # "findex":D
    .end local v14    # "index":I
    .end local v15    # "in":D
    .end local v17    # "fraction":D
    .end local v19    # "adjustedInput":D
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 99
    .end local v3    # "i":I
    :cond_3
    return-void
.end method
