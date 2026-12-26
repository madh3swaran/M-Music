.class public Lcom/jsyn/util/soundfile/CustomSampleLoader;
.super Ljava/lang/Object;
.source "CustomSampleLoader.java"

# interfaces
.implements Lcom/jsyn/util/AudioSampleLoader;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadFloatSample(Ljava/io/File;)Lcom/jsyn/data/FloatSample;
    .locals 3
    .param p1, "fileIn"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 34
    .local v0, "fileStream":Ljava/io/FileInputStream;
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 35
    .local v1, "inputStream":Ljava/io/BufferedInputStream;
    invoke-virtual {p0, v1}, Lcom/jsyn/util/soundfile/CustomSampleLoader;->loadFloatSample(Ljava/io/InputStream;)Lcom/jsyn/data/FloatSample;

    move-result-object v2

    return-object v2
.end method

.method public loadFloatSample(Ljava/io/InputStream;)Lcom/jsyn/data/FloatSample;
    .locals 3
    .param p1, "inputStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    new-instance v0, Lcom/jsyn/util/soundfile/IFFParser;

    invoke-direct {v0, p1}, Lcom/jsyn/util/soundfile/IFFParser;-><init>(Ljava/io/InputStream;)V

    .line 49
    .local v0, "parser":Lcom/jsyn/util/soundfile/IFFParser;
    invoke-virtual {v0}, Lcom/jsyn/util/soundfile/IFFParser;->readHead()V

    .line 50
    invoke-virtual {v0}, Lcom/jsyn/util/soundfile/IFFParser;->isRIFF()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 51
    new-instance v1, Lcom/jsyn/util/soundfile/WAVEFileParser;

    invoke-direct {v1}, Lcom/jsyn/util/soundfile/WAVEFileParser;-><init>()V

    .local v1, "fileParser":Lcom/jsyn/util/soundfile/AudioFileParser;
    goto :goto_0

    .line 52
    .end local v1    # "fileParser":Lcom/jsyn/util/soundfile/AudioFileParser;
    :cond_0
    invoke-virtual {v0}, Lcom/jsyn/util/soundfile/IFFParser;->isIFF()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 53
    new-instance v1, Lcom/jsyn/util/soundfile/AIFFFileParser;

    invoke-direct {v1}, Lcom/jsyn/util/soundfile/AIFFFileParser;-><init>()V

    .line 57
    .restart local v1    # "fileParser":Lcom/jsyn/util/soundfile/AudioFileParser;
    :goto_0
    invoke-virtual {v1, v0}, Lcom/jsyn/util/soundfile/AudioFileParser;->load(Lcom/jsyn/util/soundfile/IFFParser;)Lcom/jsyn/data/FloatSample;

    move-result-object v2

    return-object v2

    .line 55
    .end local v1    # "fileParser":Lcom/jsyn/util/soundfile/AudioFileParser;
    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Unsupported audio file type."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public loadFloatSample(Ljava/net/URL;)Lcom/jsyn/data/FloatSample;
    .locals 3
    .param p1, "url"    # Ljava/net/URL;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    invoke-virtual {p1}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v0

    .line 41
    .local v0, "rawStream":Ljava/io/InputStream;
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 42
    .local v1, "inputStream":Ljava/io/BufferedInputStream;
    invoke-virtual {p0, v1}, Lcom/jsyn/util/soundfile/CustomSampleLoader;->loadFloatSample(Ljava/io/InputStream;)Lcom/jsyn/data/FloatSample;

    move-result-object v2

    return-object v2
.end method
