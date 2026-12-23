.class public Lcom/softsynth/math/AudioMath;
.super Ljava/lang/Object;
.source "AudioMath.java"


# static fields
.field public static final CONCERT_A_FREQUENCY:D = 440.0

.field public static final CONCERT_A_PITCH:I = 0x45

.field private static final a2dScalar:D

.field private static mConcertAFrequency:D


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 26
    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    div-double/2addr v2, v0

    sput-wide v2, Lcom/softsynth/math/AudioMath;->a2dScalar:D

    .line 29
    const-wide v0, 0x407b800000000000L    # 440.0

    sput-wide v0, Lcom/softsynth/math/AudioMath;->mConcertAFrequency:D

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static amplitudeToDecibels(D)D
    .locals 4
    .param p0, "amplitude"    # D

    .line 35
    invoke-static {p0, p1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    sget-wide v2, Lcom/softsynth/math/AudioMath;->a2dScalar:D

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method public static decibelsToAmplitude(D)D
    .locals 4
    .param p0, "decibels"    # D

    .line 42
    const-wide/high16 v0, 0x4034000000000000L    # 20.0

    div-double v0, p0, v0

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method public static frequencyToPitch(D)D
    .locals 4
    .param p0, "frequency"    # D

    .line 49
    sget-wide v0, Lcom/softsynth/math/AudioMath;->mConcertAFrequency:D

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    const-wide v2, 0x4051400000000000L    # 69.0

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public static getConcertAFrequency()D
    .locals 2

    .line 72
    sget-wide v0, Lcom/softsynth/math/AudioMath;->mConcertAFrequency:D

    return-wide v0
.end method

.method public static pitchToFrequency(D)D
    .locals 6
    .param p0, "pitch"    # D

    .line 57
    sget-wide v0, Lcom/softsynth/math/AudioMath;->mConcertAFrequency:D

    const-wide v2, 0x4051400000000000L    # 69.0

    sub-double v2, p0, v2

    const-wide v4, 0x3fb5555555555555L    # 0.08333333333333333

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method public static semitonesToFrequencyScaler(D)D
    .locals 4
    .param p0, "semitones"    # D

    .line 80
    const-wide/high16 v0, 0x4028000000000000L    # 12.0

    div-double v0, p0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method public static setConcertAFrequency(D)V
    .locals 0
    .param p0, "concertAFrequency"    # D

    .line 68
    sput-wide p0, Lcom/softsynth/math/AudioMath;->mConcertAFrequency:D

    .line 69
    return-void
.end method
