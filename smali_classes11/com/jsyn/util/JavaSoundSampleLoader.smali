.class Lcom/jsyn/util/JavaSoundSampleLoader;
.super Ljava/lang/Object;
.source "JavaSoundSampleLoader.java"

# interfaces
.implements Lcom/jsyn/util/AudioSampleLoader;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private loadFloatSample(Ljavax/sound/sampled/AudioInputStream;)Lcom/jsyn/data/FloatSample;
    .locals 6
    .param p1, "audioInputStream"    # Ljavax/sound/sampled/AudioInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/sound/sampled/UnsupportedAudioFileException;
        }
    .end annotation

    .line 75
    const/4 v0, 0x0

    .line 76
    .local v0, "floatData":[F
    const/4 v1, 0x0

    .line 77
    .local v1, "sample":Lcom/jsyn/data/FloatSample;
    invoke-virtual {p1}, Ljavax/sound/sampled/AudioInputStream;->getFormat()Ljavax/sound/sampled/AudioFormat;

    move-result-object v2

    invoke-virtual {v2}, Ljavax/sound/sampled/AudioFormat;->getFrameSize()I

    move-result v2

    .line 78
    .local v2, "bytesPerFrame":I
    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    .line 81
    const/4 v2, 0x1

    .line 83
    :cond_0
    invoke-virtual {p1}, Ljavax/sound/sampled/AudioInputStream;->getFormat()Ljavax/sound/sampled/AudioFormat;

    move-result-object v3

    .line 84
    .local v3, "format":Ljavax/sound/sampled/AudioFormat;
    invoke-virtual {v3}, Ljavax/sound/sampled/AudioFormat;->getEncoding()Ljavax/sound/sampled/AudioFormat$Encoding;

    move-result-object v4

    sget-object v5, Ljavax/sound/sampled/AudioFormat$Encoding;->PCM_SIGNED:Ljavax/sound/sampled/AudioFormat$Encoding;

    if-ne v4, v5, :cond_1

    .line 85
    invoke-direct {p0, p1}, Lcom/jsyn/util/JavaSoundSampleLoader;->loadSignedPCM(Ljavax/sound/sampled/AudioInputStream;)[F

    move-result-object v0

    .line 87
    :cond_1
    new-instance v4, Lcom/jsyn/data/FloatSample;

    invoke-virtual {v3}, Ljavax/sound/sampled/AudioFormat;->getChannels()I

    move-result v5

    invoke-direct {v4, v0, v5}, Lcom/jsyn/data/FloatSample;-><init>([FI)V

    move-object v1, v4

    .line 88
    invoke-virtual {v3}, Ljavax/sound/sampled/AudioFormat;->getFrameRate()F

    move-result v4

    float-to-double v4, v4

    invoke-virtual {v1, v4, v5}, Lcom/jsyn/data/FloatSample;->setFrameRate(D)V

    .line 89
    return-object v1
.end method

.method private loadSignedPCM(Ljavax/sound/sampled/AudioInputStream;)[F
    .locals 14
    .param p1, "audioInputStream"    # Ljavax/sound/sampled/AudioInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/sound/sampled/UnsupportedAudioFileException;
        }
    .end annotation

    .line 94
    const/4 v0, 0x0

    .line 95
    .local v0, "totalSamplesRead":I
    invoke-virtual {p1}, Ljavax/sound/sampled/AudioInputStream;->getFormat()Ljavax/sound/sampled/AudioFormat;

    move-result-object v1

    .line 96
    .local v1, "format":Ljavax/sound/sampled/AudioFormat;
    invoke-virtual {p1}, Ljavax/sound/sampled/AudioInputStream;->getFrameLength()J

    move-result-wide v2

    long-to-int v2, v2

    .line 97
    .local v2, "numFrames":I
    invoke-virtual {v1}, Ljavax/sound/sampled/AudioFormat;->getChannels()I

    move-result v3

    mul-int/2addr v3, v2

    .line 98
    .local v3, "numSamples":I
    new-array v4, v3, [F

    .line 99
    .local v4, "data":[F
    invoke-virtual {v1}, Ljavax/sound/sampled/AudioFormat;->getFrameSize()I

    move-result v5

    .line 101
    .local v5, "bytesPerFrame":I
    mul-int/lit16 v6, v5, 0x400

    .line 102
    .local v6, "numBytes":I
    new-array v7, v6, [B

    .line 103
    .local v7, "audioBytes":[B
    const/4 v8, 0x0

    .line 104
    .local v8, "numBytesRead":I
    const/4 v9, 0x0

    .line 106
    .local v9, "numFramesRead":I
    :goto_0
    invoke-virtual {p1, v7}, Ljavax/sound/sampled/AudioInputStream;->read([B)I

    move-result v10

    move v8, v10

    const/4 v11, -0x1

    if-eq v10, v11, :cond_7

    .line 107
    rem-int v10, v8, v5

    .line 108
    .local v10, "bytesRemainder":I
    if-nez v10, :cond_6

    .line 113
    invoke-virtual {p1}, Ljavax/sound/sampled/AudioInputStream;->getFormat()Ljavax/sound/sampled/AudioFormat;

    move-result-object v11

    invoke-virtual {v11}, Ljavax/sound/sampled/AudioFormat;->getSampleSizeInBits()I

    move-result v11

    const/16 v12, 0x10

    const/4 v13, 0x0

    if-ne v11, v12, :cond_1

    .line 114
    invoke-virtual {v1}, Ljavax/sound/sampled/AudioFormat;->isBigEndian()Z

    move-result v11

    if-eqz v11, :cond_0

    .line 115
    invoke-static {v7, v13, v8, v4, v0}, Lcom/jsyn/util/SampleLoader;->decodeBigI16ToF32([BII[FI)V

    goto :goto_1

    .line 118
    :cond_0
    invoke-static {v7, v13, v8, v4, v0}, Lcom/jsyn/util/SampleLoader;->decodeLittleI16ToF32([BII[FI)V

    goto :goto_1

    .line 121
    :cond_1
    invoke-virtual {p1}, Ljavax/sound/sampled/AudioInputStream;->getFormat()Ljavax/sound/sampled/AudioFormat;

    move-result-object v11

    invoke-virtual {v11}, Ljavax/sound/sampled/AudioFormat;->getSampleSizeInBits()I

    move-result v11

    const/16 v12, 0x18

    if-ne v11, v12, :cond_3

    .line 122
    invoke-virtual {v1}, Ljavax/sound/sampled/AudioFormat;->isBigEndian()Z

    move-result v11

    if-eqz v11, :cond_2

    .line 123
    invoke-static {v7, v13, v8, v4, v0}, Lcom/jsyn/util/SampleLoader;->decodeBigI24ToF32([BII[FI)V

    goto :goto_1

    .line 126
    :cond_2
    invoke-static {v7, v13, v8, v4, v0}, Lcom/jsyn/util/SampleLoader;->decodeLittleI24ToF32([BII[FI)V

    goto :goto_1

    .line 129
    :cond_3
    invoke-virtual {p1}, Ljavax/sound/sampled/AudioInputStream;->getFormat()Ljavax/sound/sampled/AudioFormat;

    move-result-object v11

    invoke-virtual {v11}, Ljavax/sound/sampled/AudioFormat;->getSampleSizeInBits()I

    move-result v11

    const/16 v12, 0x20

    if-ne v11, v12, :cond_5

    .line 130
    invoke-virtual {v1}, Ljavax/sound/sampled/AudioFormat;->isBigEndian()Z

    move-result v11

    if-eqz v11, :cond_4

    .line 131
    invoke-static {v7, v13, v8, v4, v0}, Lcom/jsyn/util/SampleLoader;->decodeBigI32ToF32([BII[FI)V

    goto :goto_1

    .line 134
    :cond_4
    invoke-static {v7, v13, v8, v4, v0}, Lcom/jsyn/util/SampleLoader;->decodeLittleI32ToF32([BII[FI)V

    .line 143
    :goto_1
    div-int v9, v8, v5

    .line 144
    invoke-virtual {v1}, Ljavax/sound/sampled/AudioFormat;->getChannels()I

    move-result v11

    mul-int/2addr v11, v9

    add-int/2addr v0, v11

    .line 145
    .end local v10    # "bytesRemainder":I
    goto :goto_0

    .line 138
    .restart local v10    # "bytesRemainder":I
    :cond_5
    new-instance v11, Ljavax/sound/sampled/UnsupportedAudioFileException;

    const-string v12, "Only 16, 24 or 32 bit PCM samples supported."

    invoke-direct {v11, v12}, Ljavax/sound/sampled/UnsupportedAudioFileException;-><init>(Ljava/lang/String;)V

    throw v11

    .line 110
    :cond_6
    new-instance v11, Ljava/io/IOException;

    const-string v12, "Read partial block of sample data!"

    invoke-direct {v11, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v11

    .line 146
    .end local v10    # "bytesRemainder":I
    :cond_7
    return-object v4
.end method


# virtual methods
.method public loadFloatSample(Ljava/io/File;)Lcom/jsyn/data/FloatSample;
    .locals 2
    .param p1, "fileIn"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    :try_start_0
    invoke-static {p1}, Ljavax/sound/sampled/AudioSystem;->getAudioInputStream(Ljava/io/File;)Ljavax/sound/sampled/AudioInputStream;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jsyn/util/JavaSoundSampleLoader;->loadFloatSample(Ljavax/sound/sampled/AudioInputStream;)Lcom/jsyn/data/FloatSample;

    move-result-object v0
    :try_end_0
    .catch Ljavax/sound/sampled/UnsupportedAudioFileException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 44
    :catch_0
    move-exception v0

    .line 45
    .local v0, "e":Ljavax/sound/sampled/UnsupportedAudioFileException;
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public loadFloatSample(Ljava/io/InputStream;)Lcom/jsyn/data/FloatSample;
    .locals 2
    .param p1, "inputStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    :try_start_0
    invoke-static {p1}, Ljavax/sound/sampled/AudioSystem;->getAudioInputStream(Ljava/io/InputStream;)Ljavax/sound/sampled/AudioInputStream;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jsyn/util/JavaSoundSampleLoader;->loadFloatSample(Ljavax/sound/sampled/AudioInputStream;)Lcom/jsyn/data/FloatSample;

    move-result-object v0
    :try_end_0
    .catch Ljavax/sound/sampled/UnsupportedAudioFileException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 56
    :catch_0
    move-exception v0

    .line 57
    .local v0, "e":Ljavax/sound/sampled/UnsupportedAudioFileException;
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public loadFloatSample(Ljava/net/URL;)Lcom/jsyn/data/FloatSample;
    .locals 2
    .param p1, "url"    # Ljava/net/URL;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    :try_start_0
    invoke-static {p1}, Ljavax/sound/sampled/AudioSystem;->getAudioInputStream(Ljava/net/URL;)Ljavax/sound/sampled/AudioInputStream;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jsyn/util/JavaSoundSampleLoader;->loadFloatSample(Ljavax/sound/sampled/AudioInputStream;)Lcom/jsyn/data/FloatSample;

    move-result-object v0
    :try_end_0
    .catch Ljavax/sound/sampled/UnsupportedAudioFileException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 68
    :catch_0
    move-exception v0

    .line 69
    .local v0, "e":Ljavax/sound/sampled/UnsupportedAudioFileException;
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
