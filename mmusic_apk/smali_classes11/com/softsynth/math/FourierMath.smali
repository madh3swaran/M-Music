.class public Lcom/softsynth/math/FourierMath;
.super Ljava/lang/Object;
.source "FourierMath.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/softsynth/math/FourierMath$BitReverseTable;,
        Lcom/softsynth/math/FourierMath$FloatSineTable;,
        Lcom/softsynth/math/FourierMath$DoubleSineTable;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final MAX_SIZE_LOG_2:I = 0x10

.field static floatSineTables:[Lcom/softsynth/math/FourierMath$FloatSineTable;

.field static reverseTables:[Lcom/softsynth/math/FourierMath$BitReverseTable;

.field static sineTables:[Lcom/softsynth/math/FourierMath$DoubleSineTable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 20
    nop

    .line 22
    const/16 v0, 0x10

    new-array v1, v0, [Lcom/softsynth/math/FourierMath$BitReverseTable;

    sput-object v1, Lcom/softsynth/math/FourierMath;->reverseTables:[Lcom/softsynth/math/FourierMath$BitReverseTable;

    .line 23
    new-array v1, v0, [Lcom/softsynth/math/FourierMath$DoubleSineTable;

    sput-object v1, Lcom/softsynth/math/FourierMath;->sineTables:[Lcom/softsynth/math/FourierMath$DoubleSineTable;

    .line 24
    new-array v0, v0, [Lcom/softsynth/math/FourierMath$FloatSineTable;

    sput-object v0, Lcom/softsynth/math/FourierMath;->floatSineTables:[Lcom/softsynth/math/FourierMath$FloatSineTable;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calculateMagnitudes([D[D[D)V
    .locals 7
    .param p0, "ar"    # [D
    .param p1, "ai"    # [D
    .param p2, "magnitudes"    # [D

    .line 107
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_0

    .line 108
    aget-wide v1, p0, v0

    aget-wide v3, p0, v0

    mul-double/2addr v1, v3

    aget-wide v3, p1, v0

    aget-wide v5, p1, v0

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    aput-wide v1, p2, v0

    .line 107
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 110
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public static calculateMagnitudes([F[F[F)V
    .locals 4
    .param p0, "ar"    # [F
    .param p1, "ai"    # [F
    .param p2, "magnitudes"    # [F

    .line 120
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_0

    .line 121
    aget v1, p0, v0

    aget v2, p0, v0

    mul-float/2addr v1, v2

    aget v2, p1, v0

    aget v3, p1, v0

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, p2, v0

    .line 120
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 123
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public static fft(I[D[D)V
    .locals 1
    .param p0, "n"    # I
    .param p1, "ar"    # [D
    .param p2, "ai"    # [D

    .line 241
    const/4 v0, 0x1

    invoke-static {v0, p0, p1, p2}, Lcom/softsynth/math/FourierMath;->transform(II[D[D)V

    .line 242
    return-void
.end method

.method private static getDoubleSineTable(I)[D
    .locals 2
    .param p0, "n"    # I

    .line 39
    sget-object v0, Lcom/softsynth/math/FourierMath;->sineTables:[Lcom/softsynth/math/FourierMath$DoubleSineTable;

    aget-object v0, v0, p0

    .line 40
    .local v0, "sineTable":Lcom/softsynth/math/FourierMath$DoubleSineTable;
    if-nez v0, :cond_0

    .line 41
    new-instance v1, Lcom/softsynth/math/FourierMath$DoubleSineTable;

    invoke-direct {v1, p0}, Lcom/softsynth/math/FourierMath$DoubleSineTable;-><init>(I)V

    move-object v0, v1

    .line 42
    sget-object v1, Lcom/softsynth/math/FourierMath;->sineTables:[Lcom/softsynth/math/FourierMath$DoubleSineTable;

    aput-object v0, v1, p0

    .line 44
    :cond_0
    iget-object v1, v0, Lcom/softsynth/math/FourierMath$DoubleSineTable;->sineValues:[D

    return-object v1
.end method

.method private static getFloatSineTable(I)[F
    .locals 2
    .param p0, "n"    # I

    .line 60
    sget-object v0, Lcom/softsynth/math/FourierMath;->floatSineTables:[Lcom/softsynth/math/FourierMath$FloatSineTable;

    aget-object v0, v0, p0

    .line 61
    .local v0, "sineTable":Lcom/softsynth/math/FourierMath$FloatSineTable;
    if-nez v0, :cond_0

    .line 62
    new-instance v1, Lcom/softsynth/math/FourierMath$FloatSineTable;

    invoke-direct {v1, p0}, Lcom/softsynth/math/FourierMath$FloatSineTable;-><init>(I)V

    move-object v0, v1

    .line 63
    sget-object v1, Lcom/softsynth/math/FourierMath;->floatSineTables:[Lcom/softsynth/math/FourierMath$FloatSineTable;

    aput-object v0, v1, p0

    .line 65
    :cond_0
    iget-object v1, v0, Lcom/softsynth/math/FourierMath$FloatSineTable;->sineValues:[F

    return-object v1
.end method

.method private static getReverseTable(I)[I
    .locals 2
    .param p0, "n"    # I

    .line 91
    sget-object v0, Lcom/softsynth/math/FourierMath;->reverseTables:[Lcom/softsynth/math/FourierMath$BitReverseTable;

    aget-object v0, v0, p0

    .line 92
    .local v0, "reverseTable":Lcom/softsynth/math/FourierMath$BitReverseTable;
    if-nez v0, :cond_0

    .line 93
    new-instance v1, Lcom/softsynth/math/FourierMath$BitReverseTable;

    invoke-direct {v1, p0}, Lcom/softsynth/math/FourierMath$BitReverseTable;-><init>(I)V

    move-object v0, v1

    .line 94
    sget-object v1, Lcom/softsynth/math/FourierMath;->reverseTables:[Lcom/softsynth/math/FourierMath$BitReverseTable;

    aput-object v0, v1, p0

    .line 96
    :cond_0
    iget-object v1, v0, Lcom/softsynth/math/FourierMath$BitReverseTable;->reversedBits:[I

    return-object v1
.end method

.method public static ifft(I[D[D)V
    .locals 1
    .param p0, "n"    # I
    .param p1, "ar"    # [D
    .param p2, "ai"    # [D

    .line 252
    const/4 v0, -0x1

    invoke-static {v0, p0, p1, p2}, Lcom/softsynth/math/FourierMath;->transform(II[D[D)V

    .line 253
    return-void
.end method

.method public static numBits(I)I
    .locals 1
    .param p0, "powerOf2"    # I

    .line 227
    add-int/lit8 v0, p0, -0x1

    and-int/2addr v0, p0

    if-nez v0, :cond_1

    .line 228
    const/4 v0, -0x1

    .local v0, "i":I
    :goto_0
    if-lez p0, :cond_0

    shr-int/lit8 p0, p0, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 230
    :cond_0
    return v0

    .line 227
    .end local v0    # "i":I
    :cond_1
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public static transform(II[D[D)V
    .locals 26
    .param p0, "sign"    # I
    .param p1, "n"    # I
    .param p2, "ar"    # [D
    .param p3, "ai"    # [D

    .line 126
    move/from16 v0, p1

    if-lez p0, :cond_0

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    int-to-double v3, v0

    div-double/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    .line 128
    .local v1, "scale":D
    :goto_0
    invoke-static/range {p1 .. p1}, Lcom/softsynth/math/FourierMath;->numBits(I)I

    move-result v3

    .line 129
    .local v3, "numBits":I
    invoke-static {v3}, Lcom/softsynth/math/FourierMath;->getReverseTable(I)[I

    move-result-object v4

    .line 130
    .local v4, "reverseTable":[I
    invoke-static {v3}, Lcom/softsynth/math/FourierMath;->getDoubleSineTable(I)[D

    move-result-object v5

    .line 131
    .local v5, "sineTable":[D
    add-int/lit8 v6, v0, -0x1

    .line 132
    .local v6, "mask":I
    div-int/lit8 v7, v0, 0x4

    .line 135
    .local v7, "cosineOffset":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    if-ge v8, v0, :cond_2

    .line 136
    aget v9, v4, v8

    .line 137
    .local v9, "j":I
    if-lt v9, v8, :cond_1

    .line 138
    aget-wide v10, p2, v9

    mul-double/2addr v10, v1

    .line 139
    .local v10, "tempr":D
    aget-wide v12, p3, v9

    mul-double/2addr v12, v1

    .line 140
    .local v12, "tempi":D
    aget-wide v14, p2, v8

    mul-double/2addr v14, v1

    aput-wide v14, p2, v9

    .line 141
    aget-wide v14, p3, v8

    mul-double/2addr v14, v1

    aput-wide v14, p3, v9

    .line 142
    aput-wide v10, p2, v8

    .line 143
    aput-wide v12, p3, v8

    .line 135
    .end local v10    # "tempr":D
    .end local v12    # "tempi":D
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 148
    .end local v9    # "j":I
    :cond_2
    mul-int v9, p0, v0

    .line 149
    .local v9, "numerator":I
    const/4 v10, 0x1

    .local v10, "mmax":I
    mul-int/lit8 v11, v10, 0x2

    .local v11, "stride":I
    :goto_2
    if-ge v10, v0, :cond_5

    .line 150
    const/4 v12, 0x0

    .line 151
    .local v12, "phase":I
    mul-int/lit8 v13, v10, 0x2

    div-int v13, v9, v13

    .line 152
    .local v13, "phaseIncrement":I
    const/4 v14, 0x0

    .local v14, "m":I
    :goto_3
    if-ge v14, v10, :cond_4

    .line 153
    add-int v15, v12, v7

    and-int/2addr v15, v6

    aget-wide v15, v5, v15

    .line 154
    .local v15, "wr":D
    aget-wide v17, v5, v12

    .line 156
    .local v17, "wi":D
    move v8, v14

    :goto_4
    if-ge v8, v0, :cond_3

    .line 157
    add-int v19, v8, v10

    .line 158
    .local v19, "j":I
    aget-wide v20, p2, v19

    mul-double v20, v20, v15

    aget-wide v22, p3, v19

    mul-double v22, v22, v17

    sub-double v20, v20, v22

    .line 159
    .local v20, "tr":D
    aget-wide v22, p3, v19

    mul-double v22, v22, v15

    aget-wide v24, p2, v19

    mul-double v24, v24, v17

    add-double v22, v22, v24

    .line 160
    .local v22, "ti":D
    aget-wide v24, p2, v8

    sub-double v24, v24, v20

    aput-wide v24, p2, v19

    .line 161
    aget-wide v24, p3, v8

    sub-double v24, v24, v22

    aput-wide v24, p3, v19

    .line 162
    aget-wide v24, p2, v8

    add-double v24, v24, v20

    aput-wide v24, p2, v8

    .line 163
    aget-wide v24, p3, v8

    add-double v24, v24, v22

    aput-wide v24, p3, v8

    .line 156
    .end local v20    # "tr":D
    .end local v22    # "ti":D
    add-int/2addr v8, v11

    goto :goto_4

    .line 166
    .end local v19    # "j":I
    :cond_3
    add-int v19, v12, v13

    and-int v12, v19, v6

    .line 152
    .end local v15    # "wr":D
    .end local v17    # "wi":D
    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    .line 168
    .end local v14    # "m":I
    :cond_4
    move v10, v11

    .line 149
    .end local v12    # "phase":I
    .end local v13    # "phaseIncrement":I
    mul-int/lit8 v11, v10, 0x2

    goto :goto_2

    .line 170
    :cond_5
    return-void
.end method

.method public static transform(II[F[F)V
    .locals 20
    .param p0, "sign"    # I
    .param p1, "n"    # I
    .param p2, "ar"    # [F
    .param p3, "ai"    # [F

    .line 173
    move/from16 v0, p1

    if-lez p0, :cond_0

    const/high16 v1, 0x40000000    # 2.0f

    int-to-float v2, v0

    div-float/2addr v1, v2

    goto :goto_0

    :cond_0
    const/high16 v1, 0x3f000000    # 0.5f

    .line 175
    .local v1, "scale":F
    :goto_0
    invoke-static/range {p1 .. p1}, Lcom/softsynth/math/FourierMath;->numBits(I)I

    move-result v2

    .line 176
    .local v2, "numBits":I
    invoke-static {v2}, Lcom/softsynth/math/FourierMath;->getReverseTable(I)[I

    move-result-object v3

    .line 177
    .local v3, "reverseTable":[I
    invoke-static {v2}, Lcom/softsynth/math/FourierMath;->getFloatSineTable(I)[F

    move-result-object v4

    .line 178
    .local v4, "sineTable":[F
    add-int/lit8 v5, v0, -0x1

    .line 179
    .local v5, "mask":I
    div-int/lit8 v6, v0, 0x4

    .line 182
    .local v6, "cosineOffset":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    if-ge v7, v0, :cond_2

    .line 183
    aget v8, v3, v7

    .line 184
    .local v8, "j":I
    if-lt v8, v7, :cond_1

    .line 185
    aget v9, p2, v8

    mul-float/2addr v9, v1

    .line 186
    .local v9, "tempr":F
    aget v10, p3, v8

    mul-float/2addr v10, v1

    .line 187
    .local v10, "tempi":F
    aget v11, p2, v7

    mul-float/2addr v11, v1

    aput v11, p2, v8

    .line 188
    aget v11, p3, v7

    mul-float/2addr v11, v1

    aput v11, p3, v8

    .line 189
    aput v9, p2, v7

    .line 190
    aput v10, p3, v7

    .line 182
    .end local v9    # "tempr":F
    .end local v10    # "tempi":F
    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 195
    .end local v8    # "j":I
    :cond_2
    mul-int v8, p0, v0

    .line 196
    .local v8, "numerator":I
    const/4 v9, 0x1

    .local v9, "mmax":I
    mul-int/lit8 v10, v9, 0x2

    .local v10, "stride":I
    :goto_2
    if-ge v9, v0, :cond_5

    .line 197
    const/4 v11, 0x0

    .line 198
    .local v11, "phase":I
    mul-int/lit8 v12, v9, 0x2

    div-int v12, v8, v12

    .line 199
    .local v12, "phaseIncrement":I
    const/4 v13, 0x0

    .local v13, "m":I
    :goto_3
    if-ge v13, v9, :cond_4

    .line 200
    add-int v14, v11, v6

    and-int/2addr v14, v5

    aget v14, v4, v14

    .line 201
    .local v14, "wr":F
    aget v15, v4, v11

    .line 203
    .local v15, "wi":F
    move v7, v13

    :goto_4
    if-ge v7, v0, :cond_3

    .line 204
    add-int v16, v7, v9

    .line 205
    .local v16, "j":I
    aget v17, p2, v16

    mul-float v17, v17, v14

    aget v18, p3, v16

    mul-float v18, v18, v15

    sub-float v17, v17, v18

    .line 206
    .local v17, "tr":F
    aget v18, p3, v16

    mul-float v18, v18, v14

    aget v19, p2, v16

    mul-float v19, v19, v15

    add-float v18, v18, v19

    .line 207
    .local v18, "ti":F
    aget v19, p2, v7

    sub-float v19, v19, v17

    aput v19, p2, v16

    .line 208
    aget v19, p3, v7

    sub-float v19, v19, v18

    aput v19, p3, v16

    .line 209
    aget v19, p2, v7

    add-float v19, v19, v17

    aput v19, p2, v7

    .line 210
    aget v19, p3, v7

    add-float v19, v19, v18

    aput v19, p3, v7

    .line 203
    .end local v17    # "tr":F
    .end local v18    # "ti":F
    add-int/2addr v7, v10

    goto :goto_4

    .line 213
    .end local v16    # "j":I
    :cond_3
    add-int v16, v11, v12

    and-int v11, v16, v5

    .line 199
    .end local v14    # "wr":F
    .end local v15    # "wi":F
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 215
    .end local v13    # "m":I
    :cond_4
    move v9, v10

    .line 196
    .end local v11    # "phase":I
    .end local v12    # "phaseIncrement":I
    mul-int/lit8 v10, v9, 0x2

    goto :goto_2

    .line 217
    :cond_5
    return-void
.end method
