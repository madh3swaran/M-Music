.class public Lcom/jsyn/devices/AudioDeviceFactory;
.super Ljava/lang/Object;
.source "AudioDeviceFactory.java"


# static fields
.field private static instance:Lcom/jsyn/devices/AudioDeviceManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createAudioDeviceManager()Lcom/jsyn/devices/AudioDeviceManager;
    .locals 1

    .line 44
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/jsyn/devices/AudioDeviceFactory;->createAudioDeviceManager(Z)Lcom/jsyn/devices/AudioDeviceManager;

    move-result-object v0

    return-object v0
.end method

.method public static createAudioDeviceManager(Z)Lcom/jsyn/devices/AudioDeviceManager;
    .locals 1
    .param p0, "preferJavaSound"    # Z

    .line 54
    if-eqz p0, :cond_0

    .line 55
    invoke-static {}, Lcom/jsyn/devices/AudioDeviceFactory;->tryJavaSound()V

    .line 56
    invoke-static {}, Lcom/jsyn/devices/AudioDeviceFactory;->tryJPortAudio()V

    goto :goto_0

    .line 58
    :cond_0
    invoke-static {}, Lcom/jsyn/devices/AudioDeviceFactory;->tryJPortAudio()V

    .line 59
    invoke-static {}, Lcom/jsyn/devices/AudioDeviceFactory;->tryJavaSound()V

    .line 61
    :goto_0
    sget-object v0, Lcom/jsyn/devices/AudioDeviceFactory;->instance:Lcom/jsyn/devices/AudioDeviceManager;

    return-object v0
.end method

.method public static setInstance(Lcom/jsyn/devices/AudioDeviceManager;)V
    .locals 0
    .param p0, "instance"    # Lcom/jsyn/devices/AudioDeviceManager;

    .line 35
    sput-object p0, Lcom/jsyn/devices/AudioDeviceFactory;->instance:Lcom/jsyn/devices/AudioDeviceManager;

    .line 36
    return-void
.end method

.method private static tryJPortAudio()V
    .locals 4

    .line 80
    sget-object v0, Lcom/jsyn/devices/AudioDeviceFactory;->instance:Lcom/jsyn/devices/AudioDeviceManager;

    if-nez v0, :cond_1

    .line 82
    :try_start_0
    const-string v0, "com.portaudio.PortAudio"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jsyn/util/JavaTools;->loadClass(Ljava/lang/String;Z)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 83
    const-string v0, "com.jsyn.devices.jportaudio.JPortAudioDevice"

    invoke-static {v0}, Lcom/jsyn/util/JavaTools;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/devices/AudioDeviceManager;

    sput-object v0, Lcom/jsyn/devices/AudioDeviceFactory;->instance:Lcom/jsyn/devices/AudioDeviceManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    :cond_0
    goto :goto_0

    .line 87
    :catchall_0
    move-exception v0

    .line 88
    .local v0, "e":Ljava/lang/Throwable;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not load JPortAudio device. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 91
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_1
    :goto_0
    return-void
.end method

.method private static tryJavaSound()V
    .locals 4

    .line 65
    sget-object v0, Lcom/jsyn/devices/AudioDeviceFactory;->instance:Lcom/jsyn/devices/AudioDeviceManager;

    if-nez v0, :cond_1

    .line 68
    :try_start_0
    const-string v0, "com.jsyn.devices.javasound.JavaSoundAudioDevice"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jsyn/util/JavaTools;->loadClass(Ljava/lang/String;Z)Ljava/lang/Class;

    move-result-object v0

    .line 70
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<Lcom/jsyn/devices/AudioDeviceManager;>;"
    if-eqz v0, :cond_0

    .line 71
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/devices/AudioDeviceManager;

    sput-object v1, Lcom/jsyn/devices/AudioDeviceFactory;->instance:Lcom/jsyn/devices/AudioDeviceManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<Lcom/jsyn/devices/AudioDeviceManager;>;"
    :cond_0
    goto :goto_0

    .line 73
    :catchall_0
    move-exception v0

    .line 74
    .local v0, "e":Ljava/lang/Throwable;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not load JavaSound device. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 77
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_1
    :goto_0
    return-void
.end method
