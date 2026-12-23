.class public Lcom/jsyn/dsp/SimpleDelay;
.super Ljava/lang/Object;
.source "SimpleDelay.java"


# instance fields
.field private mBuffer:[F

.field private mCursor:I


# direct methods
.method public constructor <init>(I)V
    .locals 1
    .param p1, "length"    # I

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/jsyn/dsp/SimpleDelay;->mBuffer:[F

    .line 28
    return-void
.end method


# virtual methods
.method public advance()V
    .locals 2

    .line 56
    iget v0, p0, Lcom/jsyn/dsp/SimpleDelay;->mCursor:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jsyn/dsp/SimpleDelay;->mCursor:I

    .line 57
    iget v0, p0, Lcom/jsyn/dsp/SimpleDelay;->mCursor:I

    iget-object v1, p0, Lcom/jsyn/dsp/SimpleDelay;->mBuffer:[F

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/jsyn/dsp/SimpleDelay;->mCursor:I

    .line 58
    :cond_0
    return-void
.end method

.method public process(F)F
    .locals 2
    .param p1, "input"    # F

    .line 66
    iget-object v0, p0, Lcom/jsyn/dsp/SimpleDelay;->mBuffer:[F

    iget v1, p0, Lcom/jsyn/dsp/SimpleDelay;->mCursor:I

    aget v0, v0, v1

    .line 67
    .local v0, "output":F
    invoke-virtual {p0, p1}, Lcom/jsyn/dsp/SimpleDelay;->write(F)V

    .line 68
    invoke-virtual {p0}, Lcom/jsyn/dsp/SimpleDelay;->advance()V

    .line 69
    return v0
.end method

.method public read(I)F
    .locals 2
    .param p1, "position"    # I

    .line 36
    iget v0, p0, Lcom/jsyn/dsp/SimpleDelay;->mCursor:I

    sub-int/2addr v0, p1

    .line 37
    .local v0, "index":I
    if-gez v0, :cond_0

    .line 38
    iget-object v1, p0, Lcom/jsyn/dsp/SimpleDelay;->mBuffer:[F

    array-length v1, v1

    add-int/2addr v0, v1

    .line 40
    :cond_0
    iget-object v1, p0, Lcom/jsyn/dsp/SimpleDelay;->mBuffer:[F

    aget v1, v1, v0

    return v1
.end method

.method public write(F)V
    .locals 2
    .param p1, "input"    # F

    .line 49
    iget-object v0, p0, Lcom/jsyn/dsp/SimpleDelay;->mBuffer:[F

    iget v1, p0, Lcom/jsyn/dsp/SimpleDelay;->mCursor:I

    aput p1, v0, v1

    .line 50
    return-void
.end method
