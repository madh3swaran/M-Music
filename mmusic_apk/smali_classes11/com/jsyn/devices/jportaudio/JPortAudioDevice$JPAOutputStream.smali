.class Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;
.super Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAStream;
.source "JPortAudioDevice.java"

# interfaces
.implements Lcom/jsyn/devices/AudioDeviceOutputStream;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/devices/jportaudio/JPortAudioDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "JPAOutputStream"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/devices/jportaudio/JPortAudioDevice;


# direct methods
.method private constructor <init>(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;III)V
    .locals 4
    .param p2, "deviceID"    # I
    .param p3, "frameRate"    # I
    .param p4, "samplesPerFrame"    # I

    .line 154
    iput-object p1, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->this$0:Lcom/jsyn/devices/jportaudio/JPortAudioDevice;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAStream;-><init>(Lcom/jsyn/devices/jportaudio/JPortAudioDevice$1;)V

    .line 155
    iput p4, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->samplesPerFrame:I

    .line 156
    new-instance v1, Lcom/portaudio/StreamParameters;

    invoke-direct {v1}, Lcom/portaudio/StreamParameters;-><init>()V

    .line 157
    .local v1, "streamParameters":Lcom/portaudio/StreamParameters;
    iput p4, v1, Lcom/portaudio/StreamParameters;->channelCount:I

    .line 158
    if-gez p2, :cond_0

    .line 159
    invoke-static {}, Lcom/portaudio/PortAudio;->getDefaultOutputDevice()I

    move-result p2

    .line 161
    :cond_0
    iput p2, v1, Lcom/portaudio/StreamParameters;->device:I

    .line 162
    invoke-static {p1}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice;->access$300(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;)D

    move-result-wide v2

    iput-wide v2, v1, Lcom/portaudio/StreamParameters;->suggestedLatency:D

    .line 163
    const/4 p1, 0x0

    .line 164
    .local p1, "flags":I
    const/16 v2, 0x80

    invoke-static {v0, v1, p3, v2, p1}, Lcom/portaudio/PortAudio;->openStream(Lcom/portaudio/StreamParameters;Lcom/portaudio/StreamParameters;III)Lcom/portaudio/BlockingStream;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->blockingStream:Lcom/portaudio/BlockingStream;

    .line 166
    return-void
.end method

.method synthetic constructor <init>(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;IIILcom/jsyn/devices/jportaudio/JPortAudioDevice$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/jsyn/devices/jportaudio/JPortAudioDevice;
    .param p2, "x1"    # I
    .param p3, "x2"    # I
    .param p4, "x3"    # I
    .param p5, "x4"    # Lcom/jsyn/devices/jportaudio/JPortAudioDevice$1;

    .line 152
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;-><init>(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;III)V

    return-void
.end method


# virtual methods
.method public getLatency()D
    .locals 2

    .line 196
    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->blockingStream:Lcom/portaudio/BlockingStream;

    invoke-virtual {v0}, Lcom/portaudio/BlockingStream;->getInfo()Lcom/portaudio/StreamInfo;

    move-result-object v0

    iget-wide v0, v0, Lcom/portaudio/StreamInfo;->outputLatency:D

    return-wide v0
.end method

.method public write(D)V
    .locals 3
    .param p1, "value"    # D

    .line 171
    const/4 v0, 0x1

    new-array v1, v0, [D

    .line 172
    .local v1, "buffer":[D
    const/4 v2, 0x0

    aput-wide p1, v1, v2

    .line 173
    invoke-virtual {p0, v1, v2, v0}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->write([DII)V

    .line 174
    return-void
.end method

.method public write([D)V
    .locals 2
    .param p1, "buffer"    # [D

    .line 178
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->write([DII)V

    .line 179
    return-void
.end method

.method public write([DII)V
    .locals 4
    .param p1, "buffer"    # [D
    .param p2, "start"    # I
    .param p3, "count"    # I

    .line 184
    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->floatBuffer:[F

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->floatBuffer:[F

    array-length v0, v0

    if-ge v0, p3, :cond_1

    .line 185
    :cond_0
    new-array v0, p3, [F

    iput-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->floatBuffer:[F

    .line 187
    :cond_1
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_2

    .line 189
    iget-object v1, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->floatBuffer:[F

    add-int v2, v0, p2

    aget-wide v2, p1, v2

    double-to-float v2, v2

    aput v2, v1, v0

    .line 187
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 191
    .end local v0    # "i":I
    :cond_2
    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->blockingStream:Lcom/portaudio/BlockingStream;

    iget-object v1, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->floatBuffer:[F

    iget v2, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;->samplesPerFrame:I

    div-int v2, p3, v2

    invoke-virtual {v0, v1, v2}, Lcom/portaudio/BlockingStream;->write([FI)Z

    .line 192
    return-void
.end method
