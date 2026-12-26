.class final Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;
.super Ljava/lang/Object;
.source "MidiExtractor.java"

# interfaces
.implements Landroidx/media3/extractor/TrackOutput;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/decoder/midi/MidiExtractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SingleKeyFrameTrackOutput"
.end annotation


# instance fields
.field private outputSampleCount:I

.field private final trackOutput:Landroidx/media3/extractor/TrackOutput;


# direct methods
.method private constructor <init>(Landroidx/media3/extractor/TrackOutput;)V
    .locals 0
    .param p1, "trackOutput"    # Landroidx/media3/extractor/TrackOutput;

    .line 375
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 376
    iput-object p1, p0, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->trackOutput:Landroidx/media3/extractor/TrackOutput;

    .line 377
    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/extractor/TrackOutput;Landroidx/media3/decoder/midi/MidiExtractor$1;)V
    .locals 0
    .param p1, "x0"    # Landroidx/media3/extractor/TrackOutput;
    .param p2, "x1"    # Landroidx/media3/decoder/midi/MidiExtractor$1;

    .line 371
    invoke-direct {p0, p1}, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;-><init>(Landroidx/media3/extractor/TrackOutput;)V

    return-void
.end method


# virtual methods
.method public format(Landroidx/media3/common/Format;)V
    .locals 1
    .param p1, "format"    # Landroidx/media3/common/Format;

    .line 381
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->trackOutput:Landroidx/media3/extractor/TrackOutput;

    invoke-interface {v0, p1}, Landroidx/media3/extractor/TrackOutput;->format(Landroidx/media3/common/Format;)V

    .line 382
    return-void
.end method

.method public reset()V
    .locals 1

    .line 413
    const/4 v0, 0x0

    iput v0, p0, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->outputSampleCount:I

    .line 414
    return-void
.end method

.method public sampleData(Landroidx/media3/common/DataReader;IZI)I
    .locals 1
    .param p1, "input"    # Landroidx/media3/common/DataReader;
    .param p2, "length"    # I
    .param p3, "allowEndOfInput"    # Z
    .param p4, "sampleDataPart"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 388
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->trackOutput:Landroidx/media3/extractor/TrackOutput;

    invoke-interface {v0, p1, p2, p3, p4}, Landroidx/media3/extractor/TrackOutput;->sampleData(Landroidx/media3/common/DataReader;IZI)I

    move-result v0

    return v0
.end method

.method public sampleData(Landroidx/media3/common/util/ParsableByteArray;II)V
    .locals 1
    .param p1, "data"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p2, "length"    # I
    .param p3, "sampleDataPart"    # I

    .line 393
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->trackOutput:Landroidx/media3/extractor/TrackOutput;

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/extractor/TrackOutput;->sampleData(Landroidx/media3/common/util/ParsableByteArray;II)V

    .line 394
    return-void
.end method

.method public sampleMetadata(JIIILandroidx/media3/extractor/TrackOutput$CryptoData;)V
    .locals 9
    .param p1, "timeUs"    # J
    .param p3, "flags"    # I
    .param p4, "size"    # I
    .param p5, "offset"    # I
    .param p6, "cryptoData"    # Landroidx/media3/extractor/TrackOutput$CryptoData;

    .line 404
    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 405
    iget v0, p0, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->outputSampleCount:I

    if-nez v0, :cond_1

    .line 406
    or-int/lit8 p3, p3, 0x1

    .line 408
    :cond_1
    iget-object v2, p0, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->trackOutput:Landroidx/media3/extractor/TrackOutput;

    move-wide v3, p1

    move v5, p3

    move v6, p4

    move v7, p5

    move-object v8, p6

    invoke-interface/range {v2 .. v8}, Landroidx/media3/extractor/TrackOutput;->sampleMetadata(JIIILandroidx/media3/extractor/TrackOutput$CryptoData;)V

    .line 409
    iget v0, p0, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->outputSampleCount:I

    add-int/2addr v0, v1

    iput v0, p0, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->outputSampleCount:I

    .line 410
    return-void
.end method
