.class public Lcom/jsyn/util/StreamingThread;
.super Ljava/lang/Thread;
.source "StreamingThread.java"


# instance fields
.field private framePosition:J

.field private framesPerBuffer:I

.field private volatile go:Z

.field private inputStream:Lcom/jsyn/io/AudioInputStream;

.field private maxFrames:J

.field private outputStream:Lcom/jsyn/io/AudioOutputStream;

.field private samplesPerFrame:I

.field private transportModel:Lcom/jsyn/util/TransportModel;


# direct methods
.method public constructor <init>(Lcom/jsyn/io/AudioInputStream;Lcom/jsyn/io/AudioOutputStream;)V
    .locals 1
    .param p1, "inputStream"    # Lcom/jsyn/io/AudioInputStream;
    .param p2, "outputStream"    # Lcom/jsyn/io/AudioOutputStream;

    .line 39
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 32
    const/16 v0, 0x400

    iput v0, p0, Lcom/jsyn/util/StreamingThread;->framesPerBuffer:I

    .line 33
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/util/StreamingThread;->go:Z

    .line 37
    iput v0, p0, Lcom/jsyn/util/StreamingThread;->samplesPerFrame:I

    .line 40
    iput-object p1, p0, Lcom/jsyn/util/StreamingThread;->inputStream:Lcom/jsyn/io/AudioInputStream;

    .line 41
    iput-object p2, p0, Lcom/jsyn/util/StreamingThread;->outputStream:Lcom/jsyn/io/AudioOutputStream;

    .line 42
    return-void
.end method

.method private getFramesToRead([D)I
    .locals 6
    .param p1, "buffer"    # [D

    .line 70
    iget-wide v0, p0, Lcom/jsyn/util/StreamingThread;->maxFrames:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    .line 71
    iget-wide v0, p0, Lcom/jsyn/util/StreamingThread;->maxFrames:J

    iget-wide v4, p0, Lcom/jsyn/util/StreamingThread;->framePosition:J

    sub-long/2addr v0, v4

    .line 72
    .local v0, "numToRead":J
    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    .line 73
    const/4 v2, 0x0

    return v2

    .line 74
    :cond_0
    iget v2, p0, Lcom/jsyn/util/StreamingThread;->framesPerBuffer:I

    int-to-long v2, v2

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    .line 75
    iget v2, p0, Lcom/jsyn/util/StreamingThread;->framesPerBuffer:I

    int-to-long v0, v2

    .line 77
    :cond_1
    long-to-int v2, v0

    return v2

    .line 79
    .end local v0    # "numToRead":J
    :cond_2
    iget v0, p0, Lcom/jsyn/util/StreamingThread;->framesPerBuffer:I

    return v0
.end method


# virtual methods
.method public getFramesPerBuffer()I
    .locals 1

    .line 84
    iget v0, p0, Lcom/jsyn/util/StreamingThread;->framesPerBuffer:I

    return v0
.end method

.method public getSamplesPerFrame()I
    .locals 1

    .line 116
    iget v0, p0, Lcom/jsyn/util/StreamingThread;->samplesPerFrame:I

    return v0
.end method

.method public getTransportModel()Lcom/jsyn/util/TransportModel;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/jsyn/util/StreamingThread;->transportModel:Lcom/jsyn/util/TransportModel;

    return-object v0
.end method

.method public requestStop()V
    .locals 1

    .line 97
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/util/StreamingThread;->go:Z

    .line 98
    return-void
.end method

.method public run()V
    .locals 7

    .line 46
    iget v0, p0, Lcom/jsyn/util/StreamingThread;->framesPerBuffer:I

    iget v1, p0, Lcom/jsyn/util/StreamingThread;->samplesPerFrame:I

    mul-int/2addr v0, v1

    new-array v0, v0, [D

    .line 48
    .local v0, "buffer":[D
    :try_start_0
    iget-object v1, p0, Lcom/jsyn/util/StreamingThread;->transportModel:Lcom/jsyn/util/TransportModel;

    iget-wide v2, p0, Lcom/jsyn/util/StreamingThread;->framePosition:J

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/util/TransportModel;->firePositionChanged(J)V

    .line 49
    iget-object v1, p0, Lcom/jsyn/util/StreamingThread;->transportModel:Lcom/jsyn/util/TransportModel;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/jsyn/util/TransportModel;->fireStateChanged(I)V

    .line 50
    invoke-direct {p0, v0}, Lcom/jsyn/util/StreamingThread;->getFramesToRead([D)I

    move-result v1

    .line 51
    .local v1, "framesToRead":I
    :goto_0
    iget-boolean v2, p0, Lcom/jsyn/util/StreamingThread;->go:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    if-lez v1, :cond_2

    .line 52
    iget v2, p0, Lcom/jsyn/util/StreamingThread;->samplesPerFrame:I

    mul-int/2addr v2, v1

    .line 53
    .local v2, "samplesToRead":I
    :goto_1
    if-lez v2, :cond_1

    .line 54
    iget-object v4, p0, Lcom/jsyn/util/StreamingThread;->inputStream:Lcom/jsyn/io/AudioInputStream;

    invoke-interface {v4, v0, v3, v2}, Lcom/jsyn/io/AudioInputStream;->read([DII)I

    move-result v4

    .line 55
    .local v4, "samplesRead":I
    iget-object v5, p0, Lcom/jsyn/util/StreamingThread;->outputStream:Lcom/jsyn/io/AudioOutputStream;

    invoke-interface {v5, v0, v3, v4}, Lcom/jsyn/io/AudioOutputStream;->write([DII)V

    .line 56
    sub-int/2addr v2, v4

    .line 57
    if-ge v4, v2, :cond_0

    goto :goto_2

    .line 58
    .end local v4    # "samplesRead":I
    :cond_0
    goto :goto_1

    .line 59
    :cond_1
    :goto_2
    iget-wide v3, p0, Lcom/jsyn/util/StreamingThread;->framePosition:J

    int-to-long v5, v1

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/jsyn/util/StreamingThread;->framePosition:J

    .line 60
    iget-object v3, p0, Lcom/jsyn/util/StreamingThread;->transportModel:Lcom/jsyn/util/TransportModel;

    iget-wide v4, p0, Lcom/jsyn/util/StreamingThread;->framePosition:J

    invoke-virtual {v3, v4, v5}, Lcom/jsyn/util/TransportModel;->firePositionChanged(J)V

    .line 61
    invoke-direct {p0, v0}, Lcom/jsyn/util/StreamingThread;->getFramesToRead([D)I

    move-result v3

    move v1, v3

    .line 62
    .end local v2    # "samplesToRead":I
    goto :goto_0

    .line 63
    :cond_2
    iget-object v2, p0, Lcom/jsyn/util/StreamingThread;->transportModel:Lcom/jsyn/util/TransportModel;

    invoke-virtual {v2, v3}, Lcom/jsyn/util/TransportModel;->fireStateChanged(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    .end local v1    # "framesToRead":I
    goto :goto_3

    .line 64
    :catch_0
    move-exception v1

    .line 65
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 67
    .end local v1    # "e":Ljava/io/IOException;
    :goto_3
    return-void
.end method

.method public setFramesPerBuffer(I)V
    .locals 0
    .param p1, "framesPerBuffer"    # I

    .line 93
    iput p1, p0, Lcom/jsyn/util/StreamingThread;->framesPerBuffer:I

    .line 94
    return-void
.end method

.method public setMaxFrames(J)V
    .locals 0
    .param p1, "maxFrames"    # J

    .line 112
    iput-wide p1, p0, Lcom/jsyn/util/StreamingThread;->maxFrames:J

    .line 113
    return-void
.end method

.method public setSamplesPerFrame(I)V
    .locals 0
    .param p1, "samplesPerFrame"    # I

    .line 120
    iput p1, p0, Lcom/jsyn/util/StreamingThread;->samplesPerFrame:I

    .line 121
    return-void
.end method

.method public setTransportModel(Lcom/jsyn/util/TransportModel;)V
    .locals 0
    .param p1, "transportModel"    # Lcom/jsyn/util/TransportModel;

    .line 105
    iput-object p1, p0, Lcom/jsyn/util/StreamingThread;->transportModel:Lcom/jsyn/util/TransportModel;

    .line 106
    return-void
.end method
