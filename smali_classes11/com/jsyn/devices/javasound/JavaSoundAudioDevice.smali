.class public Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;
.super Ljava/lang/Object;
.source "JavaSoundAudioDevice.java"

# interfaces
.implements Lcom/jsyn/devices/AudioDeviceManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;,
        Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;,
        Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;,
        Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;
    }
.end annotation


# static fields
.field private static final BYTES_PER_SAMPLE:I = 0x2

.field private static final USE_BIG_ENDIAN:Z = false


# instance fields
.field private defaultInputDeviceID:I

.field private defaultOutputDeviceID:I

.field deviceRecords:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;",
            ">;"
        }
    .end annotation
.end field

.field private suggestedInputLatency:D

.field private suggestedOutputLatency:D


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const-wide v0, 0x3fa47ae147ae147bL    # 0.04

    iput-wide v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->suggestedOutputLatency:D

    .line 46
    const-wide v0, 0x3fb999999999999aL    # 0.1

    iput-wide v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->suggestedInputLatency:D

    .line 47
    const/4 v0, -0x1

    iput v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->defaultInputDeviceID:I

    .line 48
    iput v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->defaultOutputDeviceID:I

    .line 51
    const-string v0, "os.name"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 52
    .local v0, "osName":Ljava/lang/String;
    const-string v1, "Windows"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 53
    const-wide v1, 0x3fb47ae147ae147bL    # 0.08

    iput-wide v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->suggestedOutputLatency:D

    .line 55
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->deviceRecords:Ljava/util/ArrayList;

    .line 56
    invoke-direct {p0}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->sniffAvailableMixers()V

    .line 58
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;)D
    .locals 2
    .param p0, "x0"    # Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;

    .line 39
    iget-wide v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->suggestedOutputLatency:D

    return-wide v0
.end method

.method static synthetic access$100(Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;)D
    .locals 2
    .param p0, "x0"    # Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;

    .line 39
    iget-wide v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->suggestedInputLatency:D

    return-wide v0
.end method

.method private dumpAvailableMixers()V
    .locals 5

    .line 61
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->deviceRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;

    .line 62
    .local v1, "deviceInfo":Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 63
    .end local v1    # "deviceInfo":Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;
    goto :goto_0

    .line 64
    :cond_0
    return-void
.end method

.method private scanMaxChannels(Ljavax/sound/sampled/DataLine$Info;)I
    .locals 6
    .param p1, "info"    # Ljavax/sound/sampled/DataLine$Info;

    .line 109
    const/4 v0, 0x0

    .line 110
    .local v0, "maxChannels":I
    invoke-virtual {p1}, Ljavax/sound/sampled/DataLine$Info;->getFormats()[Ljavax/sound/sampled/AudioFormat;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 111
    .local v4, "format":Ljavax/sound/sampled/AudioFormat;
    invoke-virtual {v4}, Ljavax/sound/sampled/AudioFormat;->getChannels()I

    move-result v5

    .line 112
    .local v5, "numChannels":I
    if-le v5, v0, :cond_0

    .line 113
    move v0, v5

    .line 110
    .end local v4    # "format":Ljavax/sound/sampled/AudioFormat;
    .end local v5    # "numChannels":I
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 116
    :cond_1
    return v0
.end method

.method private scanMaxChannels([Ljavax/sound/sampled/Line$Info;)I
    .locals 5
    .param p1, "lines"    # [Ljavax/sound/sampled/Line$Info;

    .line 96
    const/4 v0, 0x0

    .line 97
    .local v0, "maxChannels":I
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 98
    .local v3, "line":Ljavax/sound/sampled/Line$Info;
    instance-of v4, v3, Ljavax/sound/sampled/DataLine$Info;

    if-eqz v4, :cond_0

    .line 99
    move-object v4, v3

    check-cast v4, Ljavax/sound/sampled/DataLine$Info;

    invoke-direct {p0, v4}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->scanMaxChannels(Ljavax/sound/sampled/DataLine$Info;)I

    move-result v4

    .line 100
    .local v4, "numChannels":I
    if-le v4, v0, :cond_0

    .line 101
    move v0, v4

    .line 97
    .end local v3    # "line":Ljavax/sound/sampled/Line$Info;
    .end local v4    # "numChannels":I
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 105
    :cond_1
    return v0
.end method

.method private sniffAvailableMixers()V
    .locals 6

    .line 70
    invoke-static {}, Ljavax/sound/sampled/AudioSystem;->getMixerInfo()[Ljavax/sound/sampled/Mixer$Info;

    move-result-object v0

    .line 71
    .local v0, "mixers":[Ljavax/sound/sampled/Mixer$Info;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_2

    .line 72
    new-instance v2, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;

    invoke-direct {v2}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;-><init>()V

    .line 74
    .local v2, "deviceInfo":Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;
    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljavax/sound/sampled/Mixer$Info;->getName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;->name:Ljava/lang/String;

    .line 75
    aget-object v3, v0, v1

    invoke-static {v3}, Ljavax/sound/sampled/AudioSystem;->getMixer(Ljavax/sound/sampled/Mixer$Info;)Ljavax/sound/sampled/Mixer;

    move-result-object v3

    .line 77
    .local v3, "mixer":Ljavax/sound/sampled/Mixer;
    invoke-interface {v3}, Ljavax/sound/sampled/Mixer;->getTargetLineInfo()[Ljavax/sound/sampled/Line$Info;

    move-result-object v4

    .line 78
    .local v4, "lines":[Ljavax/sound/sampled/Line$Info;
    invoke-direct {p0, v4}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->scanMaxChannels([Ljavax/sound/sampled/Line$Info;)I

    move-result v5

    iput v5, v2, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;->maxInputs:I

    .line 80
    iget v5, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->defaultInputDeviceID:I

    if-gez v5, :cond_0

    iget v5, v2, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;->maxInputs:I

    if-lez v5, :cond_0

    .line 81
    iput v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->defaultInputDeviceID:I

    .line 84
    :cond_0
    invoke-interface {v3}, Ljavax/sound/sampled/Mixer;->getSourceLineInfo()[Ljavax/sound/sampled/Line$Info;

    move-result-object v4

    .line 85
    invoke-direct {p0, v4}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->scanMaxChannels([Ljavax/sound/sampled/Line$Info;)I

    move-result v5

    iput v5, v2, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;->maxOutputs:I

    .line 87
    iget v5, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->defaultOutputDeviceID:I

    if-gez v5, :cond_1

    iget v5, v2, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;->maxOutputs:I

    if-lez v5, :cond_1

    .line 88
    iput v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->defaultOutputDeviceID:I

    .line 91
    :cond_1
    iget-object v5, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->deviceRecords:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    .end local v2    # "deviceInfo":Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;
    .end local v3    # "mixer":Ljavax/sound/sampled/Mixer;
    .end local v4    # "lines":[Ljavax/sound/sampled/Line$Info;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 93
    .end local v1    # "i":I
    :cond_2
    return-void
.end method


# virtual methods
.method public createInputStream(III)Lcom/jsyn/devices/AudioDeviceInputStream;
    .locals 1
    .param p1, "deviceID"    # I
    .param p2, "frameRate"    # I
    .param p3, "samplesPerFrame"    # I

    .line 352
    new-instance v0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundInputStream;-><init>(Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;III)V

    return-object v0
.end method

.method public createOutputStream(III)Lcom/jsyn/devices/AudioDeviceOutputStream;
    .locals 1
    .param p1, "deviceID"    # I
    .param p2, "frameRate"    # I
    .param p3, "samplesPerFrame"    # I

    .line 347
    new-instance v0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundOutputStream;-><init>(Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;III)V

    return-object v0
.end method

.method public getDefaultHighInputLatency(I)D
    .locals 2
    .param p1, "deviceID"    # I

    .line 357
    const-wide v0, 0x3fd3333333333333L    # 0.3

    return-wide v0
.end method

.method public getDefaultHighOutputLatency(I)D
    .locals 2
    .param p1, "deviceID"    # I

    .line 362
    const-wide v0, 0x3fd3333333333333L    # 0.3

    return-wide v0
.end method

.method public getDefaultInputDeviceID()I
    .locals 1

    .line 367
    iget v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->defaultInputDeviceID:I

    return v0
.end method

.method public getDefaultLowInputLatency(I)D
    .locals 2
    .param p1, "deviceID"    # I

    .line 377
    const-wide v0, 0x3fb999999999999aL    # 0.1

    return-wide v0
.end method

.method public getDefaultLowOutputLatency(I)D
    .locals 2
    .param p1, "deviceID"    # I

    .line 382
    const-wide v0, 0x3fb999999999999aL    # 0.1

    return-wide v0
.end method

.method public getDefaultOutputDeviceID()I
    .locals 1

    .line 372
    iget v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->defaultOutputDeviceID:I

    return v0
.end method

.method public getDeviceCount()I
    .locals 1

    .line 387
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->deviceRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getDeviceName(I)Ljava/lang/String;
    .locals 1
    .param p1, "deviceID"    # I

    .line 392
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->deviceRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;

    iget-object v0, v0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getMaxInputChannels(I)I
    .locals 1
    .param p1, "deviceID"    # I

    .line 397
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->deviceRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;

    iget v0, v0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;->maxInputs:I

    return v0
.end method

.method public getMaxOutputChannels(I)I
    .locals 1
    .param p1, "deviceID"    # I

    .line 402
    iget-object v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->deviceRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;

    iget v0, v0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$DeviceInfo;->maxOutputs:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 419
    const-string v0, "JavaSound"

    return-object v0
.end method

.method public setSuggestedInputLatency(D)I
    .locals 1
    .param p1, "latency"    # D

    .line 413
    iput-wide p1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->suggestedInputLatency:D

    .line 414
    const/4 v0, 0x0

    return v0
.end method

.method public setSuggestedOutputLatency(D)I
    .locals 1
    .param p1, "latency"    # D

    .line 407
    iput-wide p1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;->suggestedOutputLatency:D

    .line 408
    const/4 v0, 0x0

    return v0
.end method
