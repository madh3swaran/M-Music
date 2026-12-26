.class public Lcom/jsyn/util/WaveFileWriter;
.super Ljava/lang/Object;
.source "WaveFileWriter.java"

# interfaces
.implements Lcom/jsyn/io/AudioOutputStream;


# static fields
.field private static final PCM24_MAX:I = 0x7fffff

.field private static final PCM24_MIN:I = -0x800000

.field private static final WAVE_FORMAT_PCM:S = 0x1s


# instance fields
.field private bitsPerSample:I

.field private bytesWritten:I

.field private dataSizePosition:J

.field private frameRate:I

.field private headerWritten:Z

.field private outputFile:Ljava/io/File;

.field private outputStream:Ljava/io/OutputStream;

.field private riffSizePosition:J

.field private samplesPerFrame:I


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 2
    .param p1, "outputFile"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/util/WaveFileWriter;->riffSizePosition:J

    .line 48
    iput-wide v0, p0, Lcom/jsyn/util/WaveFileWriter;->dataSizePosition:J

    .line 49
    const v0, 0xac44

    iput v0, p0, Lcom/jsyn/util/WaveFileWriter;->frameRate:I

    .line 50
    const/4 v0, 0x1

    iput v0, p0, Lcom/jsyn/util/WaveFileWriter;->samplesPerFrame:I

    .line 51
    const/16 v0, 0x10

    iput v0, p0, Lcom/jsyn/util/WaveFileWriter;->bitsPerSample:I

    .line 54
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/util/WaveFileWriter;->headerWritten:Z

    .line 65
    iput-object p1, p0, Lcom/jsyn/util/WaveFileWriter;->outputFile:Ljava/io/File;

    .line 66
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 67
    .local v0, "fileOut":Ljava/io/FileOutputStream;
    new-instance v1, Ljava/io/BufferedOutputStream;

    invoke-direct {v1, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v1, p0, Lcom/jsyn/util/WaveFileWriter;->outputStream:Ljava/io/OutputStream;

    .line 68
    return-void
.end method

.method private fixSizes()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 268
    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/jsyn/util/WaveFileWriter;->outputFile:Ljava/io/File;

    const-string v2, "rw"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 271
    .local v0, "randomFile":Ljava/io/RandomAccessFile;
    :try_start_0
    iget v1, p0, Lcom/jsyn/util/WaveFileWriter;->bytesWritten:I

    int-to-long v1, v1

    .line 272
    .local v1, "end":J
    iget-wide v3, p0, Lcom/jsyn/util/WaveFileWriter;->riffSizePosition:J

    sub-long v3, v1, v3

    long-to-int v3, v3

    add-int/lit8 v3, v3, -0x4

    .line 273
    .local v3, "riffSize":I
    iget-wide v4, p0, Lcom/jsyn/util/WaveFileWriter;->riffSizePosition:J

    invoke-virtual {v0, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 274
    invoke-direct {p0, v0, v3}, Lcom/jsyn/util/WaveFileWriter;->writeRandomIntLittle(Ljava/io/RandomAccessFile;I)V

    .line 276
    iget-wide v4, p0, Lcom/jsyn/util/WaveFileWriter;->dataSizePosition:J

    sub-long v4, v1, v4

    long-to-int v4, v4

    add-int/lit8 v4, v4, -0x4

    .line 277
    .local v4, "dataSize":I
    iget-wide v5, p0, Lcom/jsyn/util/WaveFileWriter;->dataSizePosition:J

    invoke-virtual {v0, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 278
    invoke-direct {p0, v0, v4}, Lcom/jsyn/util/WaveFileWriter;->writeRandomIntLittle(Ljava/io/RandomAccessFile;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 280
    .end local v1    # "end":J
    .end local v3    # "riffSize":I
    .end local v4    # "dataSize":I
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 281
    nop

    .line 282
    return-void

    .line 280
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 281
    throw v1
.end method

.method private writeByte(I)V
    .locals 1
    .param p1, "b"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    iget-object v0, p0, Lcom/jsyn/util/WaveFileWriter;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 182
    iget v0, p0, Lcom/jsyn/util/WaveFileWriter;->bytesWritten:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jsyn/util/WaveFileWriter;->bytesWritten:I

    .line 183
    return-void
.end method

.method private writeHeader()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 207
    invoke-direct {p0}, Lcom/jsyn/util/WaveFileWriter;->writeRiffHeader()V

    .line 208
    invoke-virtual {p0}, Lcom/jsyn/util/WaveFileWriter;->writeFormatChunk()V

    .line 209
    invoke-virtual {p0}, Lcom/jsyn/util/WaveFileWriter;->writeDataChunkHeader()V

    .line 210
    iget-object v0, p0, Lcom/jsyn/util/WaveFileWriter;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 211
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/util/WaveFileWriter;->headerWritten:Z

    .line 212
    return-void
.end method

.method private writePCM16(D)V
    .locals 5
    .param p1, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    const-wide v0, 0x40dfffc000000000L    # 32767.0

    mul-double/2addr v0, p1

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    const-wide/high16 v2, -0x3f20000000000000L    # -32768.0

    sub-double/2addr v0, v2

    .line 154
    .local v0, "temp":D
    double-to-int v2, v0

    const/16 v3, -0x8000

    add-int/2addr v2, v3

    .line 155
    .local v2, "sample":I
    const/16 v4, 0x7fff

    if-le v2, v4, :cond_0

    .line 156
    const/16 v2, 0x7fff

    goto :goto_0

    .line 157
    :cond_0
    if-ge v2, v3, :cond_1

    .line 158
    const/16 v2, -0x8000

    .line 160
    :cond_1
    :goto_0
    invoke-direct {p0, v2}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 161
    shr-int/lit8 v3, v2, 0x8

    invoke-direct {p0, v3}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 162
    return-void
.end method

.method private writePCM24(D)V
    .locals 5
    .param p1, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    const-wide v0, 0x415fffffc0000000L    # 8388607.0

    mul-double/2addr v0, p1

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    const-wide/high16 v2, -0x3ea0000000000000L    # -8388608.0

    sub-double/2addr v0, v2

    .line 137
    .local v0, "temp":D
    double-to-int v2, v0

    const/high16 v3, -0x800000    # Float.NEGATIVE_INFINITY

    add-int/2addr v2, v3

    .line 139
    .local v2, "sample":I
    const v4, 0x7fffff

    if-le v2, v4, :cond_0

    .line 140
    const v2, 0x7fffff

    goto :goto_0

    .line 141
    :cond_0
    if-ge v2, v3, :cond_1

    .line 142
    const/high16 v2, -0x800000    # Float.NEGATIVE_INFINITY

    .line 145
    :cond_1
    :goto_0
    invoke-direct {p0, v2}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 146
    shr-int/lit8 v3, v2, 0x8

    invoke-direct {p0, v3}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 147
    shr-int/lit8 v3, v2, 0x10

    invoke-direct {p0, v3}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 148
    return-void
.end method

.method private writeRandomIntLittle(Ljava/io/RandomAccessFile;I)V
    .locals 3
    .param p1, "randomFile"    # Ljava/io/RandomAccessFile;
    .param p2, "n"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 285
    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 286
    .local v0, "buffer":[B
    const/4 v1, 0x0

    int-to-byte v2, p2

    aput-byte v2, v0, v1

    .line 287
    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    .line 288
    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    const/4 v2, 0x2

    aput-byte v1, v0, v2

    .line 289
    shr-int/lit8 v1, p2, 0x18

    int-to-byte v1, v1

    const/4 v2, 0x3

    aput-byte v1, v0, v2

    .line 290
    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 291
    return-void
.end method

.method private writeRiffHeader()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 218
    const/16 v0, 0x52

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 219
    const/16 v0, 0x49

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 220
    const/16 v0, 0x46

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 221
    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 222
    iget v0, p0, Lcom/jsyn/util/WaveFileWriter;->bytesWritten:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/jsyn/util/WaveFileWriter;->riffSizePosition:J

    .line 223
    const v0, 0x7fffffff

    invoke-virtual {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeIntLittle(I)V

    .line 224
    const/16 v0, 0x57

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 225
    const/16 v0, 0x41

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 226
    const/16 v0, 0x56

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 227
    const/16 v0, 0x45

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 228
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lcom/jsyn/util/WaveFileWriter;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 105
    invoke-direct {p0}, Lcom/jsyn/util/WaveFileWriter;->fixSizes()V

    .line 106
    return-void
.end method

.method public getBitsPerSample()I
    .locals 1

    .line 99
    iget v0, p0, Lcom/jsyn/util/WaveFileWriter;->bitsPerSample:I

    return v0
.end method

.method public getFrameRate()I
    .locals 1

    .line 78
    iget v0, p0, Lcom/jsyn/util/WaveFileWriter;->frameRate:I

    return v0
.end method

.method public getSamplesPerFrame()I
    .locals 1

    .line 87
    iget v0, p0, Lcom/jsyn/util/WaveFileWriter;->samplesPerFrame:I

    return v0
.end method

.method public setBitsPerSample(I)V
    .locals 3
    .param p1, "bits"    # I

    .line 92
    const/16 v0, 0x10

    if-eq p1, v0, :cond_1

    const/16 v0, 0x18

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Only 16 or 24 bits per sample allowed. Not "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 95
    :cond_1
    :goto_0
    iput p1, p0, Lcom/jsyn/util/WaveFileWriter;->bitsPerSample:I

    .line 96
    return-void
.end method

.method public setFrameRate(I)V
    .locals 0
    .param p1, "frameRate"    # I

    .line 74
    iput p1, p0, Lcom/jsyn/util/WaveFileWriter;->frameRate:I

    .line 75
    return-void
.end method

.method public setSamplesPerFrame(I)V
    .locals 0
    .param p1, "samplesPerFrame"    # I

    .line 83
    iput p1, p0, Lcom/jsyn/util/WaveFileWriter;->samplesPerFrame:I

    .line 84
    return-void
.end method

.method public write(D)V
    .locals 2
    .param p1, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    iget-boolean v0, p0, Lcom/jsyn/util/WaveFileWriter;->headerWritten:Z

    if-nez v0, :cond_0

    .line 123
    invoke-direct {p0}, Lcom/jsyn/util/WaveFileWriter;->writeHeader()V

    .line 126
    :cond_0
    iget v0, p0, Lcom/jsyn/util/WaveFileWriter;->bitsPerSample:I

    const/16 v1, 0x18

    if-ne v0, v1, :cond_1

    .line 127
    invoke-direct {p0, p1, p2}, Lcom/jsyn/util/WaveFileWriter;->writePCM24(D)V

    goto :goto_0

    .line 129
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/jsyn/util/WaveFileWriter;->writePCM16(D)V

    .line 131
    :goto_0
    return-void
.end method

.method public write([D)V
    .locals 2
    .param p1, "buffer"    # [D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/util/WaveFileWriter;->write([DII)V

    .line 112
    return-void
.end method

.method public write([DII)V
    .locals 3
    .param p1, "buffer"    # [D
    .param p2, "start"    # I
    .param p3, "count"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_0

    .line 168
    add-int v1, p2, v0

    aget-wide v1, p1, v1

    invoke-virtual {p0, v1, v2}, Lcom/jsyn/util/WaveFileWriter;->write(D)V

    .line 167
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 170
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public write([F)V
    .locals 2
    .param p1, "buffer"    # [F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/util/WaveFileWriter;->write([FII)V

    .line 117
    return-void
.end method

.method public write([FII)V
    .locals 3
    .param p1, "buffer"    # [F
    .param p2, "start"    # I
    .param p3, "count"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 174
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_0

    .line 175
    add-int v1, p2, v0

    aget v1, p1, v1

    float-to-double v1, v1

    invoke-virtual {p0, v1, v2}, Lcom/jsyn/util/WaveFileWriter;->write(D)V

    .line 174
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 177
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public writeDataChunkHeader()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    const/16 v0, 0x64

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 257
    const/16 v0, 0x61

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 258
    const/16 v1, 0x74

    invoke-direct {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 259
    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 260
    iget v0, p0, Lcom/jsyn/util/WaveFileWriter;->bytesWritten:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/jsyn/util/WaveFileWriter;->dataSizePosition:J

    .line 261
    const v0, 0x7fffffff

    invoke-virtual {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeIntLittle(I)V

    .line 262
    return-void
.end method

.method public writeFormatChunk()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 234
    iget v0, p0, Lcom/jsyn/util/WaveFileWriter;->bitsPerSample:I

    add-int/lit8 v0, v0, 0x7

    div-int/lit8 v0, v0, 0x8

    .line 236
    .local v0, "bytesPerSample":I
    const/16 v1, 0x66

    invoke-direct {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 237
    const/16 v1, 0x6d

    invoke-direct {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 238
    const/16 v1, 0x74

    invoke-direct {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 239
    const/16 v1, 0x20

    invoke-direct {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 240
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeIntLittle(I)V

    .line 241
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeShortLittle(S)V

    .line 242
    iget v1, p0, Lcom/jsyn/util/WaveFileWriter;->samplesPerFrame:I

    int-to-short v1, v1

    invoke-virtual {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeShortLittle(S)V

    .line 243
    iget v1, p0, Lcom/jsyn/util/WaveFileWriter;->frameRate:I

    invoke-virtual {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeIntLittle(I)V

    .line 245
    iget v1, p0, Lcom/jsyn/util/WaveFileWriter;->frameRate:I

    iget v2, p0, Lcom/jsyn/util/WaveFileWriter;->samplesPerFrame:I

    mul-int/2addr v1, v2

    mul-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeIntLittle(I)V

    .line 247
    iget v1, p0, Lcom/jsyn/util/WaveFileWriter;->samplesPerFrame:I

    mul-int/2addr v1, v0

    int-to-short v1, v1

    invoke-virtual {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeShortLittle(S)V

    .line 248
    iget v1, p0, Lcom/jsyn/util/WaveFileWriter;->bitsPerSample:I

    int-to-short v1, v1

    invoke-virtual {p0, v1}, Lcom/jsyn/util/WaveFileWriter;->writeShortLittle(S)V

    .line 249
    return-void
.end method

.method public writeIntLittle(I)V
    .locals 1
    .param p1, "n"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    invoke-direct {p0, p1}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 190
    shr-int/lit8 v0, p1, 0x8

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 191
    shr-int/lit8 v0, p1, 0x10

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 192
    shr-int/lit8 v0, p1, 0x18

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 193
    return-void
.end method

.method public writeShortLittle(S)V
    .locals 1
    .param p1, "n"    # S
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 199
    invoke-direct {p0, p1}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 200
    shr-int/lit8 v0, p1, 0x8

    invoke-direct {p0, v0}, Lcom/jsyn/util/WaveFileWriter;->writeByte(I)V

    .line 201
    return-void
.end method
