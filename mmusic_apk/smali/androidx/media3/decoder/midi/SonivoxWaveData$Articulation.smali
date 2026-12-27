.class public Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;
.super Ljava/lang/Object;
.source "SonivoxWaveData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/decoder/midi/SonivoxWaveData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Articulation"
.end annotation


# instance fields
.field public final eg1:Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;

.field public final eg2:Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;

.field public final eg2ToFc:S

.field public final eg2ToPitch:S

.field public final filterCutoff:S

.field public final filterQ:S

.field public final lfoDelay:S

.field public final lfoFreq:S

.field public final lfoToGain:B

.field public final lfoToPitch:S

.field public final pan:B


# direct methods
.method public constructor <init>(Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;SSSSSSBSB)V
    .locals 0
    .param p1, "eg1"    # Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;
    .param p2, "eg2"    # Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;
    .param p3, "lfoToPitch"    # S
    .param p4, "lfoDelay"    # S
    .param p5, "lfoFreq"    # S
    .param p6, "eg2ToPitch"    # S
    .param p7, "eg2ToFc"    # S
    .param p8, "filterCutoff"    # S
    .param p9, "lfoToGain"    # B
    .param p10, "filterQ"    # S
    .param p11, "pan"    # B

    .line 365
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 366
    iput-object p1, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->eg1:Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;

    .line 367
    iput-object p2, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->eg2:Landroidx/media3/decoder/midi/SonivoxWaveData$Envelope;

    .line 368
    iput-short p3, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->lfoToPitch:S

    .line 369
    iput-short p4, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->lfoDelay:S

    .line 370
    iput-short p5, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->lfoFreq:S

    .line 371
    iput-short p6, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->eg2ToPitch:S

    .line 372
    iput-short p7, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->eg2ToFc:S

    .line 373
    iput-short p8, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->filterCutoff:S

    .line 374
    iput-byte p9, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->lfoToGain:B

    .line 375
    iput-short p10, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->filterQ:S

    .line 376
    iput-byte p11, p0, Landroidx/media3/decoder/midi/SonivoxWaveData$Articulation;->pan:B

    .line 377
    return-void
.end method
