.class public interface abstract Lcom/jsyn/util/AudioSampleLoader;
.super Ljava/lang/Object;
.source "AudioSampleLoader.java"


# virtual methods
.method public abstract loadFloatSample(Ljava/io/File;)Lcom/jsyn/data/FloatSample;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract loadFloatSample(Ljava/io/InputStream;)Lcom/jsyn/data/FloatSample;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract loadFloatSample(Ljava/net/URL;)Lcom/jsyn/data/FloatSample;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
