.class Lcom/jsyn/util/soundfile/WAVEFileParser;
.super Lcom/jsyn/util/soundfile/AudioFileParser;
.source "WAVEFileParser.java"

# interfaces
.implements Lcom/jsyn/util/soundfile/ChunkHandler;


# static fields
.field static final CUE_ID:I = 0x63756520

.field static final DATA_ID:I = 0x64617461

.field static final FACT_ID:I = 0x66616374

.field static final FMT_ID:I = 0x666d7420

.field static final KSDATAFORMAT_SUBTYPE_IEEE_FLOAT:[B

.field static final KSDATAFORMAT_SUBTYPE_PCM:[B

.field static final LABL_ID:I = 0x6c61626c

.field static final LTXT_ID:I = 0x6c747874

.field static final SMPL_ID:I = 0x736d706c

.field static final WAVE_FORMAT_EXTENSIBLE:S = -0x2s

.field static final WAVE_FORMAT_IEEE_FLOAT:S = 0x3s

.field static final WAVE_FORMAT_PCM:S = 0x1s

.field static final WAVE_ID:I = 0x57415645


# instance fields
.field blockAlign:I

.field private format:S

.field private numFactSamples:I

.field samplesPerBlock:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 32
    const/16 v0, 0x10

    new-array v1, v0, [B

    fill-array-data v1, :array_0

    sput-object v1, Lcom/jsyn/util/soundfile/WAVEFileParser;->KSDATAFORMAT_SUBTYPE_IEEE_FLOAT:[B

    .line 35
    new-array v0, v0, [B

    fill-array-data v0, :array_1

    sput-object v0, Lcom/jsyn/util/soundfile/WAVEFileParser;->KSDATAFORMAT_SUBTYPE_PCM:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x3t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x10t
        0x0t
        -0x80t
        0x0t
        0x0t
        -0x56t
        0x0t
        0x38t
        -0x65t
        0x71t
    .end array-data

    :array_1
    .array-data 1
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x10t
        0x0t
        -0x80t
        0x0t
        0x0t
        -0x56t
        0x0t
        0x38t
        -0x65t
        0x71t
    .end array-data
.end method

.method constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Lcom/jsyn/util/soundfile/AudioFileParser;-><init>()V

    .line 48
    const/4 v0, 0x0

    iput v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->samplesPerBlock:I

    .line 49
    iput v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->blockAlign:I

    .line 50
    iput v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->numFactSamples:I

    .line 54
    return-void
.end method

.method private calculateNumFrames(I)I
    .locals 1
    .param p1, "numBytes"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    iget v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->numFactSamples:I

    if-lez v0, :cond_0

    .line 184
    iget v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->numFactSamples:I

    .local v0, "nFrames":I
    goto :goto_0

    .line 186
    .end local v0    # "nFrames":I
    :cond_0
    invoke-direct {p0, p1}, Lcom/jsyn/util/soundfile/WAVEFileParser;->convertByteToFrame(I)I

    move-result v0

    .line 188
    .restart local v0    # "nFrames":I
    :goto_0
    return v0
.end method

.method private convertByteToFrame(I)I
    .locals 3
    .param p1, "byteOffset"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    iget v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->blockAlign:I

    if-eqz v0, :cond_1

    .line 174
    iget-short v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->samplesPerFrame:S

    if-eqz v0, :cond_0

    .line 177
    iget v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->samplesPerBlock:I

    mul-int/2addr v0, p1

    iget-short v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->samplesPerFrame:S

    iget v2, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->blockAlign:I

    mul-int/2addr v1, v2

    div-int/2addr v0, v1

    return v0

    .line 175
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "WAV file has samplesPerFrame = zero"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 172
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "WAV file has bytesPerBlock = zero"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private matchBytes([B[B)Z
    .locals 4
    .param p1, "bar1"    # [B
    .param p2, "bar2"    # [B

    .line 161
    array-length v0, p1

    array-length v1, p2

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 162
    return v2

    .line 163
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_2

    .line 164
    aget-byte v1, p1, v0

    aget-byte v3, p2, v0

    if-eq v1, v3, :cond_1

    .line 165
    return v2

    .line 163
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 167
    .end local v0    # "i":I
    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method private readFraction(Lcom/jsyn/util/soundfile/IFFParser;)D
    .locals 8
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    const-wide v0, 0xffffffffL

    .line 197
    .local v0, "maxFraction":J
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v2

    int-to-long v2, v2

    and-long/2addr v2, v0

    .line 198
    .local v2, "fraction":J
    long-to-double v4, v2

    long-to-double v6, v0

    div-double/2addr v4, v6

    return-wide v4
.end method


# virtual methods
.method finish()Lcom/jsyn/data/FloatSample;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->byteData:[B

    if-eqz v0, :cond_5

    .line 61
    iget v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->numFrames:I

    iget-short v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->samplesPerFrame:S

    mul-int/2addr v0, v1

    new-array v0, v0, [F

    .line 62
    .local v0, "floatData":[F
    iget v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bitsPerSample:I

    const/16 v2, 0x10

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 63
    iget-object v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->byteData:[B

    iget-object v2, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->byteData:[B

    array-length v2, v2

    invoke-static {v1, v3, v2, v0, v3}, Lcom/jsyn/util/SampleLoader;->decodeLittleI16ToF32([BII[FI)V

    goto :goto_0

    .line 64
    :cond_0
    iget v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bitsPerSample:I

    const/16 v2, 0x18

    if-ne v1, v2, :cond_1

    .line 65
    iget-object v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->byteData:[B

    iget-object v2, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->byteData:[B

    array-length v2, v2

    invoke-static {v1, v3, v2, v0, v3}, Lcom/jsyn/util/SampleLoader;->decodeLittleI24ToF32([BII[FI)V

    goto :goto_0

    .line 66
    :cond_1
    iget v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bitsPerSample:I

    const/16 v2, 0x20

    if-ne v1, v2, :cond_4

    .line 67
    iget-short v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->format:S

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    .line 68
    iget-object v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->byteData:[B

    iget-object v2, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->byteData:[B

    array-length v2, v2

    invoke-static {v1, v3, v2, v0, v3}, Lcom/jsyn/util/SampleLoader;->decodeLittleF32ToF32([BII[FI)V

    goto :goto_0

    .line 69
    :cond_2
    iget-short v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->format:S

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    .line 70
    iget-object v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->byteData:[B

    iget-object v2, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->byteData:[B

    array-length v2, v2

    invoke-static {v1, v3, v2, v0, v3}, Lcom/jsyn/util/SampleLoader;->decodeLittleI32ToF32([BII[FI)V

    .line 78
    :goto_0
    invoke-virtual {p0, v0}, Lcom/jsyn/util/soundfile/WAVEFileParser;->makeSample([F)Lcom/jsyn/data/FloatSample;

    move-result-object v1

    return-object v1

    .line 72
    :cond_3
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "WAV: Unsupported format = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-short v3, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->format:S

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 75
    :cond_4
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "WAV: Unsupported bitsPerSample = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bitsPerSample:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 59
    .end local v0    # "floatData":[F
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "No data found in audio sample."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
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

    .line 268
    sparse-switch p2, :sswitch_data_0

    goto :goto_0

    .line 282
    :sswitch_0
    invoke-virtual {p0, p1, p3}, Lcom/jsyn/util/soundfile/WAVEFileParser;->parseSmplChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V

    .line 283
    goto :goto_0

    .line 288
    :sswitch_1
    invoke-virtual {p0, p1, p3}, Lcom/jsyn/util/soundfile/WAVEFileParser;->parseLtxtChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V

    .line 289
    goto :goto_0

    .line 285
    :sswitch_2
    invoke-virtual {p0, p1, p3}, Lcom/jsyn/util/soundfile/WAVEFileParser;->parseLablChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V

    .line 286
    goto :goto_0

    .line 270
    :sswitch_3
    invoke-virtual {p0, p1, p3}, Lcom/jsyn/util/soundfile/WAVEFileParser;->parseFmtChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V

    .line 271
    goto :goto_0

    .line 279
    :sswitch_4
    invoke-virtual {p0, p1, p3}, Lcom/jsyn/util/soundfile/WAVEFileParser;->parseFactChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V

    .line 280
    goto :goto_0

    .line 273
    :sswitch_5
    invoke-virtual {p0, p1, p3}, Lcom/jsyn/util/soundfile/WAVEFileParser;->parseDataChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V

    .line 274
    goto :goto_0

    .line 276
    :sswitch_6
    invoke-virtual {p0, p1, p3}, Lcom/jsyn/util/soundfile/WAVEFileParser;->parseCueChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V

    .line 277
    nop

    .line 293
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x63756520 -> :sswitch_6
        0x64617461 -> :sswitch_5
        0x66616374 -> :sswitch_4
        0x666d7420 -> :sswitch_3
        0x6c61626c -> :sswitch_2
        0x6c747874 -> :sswitch_1
        0x736d706c -> :sswitch_0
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

    .line 255
    const v0, 0x52494646

    if-ne p2, v0, :cond_1

    const v0, 0x57415645

    if-ne p4, v0, :cond_0

    goto :goto_0

    .line 256
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad WAV form type = "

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

    .line 257
    :cond_1
    :goto_0
    return-void
.end method

.method isLittleEndian()Z
    .locals 1

    .line 300
    const/4 v0, 0x1

    return v0
.end method

.method parseCueChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V
    .locals 6
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v0

    .line 93
    .local v0, "numCuePoints":I
    add-int/lit8 v1, p2, -0x4

    mul-int/lit8 v2, v0, 0x18

    if-ne v1, v2, :cond_1

    .line 95
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 96
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v2

    .line 97
    .local v2, "dwName":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v3

    .line 98
    .local v3, "position":I
    const-wide/16 v4, 0xc

    invoke-virtual {p1, v4, v5}, Lcom/jsyn/util/soundfile/IFFParser;->skip(J)J

    .line 99
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v4

    .line 100
    .local v4, "sampleOffset":I
    invoke-virtual {p0, v2}, Lcom/jsyn/util/soundfile/WAVEFileParser;->findOrCreateCuePoint(I)Lcom/jsyn/data/SampleMarker;

    move-result-object v5

    .line 101
    .local v5, "cuePoint":Lcom/jsyn/data/SampleMarker;
    iput v3, v5, Lcom/jsyn/data/SampleMarker;->position:I

    .line 95
    .end local v2    # "dwName":I
    .end local v3    # "position":I
    .end local v4    # "sampleOffset":I
    .end local v5    # "cuePoint":Lcom/jsyn/data/SampleMarker;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 103
    .end local v1    # "i":I
    :cond_0
    return-void

    .line 94
    :cond_1
    new-instance v1, Ljava/io/EOFException;

    const-string v2, "Cue chunk too short!"

    invoke-direct {v1, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method parseDataChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V
    .locals 5
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->getOffset()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->dataPosition:J

    .line 240
    iget-boolean v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->ifLoadData:Z

    if-eqz v0, :cond_0

    .line 241
    new-array v0, p2, [B

    iput-object v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->byteData:[B

    .line 242
    iget-object v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->byteData:[B

    invoke-virtual {p1, v0}, Lcom/jsyn/util/soundfile/IFFParser;->read([B)I

    move-result v0

    int-to-long v0, v0

    .local v0, "numRead":J
    goto :goto_0

    .line 244
    .end local v0    # "numRead":J
    :cond_0
    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Lcom/jsyn/util/soundfile/IFFParser;->skip(J)J

    move-result-wide v0

    .line 246
    .restart local v0    # "numRead":J
    :goto_0
    int-to-long v2, p2

    cmp-long v2, v0, v2

    if-nez v2, :cond_1

    .line 250
    invoke-direct {p0, p2}, Lcom/jsyn/util/soundfile/WAVEFileParser;->calculateNumFrames(I)I

    move-result v2

    iput v2, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->numFrames:I

    .line 251
    return-void

    .line 247
    :cond_1
    new-instance v2, Ljava/io/EOFException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "WAV data chunk too short! Read "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " instead of "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method parseFactChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V
    .locals 1
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 234
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v0

    iput v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->numFactSamples:I

    .line 235
    return-void
.end method

.method parseFmtChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V
    .locals 8
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortLittle()S

    move-result v0

    iput-short v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->format:S

    .line 128
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortLittle()S

    move-result v0

    iput-short v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->samplesPerFrame:S

    .line 129
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v0

    int-to-double v0, v0

    iput-wide v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->frameRate:D

    .line 130
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    .line 131
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortLittle()S

    move-result v0

    iput v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->blockAlign:I

    .line 132
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortLittle()S

    move-result v0

    iput v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bitsPerSample:I

    .line 133
    iget v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->blockAlign:I

    iput v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bytesPerFrame:I

    .line 134
    iget v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bytesPerFrame:I

    iget-short v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->samplesPerFrame:S

    div-int/2addr v0, v1

    iput v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bytesPerSample:I

    .line 135
    iget v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->blockAlign:I

    mul-int/lit8 v0, v0, 0x8

    iget v1, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bitsPerSample:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->samplesPerBlock:I

    .line 137
    iget-short v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->format:S

    const/4 v1, -0x2

    const/4 v2, 0x3

    const/16 v3, 0x10

    const/4 v4, 0x1

    if-ne v0, v1, :cond_1

    .line 138
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortLittle()S

    move-result v0

    .line 139
    .local v0, "extraSize":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readShortLittle()S

    move-result v1

    .line 140
    .local v1, "validBitsPerSample":S
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v5

    .line 141
    .local v5, "channelMask":I
    new-array v6, v3, [B

    .line 142
    .local v6, "guid":[B
    invoke-virtual {p1, v6}, Lcom/jsyn/util/soundfile/IFFParser;->read([B)I

    .line 143
    sget-object v7, Lcom/jsyn/util/soundfile/WAVEFileParser;->KSDATAFORMAT_SUBTYPE_IEEE_FLOAT:[B

    invoke-direct {p0, v6, v7}, Lcom/jsyn/util/soundfile/WAVEFileParser;->matchBytes([B[B)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 144
    iput-short v2, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->format:S

    goto :goto_0

    .line 145
    :cond_0
    sget-object v7, Lcom/jsyn/util/soundfile/WAVEFileParser;->KSDATAFORMAT_SUBTYPE_PCM:[B

    invoke-direct {p0, v6, v7}, Lcom/jsyn/util/soundfile/WAVEFileParser;->matchBytes([B[B)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 146
    iput-short v4, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->format:S

    .line 149
    .end local v0    # "extraSize":I
    .end local v1    # "validBitsPerSample":S
    .end local v5    # "channelMask":I
    .end local v6    # "guid":[B
    :cond_1
    :goto_0
    iget-short v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->format:S

    if-eq v0, v4, :cond_3

    iget-short v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->format:S

    if-ne v0, v2, :cond_2

    goto :goto_1

    .line 150
    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Only WAVE_FORMAT_PCM and WAVE_FORMAT_IEEE_FLOAT supported. format = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-short v2, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->format:S

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 153
    :cond_3
    :goto_1
    iget v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bitsPerSample:I

    if-eq v0, v3, :cond_5

    iget v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bitsPerSample:I

    const/16 v1, 0x18

    if-eq v0, v1, :cond_5

    iget v0, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bitsPerSample:I

    const/16 v1, 0x20

    if-ne v0, v1, :cond_4

    goto :goto_2

    .line 154
    :cond_4
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Only 16 and 24 bit PCM or 32-bit float WAV files supported. width = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->bitsPerSample:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 158
    :cond_5
    :goto_2
    return-void
.end method

.method parseLablChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V
    .locals 4
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v0

    .line 107
    .local v0, "dwName":I
    add-int/lit8 v1, p2, -0x4

    add-int/lit8 v1, v1, -0x1

    .line 108
    .local v1, "textLength":I
    invoke-virtual {p0, p1, v1}, Lcom/jsyn/util/soundfile/WAVEFileParser;->parseString(Lcom/jsyn/util/soundfile/IFFParser;I)Ljava/lang/String;

    move-result-object v2

    .line 109
    .local v2, "text":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/jsyn/util/soundfile/WAVEFileParser;->findOrCreateCuePoint(I)Lcom/jsyn/data/SampleMarker;

    move-result-object v3

    .line 110
    .local v3, "cuePoint":Lcom/jsyn/data/SampleMarker;
    iput-object v2, v3, Lcom/jsyn/data/SampleMarker;->name:Ljava/lang/String;

    .line 111
    return-void
.end method

.method parseLtxtChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V
    .locals 5
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v0

    .line 115
    .local v0, "dwName":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v1

    .line 116
    .local v1, "dwSampleLength":I
    const-wide/16 v2, 0xc

    invoke-virtual {p1, v2, v3}, Lcom/jsyn/util/soundfile/IFFParser;->skip(J)J

    .line 117
    add-int/lit8 v2, p2, -0x18

    add-int/lit8 v2, v2, -0x1

    .line 119
    .local v2, "textLength":I
    if-lez v2, :cond_0

    .line 120
    invoke-virtual {p0, p1, v2}, Lcom/jsyn/util/soundfile/WAVEFileParser;->parseString(Lcom/jsyn/util/soundfile/IFFParser;I)Ljava/lang/String;

    move-result-object v3

    .line 121
    .local v3, "text":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/jsyn/util/soundfile/WAVEFileParser;->findOrCreateCuePoint(I)Lcom/jsyn/data/SampleMarker;

    move-result-object v4

    .line 122
    .local v4, "cuePoint":Lcom/jsyn/data/SampleMarker;
    iput-object v3, v4, Lcom/jsyn/data/SampleMarker;->comment:Ljava/lang/String;

    .line 124
    .end local v3    # "text":Ljava/lang/String;
    .end local v4    # "cuePoint":Lcom/jsyn/data/SampleMarker;
    :cond_0
    return-void
.end method

.method parseSmplChunk(Lcom/jsyn/util/soundfile/IFFParser;I)V
    .locals 11
    .param p1, "parser"    # Lcom/jsyn/util/soundfile/IFFParser;
    .param p2, "ckSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    .line 203
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    .line 204
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    .line 205
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v0

    .line 206
    .local v0, "unityNote":I
    invoke-direct {p0, p1}, Lcom/jsyn/util/soundfile/WAVEFileParser;->readFraction(Lcom/jsyn/util/soundfile/IFFParser;)D

    move-result-wide v1

    .line 207
    .local v1, "pitchFraction":D
    int-to-double v3, v0

    add-double/2addr v3, v1

    iput-wide v3, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->originalPitch:D

    .line 209
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    .line 210
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    .line 211
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v3

    .line 212
    .local v3, "numLoops":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    .line 214
    const v4, 0x7fffffff

    .line 215
    .local v4, "lastCueID":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    if-ge v5, v3, :cond_1

    .line 216
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v6

    .line 217
    .local v6, "cueID":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    .line 218
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v7

    .line 220
    .local v7, "loopStartPosition":I
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    .line 222
    .local v8, "loopEndPosition":I
    invoke-direct {p0, p1}, Lcom/jsyn/util/soundfile/WAVEFileParser;->readFraction(Lcom/jsyn/util/soundfile/IFFParser;)D

    move-result-wide v9

    .line 223
    .local v9, "endFraction":D
    invoke-virtual {p1}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    .line 226
    if-ge v6, v4, :cond_0

    .line 227
    iput v7, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->sustainBegin:I

    .line 228
    iput v8, p0, Lcom/jsyn/util/soundfile/WAVEFileParser;->sustainEnd:I

    .line 215
    .end local v6    # "cueID":I
    .end local v7    # "loopStartPosition":I
    .end local v8    # "loopEndPosition":I
    .end local v9    # "endFraction":D
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 231
    .end local v5    # "i":I
    :cond_1
    return-void
.end method
