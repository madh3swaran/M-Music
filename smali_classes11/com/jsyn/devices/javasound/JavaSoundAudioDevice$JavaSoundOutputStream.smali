.class Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;
.super Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;
.source "JavaSoundAudioDevice.java"

# interfaces
.implements Lcom/jsyn/devices/AudioDeviceOutputStream;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "JavaSoundOutputStream"
.end annotation


# instance fields
.field line:Ljavax/sound/sampled/SourceDataLine;

.field final synthetic this$0:Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;


# direct methods
.method public constructor <init>(Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;III)V
    .locals 0
    .param p2, "deviceID"    # I
    .param p3, "frameRate"    # I
    .param p4, "samplesPerFrame"    # I

    .line 166
    iput-object p1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->this$0:Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;

    .line 167
    invoke-direct {p0, p2, p3, p4}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;-><init>(III)V

    .line 168
    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    .line 253
    return-void
.end method

.method public getLatency()D
    .locals 6

    .line 243
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    if-nez v0, :cond_0

    .line 244
    const-wide/16 v0, 0x0

    return-wide v0

    .line 246
    :cond_0
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    invoke-interface {v0}, Ljavax/sound/sampled/SourceDataLine;->getBufferSize()I

    move-result v0

    .line 247
    .local v0, "numBytes":I
    iget v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->samplesPerFrame:I

    mul-int/lit8 v1, v1, 0x2

    div-int v1, v0, v1

    .line 248
    .local v1, "numFrames":I
    int-to-double v2, v1

    iget v4, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->frameRate:I

    int-to-double v4, v4

    div-double/2addr v2, v4

    return-wide v2
.end method

.method public start()V
    .locals 4

    .line 172
    new-instance v0, Ljavax/sound/sampled/DataLine$Info;

    const-class v1, Ljavax/sound/sampled/SourceDataLine;

    iget-object v2, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->format:Ljavax/sound/sampled/AudioFormat;

    invoke-direct {v0, v1, v2}, Ljavax/sound/sampled/DataLine$Info;-><init>(Ljava/lang/Class;Ljavax/sound/sampled/AudioFormat;)V

    .line 173
    .local v0, "info":Ljavax/sound/sampled/DataLine$Info;
    invoke-static {v0}, Ljavax/sound/sampled/AudioSystem;->isLineSupported(Ljavax/sound/sampled/Line$Info;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 177
    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->getDataLine(Ljavax/sound/sampled/DataLine$Info;)Ljavax/sound/sampled/Line;

    move-result-object v1

    check-cast v1, Ljavax/sound/sampled/SourceDataLine;

    iput-object v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    .line 178
    iget-object v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->this$0:Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;

    invoke-static {v1}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->access$000(Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;)D

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->calculateBufferSize(D)I

    move-result v1

    .line 179
    .local v1, "bufferSize":I
    iget-object v2, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    iget-object v3, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->format:Ljavax/sound/sampled/AudioFormat;

    invoke-interface {v2, v3, v1}, Ljavax/sound/sampled/SourceDataLine;->open(Ljavax/sound/sampled/AudioFormat;I)V

    .line 180
    iget-object v2, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    invoke-interface {v2}, Ljavax/sound/sampled/SourceDataLine;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 185
    .end local v1    # "bufferSize":I
    goto :goto_0

    .line 182
    :catch_0
    move-exception v1

    .line 183
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 184
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    .line 187
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public stop()V
    .locals 2

    .line 230
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    if-eqz v0, :cond_0

    .line 231
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    invoke-interface {v0}, Ljavax/sound/sampled/SourceDataLine;->stop()V

    .line 232
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    invoke-interface {v0}, Ljavax/sound/sampled/SourceDataLine;->flush()V

    .line 233
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    invoke-interface {v0}, Ljavax/sound/sampled/SourceDataLine;->close()V

    .line 234
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    goto :goto_0

    .line 236
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "AudioOutput stop attempted when no line created."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 237
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 239
    :goto_0
    return-void
.end method

.method public write(D)V
    .locals 3
    .param p1, "value"    # D

    .line 192
    const/4 v0, 0x1

    new-array v1, v0, [D

    .line 193
    .local v1, "buffer":[D
    const/4 v2, 0x0

    aput-wide p1, v1, v2

    .line 194
    invoke-virtual {p0, v1, v2, v0}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->write([DII)V

    .line 195
    return-void
.end method

.method public write([D)V
    .locals 2
    .param p1, "buffer"    # [D

    .line 199
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->write([DII)V

    .line 200
    return-void
.end method

.method public write([DII)V
    .locals 8
    .param p1, "buffer"    # [D
    .param p2, "start"    # I
    .param p3, "count"    # I

    .line 205
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->bytes:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->bytes:[B

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    if-ge v0, p3, :cond_1

    .line 206
    :cond_0
    mul-int/lit8 v0, p3, 0x2

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->bytes:[B

    .line 210
    :cond_1
    const/4 v0, 0x0

    .line 211
    .local v0, "byteIndex":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, p3, :cond_4

    .line 214
    add-int v2, v1, p2

    aget-wide v2, p1, v2

    const-wide v4, 0x40dfffc000000000L    # 32767.0

    mul-double/2addr v2, v4

    const-wide v4, 0x40e0001000000000L    # 32768.5

    add-double/2addr v2, v4

    .line 215
    .local v2, "temp":D
    double-to-int v4, v2

    add-int/lit16 v4, v4, -0x8000

    .line 216
    .local v4, "sample":I
    const/16 v5, 0x7fff

    if-le v4, v5, :cond_2

    .line 217
    const/16 v4, 0x7fff

    goto :goto_1

    .line 218
    :cond_2
    const/16 v5, -0x8000

    if-ge v4, v5, :cond_3

    .line 219
    const/16 v4, -0x8000

    .line 221
    :cond_3
    :goto_1
    iget-object v5, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->bytes:[B

    add-int/lit8 v6, v0, 0x1

    .end local v0    # "byteIndex":I
    .local v6, "byteIndex":I
    int-to-byte v7, v4

    aput-byte v7, v5, v0

    .line 222
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->bytes:[B

    add-int/lit8 v5, v6, 0x1

    .end local v6    # "byteIndex":I
    .local v5, "byteIndex":I
    shr-int/lit8 v7, v4, 0x8

    int-to-byte v7, v7

    aput-byte v7, v0, v6

    .line 211
    .end local v2    # "temp":D
    .end local v4    # "sample":I
    add-int/lit8 v1, v1, 0x1

    move v0, v5

    goto :goto_0

    .line 225
    .end local v1    # "i":I
    .end local v5    # "byteIndex":I
    .restart local v0    # "byteIndex":I
    :cond_4
    iget-object v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->line:Ljavax/sound/sampled/SourceDataLine;

    iget-object v2, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;->bytes:[B

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3, v0}, Ljavax/sound/sampled/SourceDataLine;->write([BII)I

    .line 226
    return-void
.end method
