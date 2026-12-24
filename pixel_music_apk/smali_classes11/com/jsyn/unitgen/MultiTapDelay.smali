.class public Lcom/jsyn/unitgen/MultiTapDelay;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "MultiTapDelay.java"


# instance fields
.field private mDelay:Lcom/jsyn/dsp/SimpleDelay;

.field private final mGains:[F

.field private final mMaxPreDelayFrames:I

.field private final mPositions:[I

.field private mPreDelay:Lcom/jsyn/dsp/SimpleDelay;

.field private mPreDelayFrames:I

.field public preDelayMillis:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>([I[FI)V
    .locals 12
    .param p1, "positions"    # [I
    .param p2, "gains"    # [F
    .param p3, "maxPreDelayFrames"    # I

    .line 46
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 35
    const/4 v0, 0x0

    iput v0, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mPreDelayFrames:I

    .line 47
    iput-object p1, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mPositions:[I

    .line 48
    iput-object p2, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mGains:[F

    .line 50
    new-instance v1, Lcom/jsyn/ports/UnitInputPort;

    const-string v2, "PreDelayMillis"

    invoke-direct {v1, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/jsyn/unitgen/MultiTapDelay;->preDelayMillis:Lcom/jsyn/ports/UnitInputPort;

    .line 51
    int-to-double v1, p3

    const-wide v3, 0x408f400000000000L    # 1000.0

    mul-double/2addr v1, v3

    const-wide v3, 0x40e5888000000000L    # 44100.0

    div-double/2addr v1, v3

    .line 52
    .local v1, "maxMillis":D
    iget-object v5, p0, Lcom/jsyn/unitgen/MultiTapDelay;->preDelayMillis:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    const-wide/16 v6, 0x0

    move-wide v10, v1

    invoke-virtual/range {v5 .. v11}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 53
    iget-object v3, p0, Lcom/jsyn/unitgen/MultiTapDelay;->preDelayMillis:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v3}, Lcom/jsyn/unitgen/MultiTapDelay;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 54
    const/4 v3, 0x1

    invoke-static {v3, p3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mMaxPreDelayFrames:I

    .line 55
    new-instance v3, Lcom/jsyn/dsp/SimpleDelay;

    invoke-direct {v3, p3}, Lcom/jsyn/dsp/SimpleDelay;-><init>(I)V

    iput-object v3, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mPreDelay:Lcom/jsyn/dsp/SimpleDelay;

    .line 57
    const/4 v3, 0x0

    .line 58
    .local v3, "maxPosition":I
    array-length v4, p1

    :goto_0
    if-ge v0, v4, :cond_0

    aget v5, p1, v0

    .line 59
    .local v5, "position":I
    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 58
    .end local v5    # "position":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 61
    :cond_0
    new-instance v0, Lcom/jsyn/dsp/SimpleDelay;

    invoke-direct {v0, v3}, Lcom/jsyn/dsp/SimpleDelay;-><init>(I)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mDelay:Lcom/jsyn/dsp/SimpleDelay;

    .line 62
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 11
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 66
    iget-object v0, p0, Lcom/jsyn/unitgen/MultiTapDelay;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 67
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/MultiTapDelay;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 69
    .local v1, "outputs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/MultiTapDelay;->preDelayMillis:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    const/4 v3, 0x0

    aget-wide v3, v2, v3

    .line 70
    .local v3, "preDelayMS":D
    const-wide v5, 0x3f50624dd2f1a9fcL    # 0.001

    mul-double/2addr v5, v3

    invoke-virtual {p0}, Lcom/jsyn/unitgen/MultiTapDelay;->getFrameRate()I

    move-result v2

    int-to-double v7, v2

    mul-double/2addr v5, v7

    double-to-int v2, v5

    .line 71
    .local v2, "preDelayFrames":I
    iget v5, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mMaxPreDelayFrames:I

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v6, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 73
    move v5, p1

    .local v5, "i":I
    :goto_0
    if-ge v5, p2, :cond_1

    .line 74
    iget-object v6, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mPreDelay:Lcom/jsyn/dsp/SimpleDelay;

    aget-wide v7, v0, v5

    double-to-float v7, v7

    invoke-virtual {v6, v7}, Lcom/jsyn/dsp/SimpleDelay;->write(F)V

    .line 75
    iget-object v6, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mDelay:Lcom/jsyn/dsp/SimpleDelay;

    iget-object v7, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mPreDelay:Lcom/jsyn/dsp/SimpleDelay;

    invoke-virtual {v7, v2}, Lcom/jsyn/dsp/SimpleDelay;->read(I)F

    move-result v7

    invoke-virtual {v6, v7}, Lcom/jsyn/dsp/SimpleDelay;->write(F)V

    .line 76
    iget-object v6, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mPreDelay:Lcom/jsyn/dsp/SimpleDelay;

    invoke-virtual {v6}, Lcom/jsyn/dsp/SimpleDelay;->advance()V

    .line 77
    const-wide/16 v6, 0x0

    .line 78
    .local v6, "sum":D
    const/4 v8, 0x0

    .local v8, "tap":I
    :goto_1
    iget-object v9, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mPositions:[I

    array-length v9, v9

    if-ge v8, v9, :cond_0

    .line 79
    iget-object v9, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mDelay:Lcom/jsyn/dsp/SimpleDelay;

    iget-object v10, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mPositions:[I

    aget v10, v10, v8

    invoke-virtual {v9, v10}, Lcom/jsyn/dsp/SimpleDelay;->read(I)F

    move-result v9

    iget-object v10, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mGains:[F

    aget v10, v10, v8

    mul-float/2addr v9, v10

    float-to-double v9, v9

    add-double/2addr v6, v9

    .line 78
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 81
    .end local v8    # "tap":I
    :cond_0
    iget-object v8, p0, Lcom/jsyn/unitgen/MultiTapDelay;->mDelay:Lcom/jsyn/dsp/SimpleDelay;

    invoke-virtual {v8}, Lcom/jsyn/dsp/SimpleDelay;->advance()V

    .line 82
    aput-wide v6, v1, v5

    .line 73
    .end local v6    # "sum":D
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 84
    .end local v5    # "i":I
    :cond_1
    return-void
.end method
