.class public Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;
.super Ljava/lang/Object;
.source "SonivoxWaveData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/decoder/midi/SonivoxWaveData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WavetableRegion"
.end annotation


# static fields
.field private static final REGION_FLAG_IS_LAST:I = 0x8000

.field private static final REGION_FLAG_IS_LOOPED:I = 0x1

.field private static final REGION_FLAG_USE_NOISE_GENERATOR:I = 0x2


# instance fields
.field public final artIndex:I

.field public final gain:S

.field public final keyGroupAndFlags:I

.field public final loopEnd:I

.field public final loopStart:I

.field public final rangeHigh:B

.field public final rangeLow:B

.field public final tuning:S

.field public final waveIndex:I


# direct methods
.method public constructor <init>(IIIIIBBSS)V
    .locals 0
    .param p1, "loopStart"    # I
    .param p2, "loopEnd"    # I
    .param p3, "waveIndex"    # I
    .param p4, "artIndex"    # I
    .param p5, "keyGroupAndFlags"    # I
    .param p6, "rangeLow"    # B
    .param p7, "rangeHigh"    # B
    .param p8, "tuning"    # S
    .param p9, "gain"    # S

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput p1, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->loopStart:I

    .line 59
    iput p2, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->loopEnd:I

    .line 60
    iput p3, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->waveIndex:I

    .line 61
    iput p4, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->artIndex:I

    .line 62
    iput p5, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->keyGroupAndFlags:I

    .line 63
    iput-byte p6, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->rangeLow:B

    .line 64
    iput-byte p7, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->rangeHigh:B

    .line 65
    iput-short p8, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->tuning:S

    .line 66
    iput-short p9, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->gain:S

    .line 67
    return-void
.end method


# virtual methods
.method public isLast()Z
    .locals 2

    .line 78
    iget v0, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->keyGroupAndFlags:I

    const v1, 0x8000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isLooped()Z
    .locals 2

    .line 74
    iget v0, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->keyGroupAndFlags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isNoteInRange(I)Z
    .locals 1
    .param p1, "noteNumber"    # I

    .line 82
    iget-byte v0, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->rangeLow:B

    if-gt v0, p1, :cond_0

    iget-byte v0, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->rangeHigh:B

    if-lt v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public useNoise()Z
    .locals 1

    .line 70
    iget v0, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$WavetableRegion;->keyGroupAndFlags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
