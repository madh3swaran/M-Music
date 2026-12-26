.class Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;
.super Ljava/lang/Object;
.source "PlateReverb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/unitgen/PlateReverb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FastSineOscillator"
.end annotation


# static fields
.field private static final PHASE_LIMIT:F = 1.5707964f


# instance fields
.field private mPhase:F

.field private mPhaseDelta:F

.field private mPhaseIncrement:F


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    const v0, 0x38d1b717    # 1.0E-4f

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhaseIncrement:F

    .line 74
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhaseIncrement:F

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhaseDelta:F

    return-void
.end method


# virtual methods
.method generate()F
    .locals 9

    .line 84
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhase:F

    iget v1, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhaseDelta:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhase:F

    .line 85
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhase:F

    const v1, 0x3fc90fdb

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 86
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhase:F

    sub-float/2addr v0, v1

    sub-float/2addr v1, v0

    iput v1, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhase:F

    .line 87
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhaseIncrement:F

    neg-float v0, v0

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhaseDelta:F

    goto :goto_0

    .line 88
    :cond_0
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhase:F

    const v1, -0x4036f025

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 89
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhase:F

    sub-float v0, v1, v0

    add-float/2addr v0, v1

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhase:F

    .line 90
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhaseIncrement:F

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhaseDelta:F

    .line 94
    :cond_1
    :goto_0
    const v0, 0x3e2aaaab

    .line 95
    .local v0, "IF3":F
    const v1, 0x3c088889

    .line 96
    .local v1, "IF5":F
    const v2, 0x39500d02

    .line 97
    .local v2, "IF7":F
    const v3, 0x3638ef1e

    .line 98
    .local v3, "IF9":F
    const v4, 0x32d7322c

    .line 100
    .local v4, "IF11":F
    iget v5, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhase:F

    .line 101
    .local v5, "x":F
    mul-float v6, v5, v5

    .line 104
    .local v6, "x2":F
    const v7, -0x4d28cdd4

    mul-float/2addr v7, v6

    const v8, 0x3638ef1e

    add-float/2addr v7, v8

    mul-float/2addr v7, v6

    const v8, 0x39500d02

    sub-float/2addr v7, v8

    mul-float/2addr v7, v6

    const v8, 0x3c088889

    add-float/2addr v7, v8

    mul-float/2addr v7, v6

    const v8, 0x3e2aaaab

    sub-float/2addr v7, v8

    mul-float/2addr v7, v6

    const/high16 v8, 0x3f800000    # 1.0f

    add-float/2addr v7, v8

    mul-float/2addr v7, v5

    return v7
.end method

.method setFrequency(FF)V
    .locals 4
    .param p1, "frequency"    # F
    .param p2, "sampleRate"    # F

    .line 79
    float-to-double v0, p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    float-to-double v2, p2

    div-double/2addr v0, v2

    double-to-float v0, v0

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$FastSineOscillator;->mPhaseIncrement:F

    .line 80
    return-void
.end method
