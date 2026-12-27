.class public Lcom/jsyn/util/WaveRecorder;
.super Ljava/lang/Object;
.source "WaveRecorder.java"


# instance fields
.field private maxRecordingTime:D

.field private reader:Lcom/jsyn/util/AudioStreamReader;

.field private synth:Lcom/jsyn/Synthesizer;

.field private thread:Lcom/jsyn/util/StreamingThread;

.field private transportModel:Lcom/jsyn/util/TransportModel;

.field private writer:Lcom/jsyn/util/WaveFileWriter;


# direct methods
.method public constructor <init>(Lcom/jsyn/Synthesizer;Ljava/io/File;)V
    .locals 2
    .param p1, "synth"    # Lcom/jsyn/Synthesizer;
    .param p2, "outputFile"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 49
    const/4 v0, 0x2

    const/16 v1, 0x10

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/jsyn/util/WaveRecorder;-><init>(Lcom/jsyn/Synthesizer;Ljava/io/File;II)V

    .line 50
    return-void
.end method

.method public constructor <init>(Lcom/jsyn/Synthesizer;Ljava/io/File;I)V
    .locals 1
    .param p1, "synth"    # Lcom/jsyn/Synthesizer;
    .param p2, "outputFile"    # Ljava/io/File;
    .param p3, "samplesPerFrame"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 54
    const/16 v0, 0x10

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/jsyn/util/WaveRecorder;-><init>(Lcom/jsyn/Synthesizer;Ljava/io/File;II)V

    .line 55
    return-void
.end method

.method public constructor <init>(Lcom/jsyn/Synthesizer;Ljava/io/File;II)V
    .locals 2
    .param p1, "synth"    # Lcom/jsyn/Synthesizer;
    .param p2, "outputFile"    # Ljava/io/File;
    .param p3, "samplesPerFrame"    # I
    .param p4, "bitsPerSample"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Lcom/jsyn/util/TransportModel;

    invoke-direct {v0}, Lcom/jsyn/util/TransportModel;-><init>()V

    iput-object v0, p0, Lcom/jsyn/util/WaveRecorder;->transportModel:Lcom/jsyn/util/TransportModel;

    .line 67
    iput-object p1, p0, Lcom/jsyn/util/WaveRecorder;->synth:Lcom/jsyn/Synthesizer;

    .line 68
    new-instance v0, Lcom/jsyn/util/AudioStreamReader;

    invoke-direct {v0, p1, p3}, Lcom/jsyn/util/AudioStreamReader;-><init>(Lcom/jsyn/Synthesizer;I)V

    iput-object v0, p0, Lcom/jsyn/util/WaveRecorder;->reader:Lcom/jsyn/util/AudioStreamReader;

    .line 70
    new-instance v0, Lcom/jsyn/util/WaveFileWriter;

    invoke-direct {v0, p2}, Lcom/jsyn/util/WaveFileWriter;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lcom/jsyn/util/WaveRecorder;->writer:Lcom/jsyn/util/WaveFileWriter;

    .line 71
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->writer:Lcom/jsyn/util/WaveFileWriter;

    invoke-interface {p1}, Lcom/jsyn/Synthesizer;->getFrameRate()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/jsyn/util/WaveFileWriter;->setFrameRate(I)V

    .line 72
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->writer:Lcom/jsyn/util/WaveFileWriter;

    invoke-virtual {v0, p3}, Lcom/jsyn/util/WaveFileWriter;->setSamplesPerFrame(I)V

    .line 73
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->writer:Lcom/jsyn/util/WaveFileWriter;

    invoke-virtual {v0, p4}, Lcom/jsyn/util/WaveFileWriter;->setBitsPerSample(I)V

    .line 74
    return-void
.end method

.method private updateMaxRecordingTime()V
    .locals 5

    .line 132
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->thread:Lcom/jsyn/util/StreamingThread;

    .line 133
    .local v0, "streamingThread":Lcom/jsyn/util/StreamingThread;
    if-eqz v0, :cond_0

    .line 134
    iget-wide v1, p0, Lcom/jsyn/util/WaveRecorder;->maxRecordingTime:D

    iget-object v3, p0, Lcom/jsyn/util/WaveRecorder;->synth:Lcom/jsyn/Synthesizer;

    invoke-interface {v3}, Lcom/jsyn/Synthesizer;->getFrameRate()I

    move-result v3

    int-to-double v3, v3

    mul-double/2addr v1, v3

    double-to-long v1, v1

    .line 135
    .local v1, "maxFrames":J
    invoke-virtual {v0, v1, v2}, Lcom/jsyn/util/StreamingThread;->setMaxFrames(J)V

    .line 137
    .end local v1    # "maxFrames":J
    :cond_0
    return-void
.end method


# virtual methods
.method public addTransportListener(Lcom/jsyn/util/TransportListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/jsyn/util/TransportListener;

    .line 119
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->transportModel:Lcom/jsyn/util/TransportModel;

    invoke-virtual {v0, p1}, Lcom/jsyn/util/TransportModel;->addTransportListener(Lcom/jsyn/util/TransportListener;)V

    .line 120
    return-void
.end method

.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    invoke-virtual {p0}, Lcom/jsyn/util/WaveRecorder;->stop()V

    .line 105
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->writer:Lcom/jsyn/util/WaveFileWriter;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->writer:Lcom/jsyn/util/WaveFileWriter;

    invoke-virtual {v0}, Lcom/jsyn/util/WaveFileWriter;->close()V

    .line 107
    iput-object v1, p0, Lcom/jsyn/util/WaveRecorder;->writer:Lcom/jsyn/util/WaveFileWriter;

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->reader:Lcom/jsyn/util/AudioStreamReader;

    if-eqz v0, :cond_2

    .line 110
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->reader:Lcom/jsyn/util/AudioStreamReader;

    invoke-virtual {v0}, Lcom/jsyn/util/AudioStreamReader;->close()V

    .line 111
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/jsyn/util/WaveRecorder;->reader:Lcom/jsyn/util/AudioStreamReader;

    invoke-virtual {v2}, Lcom/jsyn/util/AudioStreamReader;->getInput()Lcom/jsyn/ports/UnitInputPort;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getNumParts()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 112
    iget-object v2, p0, Lcom/jsyn/util/WaveRecorder;->reader:Lcom/jsyn/util/AudioStreamReader;

    invoke-virtual {v2}, Lcom/jsyn/util/AudioStreamReader;->getInput()Lcom/jsyn/ports/UnitInputPort;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/jsyn/ports/UnitInputPort;->disconnectAll(I)V

    .line 111
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 114
    .end local v0    # "i":I
    :cond_1
    iput-object v1, p0, Lcom/jsyn/util/WaveRecorder;->reader:Lcom/jsyn/util/AudioStreamReader;

    .line 116
    :cond_2
    return-void
.end method

.method public getInput()Lcom/jsyn/ports/UnitInputPort;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->reader:Lcom/jsyn/util/AudioStreamReader;

    invoke-virtual {v0}, Lcom/jsyn/util/AudioStreamReader;->getInput()Lcom/jsyn/ports/UnitInputPort;

    move-result-object v0

    return-object v0
.end method

.method public removeTransportListener(Lcom/jsyn/util/TransportListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/jsyn/util/TransportListener;

    .line 123
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->transportModel:Lcom/jsyn/util/TransportModel;

    invoke-virtual {v0, p1}, Lcom/jsyn/util/TransportModel;->removeTransportListener(Lcom/jsyn/util/TransportListener;)V

    .line 124
    return-void
.end method

.method public setMaxRecordingTime(D)V
    .locals 0
    .param p1, "maxRecordingTime"    # D

    .line 127
    iput-wide p1, p0, Lcom/jsyn/util/WaveRecorder;->maxRecordingTime:D

    .line 128
    invoke-direct {p0}, Lcom/jsyn/util/WaveRecorder;->updateMaxRecordingTime()V

    .line 129
    return-void
.end method

.method public start()V
    .locals 3

    .line 81
    invoke-virtual {p0}, Lcom/jsyn/util/WaveRecorder;->stop()V

    .line 82
    new-instance v0, Lcom/jsyn/util/StreamingThread;

    iget-object v1, p0, Lcom/jsyn/util/WaveRecorder;->reader:Lcom/jsyn/util/AudioStreamReader;

    iget-object v2, p0, Lcom/jsyn/util/WaveRecorder;->writer:Lcom/jsyn/util/WaveFileWriter;

    invoke-direct {v0, v1, v2}, Lcom/jsyn/util/StreamingThread;-><init>(Lcom/jsyn/io/AudioInputStream;Lcom/jsyn/io/AudioOutputStream;)V

    iput-object v0, p0, Lcom/jsyn/util/WaveRecorder;->thread:Lcom/jsyn/util/StreamingThread;

    .line 83
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->thread:Lcom/jsyn/util/StreamingThread;

    iget-object v1, p0, Lcom/jsyn/util/WaveRecorder;->transportModel:Lcom/jsyn/util/TransportModel;

    invoke-virtual {v0, v1}, Lcom/jsyn/util/StreamingThread;->setTransportModel(Lcom/jsyn/util/TransportModel;)V

    .line 84
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->thread:Lcom/jsyn/util/StreamingThread;

    iget-object v1, p0, Lcom/jsyn/util/WaveRecorder;->writer:Lcom/jsyn/util/WaveFileWriter;

    invoke-virtual {v1}, Lcom/jsyn/util/WaveFileWriter;->getSamplesPerFrame()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/jsyn/util/StreamingThread;->setSamplesPerFrame(I)V

    .line 85
    invoke-direct {p0}, Lcom/jsyn/util/WaveRecorder;->updateMaxRecordingTime()V

    .line 86
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->thread:Lcom/jsyn/util/StreamingThread;

    invoke-virtual {v0}, Lcom/jsyn/util/StreamingThread;->start()V

    .line 87
    return-void
.end method

.method public stop()V
    .locals 4

    .line 90
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->thread:Lcom/jsyn/util/StreamingThread;

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->reader:Lcom/jsyn/util/AudioStreamReader;

    invoke-virtual {v0}, Lcom/jsyn/util/AudioStreamReader;->close()V

    .line 92
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->thread:Lcom/jsyn/util/StreamingThread;

    invoke-virtual {v0}, Lcom/jsyn/util/StreamingThread;->requestStop()V

    .line 94
    :try_start_0
    iget-object v0, p0, Lcom/jsyn/util/WaveRecorder;->thread:Lcom/jsyn/util/StreamingThread;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/util/StreamingThread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    goto :goto_0

    .line 95
    :catch_0
    move-exception v0

    .line 96
    .local v0, "ignored":Ljava/lang/InterruptedException;
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "join() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 98
    .end local v0    # "ignored":Ljava/lang/InterruptedException;
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jsyn/util/WaveRecorder;->thread:Lcom/jsyn/util/StreamingThread;

    .line 100
    :cond_0
    return-void
.end method
