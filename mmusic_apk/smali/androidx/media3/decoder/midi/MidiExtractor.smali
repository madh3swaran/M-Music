.class public final Landroidx/media3/decoder/midi/MidiExtractor;
.super Ljava/lang/Object;
.source "MidiExtractor.java"

# interfaces
.implements Landroidx/media3/extractor/Extractor;
.implements Landroidx/media3/extractor/SeekMap;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;
    }
.end annotation


# static fields
.field private static final FOURCC_MThd:I = 0x4d546864

.field private static final FOURCC_MTrk:I = 0x4d54726b

.field private static final HEADER_LEN_BYTES:I = 0xe

.field private static final MAX_SAMPLE_DURATION_US:J = 0x186a0L

.field private static final STATE_INITIALIZED:I = 0x0

.field private static final STATE_LOADING:I = 0x1

.field private static final STATE_PARSING_SAMPLES:I = 0x3

.field private static final STATE_PREPARING_CHUNKS:I = 0x2

.field private static final STATE_RELEASED:I = 0x4


# instance fields
.field private bytesRead:I

.field private currentTimestampUs:J

.field private final midiFileData:Landroidx/media3/common/util/ParsableByteArray;

.field private startTimeUs:J

.field private state:I

.field private ticksPerQuarterNote:I

.field private final trackChunkList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/media3/decoder/midi/TrackChunk;",
            ">;"
        }
    .end annotation
.end field

.field private trackOutput:Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;

.field private final trackPriorityQueue:Ljava/util/PriorityQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/PriorityQueue<",
            "Landroidx/media3/decoder/midi/TrackChunk;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$cLzmEHFft7j7Ys-wjFAGYozfXSk(Landroidx/media3/decoder/midi/MidiExtractor;IJ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroidx/media3/decoder/midi/MidiExtractor;->onTempoChanged(IJ)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    const/4 v0, 0x0

    iput v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackChunkList:Ljava/util/ArrayList;

    .line 110
    new-instance v0, Ljava/util/PriorityQueue;

    invoke-direct {v0}, Ljava/util/PriorityQueue;-><init>()V

    iput-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackPriorityQueue:Ljava/util/PriorityQueue;

    .line 111
    new-instance v0, Landroidx/media3/common/util/ParsableByteArray;

    const/16 v1, 0x200

    invoke-direct {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    .line 112
    return-void
.end method

.method private static isMidiHeaderIdentifier(Landroidx/media3/common/util/ParsableByteArray;)Z
    .locals 2
    .param p0, "input"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 328
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 329
    .local v0, "fileHeaderIdentifier":I
    const v1, 0x4d546864

    if-ne v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private onTempoChanged(IJ)V
    .locals 2
    .param p1, "tempoBpm"    # I
    .param p2, "ticks"    # J

    .line 335
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackChunkList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/decoder/midi/TrackChunk;

    .line 336
    .local v1, "trackChunk":Landroidx/media3/decoder/midi/TrackChunk;
    invoke-virtual {v1, p1, p2, p3}, Landroidx/media3/decoder/midi/TrackChunk;->addTempoChange(IJ)V

    .line 337
    .end local v1    # "trackChunk":Landroidx/media3/decoder/midi/TrackChunk;
    goto :goto_0

    .line 338
    :cond_0
    return-void
.end method

.method private outputEmptySample()V
    .locals 8

    .line 341
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackOutput:Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;

    iget-wide v2, p0, Landroidx/media3/decoder/midi/MidiExtractor;->currentTimestampUs:J

    .line 342
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v7}, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->sampleMetadata(JIIILandroidx/media3/extractor/TrackOutput$CryptoData;)V

    .line 348
    return-void
.end method

.method private parseTrackChunkHeader()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 308
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2

    .line 312
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 314
    .local v0, "trackHeaderIdentifier":I
    const v1, 0x4d54726b    # 2.22766768E8f

    if-ne v0, v1, :cond_1

    .line 318
    iget-object v1, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 320
    .local v1, "trackLength":I
    if-lez v1, :cond_0

    .line 324
    return v1

    .line 321
    :cond_0
    invoke-static {v2, v2}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v2

    throw v2

    .line 315
    .end local v1    # "trackLength":I
    :cond_1
    invoke-static {v2, v2}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v1

    throw v1

    .line 309
    .end local v0    # "trackHeaderIdentifier":I
    :cond_2
    invoke-static {v2, v2}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v0

    throw v0
.end method

.method private parseTracks()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 268
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    const/16 v1, 0xe

    const/4 v2, 0x0

    if-lt v0, v1, :cond_4

    .line 272
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    invoke-static {v0}, Landroidx/media3/decoder/midi/MidiExtractor;->isMidiHeaderIdentifier(Landroidx/media3/common/util/ParsableByteArray;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 276
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 277
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v0

    .line 278
    .local v0, "fileFormat":I
    iget-object v1, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v1

    .line 280
    .local v1, "trackCount":I
    if-lez v1, :cond_2

    .line 284
    iget-object v3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v3}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v3

    iput v3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->ticksPerQuarterNote:I

    .line 286
    const/4 v3, 0x0

    .local v3, "currTrackIndex":I
    :goto_0
    if-ge v3, v1, :cond_1

    .line 287
    invoke-direct {p0}, Landroidx/media3/decoder/midi/MidiExtractor;->parseTrackChunkHeader()I

    move-result v4

    .line 288
    .local v4, "trackLengthBytes":I
    new-array v5, v4, [B

    .line 290
    .local v5, "trackEventsBytes":[B
    iget-object v6, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v6}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v6

    if-lt v6, v4, :cond_0

    .line 294
    iget-object v6, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    const/4 v7, 0x0

    invoke-virtual {v6, v5, v7, v4}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 299
    new-instance v6, Landroidx/media3/common/util/ParsableByteArray;

    invoke-direct {v6, v5}, Landroidx/media3/common/util/ParsableByteArray;-><init>([B)V

    .line 301
    .local v6, "currentChunkData":Landroidx/media3/common/util/ParsableByteArray;
    new-instance v7, Landroidx/media3/decoder/midi/TrackChunk;

    iget v8, p0, Landroidx/media3/decoder/midi/MidiExtractor;->ticksPerQuarterNote:I

    new-instance v9, Landroidx/media3/decoder/midi/MidiExtractor$$ExternalSyntheticLambda0;

    invoke-direct {v9, p0}, Landroidx/media3/decoder/midi/MidiExtractor$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/decoder/midi/MidiExtractor;)V

    invoke-direct {v7, v0, v8, v6, v9}, Landroidx/media3/decoder/midi/TrackChunk;-><init>(IILandroidx/media3/common/util/ParsableByteArray;Landroidx/media3/decoder/midi/TrackChunk$TempoChangedListener;)V

    .line 303
    .local v7, "trackChunk":Landroidx/media3/decoder/midi/TrackChunk;
    iget-object v8, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackChunkList:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 286
    .end local v4    # "trackLengthBytes":I
    .end local v5    # "trackEventsBytes":[B
    .end local v6    # "currentChunkData":Landroidx/media3/common/util/ParsableByteArray;
    .end local v7    # "trackChunk":Landroidx/media3/decoder/midi/TrackChunk;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 291
    .restart local v4    # "trackLengthBytes":I
    .restart local v5    # "trackEventsBytes":[B
    :cond_0
    invoke-static {v2, v2}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v2

    throw v2

    .line 305
    .end local v3    # "currTrackIndex":I
    .end local v4    # "trackLengthBytes":I
    .end local v5    # "trackEventsBytes":[B
    :cond_1
    return-void

    .line 281
    :cond_2
    invoke-static {v2, v2}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v2

    throw v2

    .line 273
    .end local v0    # "fileFormat":I
    .end local v1    # "trackCount":I
    :cond_3
    invoke-static {v2, v2}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v0

    throw v0

    .line 269
    :cond_4
    invoke-static {v2, v2}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v0

    throw v0
.end method

.method private seekChunksTo(J)V
    .locals 5
    .param p1, "seekTimeUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 351
    nop

    :goto_0
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackPriorityQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 352
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackPriorityQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/midi/TrackChunk;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/midi/TrackChunk;

    .line 353
    .local v0, "nextChunk":Landroidx/media3/decoder/midi/TrackChunk;
    invoke-virtual {v0}, Landroidx/media3/decoder/midi/TrackChunk;->peekNextTimestampUs()J

    move-result-wide v1

    .line 355
    .local v1, "nextTimestampUs":J
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v1, v3

    if-eqz v3, :cond_0

    cmp-long v3, v1, p1

    if-gez v3, :cond_0

    .line 356
    iget-object v3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackOutput:Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;

    invoke-static {v3}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/extractor/TrackOutput;

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Landroidx/media3/decoder/midi/TrackChunk;->outputFrontSample(Landroidx/media3/extractor/TrackOutput;Z)V

    .line 357
    invoke-virtual {v0}, Landroidx/media3/decoder/midi/TrackChunk;->populateFrontTrackEvent()V

    .line 358
    iget-object v3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackPriorityQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v3, v0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    .line 360
    .end local v0    # "nextChunk":Landroidx/media3/decoder/midi/TrackChunk;
    .end local v1    # "nextTimestampUs":J
    :cond_0
    goto :goto_0

    .line 361
    :cond_1
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackPriorityQueue:Ljava/util/PriorityQueue;

    iget-object v1, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackChunkList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/PriorityQueue;->addAll(Ljava/util/Collection;)Z

    .line 362
    return-void
.end method


# virtual methods
.method public getDurationUs()J
    .locals 2

    .line 254
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0
.end method

.method public getSeekPoints(J)Landroidx/media3/extractor/SeekMap$SeekPoints;
    .locals 4
    .param p1, "timeUs"    # J

    .line 259
    iget v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    iget v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 262
    :cond_0
    new-instance v0, Landroidx/media3/extractor/SeekMap$SeekPoints;

    sget-object v1, Landroidx/media3/extractor/SeekPoint;->START:Landroidx/media3/extractor/SeekPoint;

    invoke-direct {v0, v1}, Landroidx/media3/extractor/SeekMap$SeekPoints;-><init>(Landroidx/media3/extractor/SeekPoint;)V

    return-object v0

    .line 260
    :cond_1
    :goto_0
    new-instance v0, Landroidx/media3/extractor/SeekMap$SeekPoints;

    new-instance v1, Landroidx/media3/extractor/SeekPoint;

    const-wide/16 v2, 0xe

    invoke-direct {v1, p1, p2, v2, v3}, Landroidx/media3/extractor/SeekPoint;-><init>(JJ)V

    invoke-direct {v0, v1}, Landroidx/media3/extractor/SeekMap$SeekPoints;-><init>(Landroidx/media3/extractor/SeekPoint;)V

    return-object v0
.end method

.method public init(Landroidx/media3/extractor/ExtractorOutput;)V
    .locals 4
    .param p1, "output"    # Landroidx/media3/extractor/ExtractorOutput;

    .line 118
    iget v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    if-nez v0, :cond_0

    .line 122
    new-instance v0, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroidx/media3/extractor/ExtractorOutput;->track(II)Landroidx/media3/extractor/TrackOutput;

    move-result-object v1

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;-><init>(Landroidx/media3/extractor/TrackOutput;Landroidx/media3/decoder/midi/MidiExtractor$1;)V

    iput-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackOutput:Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;

    .line 123
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackOutput:Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;

    new-instance v1, Landroidx/media3/common/Format$Builder;

    invoke-direct {v1}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 125
    const-string v3, "audio/midi"

    invoke-virtual {v1, v3}, Landroidx/media3/common/Format$Builder;->setCodecs(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 126
    const-string v3, "audio/x-exoplayer-midi"

    invoke-virtual {v1, v3}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 127
    invoke-virtual {v1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v1

    .line 123
    invoke-virtual {v0, v1}, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->format(Landroidx/media3/common/Format;)V

    .line 128
    invoke-interface {p1}, Landroidx/media3/extractor/ExtractorOutput;->endTracks()V

    .line 129
    invoke-interface {p1, p0}, Landroidx/media3/extractor/ExtractorOutput;->seekMap(Landroidx/media3/extractor/SeekMap;)V

    .line 130
    iput v2, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    .line 131
    return-void

    .line 119
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public isSeekable()Z
    .locals 1

    .line 249
    const/4 v0, 0x1

    return v0
.end method

.method public read(Landroidx/media3/extractor/ExtractorInput;Landroidx/media3/extractor/PositionHolder;)I
    .locals 9
    .param p1, "input"    # Landroidx/media3/extractor/ExtractorInput;
    .param p2, "seekPosition"    # Landroidx/media3/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    iget v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 233
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 209
    :pswitch_0
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackPriorityQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/midi/TrackChunk;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/midi/TrackChunk;

    .line 210
    .local v0, "nextChunk":Landroidx/media3/decoder/midi/TrackChunk;
    const/4 v1, -0x1

    .line 211
    .local v1, "result":I
    invoke-virtual {v0}, Landroidx/media3/decoder/midi/TrackChunk;->peekNextTimestampUs()J

    move-result-wide v3

    .line 213
    .local v3, "nextCommandTimestampUs":J
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v3, v5

    if-eqz v5, :cond_1

    .line 214
    iget-wide v5, p0, Landroidx/media3/decoder/midi/MidiExtractor;->currentTimestampUs:J

    const-wide/32 v7, 0x186a0

    add-long/2addr v5, v7

    cmp-long v5, v5, v3

    if-gez v5, :cond_0

    .line 215
    iget-wide v5, p0, Landroidx/media3/decoder/midi/MidiExtractor;->currentTimestampUs:J

    add-long/2addr v5, v7

    iput-wide v5, p0, Landroidx/media3/decoder/midi/MidiExtractor;->currentTimestampUs:J

    .line 216
    invoke-direct {p0}, Landroidx/media3/decoder/midi/MidiExtractor;->outputEmptySample()V

    goto :goto_0

    .line 218
    :cond_0
    iput-wide v3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->currentTimestampUs:J

    .line 219
    iget-object v5, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackOutput:Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;

    .line 220
    invoke-static {v5}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/extractor/TrackOutput;

    .line 219
    invoke-virtual {v0, v5, v2}, Landroidx/media3/decoder/midi/TrackChunk;->outputFrontSample(Landroidx/media3/extractor/TrackOutput;Z)V

    .line 221
    invoke-virtual {v0}, Landroidx/media3/decoder/midi/TrackChunk;->populateFrontTrackEvent()V

    .line 224
    :goto_0
    const/4 v1, 0x0

    .line 227
    :cond_1
    iget-object v2, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackPriorityQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v2, v0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    .line 229
    return v1

    .line 192
    .end local v0    # "nextChunk":Landroidx/media3/decoder/midi/TrackChunk;
    .end local v1    # "result":I
    .end local v3    # "nextCommandTimestampUs":J
    :pswitch_1
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackPriorityQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->clear()V

    .line 193
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackChunkList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/decoder/midi/TrackChunk;

    .line 194
    .local v3, "chunk":Landroidx/media3/decoder/midi/TrackChunk;
    invoke-virtual {v3}, Landroidx/media3/decoder/midi/TrackChunk;->reset()V

    .line 195
    invoke-virtual {v3}, Landroidx/media3/decoder/midi/TrackChunk;->populateFrontTrackEvent()V

    .line 196
    .end local v3    # "chunk":Landroidx/media3/decoder/midi/TrackChunk;
    goto :goto_1

    .line 197
    :cond_2
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackPriorityQueue:Ljava/util/PriorityQueue;

    iget-object v3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackChunkList:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/PriorityQueue;->addAll(Ljava/util/Collection;)Z

    .line 199
    iget-wide v3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->startTimeUs:J

    invoke-direct {p0, v3, v4}, Landroidx/media3/decoder/midi/MidiExtractor;->seekChunksTo(J)V

    .line 200
    iget-wide v3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->startTimeUs:J

    iput-wide v3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->currentTimestampUs:J

    .line 202
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackPriorityQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/midi/TrackChunk;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/midi/TrackChunk;

    invoke-virtual {v0}, Landroidx/media3/decoder/midi/TrackChunk;->peekNextTimestampUs()J

    move-result-wide v3

    .line 203
    .local v3, "nextTimestampUs":J
    iget-wide v5, p0, Landroidx/media3/decoder/midi/MidiExtractor;->currentTimestampUs:J

    cmp-long v0, v3, v5

    if-lez v0, :cond_3

    .line 204
    invoke-direct {p0}, Landroidx/media3/decoder/midi/MidiExtractor;->outputEmptySample()V

    .line 206
    :cond_3
    iput v1, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    .line 207
    return v2

    .line 160
    .end local v3    # "nextTimestampUs":J
    :pswitch_2
    invoke-interface {p1}, Landroidx/media3/extractor/ExtractorInput;->getLength()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v0

    .line 161
    .local v0, "inputFileSize":I
    iget-object v3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v3}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v3

    array-length v3, v3

    .line 164
    .local v3, "currentDataLength":I
    iget v4, p0, Landroidx/media3/decoder/midi/MidiExtractor;->bytesRead:I

    const/4 v5, 0x2

    const/4 v6, -0x1

    if-ne v4, v3, :cond_5

    .line 167
    iget-object v4, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    .line 168
    if-eq v0, v6, :cond_4

    move v7, v0

    goto :goto_2

    :cond_4
    move v7, v3

    :goto_2
    mul-int/2addr v7, v1

    div-int/2addr v7, v5

    .line 167
    invoke-virtual {v4, v7}, Landroidx/media3/common/util/ParsableByteArray;->ensureCapacity(I)V

    .line 171
    :cond_5
    iget-object v1, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    .line 173
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v1

    iget v4, p0, Landroidx/media3/decoder/midi/MidiExtractor;->bytesRead:I

    iget-object v7, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    .line 175
    invoke-virtual {v7}, Landroidx/media3/common/util/ParsableByteArray;->capacity()I

    move-result v7

    iget v8, p0, Landroidx/media3/decoder/midi/MidiExtractor;->bytesRead:I

    sub-int/2addr v7, v8

    .line 172
    invoke-interface {p1, v1, v4, v7}, Landroidx/media3/extractor/ExtractorInput;->read([BII)I

    move-result v1

    .line 177
    .local v1, "actualBytesRead":I
    if-eq v1, v6, :cond_7

    .line 178
    iget v4, p0, Landroidx/media3/decoder/midi/MidiExtractor;->bytesRead:I

    add-int/2addr v4, v1

    iput v4, p0, Landroidx/media3/decoder/midi/MidiExtractor;->bytesRead:I

    .line 181
    if-eq v0, v6, :cond_6

    iget v4, p0, Landroidx/media3/decoder/midi/MidiExtractor;->bytesRead:I

    if-eq v4, v0, :cond_7

    .line 182
    :cond_6
    return v2

    .line 186
    :cond_7
    iget-object v4, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    iget v6, p0, Landroidx/media3/decoder/midi/MidiExtractor;->bytesRead:I

    invoke-virtual {v4, v6}, Landroidx/media3/common/util/ParsableByteArray;->setLimit(I)V

    .line 187
    invoke-direct {p0}, Landroidx/media3/decoder/midi/MidiExtractor;->parseTracks()V

    .line 189
    iput v5, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    .line 190
    return v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public release()V
    .locals 2

    .line 239
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackChunkList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 240
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackPriorityQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->clear()V

    .line 241
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    sget-object v1, Landroidx/media3/common/util/Util;->EMPTY_BYTE_ARRAY:[B

    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->reset([B)V

    .line 242
    const/4 v0, 0x4

    iput v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    .line 243
    return-void
.end method

.method public seek(JJ)V
    .locals 4
    .param p1, "position"    # J
    .param p3, "timeUs"    # J

    .line 143
    iget v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 144
    iput-wide p3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->startTimeUs:J

    .line 145
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackOutput:Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;

    if-eqz v0, :cond_1

    .line 146
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->trackOutput:Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;

    invoke-virtual {v0}, Landroidx/media3/decoder/midi/MidiExtractor$SingleKeyFrameTrackOutput;->reset()V

    .line 148
    :cond_1
    iget v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    if-ne v0, v2, :cond_2

    .line 149
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->midiFileData:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v0, v3}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 150
    iput v3, p0, Landroidx/media3/decoder/midi/MidiExtractor;->bytesRead:I

    goto :goto_1

    .line 152
    :cond_2
    const/4 v0, 0x2

    iput v0, p0, Landroidx/media3/decoder/midi/MidiExtractor;->state:I

    .line 154
    :goto_1
    return-void
.end method

.method public sniff(Landroidx/media3/extractor/ExtractorInput;)Z
    .locals 4
    .param p1, "input"    # Landroidx/media3/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    new-instance v0, Landroidx/media3/common/util/ParsableByteArray;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;-><init>(I)V

    .line 136
    .local v0, "buffer":Landroidx/media3/common/util/ParsableByteArray;
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {p1, v2, v3, v1}, Landroidx/media3/extractor/ExtractorInput;->peekFully([BII)V

    .line 138
    invoke-static {v0}, Landroidx/media3/decoder/midi/MidiExtractor;->isMidiHeaderIdentifier(Landroidx/media3/common/util/ParsableByteArray;)Z

    move-result v1

    return v1
.end method
