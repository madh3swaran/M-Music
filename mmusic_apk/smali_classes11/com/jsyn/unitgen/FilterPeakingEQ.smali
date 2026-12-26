.class public Lcom/jsyn/unitgen/FilterPeakingEQ;
.super Lcom/jsyn/unitgen/FilterBiquadCommon;
.source "FilterPeakingEQ.java"


# instance fields
.field public gain:Lcom/jsyn/ports/UnitInputPort;

.field private previousGain:D


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 33
    invoke-direct {p0}, Lcom/jsyn/unitgen/FilterBiquadCommon;-><init>()V

    .line 34
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Gain"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->gain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FilterPeakingEQ;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 35
    return-void
.end method


# virtual methods
.method protected isRecalculationNeeded(DD)Z
    .locals 6
    .param p1, "frequencyValue"    # D
    .param p3, "qValue"    # D

    .line 39
    iget-object v0, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->gain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    .line 40
    .local v2, "currentGain":D
    const-wide v4, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v0, v2, v4

    if-gez v0, :cond_0

    .line 41
    const-wide v2, 0x3ee4f8b588e368f1L    # 1.0E-5

    .line 44
    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/jsyn/unitgen/FilterBiquadCommon;->isRecalculationNeeded(DD)Z

    move-result v0

    .line 45
    .local v0, "needed":Z
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->previousGain:D

    cmpl-double v4, v4, v2

    if-eqz v4, :cond_1

    const/4 v1, 0x1

    :cond_1
    or-int/2addr v0, v1

    .line 47
    iput-wide v2, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->previousGain:D

    .line 48
    return v0
.end method

.method public updateCoefficients()V
    .locals 14

    .line 53
    iget-wide v0, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->previousGain:D

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    .line 54
    .local v0, "factorA":D
    iget-wide v2, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->alpha:D

    mul-double/2addr v2, v0

    .line 55
    .local v2, "alphaTimesA":D
    iget-wide v4, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->alpha:D

    div-double/2addr v4, v0

    .line 57
    .local v4, "alphaOverA":D
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    add-double v8, v4, v6

    div-double v8, v6, v8

    .line 58
    .local v8, "scalar":D
    const-wide/high16 v10, -0x4000000000000000L    # -2.0

    iget-wide v12, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->cos_omega:D

    mul-double/2addr v12, v10

    mul-double/2addr v12, v8

    .line 60
    .local v12, "a1_b1_value":D
    add-double v10, v2, v6

    mul-double/2addr v10, v8

    iput-wide v10, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->a0:D

    .line 62
    iput-wide v12, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->a1:D

    .line 63
    sub-double v10, v6, v2

    mul-double/2addr v10, v8

    iput-wide v10, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->a2:D

    .line 65
    iput-wide v12, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->b1:D

    .line 66
    sub-double/2addr v6, v4

    mul-double/2addr v6, v8

    iput-wide v6, p0, Lcom/jsyn/unitgen/FilterPeakingEQ;->b2:D

    .line 67
    return-void
.end method
