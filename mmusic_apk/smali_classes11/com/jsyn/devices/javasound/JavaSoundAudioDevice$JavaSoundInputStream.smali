.class Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;
.super Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;
.source "JavaSoundAudioDevice.java"

# interfaces
.implements Lcom/jsyn/devices/AudioDeviceInputStream;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "JavaSoundInputStream"
.end annotation


# instance fields
.field line:Ljavax/sound/sampled/TargetDataLine;

.field final synthetic this$0:Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;


# direct methods
.method public constructor <init>(Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;III)V
    .locals 0
    .param p2, "deviceID"    # I
    .param p3, "frameRate"    # I
    .param p4, "samplesPerFrame"    # I

    .line 260
    iput-object p1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->this$0:Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;

    .line 261
    invoke-direct {p0, p2, p3, p4}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;-><init>(III)V

    .line 262
    return-void
.end method


# virtual methods
.method public available()I
    .locals 1

    .line 335
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->line:Ljavax/sound/sampled/TargetDataLine;

    invoke-interface {v0}, Ljavax/sound/sampled/TargetDataLine;->available()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public close()V
    .locals 0

    .line 340
    return-void
.end method

.method public getLatency()D
    .locals 6

    .line 325
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->line:Ljavax/sound/sampled/TargetDataLine;

    if-nez v0, :cond_0

    .line 326
    const-wide/16 v0, 0x0

    return-wide v0

    .line 328
    :cond_0
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->line:Ljavax/sound/sampled/TargetDataLine;

    invoke-interface {v0}, Ljavax/sound/sampled/TargetDataLine;->getBufferSize()I

    move-result v0

    .line 329
    .local v0, "numBytes":I
    iget v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->samplesPerFrame:I

    mul-int/lit8 v1, v1, 0x2

    div-int v1, v0, v1

    .line 330
    .local v1, "numFrames":I
    int-to-double v2, v1

    iget v4, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->frameRate:I

    int-to-double v4, v4

    div-double/2addr v2, v4

    return-wide v2
.end method

.method public read()D
    .locals 4

    .line 284
    const/4 v0, 0x1

    new-array v1, v0, [D

    .line 285
    .local v1, "buffer":[D
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->read([DII)I

    .line 286
    aget-wide v2, v1, v2

    return-wide v2
.end method

.method public read([D)I
    .locals 2
    .param p1, "buffer"    # [D

    .line 291
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->read([DII)I

    move-result v0

    return v0
.end method

.method public read([DII)I
    .locals 10
    .param p1, "buffer"    # [D
    .param p2, "start"    # I
    .param p3, "count"    # I

    .line 297
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->bytes:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->bytes:[B

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    if-ge v0, p3, :cond_1

    .line 298
    :cond_0
    mul-int/lit8 v0, p3, 0x2

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->bytes:[B

    .line 300
    :cond_1
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->line:Ljavax/sound/sampled/TargetDataLine;

    iget-object v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->bytes:[B

    iget-object v2, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->bytes:[B

    array-length v2, v2

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3, v2}, Ljavax/sound/sampled/TargetDataLine;->read([BII)I

    move-result v0

    .line 303
    .local v0, "bytesRead":I
    const/4 v1, 0x0

    .line 304
    .local v1, "bi":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, p3, :cond_2

    .line 305
    iget-object v3, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->bytes:[B

    add-int/lit8 v4, v1, 0x1

    .end local v1    # "bi":I
    .local v4, "bi":I
    aget-byte v1, v3, v1

    and-int/lit16 v1, v1, 0xff

    .line 306
    .local v1, "sample":I
    iget-object v3, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->bytes:[B

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "bi":I
    .local v5, "bi":I
    aget-byte v3, v3, v4

    shl-int/lit8 v3, v3, 0x8

    add-int/2addr v1, v3

    .line 307
    add-int v3, v2, p2

    int-to-double v6, v1

    const-wide v8, 0x3f00002000400080L    # 3.051850947599719E-5

    mul-double/2addr v6, v8

    aput-wide v6, p1, v3

    .line 304
    .end local v1    # "sample":I
    add-int/lit8 v2, v2, 0x1

    move v1, v5

    goto :goto_0

    .line 309
    .end local v2    # "i":I
    .end local v5    # "bi":I
    .local v1, "bi":I
    :cond_2
    div-int/lit8 v2, v0, 0x4

    return v2
.end method

.method public start()V
    .locals 4

    .line 266
    new-instance v0, Ljavax/sound/sampled/DataLine$Info;

    const-class v1, Ljavax/sound/sampled/TargetDataLine;

    iget-object v2, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->format:Ljavax/sound/sampled/AudioFormat;

    invoke-direct {v0, v1, v2}, Ljavax/sound/sampled/DataLine$Info;-><init>(Ljava/lang/Class;Ljavax/sound/sampled/AudioFormat;)V

    .line 267
    .local v0, "info":Ljavax/sound/sampled/DataLine$Info;
    invoke-static {v0}, Ljavax/sound/sampled/AudioSystem;->isLineSupported(Ljavax/sound/sampled/Line$Info;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 271
    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->getDataLine(Ljavax/sound/sampled/DataLine$Info;)Ljavax/sound/sampled/Line;

    move-result-object v1

    check-cast v1, Ljavax/sound/sampled/TargetDataLine;

    iput-object v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->line:Ljavax/sound/sampled/TargetDataLine;

    .line 272
    iget-object v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->this$0:Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;

    invoke-static {v1}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->access$100(Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;)D

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->calculateBufferSize(D)I

    move-result v1

    .line 273
    .local v1, "bufferSize":I
    iget-object v2, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->line:Ljavax/sound/sampled/TargetDataLine;

    iget-object v3, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->format:Ljavax/sound/sampled/AudioFormat;

    invoke-interface {v2, v3, v1}, Ljavax/sound/sampled/TargetDataLine;->open(Ljavax/sound/sampled/AudioFormat;I)V

    .line 274
    iget-object v2, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->line:Ljavax/sound/sampled/TargetDataLine;

    invoke-interface {v2}, Ljavax/sound/sampled/TargetDataLine;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 278
    .end local v1    # "bufferSize":I
    goto :goto_0

    .line 275
    :catch_0
    move-exception v1

    .line 276
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 277
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->line:Ljavax/sound/sampled/TargetDataLine;

    .line 280
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public stop()V
    .locals 2

    .line 314
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->line:Ljavax/sound/sampled/TargetDataLine;

    if-eqz v0, :cond_0

    .line 315
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->line:Ljavax/sound/sampled/TargetDataLine;

    invoke-interface {v0}, Ljavax/sound/sampled/TargetDataLine;->drain()V

    .line 316
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;->line:Ljavax/sound/sampled/TargetDataLine;

    invoke-interface {v0}, Ljavax/sound/sampled/TargetDataLine;->close()V

    goto :goto_0

    .line 318
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "AudioInput stop attempted when no line created."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 319
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 321
    :goto_0
    return-void
.end method
