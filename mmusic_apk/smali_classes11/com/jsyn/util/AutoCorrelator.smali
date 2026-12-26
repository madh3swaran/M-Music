.class public Lcom/jsyn/util/AutoCorrelator;
.super Ljava/lang/Object;
.source "AutoCorrelator.java"

# interfaces
.implements Lcom/jsyn/util/SignalCorrelator;


# static fields
.field private static final STATE_SEEKING_MAXIMUM:I = 0x2

.field private static final STATE_SEEKING_NEGATIVE:I = 0x0

.field private static final STATE_SEEKING_POSITIVE:I = 0x1

.field private static final SUB_OCTAVE_REJECTION_FACTOR:F = 5.0E-4f

.field private static final tauAdvanceByState:[I


# instance fields
.field private bestMaximum:F

.field private bestPosition:I

.field private buffer:[F

.field private bufferValid:Z

.field private confidence:D

.field private cursor:I

.field private diffs:[F

.field private diffs1:[F

.field private diffs2:[F

.field private localMaximum:F

.field private localPosition:I

.field private maxWindowSize:I

.field private minPeriod:I

.field private noiseThreshold:F

.field private peakCounter:I

.field private period:D

.field private pitchCorrectionFactor:F

.field private previousSample:D

.field private state:I

.field private sumProducts:F

.field private sumSquares:F

.field private tau:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 33
    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x4

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/jsyn/util/AutoCorrelator;->tauAdvanceByState:[I

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3
    .param p1, "numFrames"    # I

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    const/4 v0, -0x1

    iput v0, p0, Lcom/jsyn/util/AutoCorrelator;->cursor:I

    .line 54
    const v0, 0x3f7ff823

    iput v0, p0, Lcom/jsyn/util/AutoCorrelator;->pitchCorrectionFactor:F

    .line 59
    const/4 v0, 0x2

    iput v0, p0, Lcom/jsyn/util/AutoCorrelator;->minPeriod:I

    .line 61
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/jsyn/util/AutoCorrelator;->previousSample:D

    .line 63
    const v1, 0x3a83126f    # 0.001f

    iput v1, p0, Lcom/jsyn/util/AutoCorrelator;->noiseThreshold:F

    .line 66
    new-array v1, p1, [F

    iput-object v1, p0, Lcom/jsyn/util/AutoCorrelator;->buffer:[F

    .line 67
    iget-object v1, p0, Lcom/jsyn/util/AutoCorrelator;->buffer:[F

    array-length v1, v1

    div-int/2addr v1, v0

    iput v1, p0, Lcom/jsyn/util/AutoCorrelator;->maxWindowSize:I

    .line 68
    div-int/lit8 v1, p1, 0x2

    add-int/2addr v1, v0

    new-array v0, v1, [F

    iput-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs1:[F

    .line 69
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs1:[F

    array-length v0, v0

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs2:[F

    .line 70
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs1:[F

    iput-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    .line 71
    iget v0, p0, Lcom/jsyn/util/AutoCorrelator;->minPeriod:I

    int-to-double v0, v0

    iput-wide v0, p0, Lcom/jsyn/util/AutoCorrelator;->period:D

    .line 72
    invoke-direct {p0}, Lcom/jsyn/util/AutoCorrelator;->reset()V

    .line 73
    return-void
.end method

.method private checkDeltaScan(IIII)V
    .locals 3
    .param p1, "last1"    # I
    .param p2, "last2"    # I
    .param p3, "count"    # I
    .param p4, "stride"    # I

    .line 92
    if-le p3, p2, :cond_0

    .line 94
    invoke-direct {p0, p2, p1, p2, p4}, Lcom/jsyn/util/AutoCorrelator;->checkDeltaScan(IIII)V

    .line 95
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->buffer:[F

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    sub-int v1, p1, p2

    sub-int v2, p3, p2

    invoke-direct {p0, v0, v1, v2, p4}, Lcom/jsyn/util/AutoCorrelator;->checkDeltaScan(IIII)V

    goto :goto_0

    .line 96
    :cond_0
    if-le p3, p1, :cond_1

    .line 97
    invoke-direct {p0, p2, p1, p3, p4}, Lcom/jsyn/util/AutoCorrelator;->splitDeltaScan(IIII)V

    goto :goto_0

    .line 99
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/jsyn/util/AutoCorrelator;->rawDeltaScan(IIII)V

    .line 101
    :goto_0
    return-void
.end method

.method private findPreciseMaximum(I)D
    .locals 13
    .param p1, "indexMax"    # I

    .line 179
    const/4 v0, 0x3

    if-ge p1, v0, :cond_0

    .line 180
    const-wide/high16 v0, 0x4008000000000000L    # 3.0

    return-wide v0

    .line 182
    :cond_0
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_1

    .line 183
    int-to-double v0, p1

    return-wide v0

    .line 186
    :cond_1
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    add-int/lit8 v1, p1, -0x1

    aget v0, v0, v1

    float-to-double v7, v0

    .line 187
    .local v7, "d1":D
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    aget v0, v0, p1

    float-to-double v9, v0

    .line 188
    .local v9, "d2":D
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    add-int/lit8 v1, p1, 0x1

    aget v0, v0, v1

    float-to-double v11, v0

    .line 190
    .local v11, "d3":D
    move-wide v1, v7

    move-wide v3, v9

    move-wide v5, v11

    invoke-static/range {v1 .. v6}, Lcom/jsyn/util/AutoCorrelator;->interpolatePeak(DDD)D

    move-result-wide v0

    int-to-double v2, p1

    add-double/2addr v0, v2

    return-wide v0
.end method

.method private incrementalAnalysis()Z
    .locals 11

    .line 201
    const/4 v0, 0x0

    .line 202
    .local v0, "updated":Z
    iget-boolean v1, p0, Lcom/jsyn/util/AutoCorrelator;->bufferValid:Z

    if-eqz v1, :cond_6

    .line 206
    iget v1, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    int-to-double v1, v1

    iget-wide v3, p0, Lcom/jsyn/util/AutoCorrelator;->confidence:D

    mul-double/2addr v1, v3

    iget v3, p0, Lcom/jsyn/util/AutoCorrelator;->maxWindowSize:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    iget-wide v7, p0, Lcom/jsyn/util/AutoCorrelator;->confidence:D

    sub-double/2addr v5, v7

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    double-to-int v1, v1

    .line 208
    .local v1, "windowSize":I
    const/4 v2, 0x1

    .line 211
    .local v2, "stride":I
    iget-object v3, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    iget v5, p0, Lcom/jsyn/util/AutoCorrelator;->cursor:I

    iget v6, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    invoke-direct {p0, v5, v6, v1, v2}, Lcom/jsyn/util/AutoCorrelator;->topScan(IIII)F

    move-result v5

    aput v5, v3, v4

    .line 215
    iget v3, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->minPeriod:I

    const/4 v5, 0x1

    const-wide/16 v6, 0x0

    if-ne v3, v4, :cond_1

    iget v3, p0, Lcom/jsyn/util/AutoCorrelator;->sumProducts:F

    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->noiseThreshold:F

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    .line 217
    iget-wide v3, p0, Lcom/jsyn/util/AutoCorrelator;->confidence:D

    cmpl-double v3, v3, v6

    if-lez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    move v3, v5

    .line 218
    .local v3, "result":Z
    iput-wide v6, p0, Lcom/jsyn/util/AutoCorrelator;->confidence:D

    .line 219
    return v3

    .line 222
    .end local v3    # "result":Z
    :cond_1
    iget v3, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    invoke-direct {p0, v3}, Lcom/jsyn/util/AutoCorrelator;->nextPeakAnalysis(I)V

    .line 225
    iget v3, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    add-int/2addr v3, v5

    iput v3, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    .line 226
    sget-object v3, Lcom/jsyn/util/AutoCorrelator;->tauAdvanceByState:[I

    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->state:I

    aget v3, v3, v4

    sub-int/2addr v3, v5

    .line 227
    .local v3, "advance":I
    :goto_1
    if-lez v3, :cond_2

    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    iget-object v8, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    array-length v8, v8

    if-ge v4, v8, :cond_2

    .line 228
    iget-object v4, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    iget v8, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    iget-object v9, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    iget v10, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    sub-int/2addr v10, v5

    aget v9, v9, v10

    aput v9, v4, v8

    .line 229
    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    add-int/2addr v4, v5

    iput v4, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    .line 230
    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    .line 233
    :cond_2
    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->peakCounter:I

    const/4 v5, 0x4

    if-ge v4, v5, :cond_3

    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    iget v5, p0, Lcom/jsyn/util/AutoCorrelator;->maxWindowSize:I

    if-lt v4, v5, :cond_6

    .line 234
    :cond_3
    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->bestMaximum:F

    float-to-double v4, v4

    cmpl-double v4, v4, v6

    if-lez v4, :cond_5

    .line 235
    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->bestPosition:I

    invoke-direct {p0, v4}, Lcom/jsyn/util/AutoCorrelator;->findPreciseMaximum(I)D

    move-result-wide v4

    iput-wide v4, p0, Lcom/jsyn/util/AutoCorrelator;->period:D

    .line 237
    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->bestMaximum:F

    float-to-double v4, v4

    cmpg-double v4, v4, v6

    if-gez v4, :cond_4

    goto :goto_2

    :cond_4
    iget v4, p0, Lcom/jsyn/util/AutoCorrelator;->bestMaximum:F

    float-to-double v6, v4

    :goto_2
    iput-wide v6, p0, Lcom/jsyn/util/AutoCorrelator;->confidence:D

    goto :goto_3

    .line 239
    :cond_5
    iput-wide v6, p0, Lcom/jsyn/util/AutoCorrelator;->confidence:D

    .line 241
    :goto_3
    const/4 v0, 0x1

    .line 242
    invoke-direct {p0}, Lcom/jsyn/util/AutoCorrelator;->reset()V

    .line 245
    .end local v1    # "windowSize":I
    .end local v2    # "stride":I
    .end local v3    # "advance":I
    :cond_6
    return v0
.end method

.method protected static interpolatePeak(DDD)D
    .locals 4
    .param p0, "d1"    # D
    .param p2, "d2"    # D
    .param p4, "d3"    # D

    .line 195
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    sub-double v2, p0, p4

    mul-double/2addr v2, v0

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    mul-double/2addr v0, p2

    sub-double v0, p0, v0

    add-double/2addr v0, p4

    div-double/2addr v2, v0

    return-wide v2
.end method

.method private nextPeakAnalysis(I)V
    .locals 4
    .param p1, "index"    # I

    .line 145
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    aget v0, v0, p1

    int-to-float v1, p1

    const v2, 0x3a03126f    # 5.0E-4f

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    mul-float/2addr v0, v2

    .line 146
    .local v0, "value":F
    iget v1, p0, Lcom/jsyn/util/AutoCorrelator;->state:I

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 160
    :pswitch_0
    iget v1, p0, Lcom/jsyn/util/AutoCorrelator;->localMaximum:F

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    .line 161
    iput v0, p0, Lcom/jsyn/util/AutoCorrelator;->localMaximum:F

    .line 162
    iput p1, p0, Lcom/jsyn/util/AutoCorrelator;->localPosition:I

    goto :goto_0

    .line 163
    :cond_0
    const v1, -0x42333333    # -0.1f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_2

    .line 164
    iget v1, p0, Lcom/jsyn/util/AutoCorrelator;->peakCounter:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/jsyn/util/AutoCorrelator;->peakCounter:I

    .line 165
    iget v1, p0, Lcom/jsyn/util/AutoCorrelator;->localMaximum:F

    iget v3, p0, Lcom/jsyn/util/AutoCorrelator;->bestMaximum:F

    cmpl-float v1, v1, v3

    if-lez v1, :cond_1

    .line 166
    iget v1, p0, Lcom/jsyn/util/AutoCorrelator;->localMaximum:F

    iput v1, p0, Lcom/jsyn/util/AutoCorrelator;->bestMaximum:F

    .line 167
    iget v1, p0, Lcom/jsyn/util/AutoCorrelator;->localPosition:I

    iput v1, p0, Lcom/jsyn/util/AutoCorrelator;->bestPosition:I

    .line 169
    :cond_1
    iput v2, p0, Lcom/jsyn/util/AutoCorrelator;->state:I

    goto :goto_0

    .line 153
    :pswitch_1
    const v1, 0x3e4ccccd    # 0.2f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_2

    .line 154
    const/4 v1, 0x2

    iput v1, p0, Lcom/jsyn/util/AutoCorrelator;->state:I

    .line 155
    iput v0, p0, Lcom/jsyn/util/AutoCorrelator;->localMaximum:F

    .line 156
    iput p1, p0, Lcom/jsyn/util/AutoCorrelator;->localPosition:I

    goto :goto_0

    .line 148
    :pswitch_2
    const v1, -0x43dc28f6    # -0.01f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_2

    .line 149
    iput v2, p0, Lcom/jsyn/util/AutoCorrelator;->state:I

    .line 173
    :cond_2
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private rawDeltaScan(IIII)V
    .locals 6
    .param p1, "last1"    # I
    .param p2, "last2"    # I
    .param p3, "count"    # I
    .param p4, "stride"    # I

    .line 77
    const/4 v0, 0x0

    .local v0, "k":I
    :goto_0
    if-ge v0, p3, :cond_0

    .line 78
    iget-object v1, p0, Lcom/jsyn/util/AutoCorrelator;->buffer:[F

    sub-int v2, p1, v0

    aget v1, v1, v2

    .line 79
    .local v1, "d1":F
    iget-object v2, p0, Lcom/jsyn/util/AutoCorrelator;->buffer:[F

    sub-int v3, p2, v0

    aget v2, v2, v3

    .line 80
    .local v2, "d2":F
    iget v3, p0, Lcom/jsyn/util/AutoCorrelator;->sumProducts:F

    mul-float v4, v1, v2

    add-float/2addr v3, v4

    iput v3, p0, Lcom/jsyn/util/AutoCorrelator;->sumProducts:F

    .line 81
    iget v3, p0, Lcom/jsyn/util/AutoCorrelator;->sumSquares:F

    mul-float v4, v1, v1

    mul-float v5, v2, v2

    add-float/2addr v4, v5

    add-float/2addr v3, v4

    iput v3, p0, Lcom/jsyn/util/AutoCorrelator;->sumSquares:F

    .line 77
    .end local v1    # "d1":F
    .end local v2    # "d2":F
    add-int/2addr v0, p4

    goto :goto_0

    .line 83
    .end local v0    # "k":I
    :cond_0
    return-void
.end method

.method private reset()V
    .locals 3

    .line 126
    invoke-direct {p0}, Lcom/jsyn/util/AutoCorrelator;->switchDiffs()V

    .line 127
    const/4 v0, 0x0

    .line 128
    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/jsyn/util/AutoCorrelator;->minPeriod:I

    if-ge v0, v1, :cond_0

    .line 129
    iget-object v1, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v1, v0

    .line 128
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 131
    :cond_0
    :goto_1
    iget-object v1, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 132
    iget-object v1, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    const/4 v2, 0x0

    aput v2, v1, v0

    .line 131
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 134
    :cond_1
    iget v1, p0, Lcom/jsyn/util/AutoCorrelator;->minPeriod:I

    iput v1, p0, Lcom/jsyn/util/AutoCorrelator;->tau:I

    .line 135
    const/4 v1, 0x0

    iput v1, p0, Lcom/jsyn/util/AutoCorrelator;->state:I

    .line 136
    iput v1, p0, Lcom/jsyn/util/AutoCorrelator;->peakCounter:I

    .line 137
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lcom/jsyn/util/AutoCorrelator;->bestMaximum:F

    .line 138
    const/4 v1, -0x1

    iput v1, p0, Lcom/jsyn/util/AutoCorrelator;->bestPosition:I

    .line 139
    return-void
.end method

.method private splitDeltaScan(IIII)V
    .locals 3
    .param p1, "last1"    # I
    .param p2, "splitLast"    # I
    .param p3, "count"    # I
    .param p4, "stride"    # I

    .line 87
    invoke-direct {p0, p1, p2, p2, p4}, Lcom/jsyn/util/AutoCorrelator;->rawDeltaScan(IIII)V

    .line 88
    sub-int v0, p1, p2

    iget-object v1, p0, Lcom/jsyn/util/AutoCorrelator;->buffer:[F

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    sub-int v2, p3, p2

    invoke-direct {p0, v0, v1, v2, p4}, Lcom/jsyn/util/AutoCorrelator;->rawDeltaScan(IIII)V

    .line 89
    return-void
.end method

.method private switchDiffs()V
    .locals 2

    .line 255
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    iget-object v1, p0, Lcom/jsyn/util/AutoCorrelator;->diffs1:[F

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs2:[F

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs1:[F

    :goto_0
    iput-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    .line 256
    return-void
.end method

.method private topScan(IIII)F
    .locals 7
    .param p1, "last1"    # I
    .param p2, "tau"    # I
    .param p3, "count"    # I
    .param p4, "stride"    # I

    .line 106
    const v0, 0x322bcc77    # 1.0E-8f

    .line 108
    .local v0, "minimumResult":F
    sub-int v1, p1, p2

    .line 109
    .local v1, "last2":I
    if-gez v1, :cond_0

    .line 110
    iget-object v2, p0, Lcom/jsyn/util/AutoCorrelator;->buffer:[F

    array-length v2, v2

    add-int/2addr v1, v2

    .line 112
    :cond_0
    const/4 v2, 0x0

    iput v2, p0, Lcom/jsyn/util/AutoCorrelator;->sumProducts:F

    .line 113
    iput v2, p0, Lcom/jsyn/util/AutoCorrelator;->sumSquares:F

    .line 114
    invoke-direct {p0, p1, v1, p3, p4}, Lcom/jsyn/util/AutoCorrelator;->checkDeltaScan(IIII)V

    .line 116
    iget v2, p0, Lcom/jsyn/util/AutoCorrelator;->sumSquares:F

    const v3, 0x322bcc77    # 1.0E-8f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1

    .line 117
    return v3

    .line 119
    :cond_1
    iget v2, p0, Lcom/jsyn/util/AutoCorrelator;->pitchCorrectionFactor:F

    float-to-double v2, v2

    int-to-double v4, p2

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-float v2, v2

    .line 121
    .local v2, "correction":F
    iget v3, p0, Lcom/jsyn/util/AutoCorrelator;->sumProducts:F

    float-to-double v3, v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double/2addr v3, v5

    iget v5, p0, Lcom/jsyn/util/AutoCorrelator;->sumSquares:F

    float-to-double v5, v5

    div-double/2addr v3, v5

    double-to-float v3, v3

    mul-float/2addr v3, v2

    return v3
.end method


# virtual methods
.method public addSample(D)Z
    .locals 5
    .param p1, "value"    # D

    .line 260
    iget-wide v0, p0, Lcom/jsyn/util/AutoCorrelator;->previousSample:D

    add-double/2addr v0, p1

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v2

    .line 261
    .local v0, "average":D
    iput-wide p1, p0, Lcom/jsyn/util/AutoCorrelator;->previousSample:D

    .line 263
    iget v2, p0, Lcom/jsyn/util/AutoCorrelator;->cursor:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p0, Lcom/jsyn/util/AutoCorrelator;->cursor:I

    .line 264
    iget v2, p0, Lcom/jsyn/util/AutoCorrelator;->cursor:I

    iget-object v4, p0, Lcom/jsyn/util/AutoCorrelator;->buffer:[F

    array-length v4, v4

    if-ne v2, v4, :cond_0

    .line 265
    const/4 v2, 0x0

    iput v2, p0, Lcom/jsyn/util/AutoCorrelator;->cursor:I

    .line 266
    iput-boolean v3, p0, Lcom/jsyn/util/AutoCorrelator;->bufferValid:Z

    .line 268
    :cond_0
    iget-object v2, p0, Lcom/jsyn/util/AutoCorrelator;->buffer:[F

    iget v3, p0, Lcom/jsyn/util/AutoCorrelator;->cursor:I

    double-to-float v4, v0

    aput v4, v2, v3

    .line 270
    invoke-direct {p0}, Lcom/jsyn/util/AutoCorrelator;->incrementalAnalysis()Z

    move-result v2

    return v2
.end method

.method public getConfidence()D
    .locals 2

    .line 280
    iget-wide v0, p0, Lcom/jsyn/util/AutoCorrelator;->confidence:D

    return-wide v0
.end method

.method public getDiffs()[F
    .locals 2

    .line 251
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs:[F

    iget-object v1, p0, Lcom/jsyn/util/AutoCorrelator;->diffs1:[F

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs2:[F

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jsyn/util/AutoCorrelator;->diffs1:[F

    :goto_0
    return-object v0
.end method

.method public getPeriod()D
    .locals 2

    .line 275
    iget-wide v0, p0, Lcom/jsyn/util/AutoCorrelator;->period:D

    return-wide v0
.end method

.method public getPitchCorrectionFactor()F
    .locals 1

    .line 284
    iget v0, p0, Lcom/jsyn/util/AutoCorrelator;->pitchCorrectionFactor:F

    return v0
.end method

.method public setPitchCorrectionFactor(F)V
    .locals 0
    .param p1, "pitchCorrectionFactor"    # F

    .line 288
    iput p1, p0, Lcom/jsyn/util/AutoCorrelator;->pitchCorrectionFactor:F

    .line 289
    return-void
.end method
