.class abstract Lcom/jsyn/util/soundfile/AudioFileParser;
.super Ljava/lang/Object;
.source "AudioFileParser.java"

# interfaces
.implements Lcom/jsyn/util/soundfile/ChunkHandler;


# instance fields
.field protected bitsPerSample:I

.field protected byteData:[B

.field protected bytesPerFrame:I

.field protected bytesPerSample:I

.field protected cueMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/jsyn/data/SampleMarker;",
            ">;"
        }
    .end annotation
.end field

.field dataPosition:J

.field protected frameRate:D

.field ifLoadData:Z

.field protected numFrames:I

.field protected originalPitch:D

.field parser:Lcom/jsyn/util/soundfile/IFFParser;

.field protected samplesPerFrame:S

.field protected sustainBegin:I

.field protected sustainEnd:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->ifLoadData:Z

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->cueMap:Ljava/util/HashMap;

    .line 45
    const-wide/high16 v0, 0x404e000000000000L    # 60.0

    iput-wide v0, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->originalPitch:D

    .line 46
    const/4 v0, -0x1

    iput v0, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->sustainBegin:I

    .line 47
    iput v0, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->sustainEnd:I

    .line 50
    return-void
.end method


# virtual methods
.method protected findOrCreateCuePoint(I)Lcom/jsyn/data/SampleMarker;
    .locals 3
    .param p1, "uniqueID"    # I

    .line 84
    iget-object v0, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->cueMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/data/SampleMarker;

    .line 85
    .local v0, "cuePoint":Lcom/jsyn/data/SampleMarker;
    if-nez v0, :cond_0

    .line 86
    new-instance v1, Lcom/jsyn/data/SampleMarker;

    invoke-direct {v1}, Lcom/jsyn/data/SampleMarker;-><init>()V

    move-object v0, v1

    .line 87
    iget-object v1, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->cueMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    :cond_0
    return-object v0
.end method

.method abstract finish()Lcom/jsyn/data/FloatSample;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getDataPosition()J
    .locals 2

    .line 56
    iget-wide v0, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->dataPosition:J

    return-wide v0
.end method

.method public declared-synchronized getFileSize()J
    .locals 3

    monitor-enter p0

    .line 76
    :try_start_0
    iget-object v0, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->parser:Lcom/jsyn/util/soundfile/IFFParser;

    .line 77
    .local v0, "p":Lcom/jsyn/util/soundfile/IFFParser;
    if-eqz v0, :cond_0

    .line 78
    invoke-virtual {v0}, Lcom/jsyn/util/soundfile/IFFParser;->getFileSize()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v1

    .line 80
    .end local p0    # "this":Lcom/jsyn/util/soundfile/AudioFileParser;
    :cond_0
    monitor-exit p0

    const-wide/16 v1, 0x0

    return-wide v1

    .line 75
    .end local v0    # "p":Lcom/jsyn/util/soundfile/IFFParser;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized getNumBytesRead()J
    .locals 3

    monitor-enter p0

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->parser:Lcom/jsyn/util/soundfile/IFFParser;

    .line 65
    .local v0, "p":Lcom/jsyn/util/soundfile/IFFParser;
    if-eqz v0, :cond_0

    .line 66
    invoke-virtual {v0}, Lcom/jsyn/util/soundfile/IFFParser;->getOffset()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v1

    .line 68
    .end local p0    # "this":Lcom/jsyn/util/soundfile/AudioFileParser;
    :cond_0
    monitor-exit p0

    const-wide/16 v1, 0x0

    return-wide v1

    .line 63
    .end local v0    # "p":Lcom/jsyn/util/soundfile/IFFParser;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public load(Lcom/jsyn/util/soundfile/IFFParser;)Lcom/jsyn/data/FloatSample;
    .locals 1
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    iput-object p1, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->parser:Lcom/jsyn/util/soundfile/IFFParser;

    .line 94
    invoke-virtual {p1, p0}, Lcom/jsyn/util/soundfile/IFFParser;->parseAfterHead(Lcom/jsyn/util/soundfile/ChunkHandler;)V

    .line 95
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/AudioFileParser;->finish()Lcom/jsyn/data/FloatSample;

    move-result-object v0

    return-object v0
.end method

.method makeSample([F)Lcom/jsyn/data/FloatSample;
    .locals 3
    .param p1, "floatData"    # [F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    new-instance v0, Lcom/jsyn/data/FloatSample;

    iget-short v1, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->samplesPerFrame:S

    invoke-direct {v0, p1, v1}, Lcom/jsyn/data/FloatSample;-><init>([FI)V

    .line 103
    .local v0, "floatSample":Lcom/jsyn/data/FloatSample;
    iget-short v1, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->samplesPerFrame:S

    invoke-virtual {v0, v1}, Lcom/jsyn/data/FloatSample;->setChannelsPerFrame(I)V

    .line 104
    iget-wide v1, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->frameRate:D

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/data/FloatSample;->setFrameRate(D)V

    .line 105
    iget-wide v1, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->originalPitch:D

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/data/FloatSample;->setPitch(D)V

    .line 107
    iget v1, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->sustainBegin:I

    if-ltz v1, :cond_0

    .line 108
    iget v1, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->sustainBegin:I

    invoke-virtual {v0, v1}, Lcom/jsyn/data/FloatSample;->setSustainBegin(I)V

    .line 109
    iget v1, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->sustainEnd:I

    invoke-virtual {v0, v1}, Lcom/jsyn/data/FloatSample;->setSustainEnd(I)V

    .line 112
    :cond_0
    iget-object v1, p0, Lcom/jsyn/util/soundfile/AudioFileParser;->cueMap:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jsyn/data/SampleMarker;

    .line 113
    .local v2, "marker":Lcom/jsyn/data/SampleMarker;
    invoke-virtual {v0, v2}, Lcom/jsyn/data/FloatSample;->addMarker(Lcom/jsyn/data/SampleMarker;)V

    .line 114
    .end local v2    # "marker":Lcom/jsyn/data/SampleMarker;
    goto :goto_0

    .line 117
    :cond_1
    invoke-virtual {v0}, Lcom/jsyn/data/FloatSample;->getMarkerCount()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_2

    .line 118
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/data/FloatSample;->getMarker(I)Lcom/jsyn/data/SampleMarker;

    move-result-object v1

    iget v1, v1, Lcom/jsyn/data/SampleMarker;->position:I

    invoke-virtual {v0, v1}, Lcom/jsyn/data/FloatSample;->setSustainBegin(I)V

    .line 119
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jsyn/data/FloatSample;->getMarker(I)Lcom/jsyn/data/SampleMarker;

    move-result-object v1

    iget v1, v1, Lcom/jsyn/data/SampleMarker;->position:I

    invoke-virtual {v0, v1}, Lcom/jsyn/data/FloatSample;->setSustainEnd(I)V

    .line 121
    :cond_2
    return-object v0
.end method

.method protected parseString(Lcom/jsyn/util/soundfile/IFFParser;I)Ljava/lang/String;
    .locals 2
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "textLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    new-array v0, p2, [B

    .line 126
    .local v0, "bar":[B
    invoke-virtual {p1, v0}, Lcom/jsyn/util/soundfile/IFFParser;->read([B)I

    .line 127
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method
