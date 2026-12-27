.class public Lcom/portaudio/PortAudio;
.super Ljava/lang/Object;
.source "PortAudio.java"


# static fields
.field public static final FLAG_CLIP_OFF:I = 0x1

.field public static final FLAG_DITHER_OFF:I = 0x2

.field public static final FORMAT_FLOAT_32:I = 0x1

.field public static final FORMAT_INT_16:I = 0x8

.field public static final FORMAT_INT_24:I = 0x4

.field public static final FORMAT_INT_32:I = 0x2

.field public static final FORMAT_INT_8:I = 0x10

.field public static final FORMAT_UINT_8:I = 0x20

.field public static final HOST_API_TYPE_AL:I = 0x9

.field public static final HOST_API_TYPE_ALSA:I = 0x8

.field public static final HOST_API_TYPE_ASIO:I = 0x3

.field public static final HOST_API_TYPE_AUDIOSCIENCE:I = 0xe

.field public static final HOST_API_TYPE_BEOS:I = 0xa

.field public static final HOST_API_TYPE_COREAUDIO:I = 0x5

.field public static final HOST_API_TYPE_COUNT:I = 0xf

.field public static final HOST_API_TYPE_DEV:I = 0x0

.field public static final HOST_API_TYPE_DIRECTSOUND:I = 0x1

.field public static final HOST_API_TYPE_JACK:I = 0xc

.field public static final HOST_API_TYPE_MME:I = 0x2

.field public static final HOST_API_TYPE_OSS:I = 0x7

.field public static final HOST_API_TYPE_SOUNDMANAGER:I = 0x4

.field public static final HOST_API_TYPE_WASAPI:I = 0xd

.field public static final HOST_API_TYPE_WDMKS:I = 0xb


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 91
    const-string v0, "os.name"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 93
    .local v0, "os":Ljava/lang/String;
    const-string v1, "win"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1

    .line 95
    const-string v1, "os.arch"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "64"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 97
    const-string v1, "jportaudio_x64"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    goto :goto_0

    .line 101
    :cond_0
    const-string v1, "jportaudio_x86"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    goto :goto_0

    .line 106
    :cond_1
    const-string v1, "jportaudio"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 108
    :goto_0
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "---- JPortAudio version "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/portaudio/PortAudio;->getVersion()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 109
    invoke-static {}, Lcom/portaudio/PortAudio;->getVersionText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 108
    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 58
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native getDefaultHostApi()I
.end method

.method public static native getDefaultInputDevice()I
.end method

.method public static native getDefaultOutputDevice()I
.end method

.method public static native getDeviceCount()I
.end method

.method public static getDeviceInfo(I)Lcom/portaudio/DeviceInfo;
    .locals 1
    .param p0, "index"    # I

    .line 160
    new-instance v0, Lcom/portaudio/DeviceInfo;

    invoke-direct {v0}, Lcom/portaudio/DeviceInfo;-><init>()V

    .line 161
    .local v0, "deviceInfo":Lcom/portaudio/DeviceInfo;
    invoke-static {p0, v0}, Lcom/portaudio/PortAudio;->getDeviceInfo(ILcom/portaudio/DeviceInfo;)V

    .line 162
    return-object v0
.end method

.method private static native getDeviceInfo(ILcom/portaudio/DeviceInfo;)V
.end method

.method public static native getHostApiCount()I
.end method

.method public static getHostApiInfo(I)Lcom/portaudio/HostApiInfo;
    .locals 1
    .param p0, "index"    # I

    .line 179
    new-instance v0, Lcom/portaudio/HostApiInfo;

    invoke-direct {v0}, Lcom/portaudio/HostApiInfo;-><init>()V

    .line 180
    .local v0, "hostApiInfo":Lcom/portaudio/HostApiInfo;
    invoke-static {p0, v0}, Lcom/portaudio/PortAudio;->getHostApiInfo(ILcom/portaudio/HostApiInfo;)V

    .line 181
    return-object v0
.end method

.method private static native getHostApiInfo(ILcom/portaudio/HostApiInfo;)V
.end method

.method public static native getVersion()I
.end method

.method public static native getVersionText()Ljava/lang/String;
.end method

.method public static native hostApiDeviceIndexToDeviceIndex(II)I
.end method

.method public static native hostApiTypeIdToHostApiIndex(I)I
.end method

.method public static native initialize()V
.end method

.method public static native isFormatSupported(Lcom/portaudio/StreamParameters;Lcom/portaudio/StreamParameters;I)I
.end method

.method public static openStream(Lcom/portaudio/StreamParameters;Lcom/portaudio/StreamParameters;III)Lcom/portaudio/BlockingStream;
    .locals 7
    .param p0, "inputStreamParameters"    # Lcom/portaudio/StreamParameters;
    .param p1, "outputStreamParameters"    # Lcom/portaudio/StreamParameters;
    .param p2, "sampleRate"    # I
    .param p3, "framesPerBuffer"    # I
    .param p4, "flags"    # I

    .line 244
    new-instance v0, Lcom/portaudio/BlockingStream;

    invoke-direct {v0}, Lcom/portaudio/BlockingStream;-><init>()V

    .line 245
    .local v0, "blockingStream":Lcom/portaudio/BlockingStream;
    nop

    .line 246
    nop

    .line 245
    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-static/range {v1 .. v6}, Lcom/portaudio/PortAudio;->openStream(Lcom/portaudio/BlockingStream;Lcom/portaudio/StreamParameters;Lcom/portaudio/StreamParameters;III)V

    .line 247
    return-object v0
.end method

.method private static native openStream(Lcom/portaudio/BlockingStream;Lcom/portaudio/StreamParameters;Lcom/portaudio/StreamParameters;III)V
.end method

.method public static native terminate()V
.end method
