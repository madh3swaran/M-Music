.class final Landroidx/media3/decoder/midi/TrackChunk;
.super Ljava/lang/Object;
.source "TrackChunk.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/decoder/midi/TrackChunk$TempoChangedListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Landroidx/media3/decoder/midi/TrackChunk;",
        ">;"
    }
.end annotation


# static fields
.field private static final DEFAULT_TRACK_TEMPO_BPM:I = 0x78


# instance fields
.field private final currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

.field private final fileFormat:I

.field private lastOutputEventTimestampUs:J

.field private previousEventStatus:I

.field private final scratch:Landroidx/media3/common/util/ParsableByteArray;

.field private final tempoChanges:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final tempoListener:Landroidx/media3/decoder/midi/TrackChunk$TempoChangedListener;

.field private final ticksPerQuarterNote:I

.field private totalElapsedTicks:J

.field private final trackEventsBytes:Landroidx/media3/common/util/ParsableByteArray;


# direct methods
.method public constructor <init>(IILandroidx/media3/common/util/ParsableByteArray;Landroidx/media3/decoder/midi/TrackChunk$TempoChangedListener;)V
    .locals 3
    .param p1, "fileFormat"    # I
    .param p2, "ticksPerQuarterNote"    # I
    .param p3, "trackEventsBytes"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p4, "tempoListener"    # Landroidx/media3/decoder/midi/TrackChunk$TempoChangedListener;

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput p1, p0, Landroidx/media3/decoder/midi/TrackChunk;->fileFormat:I

    .line 64
    iput p2, p0, Landroidx/media3/decoder/midi/TrackChunk;->ticksPerQuarterNote:I

    .line 65
    iput-object p3, p0, Landroidx/media3/decoder/midi/TrackChunk;->trackEventsBytes:Landroidx/media3/common/util/ParsableByteArray;

    .line 66
    iput-object p4, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoListener:Landroidx/media3/decoder/midi/TrackChunk$TempoChangedListener;

    .line 67
    new-instance v0, Landroidx/media3/common/util/ParsableByteArray;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->scratch:Landroidx/media3/common/util/ParsableByteArray;

    .line 68
    new-instance v0, Landroidx/media3/decoder/midi/TrackEvent;

    invoke-direct {v0}, Landroidx/media3/decoder/midi/TrackEvent;-><init>()V

    iput-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoChanges:Ljava/util/ArrayList;

    .line 70
    const/high16 v0, -0x80000000

    iput v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->previousEventStatus:I

    .line 71
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoChanges:Ljava/util/ArrayList;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/16 v2, 0x78

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    return-void
.end method

.method private static adjustTicksToUs(Ljava/util/ArrayList;JJI)J
    .locals 9
    .param p1, "ticks"    # J
    .param p3, "ticksOffset"    # J
    .param p5, "ticksPerQuarterNote"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;JJI)J"
        }
    .end annotation

    .line 217
    .local p0, "tempoChanges":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;"
    const-wide/16 v0, 0x0

    .line 218
    .local v0, "resultUs":J
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .local v2, "i":I
    :goto_0
    if-ltz v2, :cond_1

    .line 219
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    .line 220
    .local v4, "tempoChange":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long v5, p3, v5

    invoke-static {p1, p2, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 221
    .local v5, "ticksAffectedByThisTempo":J
    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-ltz v7, :cond_0

    move v7, v3

    goto :goto_1

    :cond_0
    const/4 v7, 0x0

    :goto_1
    invoke-static {v7}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 222
    iget-object v7, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7, v5, v6, p5}, Landroidx/media3/decoder/midi/TrackChunk;->ticksToUs(IJI)J

    move-result-wide v7

    add-long/2addr v0, v7

    .line 223
    sub-long/2addr p1, v5

    .line 224
    sub-long/2addr p3, v5

    .line 218
    .end local v4    # "tempoChange":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .end local v5    # "ticksAffectedByThisTempo":J
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 226
    .end local v2    # "i":I
    :cond_1
    invoke-static {p0}, Lcom/google/common/collect/Iterables;->getLast(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2, p1, p2, p5}, Landroidx/media3/decoder/midi/TrackChunk;->ticksToUs(IJI)J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 227
    return-wide v0
.end method

.method private notifyTempoChange(IJ)V
    .locals 2
    .param p1, "tempoBpm"    # I
    .param p2, "ticks"    # J

    .line 205
    iget v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->fileFormat:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 206
    invoke-virtual {p0, p1, p2, p3}, Landroidx/media3/decoder/midi/TrackChunk;->addTempoChange(IJ)V

    goto :goto_0

    .line 208
    :cond_0
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoListener:Landroidx/media3/decoder/midi/TrackChunk$TempoChangedListener;

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/decoder/midi/TrackChunk$TempoChangedListener;->onTempoChanged(IJ)V

    .line 210
    :goto_0
    return-void
.end method

.method private static ticksToUs(IJI)J
    .locals 6
    .param p0, "tempoBpm"    # I
    .param p1, "ticks"    # J
    .param p3, "ticksPerQuarterNote"    # I

    .line 231
    const-wide/32 v0, 0x3938700

    mul-long/2addr v0, p1

    int-to-long v2, p0

    int-to-long v4, p3

    mul-long/2addr v2, v4

    div-long/2addr v0, v2

    return-wide v0
.end method


# virtual methods
.method public addTempoChange(IJ)V
    .locals 3
    .param p1, "tempoBpm"    # I
    .param p2, "ticks"    # J

    .line 170
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoChanges:Ljava/util/ArrayList;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 171
    return-void
.end method

.method public compareTo(Landroidx/media3/decoder/midi/TrackChunk;)I
    .locals 7
    .param p1, "otherTrack"    # Landroidx/media3/decoder/midi/TrackChunk;

    .line 187
    invoke-virtual {p0}, Landroidx/media3/decoder/midi/TrackChunk;->peekNextTimestampUs()J

    move-result-wide v0

    .line 188
    .local v0, "thisTimestampUs":J
    invoke-virtual {p1}, Landroidx/media3/decoder/midi/TrackChunk;->peekNextTimestampUs()J

    move-result-wide v2

    .line 190
    .local v2, "otherTimestampUs":J
    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 191
    const/4 v4, 0x0

    return v4

    .line 192
    :cond_0
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v0, v4

    if-nez v6, :cond_1

    .line 193
    const/4 v4, 0x1

    return v4

    .line 194
    :cond_1
    cmp-long v4, v2, v4

    if-nez v4, :cond_2

    .line 195
    const/4 v4, -0x1

    return v4

    .line 197
    :cond_2
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v4

    return v4
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 30
    check-cast p1, Landroidx/media3/decoder/midi/TrackChunk;

    invoke-virtual {p0, p1}, Landroidx/media3/decoder/midi/TrackChunk;->compareTo(Landroidx/media3/decoder/midi/TrackChunk;)I

    move-result p1

    return p1
.end method

.method public outputFrontSample(Landroidx/media3/extractor/TrackOutput;Z)V
    .locals 9
    .param p1, "trackOutput"    # Landroidx/media3/extractor/TrackOutput;
    .param p2, "skipNoteEvents"    # Z

    .line 98
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    invoke-virtual {v0}, Landroidx/media3/decoder/midi/TrackEvent;->isPopulated()Z

    move-result v0

    if-nez v0, :cond_0

    .line 99
    return-void

    .line 101
    :cond_0
    iget-wide v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->lastOutputEventTimestampUs:J

    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoChanges:Ljava/util/ArrayList;

    iget-object v3, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget-wide v3, v3, Landroidx/media3/decoder/midi/TrackEvent;->elapsedTimeDeltaTicks:J

    iget-wide v5, p0, Landroidx/media3/decoder/midi/TrackChunk;->totalElapsedTicks:J

    iget v7, p0, Landroidx/media3/decoder/midi/TrackChunk;->ticksPerQuarterNote:I

    .line 102
    invoke-static/range {v2 .. v7}, Landroidx/media3/decoder/midi/TrackChunk;->adjustTicksToUs(Ljava/util/ArrayList;JJI)J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->lastOutputEventTimestampUs:J

    .line 107
    if-eqz p2, :cond_1

    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    invoke-virtual {v0}, Landroidx/media3/decoder/midi/TrackEvent;->isNoteChannelEvent()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 108
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->trackEventsBytes:Landroidx/media3/common/util/ParsableByteArray;

    iget-object v1, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget v1, v1, Landroidx/media3/decoder/midi/TrackEvent;->eventFileSizeBytes:I

    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 109
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget v0, v0, Landroidx/media3/decoder/midi/TrackEvent;->statusByte:I

    iput v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->previousEventStatus:I

    .line 110
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    invoke-virtual {v0}, Landroidx/media3/decoder/midi/TrackEvent;->reset()V

    .line 111
    return-void

    .line 114
    :cond_1
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->trackEventsBytes:Landroidx/media3/common/util/ParsableByteArray;

    .line 115
    .local v0, "sampleData":Landroidx/media3/common/util/ParsableByteArray;
    iget-object v1, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget v1, v1, Landroidx/media3/decoder/midi/TrackEvent;->eventFileSizeBytes:I

    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget v2, v2, Landroidx/media3/decoder/midi/TrackEvent;->timestampSize:I

    sub-int/2addr v1, v2

    .line 117
    .local v1, "sampleSize":I
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->trackEventsBytes:Landroidx/media3/common/util/ParsableByteArray;

    iget-object v3, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget v3, v3, Landroidx/media3/decoder/midi/TrackEvent;->timestampSize:I

    invoke-virtual {v2, v3}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 119
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    invoke-virtual {v2}, Landroidx/media3/decoder/midi/TrackEvent;->isMidiEvent()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 120
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->trackEventsBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2, v1}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 121
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->scratch:Landroidx/media3/common/util/ParsableByteArray;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 122
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget-object v3, p0, Landroidx/media3/decoder/midi/TrackChunk;->scratch:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v3}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/media3/decoder/midi/TrackEvent;->writeTo([B)V

    .line 123
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->scratch:Landroidx/media3/common/util/ParsableByteArray;

    .line 127
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget v1, v2, Landroidx/media3/decoder/midi/TrackEvent;->eventDecoderSizeBytes:I

    move v8, v1

    goto :goto_0

    .line 128
    :cond_2
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    invoke-virtual {v2}, Landroidx/media3/decoder/midi/TrackEvent;->isMetaEvent()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 129
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget-wide v2, v2, Landroidx/media3/decoder/midi/TrackEvent;->usPerQuarterNote:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v2, v4

    if-eqz v2, :cond_3

    .line 130
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget-wide v2, v2, Landroidx/media3/decoder/midi/TrackEvent;->usPerQuarterNote:J

    const-wide/32 v4, 0x3938700

    div-long/2addr v4, v2

    long-to-int v2, v4

    .line 131
    .local v2, "tempoBpm":I
    iget-wide v3, p0, Landroidx/media3/decoder/midi/TrackChunk;->totalElapsedTicks:J

    invoke-direct {p0, v2, v3, v4}, Landroidx/media3/decoder/midi/TrackChunk;->notifyTempoChange(IJ)V

    .line 135
    .end local v2    # "tempoBpm":I
    :cond_3
    move v8, v1

    .end local v1    # "sampleSize":I
    .local v8, "sampleSize":I
    :goto_0
    invoke-interface {p1, v0, v8}, Landroidx/media3/extractor/TrackOutput;->sampleData(Landroidx/media3/common/util/ParsableByteArray;I)V

    .line 136
    iget-wide v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->lastOutputEventTimestampUs:J

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    move v5, v8

    invoke-interface/range {v1 .. v7}, Landroidx/media3/extractor/TrackOutput;->sampleMetadata(JIIILandroidx/media3/extractor/TrackOutput$CryptoData;)V

    .line 143
    iget-object v1, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoChanges:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_4

    .line 146
    iget-object v1, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoChanges:Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/google/common/collect/Iterables;->getLast(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 147
    .local v1, "latestTempoChange":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoChanges:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 148
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoChanges:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    .end local v1    # "latestTempoChange":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    :cond_4
    iget-object v1, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget v1, v1, Landroidx/media3/decoder/midi/TrackEvent;->statusByte:I

    iput v1, p0, Landroidx/media3/decoder/midi/TrackChunk;->previousEventStatus:I

    .line 152
    iget-object v1, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    invoke-virtual {v1}, Landroidx/media3/decoder/midi/TrackEvent;->reset()V

    .line 153
    return-void
.end method

.method public peekNextTimestampUs()J
    .locals 8

    .line 79
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    invoke-virtual {v0}, Landroidx/media3/decoder/midi/TrackEvent;->isPopulated()Z

    move-result v0

    if-nez v0, :cond_0

    .line 80
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0

    .line 83
    :cond_0
    iget-wide v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->lastOutputEventTimestampUs:J

    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoChanges:Ljava/util/ArrayList;

    iget-object v3, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget-wide v3, v3, Landroidx/media3/decoder/midi/TrackEvent;->elapsedTimeDeltaTicks:J

    iget-wide v5, p0, Landroidx/media3/decoder/midi/TrackChunk;->totalElapsedTicks:J

    iget v7, p0, Landroidx/media3/decoder/midi/TrackChunk;->ticksPerQuarterNote:I

    .line 84
    invoke-static/range {v2 .. v7}, Landroidx/media3/decoder/midi/TrackChunk;->adjustTicksToUs(Ljava/util/ArrayList;JJI)J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 83
    return-wide v0
.end method

.method public populateFrontTrackEvent()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 159
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    invoke-virtual {v0}, Landroidx/media3/decoder/midi/TrackEvent;->isPopulated()Z

    move-result v0

    if-nez v0, :cond_0

    .line 160
    iget-object v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget-object v1, p0, Landroidx/media3/decoder/midi/TrackChunk;->trackEventsBytes:Landroidx/media3/common/util/ParsableByteArray;

    iget v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->previousEventStatus:I

    .line 161
    invoke-virtual {v0, v1, v2}, Landroidx/media3/decoder/midi/TrackEvent;->populateFrom(Landroidx/media3/common/util/ParsableByteArray;I)Z

    move-result v0

    .line 162
    .local v0, "parsingSuccess":Z
    if-eqz v0, :cond_0

    .line 163
    iget-wide v1, p0, Landroidx/media3/decoder/midi/TrackChunk;->totalElapsedTicks:J

    iget-object v3, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    iget-wide v3, v3, Landroidx/media3/decoder/midi/TrackEvent;->elapsedTimeDeltaTicks:J

    add-long/2addr v1, v3

    iput-wide v1, p0, Landroidx/media3/decoder/midi/TrackChunk;->totalElapsedTicks:J

    .line 166
    .end local v0    # "parsingSuccess":Z
    :cond_0
    return-void
.end method

.method public reset()V
    .locals 4

    .line 175
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->lastOutputEventTimestampUs:J

    .line 176
    iput-wide v0, p0, Landroidx/media3/decoder/midi/TrackChunk;->totalElapsedTicks:J

    .line 177
    const/high16 v2, -0x80000000

    iput v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->previousEventStatus:I

    .line 178
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->trackEventsBytes:Landroidx/media3/common/util/ParsableByteArray;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 179
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->scratch:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2, v3}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 180
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->currentTrackEvent:Landroidx/media3/decoder/midi/TrackEvent;

    invoke-virtual {v2}, Landroidx/media3/decoder/midi/TrackEvent;->reset()V

    .line 181
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoChanges:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 182
    iget-object v2, p0, Landroidx/media3/decoder/midi/TrackChunk;->tempoChanges:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v1, 0x78

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 183
    return-void
.end method
