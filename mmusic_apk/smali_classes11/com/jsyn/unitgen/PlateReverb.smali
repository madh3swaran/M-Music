.class public Lcom/jsyn/unitgen/PlateReverb;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "PlateReverb.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/unitgen/PlateReverb$ReverbSide;,
        Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;,
        Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;,
        Lcom/jsyn/unitgen/PlateReverb$RandomModulator;,
        Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;
    }
.end annotation


# static fields
.field private static final BANDWIDTH:F = 0.99995f

.field private static final DAMPING:F = 0.5f

.field private static final DECAY_DIFFUSION_1:F = 0.7f

.field private static final DECAY_DIFFUSION_2:F = 0.5f

.field private static final INPUT_DIFFUSION_1:F = 0.75f

.field private static final INPUT_DIFFUSION_2:F = 0.625f

.field private static final MAX_DECAY:D = 0.98


# instance fields
.field public damping:Lcom/jsyn/ports/UnitInputPort;

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field private mBandwidthLowPass:Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;

.field private mDecay:F

.field private mDiffusion1:Lcom/jsyn/dsp/AllPassDelay;

.field private mDiffusion2:Lcom/jsyn/dsp/AllPassDelay;

.field private mDiffusion3:Lcom/jsyn/dsp/AllPassDelay;

.field private mDiffusion4:Lcom/jsyn/dsp/AllPassDelay;

.field private mLeftFeedback:F

.field private mLeftSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

.field private mPreviousTime:D

.field private mRightFeedback:F

.field private mRightSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

.field private mSize:D

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field public time:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 263
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-direct {p0, v0, v1}, Lcom/jsyn/unitgen/PlateReverb;-><init>(D)V

    .line 264
    return-void
.end method

.method public constructor <init>(D)V
    .locals 16
    .param p1, "size"    # D

    .line 276
    move-object/from16 v6, p0

    invoke-direct/range {p0 .. p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 247
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mSize:D

    .line 248
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mPreviousTime:D

    .line 250
    new-instance v0, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;

    const v1, 0x3f7ffcb9    # 0.99995f

    invoke-direct {v0, v1}, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;-><init>(F)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mBandwidthLowPass:Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;

    .line 251
    new-instance v0, Lcom/jsyn/dsp/AllPassDelay;

    const/16 v1, 0x8e

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-direct {v0, v1, v2}, Lcom/jsyn/dsp/AllPassDelay;-><init>(IF)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion1:Lcom/jsyn/dsp/AllPassDelay;

    .line 252
    new-instance v0, Lcom/jsyn/dsp/AllPassDelay;

    const/16 v1, 0x6b

    invoke-direct {v0, v1, v2}, Lcom/jsyn/dsp/AllPassDelay;-><init>(IF)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion2:Lcom/jsyn/dsp/AllPassDelay;

    .line 253
    new-instance v0, Lcom/jsyn/dsp/AllPassDelay;

    const/16 v1, 0x17b

    const/high16 v3, 0x3f200000    # 0.625f

    invoke-direct {v0, v1, v3}, Lcom/jsyn/dsp/AllPassDelay;-><init>(IF)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion3:Lcom/jsyn/dsp/AllPassDelay;

    .line 254
    new-instance v0, Lcom/jsyn/dsp/AllPassDelay;

    const/16 v1, 0x115

    invoke-direct {v0, v1, v3}, Lcom/jsyn/dsp/AllPassDelay;-><init>(IF)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion4:Lcom/jsyn/dsp/AllPassDelay;

    .line 278
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6, v0}, Lcom/jsyn/unitgen/PlateReverb;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 280
    const-wide/high16 v0, 0x4014000000000000L    # 5.0

    move-wide/from16 v4, p1

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide v7, 0x3fa999999999999aL    # 0.05

    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    .line 281
    .end local p1    # "size":D
    .local v7, "size":D
    iput-wide v7, v6, Lcom/jsyn/unitgen/PlateReverb;->mSize:D

    .line 282
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Time"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->time:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6, v0}, Lcom/jsyn/unitgen/PlateReverb;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 283
    iget-object v9, v6, Lcom/jsyn/unitgen/PlateReverb;->time:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    const-wide/high16 v14, 0x403e000000000000L    # 30.0

    const-wide v10, 0x3f847ae147ae147bL    # 0.01

    invoke-virtual/range {v9 .. v15}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 284
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Damping"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->damping:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6, v0}, Lcom/jsyn/unitgen/PlateReverb;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 285
    iget-object v9, v6, Lcom/jsyn/unitgen/PlateReverb;->damping:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    const-wide v10, 0x3f1a36e2eb1c432dL    # 1.0E-4

    invoke-virtual/range {v9 .. v15}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 287
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    const/4 v4, 0x2

    invoke-direct {v0, v4, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v6, v0}, Lcom/jsyn/unitgen/PlateReverb;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 295
    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    move-object v9, v0

    .line 299
    .local v9, "zs":[I
    new-instance v0, Lcom/jsyn/dsp/AllPassDelay;

    const/4 v1, 0x0

    aget v1, v9, v1

    int-to-double v10, v1

    mul-double/2addr v10, v7

    double-to-int v1, v10

    invoke-direct {v0, v1, v2}, Lcom/jsyn/dsp/AllPassDelay;-><init>(IF)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion1:Lcom/jsyn/dsp/AllPassDelay;

    .line 300
    new-instance v0, Lcom/jsyn/dsp/AllPassDelay;

    const/4 v1, 0x1

    aget v1, v9, v1

    int-to-double v10, v1

    mul-double/2addr v10, v7

    double-to-int v1, v10

    invoke-direct {v0, v1, v2}, Lcom/jsyn/dsp/AllPassDelay;-><init>(IF)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion2:Lcom/jsyn/dsp/AllPassDelay;

    .line 301
    new-instance v0, Lcom/jsyn/dsp/AllPassDelay;

    aget v1, v9, v4

    int-to-double v1, v1

    mul-double/2addr v1, v7

    double-to-int v1, v1

    invoke-direct {v0, v1, v3}, Lcom/jsyn/dsp/AllPassDelay;-><init>(IF)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion3:Lcom/jsyn/dsp/AllPassDelay;

    .line 302
    new-instance v0, Lcom/jsyn/dsp/AllPassDelay;

    const/4 v1, 0x3

    aget v1, v9, v1

    int-to-double v1, v1

    mul-double/2addr v1, v7

    double-to-int v1, v1

    invoke-direct {v0, v1, v3}, Lcom/jsyn/dsp/AllPassDelay;-><init>(IF)V

    iput-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion4:Lcom/jsyn/dsp/AllPassDelay;

    .line 303
    new-instance v10, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    const/4 v0, 0x4

    aget v0, v9, v0

    int-to-double v0, v0

    mul-double/2addr v0, v7

    double-to-int v2, v0

    const/4 v0, 0x5

    aget v0, v9, v0

    int-to-double v0, v0

    mul-double/2addr v0, v7

    double-to-int v3, v0

    const/4 v0, 0x6

    aget v0, v9, v0

    int-to-double v0, v0

    mul-double/2addr v0, v7

    double-to-int v4, v0

    const/4 v0, 0x7

    aget v0, v9, v0

    int-to-double v0, v0

    mul-double/2addr v0, v7

    double-to-int v5, v0

    move-object v0, v10

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;-><init>(Lcom/jsyn/unitgen/PlateReverb;IIII)V

    iput-object v10, v6, Lcom/jsyn/unitgen/PlateReverb;->mLeftSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    .line 305
    new-instance v10, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    const/16 v0, 0x8

    aget v0, v9, v0

    int-to-double v0, v0

    mul-double/2addr v0, v7

    double-to-int v2, v0

    const/16 v0, 0x9

    aget v0, v9, v0

    int-to-double v0, v0

    mul-double/2addr v0, v7

    double-to-int v3, v0

    const/16 v0, 0xa

    aget v0, v9, v0

    int-to-double v0, v0

    mul-double/2addr v0, v7

    double-to-int v4, v0

    const/16 v0, 0xb

    aget v0, v9, v0

    int-to-double v0, v0

    mul-double/2addr v0, v7

    double-to-int v5, v0

    move-object v0, v10

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;-><init>(Lcom/jsyn/unitgen/PlateReverb;IIII)V

    iput-object v10, v6, Lcom/jsyn/unitgen/PlateReverb;->mRightSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    .line 307
    iget-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mLeftSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    const v1, 0x3f333333    # 0.7f

    const v2, 0x472c4400    # 44100.0f

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->setFrequency(FF)V

    .line 308
    iget-object v0, v6, Lcom/jsyn/unitgen/PlateReverb;->mRightSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    const v1, 0x3f99999a    # 1.2f

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->setFrequency(FF)V

    .line 309
    return-void

    :array_0
    .array-data 4
        0x95
        0x6b
        0x17b
        0x115
        0x2a5
        0x1165
        0x709
        0xe8f
        0x38f
        0x1079
        0xa61
        0xc61
    .end array-data
.end method

.method static synthetic access$300(Lcom/jsyn/unitgen/PlateReverb;)F
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/unitgen/PlateReverb;

    .line 40
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb;->mDecay:F

    return v0
.end method

.method private convertTimeToDecay(DD)D
    .locals 8
    .param p1, "size"    # D
    .param p3, "time"    # D

    .line 339
    const-wide v0, 0x3fe0a3d70a3d70a4L    # 0.52

    div-double v2, p3, p1

    sub-double/2addr v0, v2

    const-wide v2, 0x4012cccccccccccdL    # 4.7

    div-double/2addr v0, v2

    .line 340
    .local v0, "exponent":D
    const-wide v2, 0x3ff004189374bc6aL    # 1.001

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    sub-double/2addr v2, v4

    .line 341
    .local v2, "square":D
    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    .line 342
    .local v4, "decay":D
    const-wide v6, 0x3fef5c28f5c28f5cL    # 0.98

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    return-wide v6
.end method

.method private process(F)V
    .locals 3
    .param p1, "x"    # F

    .line 315
    iget-object v0, p0, Lcom/jsyn/unitgen/PlateReverb;->mBandwidthLowPass:Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;

    invoke-static {v0, p1}, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;->access$200(Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;F)F

    move-result p1

    .line 316
    iget-object v0, p0, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion1:Lcom/jsyn/dsp/AllPassDelay;

    invoke-virtual {v0, p1}, Lcom/jsyn/dsp/AllPassDelay;->process(F)F

    move-result p1

    .line 317
    iget-object v0, p0, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion2:Lcom/jsyn/dsp/AllPassDelay;

    invoke-virtual {v0, p1}, Lcom/jsyn/dsp/AllPassDelay;->process(F)F

    move-result p1

    .line 318
    iget-object v0, p0, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion3:Lcom/jsyn/dsp/AllPassDelay;

    invoke-virtual {v0, p1}, Lcom/jsyn/dsp/AllPassDelay;->process(F)F

    move-result p1

    .line 319
    iget-object v0, p0, Lcom/jsyn/unitgen/PlateReverb;->mDiffusion4:Lcom/jsyn/dsp/AllPassDelay;

    invoke-virtual {v0, p1}, Lcom/jsyn/dsp/AllPassDelay;->process(F)F

    move-result p1

    .line 321
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb;->mRightFeedback:F

    add-float/2addr v0, p1

    .line 322
    .local v0, "leftSum":F
    iget-object v1, p0, Lcom/jsyn/unitgen/PlateReverb;->mLeftSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    invoke-static {v1, v0}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->access$400(Lcom/jsyn/unitgen/PlateReverb$ReverbSide;F)F

    move-result v1

    iput v1, p0, Lcom/jsyn/unitgen/PlateReverb;->mLeftFeedback:F

    .line 324
    iget v1, p0, Lcom/jsyn/unitgen/PlateReverb;->mLeftFeedback:F

    add-float/2addr v1, p1

    .line 325
    .local v1, "rightSum":F
    iget-object v2, p0, Lcom/jsyn/unitgen/PlateReverb;->mRightSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    invoke-static {v2, v1}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->access$400(Lcom/jsyn/unitgen/PlateReverb$ReverbSide;F)F

    move-result v2

    iput v2, p0, Lcom/jsyn/unitgen/PlateReverb;->mRightFeedback:F

    .line 326
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 9
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 347
    iget-object v0, p0, Lcom/jsyn/unitgen/PlateReverb;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 348
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/PlateReverb;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v1

    .line 349
    .local v1, "leftOutputs":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/PlateReverb;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v3

    .line 351
    .local v3, "rightOutputs":[D
    iget-object v4, p0, Lcom/jsyn/unitgen/PlateReverb;->time:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v4

    aget-wide v5, v4, v2

    double-to-float v4, v5

    float-to-double v4, v4

    .line 352
    .local v4, "timeValue":D
    iget-wide v6, p0, Lcom/jsyn/unitgen/PlateReverb;->mPreviousTime:D

    cmpl-double v6, v4, v6

    if-eqz v6, :cond_0

    .line 353
    iget-wide v6, p0, Lcom/jsyn/unitgen/PlateReverb;->mSize:D

    invoke-direct {p0, v6, v7, v4, v5}, Lcom/jsyn/unitgen/PlateReverb;->convertTimeToDecay(DD)D

    move-result-wide v6

    double-to-float v6, v6

    iput v6, p0, Lcom/jsyn/unitgen/PlateReverb;->mDecay:F

    .line 354
    iput-wide v4, p0, Lcom/jsyn/unitgen/PlateReverb;->mPreviousTime:D

    .line 356
    :cond_0
    iget-object v6, p0, Lcom/jsyn/unitgen/PlateReverb;->damping:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v6

    aget-wide v7, v6, v2

    double-to-float v2, v7

    .line 357
    .local v2, "dampingValue":F
    iget-object v6, p0, Lcom/jsyn/unitgen/PlateReverb;->mLeftSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    invoke-virtual {v6, v2}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->setDamping(F)V

    .line 358
    iget-object v6, p0, Lcom/jsyn/unitgen/PlateReverb;->mRightSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    invoke-virtual {v6, v2}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->setDamping(F)V

    .line 359
    move v6, p1

    .local v6, "i":I
    :goto_0
    if-ge v6, p2, :cond_1

    .line 360
    aget-wide v7, v0, v6

    double-to-float v7, v7

    invoke-direct {p0, v7}, Lcom/jsyn/unitgen/PlateReverb;->process(F)V

    .line 361
    iget-object v7, p0, Lcom/jsyn/unitgen/PlateReverb;->mLeftSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    invoke-static {v7}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->access$500(Lcom/jsyn/unitgen/PlateReverb$ReverbSide;)F

    move-result v7

    float-to-double v7, v7

    aput-wide v7, v1, v6

    .line 362
    iget-object v7, p0, Lcom/jsyn/unitgen/PlateReverb;->mRightSide:Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    invoke-static {v7}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->access$500(Lcom/jsyn/unitgen/PlateReverb$ReverbSide;)F

    move-result v7

    float-to-double v7, v7

    aput-wide v7, v3, v6

    .line 359
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 364
    .end local v6    # "i":I
    :cond_1
    return-void
.end method
