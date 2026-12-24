.class public Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;
.super Ljava/lang/Object;
.source "SonivoxWaveData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/decoder/midi/SonivoxWaveData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Envelope"
.end annotation


# instance fields
.field public final attackTime:S

.field public final decayTime:S

.field public final releaseTime:S

.field public final sustainLevel:S


# direct methods
.method public constructor <init>(SSSS)V
    .locals 1
    .param p1, "attackTime"    # S
    .param p2, "decayTime"    # S
    .param p3, "sustainLevel"    # S
    .param p4, "releaseTime"    # S

    .line 295
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 296
    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkArgument(Z)V

    .line 297
    iput-short p1, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->attackTime:S

    .line 298
    iput-short p2, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->decayTime:S

    .line 299
    iput-short p3, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->sustainLevel:S

    .line 300
    iput-short p4, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->releaseTime:S

    .line 301
    return-void
.end method

.method private static convertScalerToSeconds(I)D
    .locals 6
    .param p0, "scaler"    # I

    .line 335
    const-wide/high16 v0, 0x3f00000000000000L    # 3.0517578125E-5

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4060000000000000L    # 128.0

    mul-double/2addr v0, v2

    .line 336
    .local v0, "numerator":D
    int-to-double v2, p0

    const-wide/high16 v4, 0x40e0000000000000L    # 32768.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    const-wide v4, 0x40d5888000000000L    # 22050.0

    mul-double/2addr v2, v4

    .line 337
    .local v2, "denominator":D
    div-double v4, v0, v2

    return-wide v4
.end method


# virtual methods
.method public getAttackTimeInSeconds()D
    .locals 7

    .line 309
    const-wide/high16 v0, 0x4150000000000000L    # 4194304.0

    .line 310
    .local v0, "numerator":D
    iget-short v2, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->attackTime:S

    mul-int/lit16 v2, v2, 0x5622

    .line 311
    .local v2, "denominator":I
    int-to-double v3, v2

    div-double v3, v0, v3

    .line 313
    .local v3, "time":D
    const-wide v5, 0x3f747ae147ae147bL    # 0.005

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    return-wide v5
.end method

.method public getDecayTimeInSeconds()D
    .locals 2

    .line 317
    iget-short v0, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->decayTime:S

    invoke-static {v0}, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->convertScalerToSeconds(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public getReleaseTimeInSeconds()D
    .locals 4

    .line 321
    iget-short v0, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->releaseTime:S

    invoke-static {v0}, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->convertScalerToSeconds(I)D

    move-result-wide v0

    const-wide v2, 0x3f947ae147ae147bL    # 0.02

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method public getSustainLevel()D
    .locals 4

    .line 325
    iget-short v0, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;->sustainLevel:S

    int-to-double v0, v0

    const-wide/high16 v2, 0x3f00000000000000L    # 3.0517578125E-5

    mul-double/2addr v0, v2

    return-wide v0
.end method
