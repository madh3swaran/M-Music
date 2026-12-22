.class public Lcom/jsyn/util/AudioStreamReader;
.super Ljava/lang/Object;
.source "AudioStreamReader.java"

# interfaces
.implements Lcom/jsyn/io/AudioInputStream;


# instance fields
.field private fifo:Lcom/jsyn/io/AudioFifo;

.field private streamWriter:Lcom/jsyn/unitgen/UnitStreamWriter;


# direct methods
.method public constructor <init>(Lcom/jsyn/Synthesizer;I)V
    .locals 3
    .param p1, "synth"    # Lcom/jsyn/Synthesizer;
    .param p2, "samplesPerFrame"    # I

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 39
    new-instance v1, Lcom/jsyn/unitgen/MonoStreamWriter;

    invoke-direct {v1}, Lcom/jsyn/unitgen/MonoStreamWriter;-><init>()V

    iput-object v1, p0, Lcom/jsyn/util/AudioStreamReader;->streamWriter:Lcom/jsyn/unitgen/UnitStreamWriter;

    goto :goto_0

    .line 40
    :cond_0
    const/4 v1, 0x2

    if-ne p2, v1, :cond_1

    .line 41
    new-instance v1, Lcom/jsyn/unitgen/StereoStreamWriter;

    invoke-direct {v1}, Lcom/jsyn/unitgen/StereoStreamWriter;-><init>()V

    iput-object v1, p0, Lcom/jsyn/util/AudioStreamReader;->streamWriter:Lcom/jsyn/unitgen/UnitStreamWriter;

    .line 45
    :goto_0
    iget-object v1, p0, Lcom/jsyn/util/AudioStreamReader;->streamWriter:Lcom/jsyn/unitgen/UnitStreamWriter;

    invoke-interface {p1, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 47
    new-instance v1, Lcom/jsyn/io/AudioFifo;

    invoke-direct {v1}, Lcom/jsyn/io/AudioFifo;-><init>()V

    iput-object v1, p0, Lcom/jsyn/util/AudioStreamReader;->fifo:Lcom/jsyn/io/AudioFifo;

    .line 48
    iget-object v1, p0, Lcom/jsyn/util/AudioStreamReader;->fifo:Lcom/jsyn/io/AudioFifo;

    invoke-interface {p1}, Lcom/jsyn/Synthesizer;->isRealTime()Z

    move-result v2

    xor-int/2addr v2, v0

    invoke-virtual {v1, v2}, Lcom/jsyn/io/AudioFifo;->setWriteWaitEnabled(Z)V

    .line 49
    iget-object v1, p0, Lcom/jsyn/util/AudioStreamReader;->fifo:Lcom/jsyn/io/AudioFifo;

    invoke-virtual {v1, v0}, Lcom/jsyn/io/AudioFifo;->setReadWaitEnabled(Z)V

    .line 50
    iget-object v0, p0, Lcom/jsyn/util/AudioStreamReader;->fifo:Lcom/jsyn/io/AudioFifo;

    const v1, 0x8000

    invoke-virtual {v0, v1}, Lcom/jsyn/io/AudioFifo;->allocate(I)V

    .line 51
    iget-object v0, p0, Lcom/jsyn/util/AudioStreamReader;->streamWriter:Lcom/jsyn/unitgen/UnitStreamWriter;

    iget-object v1, p0, Lcom/jsyn/util/AudioStreamReader;->fifo:Lcom/jsyn/io/AudioFifo;

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/UnitStreamWriter;->setOutputStream(Lcom/jsyn/io/AudioOutputStream;)V

    .line 52
    iget-object v0, p0, Lcom/jsyn/util/AudioStreamReader;->streamWriter:Lcom/jsyn/unitgen/UnitStreamWriter;

    invoke-virtual {v0}, Lcom/jsyn/unitgen/UnitStreamWriter;->start()V

    .line 53
    return-void

    .line 43
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Only 1 or 2 samplesPerFrame supported."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public available()I
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/jsyn/util/AudioStreamReader;->fifo:Lcom/jsyn/io/AudioFifo;

    invoke-virtual {v0}, Lcom/jsyn/io/AudioFifo;->available()I

    move-result v0

    return v0
.end method

.method public close()V
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/jsyn/util/AudioStreamReader;->fifo:Lcom/jsyn/io/AudioFifo;

    invoke-virtual {v0}, Lcom/jsyn/io/AudioFifo;->close()V

    .line 68
    return-void
.end method

.method public getInput()Lcom/jsyn/ports/UnitInputPort;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/jsyn/util/AudioStreamReader;->streamWriter:Lcom/jsyn/unitgen/UnitStreamWriter;

    iget-object v0, v0, Lcom/jsyn/unitgen/UnitStreamWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    return-object v0
.end method

.method public read()D
    .locals 2

    .line 72
    iget-object v0, p0, Lcom/jsyn/util/AudioStreamReader;->fifo:Lcom/jsyn/io/AudioFifo;

    invoke-virtual {v0}, Lcom/jsyn/io/AudioFifo;->read()D

    move-result-wide v0

    return-wide v0
.end method

.method public read([D)I
    .locals 1
    .param p1, "buffer"    # [D

    .line 77
    iget-object v0, p0, Lcom/jsyn/util/AudioStreamReader;->fifo:Lcom/jsyn/io/AudioFifo;

    invoke-virtual {v0, p1}, Lcom/jsyn/io/AudioFifo;->read([D)I

    move-result v0

    return v0
.end method

.method public read([DII)I
    .locals 1
    .param p1, "buffer"    # [D
    .param p2, "start"    # I
    .param p3, "count"    # I

    .line 82
    iget-object v0, p0, Lcom/jsyn/util/AudioStreamReader;->fifo:Lcom/jsyn/io/AudioFifo;

    invoke-virtual {v0, p1, p2, p3}, Lcom/jsyn/io/AudioFifo;->read([DII)I

    move-result v0

    return v0
.end method
