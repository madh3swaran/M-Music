.class Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;
.super Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAStream;
.source "JPortAudioDevice.java"

# interfaces
.implements Lcom/jsyn/devices/AudioDeviceInputStream;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/devices/jportaudio/JPortAudioDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "JPAInputStream"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/devices/jportaudio/JPortAudioDevice;


# direct methods
.method private constructor <init>(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;III)V
    .locals 4
    .param p2, "deviceID"    # I
    .param p3, "frameRate"    # I
    .param p4, "samplesPerFrame"    # I

    .line 201
    iput-object p1, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->this$0:Lcom/jsyn/devices/jportaudio/JPortAudioDevice;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAStream;-><init>(Lcom/jsyn/devices/jportaudio/JPortAudioDevice$1;)V

    .line 202
    iput p4, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->samplesPerFrame:I

    .line 203
    new-instance v1, Lcom/portaudio/StreamParameters;

    invoke-direct {v1}, Lcom/portaudio/StreamParameters;-><init>()V

    .line 204
    .local v1, "streamParameters":Lcom/portaudio/StreamParameters;
    iput p4, v1, Lcom/portaudio/StreamParameters;->channelCount:I

    .line 205
    if-gez p2, :cond_0

    .line 206
    invoke-static {}, Lcom/portaudio/PortAudio;->getDefaultInputDevice()I

    move-result p2

    .line 208
    :cond_0
    iput p2, v1, Lcom/portaudio/StreamParameters;->device:I

    .line 209
    invoke-static {p1}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice;->access$400(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;)D

    move-result-wide v2

    iput-wide v2, v1, Lcom/portaudio/StreamParameters;->suggestedLatency:D

    .line 210
    const/4 p1, 0x0

    .line 211
    .local p1, "flags":I
    const/16 v2, 0x80

    invoke-static {v1, v0, p3, v2, p1}, Lcom/portaudio/PortAudio;->openStream(Lcom/portaudio/StreamParameters;Lcom/portaudio/StreamParameters;III)Lcom/portaudio/BlockingStream;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->blockingStream:Lcom/portaudio/BlockingStream;

    .line 213
    return-void
.end method

.method synthetic constructor <init>(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;IIILcom/jsyn/devices/jportaudio/JPortAudioDevice$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/jsyn/devices/jportaudio/JPortAudioDevice;
    .param p2, "x1"    # I
    .param p3, "x2"    # I
    .param p4, "x3"    # I
    .param p5, "x4"    # Lcom/jsyn/devices/jportaudio/JPortAudioDevice$1;

    .line 200
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;-><init>(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;III)V

    return-void
.end method


# virtual methods
.method public available()I
    .locals 2

    .line 249
    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->blockingStream:Lcom/portaudio/BlockingStream;

    invoke-virtual {v0}, Lcom/portaudio/BlockingStream;->getReadAvailable()I

    move-result v0

    iget v1, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->samplesPerFrame:I

    mul-int/2addr v0, v1

    return v0
.end method

.method public getLatency()D
    .locals 2

    .line 244
    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->blockingStream:Lcom/portaudio/BlockingStream;

    invoke-virtual {v0}, Lcom/portaudio/BlockingStream;->getInfo()Lcom/portaudio/StreamInfo;

    move-result-object v0

    iget-wide v0, v0, Lcom/portaudio/StreamInfo;->inputLatency:D

    return-wide v0
.end method

.method public read()D
    .locals 4

    .line 217
    const/4 v0, 0x1

    new-array v1, v0, [D

    .line 218
    .local v1, "buffer":[D
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->read([DII)I

    .line 219
    aget-wide v2, v1, v2

    return-wide v2
.end method

.method public read([D)I
    .locals 2
    .param p1, "buffer"    # [D

    .line 224
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->read([DII)I

    move-result v0

    return v0
.end method

.method public read([DII)I
    .locals 4
    .param p1, "buffer"    # [D
    .param p2, "start"    # I
    .param p3, "count"    # I

    .line 230
    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->floatBuffer:[F

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->floatBuffer:[F

    array-length v0, v0

    if-ge v0, p3, :cond_1

    .line 231
    :cond_0
    new-array v0, p3, [F

    iput-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->floatBuffer:[F

    .line 233
    :cond_1
    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->blockingStream:Lcom/portaudio/BlockingStream;

    iget-object v1, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->floatBuffer:[F

    iget v2, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->samplesPerFrame:I

    div-int v2, p3, v2

    invoke-virtual {v0, v1, v2}, Lcom/portaudio/BlockingStream;->read([FI)Z

    .line 235
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_2

    .line 237
    add-int v1, v0, p2

    iget-object v2, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;->floatBuffer:[F

    aget v2, v2, v0

    float-to-double v2, v2

    aput-wide v2, p1, v1

    .line 235
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 239
    .end local v0    # "i":I
    :cond_2
    return p3
.end method
