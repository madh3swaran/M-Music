.class Lcom/jsyn/util/soundfile/IFFParser;
.super Ljava/io/FilterInputStream;
.source "IFFParser.java"


# static fields
.field public static final FORM_ID:I = 0x464f524d

.field public static final LIST_ID:I = 0x4c495354

.field public static final RIFF_ID:I = 0x52494646

.field static debug:Z


# instance fields
.field private fileId:I

.field private numBytesRead:J

.field private totalSize:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jsyn/util/soundfile/IFFParser;->debug:Z

    return-void
.end method

.method constructor <init>(Ljava/io/InputStream;)V
    .locals 2
    .param p1, "stream"    # Ljava/io/InputStream;

    .line 47
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 37
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    .line 38
    iput-wide v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->totalSize:J

    .line 48
    iput-wide v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    .line 49
    return-void
.end method

.method public static IDToString(I)Ljava/lang/String;
    .locals 3
    .param p0, "ID"    # I

    .line 180
    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 181
    .local v0, "bar":[B
    shr-int/lit8 v1, p0, 0x18

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    .line 182
    shr-int/lit8 v1, p0, 0x10

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    .line 183
    shr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    const/4 v2, 0x2

    aput-byte v1, v0, v2

    .line 184
    const/4 v1, 0x3

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 185
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method


# virtual methods
.method public getFileSize()J
    .locals 2

    .line 58
    iget-wide v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->totalSize:J

    return-wide v0
.end method

.method public getOffset()J
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    return-wide v0
.end method

.method public isForm(I)Z
    .locals 3
    .param p1, "ckid"    # I

    .line 264
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->isRIFF()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 265
    sparse-switch p1, :sswitch_data_0

    .line 270
    return v1

    .line 268
    :sswitch_0
    return v2

    .line 273
    :cond_0
    sparse-switch p1, :sswitch_data_1

    .line 278
    return v1

    .line 276
    :sswitch_1
    return v2

    :sswitch_data_0
    .sparse-switch
        0x4c495354 -> :sswitch_0
        0x52494646 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x464f524d -> :sswitch_1
        0x4c495354 -> :sswitch_1
    .end sparse-switch
.end method

.method public isIFF()Z
    .locals 2

    .line 257
    iget v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->fileId:I

    const v1, 0x464f524d

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isRIFF()Z
    .locals 2

    .line 253
    iget v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->fileId:I

    const v1, 0x52494646

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public parseAfterHead(Lcom/jsyn/util/soundfile/ChunkHandler;)V
    .locals 3
    .param p1, "handler"    # Lcom/jsyn/util/soundfile/ChunkHandler;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->readChunkSize()I

    move-result v0

    .line 193
    .local v0, "numBytes":I
    add-int/lit8 v1, v0, 0x8

    int-to-long v1, v1

    iput-wide v1, p0, Lcom/jsyn/util/soundfile/IFFParser;->totalSize:J

    .line 194
    iget v1, p0, Lcom/jsyn/util/soundfile/IFFParser;->fileId:I

    invoke-virtual {p0, p1, v1, v0}, Lcom/jsyn/util/soundfile/IFFParser;->parseChunk(Lcom/jsyn/util/soundfile/ChunkHandler;II)V

    .line 195
    return-void
.end method

.method parseChunk(Lcom/jsyn/util/soundfile/ChunkHandler;II)V
    .locals 7
    .param p1, "handler"    # Lcom/jsyn/util/soundfile/ChunkHandler;
    .param p2, "ckid"    # I
    .param p3, "numBytes"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->getOffset()J

    move-result-wide v0

    .line 229
    .local v0, "startOffset":J
    invoke-virtual {p0, p2}, Lcom/jsyn/util/soundfile/IFFParser;->isForm(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 230
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->readIntBig()I

    move-result v2

    .line 231
    .local v2, "type":I
    add-int/lit8 v3, p3, -0x4

    invoke-interface {p1, p0, p2, v3, v2}, Lcom/jsyn/util/soundfile/ChunkHandler;->handleForm(Lcom/jsyn/util/soundfile/IFFParser;III)V

    .line 232
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->getOffset()J

    move-result-wide v3

    .line 233
    .local v3, "endOffset":J
    sub-long v5, v3, v0

    long-to-int v5, v5

    .line 234
    .local v5, "numRead":I
    if-ge v5, p3, :cond_0

    .line 235
    sub-int v6, p3, v5

    invoke-virtual {p0, p1, p2, v6, v2}, Lcom/jsyn/util/soundfile/IFFParser;->parseForm(Lcom/jsyn/util/soundfile/ChunkHandler;III)V

    .line 236
    .end local v2    # "type":I
    :cond_0
    goto :goto_0

    .line 237
    .end local v3    # "endOffset":J
    .end local v5    # "numRead":I
    :cond_1
    invoke-interface {p1, p0, p2, p3}, Lcom/jsyn/util/soundfile/ChunkHandler;->handleChunk(Lcom/jsyn/util/soundfile/IFFParser;II)V

    .line 239
    :goto_0
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->getOffset()J

    move-result-wide v2

    .line 240
    .local v2, "endOffset":J
    sub-long v4, v2, v0

    long-to-int v4, v4

    .line 241
    .local v4, "numRead":I
    and-int/lit8 v5, p3, 0x1

    const/4 v6, 0x1

    if-ne v5, v6, :cond_2

    .line 242
    add-int/lit8 p3, p3, 0x1

    .line 243
    :cond_2
    if-ge v4, p3, :cond_3

    .line 244
    sub-int v5, p3, v4

    int-to-long v5, v5

    invoke-virtual {p0, v5, v6}, Lcom/jsyn/util/soundfile/IFFParser;->skip(J)J

    .line 245
    :cond_3
    return-void
.end method

.method parseForm(Lcom/jsyn/util/soundfile/ChunkHandler;III)V
    .locals 5
    .param p1, "handler"    # Lcom/jsyn/util/soundfile/ChunkHandler;
    .param p2, "ID"    # I
    .param p3, "numBytes"    # I
    .param p4, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    nop

    :goto_0
    const/16 v0, 0x8

    if-le p3, v0, :cond_2

    .line 203
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->readIntBig()I

    move-result v0

    .line 204
    .local v0, "ckid":I
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->readChunkSize()I

    move-result v1

    .line 205
    .local v1, "size":I
    add-int/lit8 p3, p3, -0x8

    .line 206
    if-ltz v1, :cond_1

    .line 210
    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/util/soundfile/IFFParser;->parseChunk(Lcom/jsyn/util/soundfile/ChunkHandler;II)V

    .line 211
    and-int/lit8 v2, v1, 0x1

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 212
    add-int/lit8 v1, v1, 0x1

    .line 213
    :cond_0
    sub-int/2addr p3, v1

    .line 214
    .end local v0    # "ckid":I
    .end local v1    # "size":I
    goto :goto_0

    .line 207
    .restart local v0    # "ckid":I
    .restart local v1    # "size":I
    :cond_1
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bad IFF chunk Size: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/jsyn/util/soundfile/IFFParser;->IDToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " = 0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 208
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", Size = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 216
    .end local v0    # "ckid":I
    .end local v1    # "size":I
    :cond_2
    if-lez p3, :cond_3

    .line 217
    int-to-long v0, p3

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/util/soundfile/IFFParser;->skip(J)J

    .line 219
    :cond_3
    return-void
.end method

.method public read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    iget-wide v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    .line 75
    invoke-super {p0}, Ljava/io/FilterInputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([B)I
    .locals 2
    .param p1, "bar"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/util/soundfile/IFFParser;->read([BII)I

    move-result v0

    return v0
.end method

.method public read([BII)I
    .locals 7
    .param p1, "bar"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    move v0, p2

    .line 90
    .local v0, "cursor":I
    move v1, p3

    .line 92
    .local v1, "numLeft":I
    :goto_0
    if-lez v1, :cond_1

    .line 93
    invoke-super {p0, p1, v0, v1}, Ljava/io/FilterInputStream;->read([BII)I

    move-result v2

    .line 94
    .local v2, "numRead":I
    if-gez v2, :cond_0

    .line 95
    return v2

    .line 96
    :cond_0
    add-int/2addr v0, v2

    .line 97
    iget-wide v3, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    int-to-long v5, v2

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    .line 98
    sub-int/2addr v1, v2

    .line 101
    .end local v2    # "numRead":I
    goto :goto_0

    .line 102
    :cond_1
    sub-int v2, v0, p2

    return v2
.end method

.method public readByte()B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v0

    int-to-byte v0, v0

    return v0
.end method

.method public readChunkSize()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->isRIFF()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 171
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->readIntLittle()I

    move-result v0

    return v0

    .line 174
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->readIntBig()I

    move-result v0

    return v0
.end method

.method public readHead()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    .line 249
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->readIntBig()I

    move-result v0

    iput v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->fileId:I

    .line 250
    return-void
.end method

.method public readIntBig()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 115
    .local v0, "result":I
    shl-int/lit8 v1, v0, 0x8

    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    or-int v0, v1, v2

    .line 116
    shl-int/lit8 v1, v0, 0x8

    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    or-int v0, v1, v2

    .line 117
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v1

    .line 118
    .local v1, "data":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 120
    shl-int/lit8 v2, v0, 0x8

    and-int/lit16 v3, v1, 0xff

    or-int v0, v2, v3

    .line 121
    return v0

    .line 119
    :cond_0
    new-instance v2, Ljava/io/EOFException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "readIntBig() - EOF in middle of word at offset "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public readIntLittle()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 127
    .local v0, "result":I
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    .line 128
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 129
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v1

    .line 130
    .local v1, "data":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 133
    shl-int/lit8 v2, v1, 0x18

    or-int/2addr v0, v2

    .line 134
    return v0

    .line 131
    :cond_0
    new-instance v2, Ljava/io/EOFException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "readIntLittle() - EOF in middle of word at offset "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public readShortBig()S
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    int-to-short v0, v0

    .line 140
    .local v0, "result":S
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v1

    .line 141
    .local v1, "data":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 144
    and-int/lit16 v2, v1, 0xff

    or-int/2addr v2, v0

    int-to-short v0, v2

    .line 145
    return v0

    .line 142
    :cond_0
    new-instance v2, Ljava/io/EOFException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "readShortBig() - EOF in middle of word at offset "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public readShortLittle()S
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-short v0, v0

    .line 151
    .local v0, "result":S
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->read()I

    move-result v1

    .line 152
    .local v1, "data":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 155
    shl-int/lit8 v2, v1, 0x8

    or-int/2addr v2, v0

    int-to-short v0, v2

    .line 156
    return v0

    .line 153
    :cond_0
    new-instance v2, Ljava/io/EOFException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "readShortLittle() - EOF in middle of word at offset "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public readUShortLittle()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    invoke-virtual {p0}, Lcom/jsyn/util/soundfile/IFFParser;->readShortLittle()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public skip(J)J
    .locals 2
    .param p1, "numBytes"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    iget-wide v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/jsyn/util/soundfile/IFFParser;->numBytesRead:J

    .line 109
    invoke-super {p0, p1, p2}, Ljava/io/FilterInputStream;->skip(J)J

    move-result-wide v0

    return-wide v0
.end method
