.class Lcom/jsyn/unitgen/PlateReverb$RandomModulator;
.super Ljava/lang/Object;
.source "PlateReverb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/unitgen/PlateReverb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RandomModulator"
.end annotation


# instance fields
.field protected currNoise:F

.field private mPhase:F

.field private mPhaseIncrement:F

.field protected prevNoise:F

.field private randomNum:Lcom/jsyn/util/PseudoRandom;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    new-instance v0, Lcom/jsyn/util/PseudoRandom;

    invoke-direct {v0}, Lcom/jsyn/util/PseudoRandom;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->randomNum:Lcom/jsyn/util/PseudoRandom;

    return-void
.end method

.method synthetic constructor <init>(Lcom/jsyn/unitgen/PlateReverb$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/jsyn/unitgen/PlateReverb$1;

    .line 109
    invoke-direct {p0}, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;-><init>()V

    return-void
.end method


# virtual methods
.method public generate()F
    .locals 4

    .line 121
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->mPhase:F

    iget v1, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->mPhaseIncrement:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->mPhase:F

    .line 124
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->mPhase:F

    float-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    .line 125
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->currNoise:F

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->prevNoise:F

    .line 126
    iget-object v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->randomNum:Lcom/jsyn/util/PseudoRandom;

    invoke-virtual {v0}, Lcom/jsyn/util/PseudoRandom;->nextRandomDouble()D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->currNoise:F

    .line 128
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->mPhase:F

    float-to-double v0, v0

    sub-double/2addr v0, v2

    double-to-float v0, v0

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->mPhase:F

    .line 132
    :cond_0
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->prevNoise:F

    iget v1, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->mPhase:F

    iget v2, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->currNoise:F

    iget v3, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->prevNoise:F

    sub-float/2addr v2, v3

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method setFrequency(FF)V
    .locals 1
    .param p1, "frequency"    # F
    .param p2, "sampleRate"    # F

    .line 116
    div-float v0, p1, p2

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->mPhaseIncrement:F

    .line 117
    return-void
.end method
