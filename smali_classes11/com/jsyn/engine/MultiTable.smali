.class public Lcom/jsyn/engine/MultiTable;
.super Ljava/lang/Object;
.source "MultiTable.java"


# static fields
.field public static final CYCLE_SIZE:I = 0x400

.field private static final LOWEST_PHASE_INC_INV:D = 256.0

.field public static final NUM_TABLES:I = 0x8

.field private static instance:Lcom/jsyn/engine/MultiTable;


# instance fields
.field private phaseScalar:D

.field private tables:[[F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 45
    new-instance v0, Lcom/jsyn/engine/MultiTable;

    const/16 v1, 0x8

    const/16 v2, 0x400

    invoke-direct {v0, v1, v2}, Lcom/jsyn/engine/MultiTable;-><init>(II)V

    sput-object v0, Lcom/jsyn/engine/MultiTable;->instance:Lcom/jsyn/engine/MultiTable;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 23
    .param p1, "numTables"    # I
    .param p2, "cycleSize"    # I

    .line 53
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 54
    add-int/lit8 v3, v2, 0x1

    .line 57
    .local v3, "tableSize":I
    const/4 v4, 0x2

    new-array v4, v4, [I

    const/4 v5, 0x1

    aput v3, v4, v5

    const/4 v6, 0x0

    aput v1, v4, v6

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[F

    iput-object v4, v0, Lcom/jsyn/engine/MultiTable;->tables:[[F

    .line 59
    iget-object v4, v0, Lcom/jsyn/engine/MultiTable;->tables:[[F

    aget-object v4, v4, v6

    .line 61
    .local v4, "sineTable":[F
    int-to-double v6, v2

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v8

    double-to-float v6, v6

    float-to-double v6, v6

    iput-wide v6, v0, Lcom/jsyn/engine/MultiTable;->phaseScalar:D

    .line 64
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_0
    const-wide v7, 0x400921fb54442d18L    # Math.PI

    if-ge v6, v3, :cond_0

    .line 65
    int-to-double v9, v6

    int-to-double v11, v2

    div-double/2addr v9, v11

    mul-double/2addr v9, v7

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    mul-double/2addr v9, v11

    sub-double/2addr v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    aput v7, v4, v6

    .line 64
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 73
    .end local v6    # "j":I
    :cond_0
    const/4 v6, 0x1

    .local v6, "i":I
    :goto_1
    if-ge v6, v1, :cond_4

    .line 76
    iget-object v9, v0, Lcom/jsyn/engine/MultiTable;->tables:[[F

    aget-object v9, v9, v6

    .line 79
    .local v9, "table":[F
    shl-int v10, v5, v6

    .line 80
    .local v10, "numPartials":I
    mul-int/lit8 v11, v10, 0x2

    int-to-double v11, v11

    div-double v11, v7, v11

    .line 81
    .local v11, "kGibbs":D
    const/4 v13, 0x0

    .local v13, "k":I
    :goto_2
    if-ge v13, v10, :cond_3

    .line 83
    const/4 v14, 0x0

    .line 84
    .local v14, "sineIndex":I
    add-int/lit8 v15, v13, 0x1

    .line 85
    .local v15, "partial":I
    int-to-double v7, v13

    mul-double/2addr v7, v11

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    .line 87
    .local v7, "cGibbs":D
    mul-double v16, v7, v7

    move/from16 v18, v6

    .end local v6    # "i":I
    .local v18, "i":I
    int-to-double v5, v15

    div-double v5, v16, v5

    .line 89
    .local v5, "ampl":D
    const/16 v16, 0x0

    move-wide/from16 v21, v7

    move/from16 v7, v16

    move-wide/from16 v16, v21

    .local v7, "j":I
    .local v16, "cGibbs":D
    :goto_3
    if-ge v7, v3, :cond_2

    .line 90
    aget v8, v9, v7

    move/from16 v19, v3

    .end local v3    # "tableSize":I
    .local v19, "tableSize":I
    double-to-float v3, v5

    aget v20, v4, v14

    mul-float v3, v3, v20

    add-float/2addr v8, v3

    aput v8, v9, v7

    .line 91
    add-int/2addr v14, v15

    .line 93
    if-lt v14, v2, :cond_1

    .line 94
    sub-int/2addr v14, v2

    .line 89
    :cond_1
    add-int/lit8 v7, v7, 0x1

    move/from16 v3, v19

    goto :goto_3

    .end local v19    # "tableSize":I
    .restart local v3    # "tableSize":I
    :cond_2
    move/from16 v19, v3

    .line 81
    .end local v3    # "tableSize":I
    .end local v5    # "ampl":D
    .end local v7    # "j":I
    .end local v14    # "sineIndex":I
    .end local v15    # "partial":I
    .end local v16    # "cGibbs":D
    .restart local v19    # "tableSize":I
    add-int/lit8 v13, v13, 0x1

    move/from16 v6, v18

    const/4 v5, 0x1

    const-wide v7, 0x400921fb54442d18L    # Math.PI

    goto :goto_2

    .end local v18    # "i":I
    .end local v19    # "tableSize":I
    .restart local v3    # "tableSize":I
    .restart local v6    # "i":I
    :cond_3
    move/from16 v19, v3

    move/from16 v18, v6

    .line 73
    .end local v3    # "tableSize":I
    .end local v6    # "i":I
    .end local v9    # "table":[F
    .end local v10    # "numPartials":I
    .end local v11    # "kGibbs":D
    .end local v13    # "k":I
    .restart local v18    # "i":I
    .restart local v19    # "tableSize":I
    add-int/lit8 v6, v18, 0x1

    const/4 v5, 0x1

    const-wide v7, 0x400921fb54442d18L    # Math.PI

    .end local v18    # "i":I
    .restart local v6    # "i":I
    goto :goto_1

    .end local v19    # "tableSize":I
    .restart local v3    # "tableSize":I
    :cond_4
    move/from16 v19, v3

    move/from16 v18, v6

    .line 101
    .end local v3    # "tableSize":I
    .end local v6    # "i":I
    .restart local v19    # "tableSize":I
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_4
    if-ge v3, v1, :cond_5

    .line 102
    iget-object v5, v0, Lcom/jsyn/engine/MultiTable;->tables:[[F

    aget-object v5, v5, v3

    invoke-static {v5}, Lcom/jsyn/engine/MultiTable;->normalizeArray([F)F

    .line 101
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 104
    .end local v3    # "i":I
    :cond_5
    return-void
.end method

.method public static getInstance()Lcom/jsyn/engine/MultiTable;
    .locals 1

    .line 227
    sget-object v0, Lcom/jsyn/engine/MultiTable;->instance:Lcom/jsyn/engine/MultiTable;

    return-object v0
.end method

.method public static normalizeArray([F)F
    .locals 4
    .param p0, "fdata"    # [F

    .line 112
    const/4 v0, 0x0

    .line 113
    .local v0, "max":F
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 114
    aget v2, p0, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 115
    .local v2, "val":F
    cmpl-float v3, v2, v0

    if-lez v3, :cond_0

    .line 116
    move v0, v2

    .line 113
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 118
    .end local v2    # "val":F
    :cond_1
    const v2, 0x33d6bf95    # 1.0E-7f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_2

    .line 119
    const v0, 0x33d6bf95    # 1.0E-7f

    .line 121
    :cond_2
    const/high16 v2, 0x3f800000    # 1.0f

    div-float/2addr v2, v0

    .line 122
    .local v2, "gain":F
    const/4 v1, 0x0

    :goto_1
    array-length v3, p0

    if-ge v1, v3, :cond_3

    .line 123
    aget v3, p0, v1

    mul-float/2addr v3, v2

    aput v3, p0, v1

    .line 122
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 124
    :cond_3
    return v2
.end method


# virtual methods
.method public calculateSawtooth(DDD)D
    .locals 22
    .param p1, "currentPhase"    # D
    .param p3, "positivePhaseIncrement"    # D
    .param p5, "flevel"    # D

    .line 145
    move-object/from16 v0, p0

    move-wide/from16 v1, p5

    iget-wide v3, v0, Lcom/jsyn/engine/MultiTable;->phaseScalar:D

    mul-double v3, v3, p1

    iget-wide v5, v0, Lcom/jsyn/engine/MultiTable;->phaseScalar:D

    add-double/2addr v3, v5

    .line 147
    .local v3, "findex":D
    double-to-int v5, v3

    .line 148
    .local v5, "sampleIndex":I
    int-to-double v6, v5

    sub-double v6, v3, v6

    .line 149
    .local v6, "horizontalFraction":D
    double-to-int v8, v1

    .line 151
    .local v8, "tableIndex":I
    const/4 v9, 0x6

    if-le v8, v9, :cond_0

    .line 156
    const-wide/high16 v9, 0x4070000000000000L    # 256.0

    mul-double v9, v9, p3

    .line 157
    .local v9, "fraction":D
    iget-object v11, v0, Lcom/jsyn/engine/MultiTable;->tables:[[F

    const/4 v12, 0x7

    aget-object v11, v11, v12

    .line 160
    .local v11, "tableBase":[F
    aget v12, v11, v5

    float-to-double v12, v12

    .line 161
    .local v12, "sam1":D
    add-int/lit8 v14, v5, 0x1

    aget v14, v11, v14

    float-to-double v14, v14

    .line 163
    .local v14, "sam2":D
    sub-double v16, v14, v12

    mul-double v16, v16, v6

    add-double v16, v12, v16

    .line 167
    .local v16, "loSam":D
    sub-double v18, v16, p1

    mul-double v18, v18, v9

    add-double v9, p1, v18

    .line 168
    .local v9, "val":D
    goto :goto_0

    .line 170
    .end local v9    # "val":D
    .end local v11    # "tableBase":[F
    .end local v12    # "sam1":D
    .end local v14    # "sam2":D
    .end local v16    # "loSam":D
    :cond_0
    int-to-double v9, v8

    sub-double v9, v1, v9

    .line 172
    .local v9, "verticalFraction":D
    if-gez v8, :cond_2

    .line 173
    const/4 v11, -0x1

    if-ge v8, v11, :cond_1

    .line 175
    const-wide/16 v11, 0x0

    move-wide v9, v11

    .local v11, "val":D
    goto :goto_0

    .line 180
    .end local v11    # "val":D
    :cond_1
    iget-object v11, v0, Lcom/jsyn/engine/MultiTable;->tables:[[F

    const/4 v12, 0x0

    aget-object v11, v11, v12

    .line 183
    .local v11, "tableBase":[F
    aget v12, v11, v5

    float-to-double v12, v12

    .line 184
    .restart local v12    # "sam1":D
    add-int/lit8 v14, v5, 0x1

    aget v14, v11, v14

    float-to-double v14, v14

    .line 187
    .restart local v14    # "sam2":D
    sub-double v16, v14, v12

    mul-double v16, v16, v6

    add-double v16, v12, v16

    .line 190
    .local v16, "hiSam":D
    mul-double v18, v9, v16

    move-wide/from16 v9, v18

    .local v18, "val":D
    goto :goto_0

    .line 196
    .end local v11    # "tableBase":[F
    .end local v12    # "sam1":D
    .end local v14    # "sam2":D
    .end local v16    # "hiSam":D
    .end local v18    # "val":D
    :cond_2
    iget-object v11, v0, Lcom/jsyn/engine/MultiTable;->tables:[[F

    add-int/lit8 v12, v8, 0x1

    aget-object v11, v11, v12

    .line 199
    .restart local v11    # "tableBase":[F
    aget v12, v11, v5

    float-to-double v12, v12

    .line 200
    .restart local v12    # "sam1":D
    add-int/lit8 v14, v5, 0x1

    aget v14, v11, v14

    float-to-double v14, v14

    .line 203
    .restart local v14    # "sam2":D
    sub-double v16, v14, v12

    mul-double v16, v16, v6

    add-double v16, v12, v16

    .line 206
    .restart local v16    # "hiSam":D
    iget-object v1, v0, Lcom/jsyn/engine/MultiTable;->tables:[[F

    aget-object v1, v1, v8

    .line 207
    .end local v11    # "tableBase":[F
    .local v1, "tableBase":[F
    aget v2, v1, v5

    float-to-double v11, v2

    .line 208
    .end local v12    # "sam1":D
    .local v11, "sam1":D
    add-int/lit8 v2, v5, 0x1

    aget v2, v1, v2

    float-to-double v13, v2

    .line 211
    .end local v14    # "sam2":D
    .local v13, "sam2":D
    sub-double v18, v13, v11

    mul-double v18, v18, v6

    add-double v18, v11, v18

    .line 213
    .local v18, "loSam":D
    sub-double v20, v16, v18

    mul-double v20, v20, v9

    add-double v20, v18, v20

    move-wide/from16 v9, v20

    .line 216
    .end local v1    # "tableBase":[F
    .end local v11    # "sam1":D
    .end local v13    # "sam2":D
    .end local v16    # "hiSam":D
    .end local v18    # "loSam":D
    .local v9, "val":D
    :goto_0
    return-wide v9
.end method

.method public convertPhaseIncrementToLevel(D)D
    .locals 4
    .param p1, "positivePhaseIncrement"    # D

    .line 220
    const-wide v0, 0x39b4484bfeebc2a0L    # 1.0E-30

    cmpg-double v0, p1, v0

    if-gez v0, :cond_0

    .line 221
    const-wide p1, 0x39b4484bfeebc2a0L    # 1.0E-30

    .line 223
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    sub-double/2addr v2, v0

    return-wide v2
.end method
