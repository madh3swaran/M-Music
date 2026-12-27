.class public Lcom/jsyn/devices/jportaudio/JPortAudioDevice;
.super Ljava/lang/Object;
.source "JPortAudioDevice.java"

# interfaces
.implements Lcom/jsyn/devices/AudioDeviceManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;,
        Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;,
        Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAStream;
    }
.end annotation


# static fields
.field private static final FRAMES_PER_BUFFER:I = 0x80


# instance fields
.field private suggestedInputLatency:D

.field private suggestedOutputLatency:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const-wide v0, 0x3f9eb851eb851eb8L    # 0.03

    iput-wide v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice;->suggestedOutputLatency:D

    .line 31
    const-wide v0, 0x3fa999999999999aL    # 0.05

    iput-wide v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice;->suggestedInputLatency:D

    .line 37
    invoke-static {}, Lcom/portaudio/PortAudio;->initialize()V

    .line 38
    return-void
.end method

.method static synthetic access$300(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;)D
    .locals 2
    .param p0, "x0"    # Lcom/jsyn/devices/jportaudio/JPortAudioDevice;

    .line 28
    iget-wide v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice;->suggestedOutputLatency:D

    return-wide v0
.end method

.method static synthetic access$400(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;)D
    .locals 2
    .param p0, "x0"    # Lcom/jsyn/devices/jportaudio/JPortAudioDevice;

    .line 28
    iget-wide v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice;->suggestedInputLatency:D

    return-wide v0
.end method


# virtual methods
.method public createInputStream(III)Lcom/jsyn/devices/AudioDeviceInputStream;
    .locals 7
    .param p1, "deviceID"    # I
    .param p2, "frameRate"    # I
    .param p3, "samplesPerFrame"    # I

    .line 130
    new-instance v6, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAInputStream;-><init>(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;IIILcom/jsyn/devices/jportaudio/JPortAudioDevice$1;)V

    return-object v6
.end method

.method public createOutputStream(III)Lcom/jsyn/devices/AudioDeviceOutputStream;
    .locals 7
    .param p1, "deviceID"    # I
    .param p2, "frameRate"    # I
    .param p3, "samplesPerFrame"    # I

    .line 125
    new-instance v6, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAOutputStream;-><init>(Lcom/jsyn/devices/jportaudio/JPortAudioDevice;IIILcom/jsyn/devices/jportaudio/JPortAudioDevice$1;)V

    return-object v6
.end method

.method public getDefaultHighInputLatency(I)D
    .locals 2
    .param p1, "deviceID"    # I

    .line 88
    if-gez p1, :cond_0

    .line 89
    invoke-static {}, Lcom/portaudio/PortAudio;->getDefaultInputDevice()I

    move-result p1

    .line 91
    :cond_0
    invoke-static {p1}, Lcom/portaudio/PortAudio;->getDeviceInfo(I)Lcom/portaudio/DeviceInfo;

    move-result-object v0

    iget-wide v0, v0, Lcom/portaudio/DeviceInfo;->defaultHighInputLatency:D

    return-wide v0
.end method

.method public getDefaultHighOutputLatency(I)D
    .locals 2
    .param p1, "deviceID"    # I

    .line 104
    if-gez p1, :cond_0

    .line 105
    invoke-static {}, Lcom/portaudio/PortAudio;->getDefaultOutputDevice()I

    move-result p1

    .line 107
    :cond_0
    invoke-static {p1}, Lcom/portaudio/PortAudio;->getDeviceInfo(I)Lcom/portaudio/DeviceInfo;

    move-result-object v0

    iget-wide v0, v0, Lcom/portaudio/DeviceInfo;->defaultHighOutputLatency:D

    return-wide v0
.end method

.method public getDefaultInputDeviceID()I
    .locals 1

    .line 54
    invoke-static {}, Lcom/portaudio/PortAudio;->getDefaultInputDevice()I

    move-result v0

    return v0
.end method

.method public getDefaultLowInputLatency(I)D
    .locals 2
    .param p1, "deviceID"    # I

    .line 80
    if-gez p1, :cond_0

    .line 81
    invoke-static {}, Lcom/portaudio/PortAudio;->getDefaultInputDevice()I

    move-result p1

    .line 83
    :cond_0
    invoke-static {p1}, Lcom/portaudio/PortAudio;->getDeviceInfo(I)Lcom/portaudio/DeviceInfo;

    move-result-object v0

    iget-wide v0, v0, Lcom/portaudio/DeviceInfo;->defaultLowInputLatency:D

    return-wide v0
.end method

.method public getDefaultLowOutputLatency(I)D
    .locals 2
    .param p1, "deviceID"    # I

    .line 96
    if-gez p1, :cond_0

    .line 97
    invoke-static {}, Lcom/portaudio/PortAudio;->getDefaultOutputDevice()I

    move-result p1

    .line 99
    :cond_0
    invoke-static {p1}, Lcom/portaudio/PortAudio;->getDeviceInfo(I)Lcom/portaudio/DeviceInfo;

    move-result-object v0

    iget-wide v0, v0, Lcom/portaudio/DeviceInfo;->defaultLowOutputLatency:D

    return-wide v0
.end method

.method public getDefaultOutputDeviceID()I
    .locals 1

    .line 59
    invoke-static {}, Lcom/portaudio/PortAudio;->getDefaultOutputDevice()I

    move-result v0

    return v0
.end method

.method public getDeviceCount()I
    .locals 1

    .line 42
    invoke-static {}, Lcom/portaudio/PortAudio;->getDeviceCount()I

    move-result v0

    return v0
.end method

.method public getDeviceName(I)Ljava/lang/String;
    .locals 4
    .param p1, "deviceID"    # I

    .line 47
    invoke-static {p1}, Lcom/portaudio/PortAudio;->getDeviceInfo(I)Lcom/portaudio/DeviceInfo;

    move-result-object v0

    .line 48
    .local v0, "deviceInfo":Lcom/portaudio/DeviceInfo;
    iget v1, v0, Lcom/portaudio/DeviceInfo;->hostApi:I

    invoke-static {v1}, Lcom/portaudio/PortAudio;->getHostApiInfo(I)Lcom/portaudio/HostApiInfo;

    move-result-object v1

    .line 49
    .local v1, "hostInfo":Lcom/portaudio/HostApiInfo;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/portaudio/DeviceInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/portaudio/HostApiInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public getMaxInputChannels(I)I
    .locals 1
    .param p1, "deviceID"    # I

    .line 64
    if-gez p1, :cond_0

    .line 65
    invoke-static {}, Lcom/portaudio/PortAudio;->getDefaultInputDevice()I

    move-result p1

    .line 67
    :cond_0
    invoke-static {p1}, Lcom/portaudio/PortAudio;->getDeviceInfo(I)Lcom/portaudio/DeviceInfo;

    move-result-object v0

    iget v0, v0, Lcom/portaudio/DeviceInfo;->maxInputChannels:I

    return v0
.end method

.method public getMaxOutputChannels(I)I
    .locals 1
    .param p1, "deviceID"    # I

    .line 72
    if-gez p1, :cond_0

    .line 73
    invoke-static {}, Lcom/portaudio/PortAudio;->getDefaultOutputDevice()I

    move-result p1

    .line 75
    :cond_0
    invoke-static {p1}, Lcom/portaudio/PortAudio;->getDeviceInfo(I)Lcom/portaudio/DeviceInfo;

    move-result-object v0

    iget v0, v0, Lcom/portaudio/DeviceInfo;->maxOutputChannels:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 256
    const-string v0, "JPortAudio"

    return-object v0
.end method

.method public setSuggestedInputLatency(D)I
    .locals 1
    .param p1, "latency"    # D

    .line 118
    iput-wide p1, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice;->suggestedInputLatency:D

    .line 119
    const/4 v0, 0x0

    return v0
.end method

.method public setSuggestedOutputLatency(D)I
    .locals 1
    .param p1, "latency"    # D

    .line 112
    iput-wide p1, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice;->suggestedOutputLatency:D

    .line 113
    const/4 v0, 0x0

    return v0
.end method
