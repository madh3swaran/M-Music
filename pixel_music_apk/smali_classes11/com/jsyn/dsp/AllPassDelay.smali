.class public Lcom/jsyn/dsp/AllPassDelay;
.super Ljava/lang/Object;
.source "AllPassDelay.java"


# instance fields
.field private mBuffer:[F

.field private mCoefficient:F

.field private mCursor:I


# direct methods
.method public constructor <init>(IF)V
    .locals 1
    .param p1, "length"    # I
    .param p2, "coefficient"    # F

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const v0, 0x3f266666    # 0.65f

    iput v0, p0, Lcom/jsyn/dsp/AllPassDelay;->mCoefficient:F

    .line 25
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/jsyn/dsp/AllPassDelay;->mBuffer:[F

    .line 26
    iput p2, p0, Lcom/jsyn/dsp/AllPassDelay;->mCoefficient:F

    .line 27
    return-void
.end method


# virtual methods
.method public process(F)F
    .locals 4
    .param p1, "input"    # F

    .line 30
    iget-object v0, p0, Lcom/jsyn/dsp/AllPassDelay;->mBuffer:[F

    iget v1, p0, Lcom/jsyn/dsp/AllPassDelay;->mCursor:I

    aget v0, v0, v1

    .line 31
    .local v0, "z":F
    iget v1, p0, Lcom/jsyn/dsp/AllPassDelay;->mCoefficient:F

    mul-float/2addr v1, v0

    sub-float v1, p1, v1

    .line 32
    .local v1, "x":F
    iget-object v2, p0, Lcom/jsyn/dsp/AllPassDelay;->mBuffer:[F

    iget v3, p0, Lcom/jsyn/dsp/AllPassDelay;->mCursor:I

    aput v1, v2, v3

    .line 33
    iget v2, p0, Lcom/jsyn/dsp/AllPassDelay;->mCursor:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/jsyn/dsp/AllPassDelay;->mCursor:I

    .line 34
    iget v2, p0, Lcom/jsyn/dsp/AllPassDelay;->mCursor:I

    iget-object v3, p0, Lcom/jsyn/dsp/AllPassDelay;->mBuffer:[F

    array-length v3, v3

    if-lt v2, v3, :cond_0

    const/4 v2, 0x0

    iput v2, p0, Lcom/jsyn/dsp/AllPassDelay;->mCursor:I

    .line 35
    :cond_0
    iget v2, p0, Lcom/jsyn/dsp/AllPassDelay;->mCoefficient:F

    mul-float/2addr v2, v1

    add-float/2addr v2, v0

    return v2
.end method
