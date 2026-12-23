.class public Lcom/jsyn/util/soundfile/AIFFFileParser;
.super Lcom/jsyn/util/soundfile/AudioFileParser;
.source "AIFFFileParser.java"


# static fields
.field static final AIFC_ID:I = 0x41494643

.field static final AIFF_ID:I = 0x41494646

.field static final COMM_ID:I = 0x434f4d4d

.field static final FL32_ID:I = 0x464c3332

.field static final FL32_ID_LC:I = 0x666c3332

.field static final INST_ID:I = 0x494e5354

.field static final MARK_ID:I = 0x4d41524b

.field static final NONE_ID:I = 0x4e4f4e45

.field static final SSND_ID:I = 0x53534e44

.field private static final SUPPORTED_FORMATS:Ljava/lang/String; = "Only 16 and 24 bit PCM or 32-bit float AIF files supported."


# instance fields
.field releaseBeginID:I

.field releaseEndID:I

.field sustainBeginID:I

.field sustainEndID:I

.field typeFloat:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Lcom/jsyn/util/soundfile/AudioFileParser;-><init>()V

    .line 39
    const/4 v0, -0x1

    iput v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->sustainBeginID:I

    .line 40
    iput v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->sustainEndID:I

    .line 41
    iput v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->releaseBeginID:I

    .line 42
    iput v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->releaseEndID:I

    .line 43
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->typeFloat:Z

    return-void
.end method

.method private setLoops()V
    .locals 3

    .line 127
    iget-object v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->cueMap:Ljava/util/HashMap;

    iget v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->sustainBeginID:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/data/SampleMarker;

    .line 128
    .local v0, "cuePoint":Lcom/jsyn/data/SampleMarker;
    if-eqz v0, :cond_0

    .line 129
    iget v1, v0, Lcom/jsyn/data/SampleMarker;->position:I

    iput v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->sustainBegin:I

    .line 131
    :cond_0
    iget-object v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->cueMap:Ljava/util/HashMap;

    iget v2, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->sustainEndID:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/jsyn/data/SampleMarker;

    .line 132
    if-eqz v0, :cond_1

    .line 133
    iget v1, v0, Lcom/jsyn/data/SampleMarker;->position:I

    iput v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->sustainEnd:I

    .line 135
    :cond_1
    return-void
.end method


# virtual methods
.method finish()Lcom/jsyn/data/FloatSample;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Lcom/jsyn/util/soundfile/AIFFFileParser;->setLoops()V

    .line 49
    iget-object v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->byteData:[B

    if-eqz v0, :cond_4

    .line 52
    iget v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->numFrames:I

    iget-short v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->samplesPerFrame:S

    mul-int/2addr v0, v1

    new-array v0, v0, [F

    .line 53
    .local v0, "floatData":[F
    iget v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->bitsPerSample:I

    const/16 v2, 0x10

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 54
    iget-object v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->byteData:[B

    iget-object v2, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->byteData:[B

    array-length v2, v2

    invoke-static {v1, v3, v2, v0, v3}, Lcom/jsyn/util/SampleLoader;->decodeBigI16ToF32([BII[FI)V

    goto :goto_0

    .line 55
    :cond_0
    iget v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->bitsPerSample:I

    const/16 v2, 0x18

    if-ne v1, v2, :cond_1

    .line 56
    iget-object v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->byteData:[B

    iget-object v2, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->byteData:[B

    array-length v2, v2

    invoke-static {v1, v3, v2, v0, v3}, Lcom/jsyn/util/SampleLoader;->decodeBigI24ToF32([BII[FI)V

    goto :goto_0

    .line 57
    :cond_1
    iget v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->bitsPerSample:I

    const/16 v2, 0x20

    if-ne v1, v2, :cond_3

    .line 58
    iget-boolean v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->typeFloat:Z

    if-eqz v1, :cond_2

    .line 59
    iget-object v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->byteData:[B

    iget-object v2, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->byteData:[B

    array-length v2, v2

    invoke-static {v1, v3, v2, v0, v3}, Lcom/jsyn/util/SampleLoader;->decodeBigF32ToF32([BII[FI)V

    goto :goto_0

    .line 61
    :cond_2
    iget-object v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->byteData:[B

    iget-object v2, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->byteData:[B

    array-length v2, v2

    invoke-static {v1, v3, v2, v0, v3}, Lcom/jsyn/util/SampleLoader;->decodeBigI32ToF32([BII[FI)V

    .line 67
    :goto_0
    invoke-virtual {p0, v0}, Lcom/jsyn/util/soundfile/AIFFFileParser;->makeSample([F)Lcom/jsyn/data/FloatSample;

    move-result-object v1

    return-object v1

    .line 64
    :cond_3
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Only 16 and 24 bit PCM or 32-bit float AIF files supported. size = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->bitsPerSample:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 50
    .end local v0    # "floatData":[F
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "No data found in audio sample."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic getDataPosition()J
    .locals 2

    .line 26
    invoke-super {p0}, Lcom/jsyn/util/soundfile/AudioFileParser;->getDataPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getFileSize()J
    .locals 2

    .line 26
    invoke-super {p0}, Lcom/jsyn/util/soundfile/AudioFileParser;->getFileSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getNumBytesRead()J
    .locals 2

    .line 26
    invoke-super {p0}, Lcom/jsyn/util/soundfile/AudioFileParser;->getNumBytesRead()J

    move-result-wide v0

    return-wide v0
.end method

.method public handleChunk(Lcom/jsyn/util/soundfile/IFFParser;II)V
    .locals 0
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckID"    # I
    .param p3, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 204
    sparse-switch p2, :sswitch_data_0

    goto :goto_0

    .line 209
    :sswitch_0
    invoke-virtual {p0, p1, p3}, Lcom/jsyn/util/soundfile/AIFFFileParser;->parseSSNDChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V

    .line 210
    goto :goto_0

    .line 212
    :sswitch_1
    invoke-virtual {p0, p1, p3}, Lcom/jsyn/util/soundfile/AIFFFileParser;->parseMARKChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V

    .line 213
    goto :goto_0

    .line 215
    :sswitch_2
    invoke-virtual {p0, p1, p3}, Lcom/jsyn/util/soundfile/AIFFFileParser;->parseINSTChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V

    .line 216
    goto :goto_0

    .line 206
    :sswitch_3
    invoke-virtual {p0, p1, p3}, Lcom/jsyn/util/soundfile/AIFFFileParser;->parseCOMMChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V

    .line 207
    nop

    .line 220
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x434f4d4d -> :sswitch_3
        0x494e5354 -> :sswitch_2
        0x4d41524b -> :sswitch_1
        0x53534e44 -> :sswitch_0
    .end sparse-switch
.end method

.method public handleForm(Lcom/jsyn/util/soundfile/IFFParser;III)V
    .locals 3
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckID"    # I
    .param p3, "ckSize"    # I
    .param p4, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    const v0, 0x464f524d

    if-ne p2, v0, :cond_1

    const v0, 0x41494646

    if-eq p4, v0, :cond_1

    const v0, 0x41494643

    if-ne p4, v0, :cond_0

    goto :goto_0

    .line 192
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad AIFF form type = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p4}, Lcom/jsyn/util/soundfile/IFFParser;->IDToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 193
    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic load(Lcom/jsyn/util/soundfile/IFFParser;)Lcom/jsyn/data/FloatSample;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-super {p0, p1}, Lcom/jsyn/util/soundfile/AudioFileParser;->load(Lcom/jsyn/util/soundfile/IFFParser;)Lcom/jsyn/data/FloatSample;

    move-result-object p1

    return-object p1
.end method

.method parseCOMMChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V
    .locals 4
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortBig()S

    move-result v0

    iput-short v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->samplesPerFrame:S

    .line 85
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntBig()I

    move-result v0

    iput v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->numFrames:I

    .line 86
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortBig()S

    move-result v0

    iput v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->bitsPerSample:I

    .line 87
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/AIFFFileParser;->read80BitFloat()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->frameRate:D

    .line 88
    const/16 v0, 0x12

    if-le p2, v0, :cond_3

    .line 89
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntBig()I

    move-result v0

    .line 91
    .local v0, "format":I
    const v1, 0x464c3332

    if-eq v0, v1, :cond_2

    const v1, 0x666c3332

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    const v1, 0x4e4f4e45    # 8.695033E8f

    if-ne v0, v1, :cond_1

    .line 94
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->typeFloat:Z

    goto :goto_1

    .line 96
    :cond_1
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Only 16 and 24 bit PCM or 32-bit float AIF files supported. format "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/jsyn/util/soundfile/IFFParser;->IDToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 92
    :cond_2
    :goto_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->typeFloat:Z

    .line 100
    .end local v0    # "format":I
    :cond_3
    :goto_1
    iget v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->bitsPerSample:I

    add-int/lit8 v0, v0, 0x7

    div-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->bytesPerSample:I

    .line 101
    iget v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->bytesPerSample:I

    iget-short v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->samplesPerFrame:S

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->bytesPerFrame:I

    .line 102
    return-void
.end method

.method parseINSTChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V
    .locals 8
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readByte()B

    move-result v0

    .line 108
    .local v0, "baseNote":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readByte()B

    move-result v1

    .line 109
    .local v1, "detune":I
    int-to-double v2, v0

    const-wide v4, 0x3f847ae147ae147bL    # 0.01

    int-to-double v6, v1

    mul-double/2addr v6, v4

    add-double/2addr v2, v6

    iput-wide v2, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->originalPitch:D

    .line 111
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readByte()B

    move-result v2

    .line 112
    .local v2, "lowNote":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readByte()B

    move-result v3

    .line 114
    .local v3, "highNote":I
    const-wide/16 v4, 0x2

    invoke-virtual {p1, v4, v5}, Lcom/jsyn/util/soundfile/IFFParser;->skip(J)J

    .line 115
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortBig()S

    move-result v4

    .line 117
    .local v4, "gain":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortBig()S

    move-result v5

    .line 118
    .local v5, "playMode":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortBig()S

    move-result v6

    iput v6, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->sustainBeginID:I

    .line 119
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortBig()S

    move-result v6

    iput v6, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->sustainEndID:I

    .line 121
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortBig()S

    move-result v5

    .line 122
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortBig()S

    move-result v6

    iput v6, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->releaseBeginID:I

    .line 123
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortBig()S

    move-result v6

    iput v6, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->releaseEndID:I

    .line 124
    return-void
.end method

.method parseMARKChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V
    .locals 12
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->getOffset()J

    move-result-wide v0

    .line 157
    .local v0, "startOffset":J
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortBig()S

    move-result v2

    .line 160
    .local v2, "numCuePoints":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v2, :cond_2

    .line 163
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->getOffset()J

    move-result-wide v4

    sub-long/2addr v4, v0

    .line 164
    .local v4, "numInMark":J
    int-to-long v6, p2

    cmp-long v6, v4, v6

    if-ltz v6, :cond_0

    .line 165
    goto :goto_1

    .line 168
    :cond_0
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortBig()S

    move-result v6

    .line 169
    .local v6, "uniqueID":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntBig()I

    move-result v7

    .line 170
    .local v7, "position":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v8

    .line 171
    .local v8, "len":I
    invoke-virtual {p0, p1, v8}, Lcom/jsyn/util/soundfile/AIFFFileParser;->parseString(Lcom/jsyn/util/soundfile/IFFParser;I)Ljava/lang/String;

    move-result-object v9

    .line 172
    .local v9, "markerName":Ljava/lang/String;
    and-int/lit8 v10, v8, 0x1

    if-nez v10, :cond_1

    .line 173
    const-wide/16 v10, 0x1

    invoke-virtual {p1, v10, v11}, Lcom/jsyn/util/soundfile/IFFParser;->skip(J)J

    .line 176
    :cond_1
    invoke-virtual {p0, v6}, Lcom/jsyn/util/soundfile/AIFFFileParser;->findOrCreateCuePoint(I)Lcom/jsyn/data/SampleMarker;

    move-result-object v10

    .line 177
    .local v10, "cuePoint":Lcom/jsyn/data/SampleMarker;
    iput v7, v10, Lcom/jsyn/data/SampleMarker;->position:I

    .line 178
    iput-object v9, v10, Lcom/jsyn/data/SampleMarker;->name:Ljava/lang/String;

    .line 160
    .end local v4    # "numInMark":J
    .end local v6    # "uniqueID":I
    .end local v7    # "position":I
    .end local v8    # "len":I
    .end local v9    # "markerName":Ljava/lang/String;
    .end local v10    # "cuePoint":Lcom/jsyn/data/SampleMarker;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 180
    .end local v3    # "i":I
    :cond_2
    :goto_1
    return-void
.end method

.method parseSSNDChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V
    .locals 6
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntBig()I

    move-result v0

    .line 141
    .local v0, "offset":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntBig()I

    .line 142
    int-to-long v1, v0

    invoke-virtual {p1, v1, v2}, Lcom/jsyn/util/soundfile/IFFParser;->skip(J)J

    .line 143
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->getOffset()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->dataPosition:J

    .line 144
    add-int/lit8 v1, p2, -0x8

    sub-int/2addr v1, v0

    .line 145
    .local v1, "numBytes":I
    iget-boolean v2, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->ifLoadData:Z

    if-eqz v2, :cond_0

    .line 146
    new-array v2, v1, [B

    iput-object v2, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->byteData:[B

    .line 147
    iget-object v2, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->byteData:[B

    invoke-virtual {p1, v2}, Lcom/jsyn/util/soundfile/IFFParser;->read([B)I

    move-result v2

    int-to-long v2, v2

    .local v2, "numRead":J
    goto :goto_0

    .line 149
    .end local v2    # "numRead":J
    :cond_0
    int-to-long v2, v1

    invoke-virtual {p1, v2, v3}, Lcom/jsyn/util/soundfile/IFFParser;->skip(J)J

    move-result-wide v2

    .line 151
    .restart local v2    # "numRead":J
    :goto_0
    int-to-long v4, v1

    cmp-long v4, v2, v4

    if-nez v4, :cond_1

    .line 153
    return-void

    .line 152
    :cond_1
    new-instance v4, Ljava/io/EOFException;

    const-string v5, "AIFF data chunk too short!"

    invoke-direct {v4, v5}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method read80BitFloat()D
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    const/16 v0, 0xa

    new-array v0, v0, [B

    .line 76
    .local v0, "bytes":[B
    iget-object v1, p0, Lcom/jsyn/util/soundfile/AIFFFileParser;->parser:Lcom/jsyn/util/soundfile/IFFParser;

    invoke-virtual {v1, v0}, Lcom/jsyn/util/soundfile/IFFParser;->read([B)I

    .line 77
    const/4 v1, 0x0

    aget-byte v1, v0, v1

    and-int/lit8 v1, v1, 0x3f

    shl-int/lit8 v1, v1, 0x8

    const/4 v2, 0x1

    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v1, v3

    .line 78
    .local v1, "exp":I
    const/4 v3, 0x2

    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    const/4 v4, 0x3

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    const/4 v4, 0x4

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    .line 80
    .local v3, "mant":I
    int-to-double v4, v3

    rsub-int/lit8 v6, v1, 0x16

    shl-int/2addr v2, v6

    int-to-double v6, v2

    div-double/2addr v4, v6

    return-wide v4
.end method
