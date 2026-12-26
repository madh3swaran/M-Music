.class public Lcom/portaudio/BlockingStream;
.super Ljava/lang/Object;
.source "BlockingStream.java"


# instance fields
.field private inputFormat:I

.field private nativeStream:J

.field private outputFormat:I


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    const/4 v0, -0x1

    iput v0, p0, Lcom/portaudio/BlockingStream;->inputFormat:I

    .line 58
    iput v0, p0, Lcom/portaudio/BlockingStream;->outputFormat:I

    .line 62
    return-void
.end method

.method private native getInfo(Lcom/portaudio/StreamInfo;)V
.end method

.method private native readFloats([FI)Z
.end method

.method private native readShorts([SI)Z
.end method

.method private native writeFloats([FI)Z
.end method

.method private native writeShorts([SI)Z
.end method


# virtual methods
.method public native abort()V
.end method

.method public native close()V
.end method

.method public getInfo()Lcom/portaudio/StreamInfo;
    .locals 1

    .line 197
    new-instance v0, Lcom/portaudio/StreamInfo;

    invoke-direct {v0}, Lcom/portaudio/StreamInfo;-><init>()V

    .line 198
    .local v0, "streamInfo":Lcom/portaudio/StreamInfo;
    invoke-direct {p0, v0}, Lcom/portaudio/BlockingStream;->getInfo(Lcom/portaudio/StreamInfo;)V

    .line 199
    return-object v0
.end method

.method public native getReadAvailable()I
.end method

.method public native getTime()D
.end method

.method public native getWriteAvailable()I
.end method

.method public native isActive()Z
.end method

.method public native isStopped()Z
.end method

.method public read([FI)Z
    .locals 2
    .param p1, "buffer"    # [F
    .param p2, "numFrames"    # I

    .line 88
    iget v0, p0, Lcom/portaudio/BlockingStream;->inputFormat:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/portaudio/BlockingStream;->readFloats([FI)Z

    move-result v0

    return v0

    .line 90
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    .line 91
    nop

    .line 90
    const-string v1, "Tried to read float samples from a non float stream."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public read([SI)Z
    .locals 2
    .param p1, "buffer"    # [S
    .param p2, "numFrames"    # I

    .line 129
    iget v0, p0, Lcom/portaudio/BlockingStream;->inputFormat:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    .line 134
    invoke-direct {p0, p1, p2}, Lcom/portaudio/BlockingStream;->readShorts([SI)Z

    move-result v0

    return v0

    .line 131
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    .line 132
    nop

    .line 131
    const-string v1, "Tried to read short samples from a non short stream."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public native start()V
.end method

.method public native stop()V
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BlockingStream: streamPtr = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/portaudio/BlockingStream;->nativeStream:J

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 184
    const-string v1, ", inFormat = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/portaudio/BlockingStream;->inputFormat:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", outFormat = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 185
    iget v1, p0, Lcom/portaudio/BlockingStream;->outputFormat:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 183
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public write([FI)Z
    .locals 2
    .param p1, "buffer"    # [F
    .param p2, "numFrames"    # I

    .line 107
    iget v0, p0, Lcom/portaudio/BlockingStream;->outputFormat:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 112
    invoke-direct {p0, p1, p2}, Lcom/portaudio/BlockingStream;->writeFloats([FI)Z

    move-result v0

    return v0

    .line 109
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    .line 110
    nop

    .line 109
    const-string v1, "Tried to write float samples to a non float stream."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public write([SI)Z
    .locals 2
    .param p1, "buffer"    # [S
    .param p2, "numFrames"    # I

    .line 147
    iget v0, p0, Lcom/portaudio/BlockingStream;->outputFormat:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    .line 152
    invoke-direct {p0, p1, p2}, Lcom/portaudio/BlockingStream;->writeShorts([SI)Z

    move-result v0

    return v0

    .line 149
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    .line 150
    nop

    .line 149
    const-string v1, "Tried to write short samples from a non short stream."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
