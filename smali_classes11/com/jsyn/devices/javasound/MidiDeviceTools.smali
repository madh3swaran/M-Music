.class public Lcom/jsyn/devices/javasound/MidiDeviceTools;
.super Ljava/lang/Object;
.source "MidiDeviceTools.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static findKeyboard()Ljavax/sound/midi/MidiDevice;
    .locals 1

    .line 79
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/jsyn/devices/javasound/MidiDeviceTools;->findKeyboard(Ljava/lang/String;)Ljavax/sound/midi/MidiDevice;

    move-result-object v0

    return-object v0
.end method

.method public static findKeyboard(Ljava/lang/String;)Ljavax/sound/midi/MidiDevice;
    .locals 9
    .param p0, "text"    # Ljava/lang/String;

    .line 50
    const/4 v0, 0x0

    .line 52
    .local v0, "keyboard":Ljavax/sound/midi/MidiDevice;
    invoke-static {}, Ljavax/sound/midi/MidiSystem;->getMidiDeviceInfo()[Ljavax/sound/midi/MidiDevice$Info;

    move-result-object v1

    .line 54
    .local v1, "infos":[Ljavax/sound/midi/MidiDevice$Info;
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 56
    .local v4, "info":Ljavax/sound/midi/MidiDevice$Info;
    :try_start_0
    invoke-static {v4}, Ljavax/sound/midi/MidiSystem;->getMidiDevice(Ljavax/sound/midi/MidiDevice$Info;)Ljavax/sound/midi/MidiDevice;

    move-result-object v5

    .line 58
    .local v5, "device":Ljavax/sound/midi/MidiDevice;
    instance-of v6, v5, Ljavax/sound/midi/Synthesizer;

    if-nez v6, :cond_1

    instance-of v6, v5, Ljavax/sound/midi/Sequencer;

    if-nez v6, :cond_1

    .line 61
    invoke-interface {v5}, Ljavax/sound/midi/MidiDevice;->getMaxTransmitters()I

    move-result v6

    if-eqz v6, :cond_1

    .line 62
    if-eqz p0, :cond_0

    .line 63
    invoke-virtual {v4}, Ljavax/sound/midi/MidiDevice$Info;->getDescription()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 64
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 65
    :cond_0
    move-object v0, v5

    .line 66
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Chose: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v4}, Ljavax/sound/midi/MidiDevice$Info;->getDescription()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_0
    .catch Ljavax/sound/midi/MidiUnavailableException; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    goto :goto_2

    .line 73
    .end local v5    # "device":Ljavax/sound/midi/MidiDevice;
    :cond_1
    goto :goto_1

    .line 71
    :catch_0
    move-exception v5

    .line 72
    .local v5, "e":Ljavax/sound/midi/MidiUnavailableException;
    invoke-virtual {v5}, Ljavax/sound/midi/MidiUnavailableException;->printStackTrace()V

    .line 54
    .end local v4    # "info":Ljavax/sound/midi/MidiDevice$Info;
    .end local v5    # "e":Ljavax/sound/midi/MidiUnavailableException;
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 75
    :cond_2
    :goto_2
    return-object v0
.end method

.method public static listDevices()V
    .locals 9

    .line 31
    invoke-static {}, Ljavax/sound/midi/MidiSystem;->getMidiDeviceInfo()[Ljavax/sound/midi/MidiDevice$Info;

    move-result-object v0

    .line 33
    .local v0, "infos":[Ljavax/sound/midi/MidiDevice$Info;
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 34
    .local v3, "info":Ljavax/sound/midi/MidiDevice$Info;
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MIDI Info: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljavax/sound/midi/MidiDevice$Info;->getDescription()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljavax/sound/midi/MidiDevice$Info;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 35
    invoke-virtual {v3}, Ljavax/sound/midi/MidiDevice$Info;->getVendor()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljavax/sound/midi/MidiDevice$Info;->getVersion()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 34
    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 38
    :try_start_0
    invoke-static {v3}, Ljavax/sound/midi/MidiSystem;->getMidiDevice(Ljavax/sound/midi/MidiDevice$Info;)Ljavax/sound/midi/MidiDevice;

    move-result-object v4

    .line 39
    .local v4, "device":Ljavax/sound/midi/MidiDevice;
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "   Device: , #recv = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v4}, Ljavax/sound/midi/MidiDevice;->getMaxReceivers()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", #xmit = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 40
    invoke-interface {v4}, Ljavax/sound/midi/MidiDevice;->getMaxTransmitters()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", open = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 41
    invoke-interface {v4}, Ljavax/sound/midi/MidiDevice;->isOpen()Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 39
    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_0
    .catch Ljavax/sound/midi/MidiUnavailableException; {:try_start_0 .. :try_end_0} :catch_0

    .line 44
    .end local v4    # "device":Ljavax/sound/midi/MidiDevice;
    goto :goto_1

    .line 42
    :catch_0
    move-exception v4

    .line 43
    .local v4, "e":Ljavax/sound/midi/MidiUnavailableException;
    invoke-virtual {v4}, Ljavax/sound/midi/MidiUnavailableException;->printStackTrace()V

    .line 33
    .end local v3    # "info":Ljavax/sound/midi/MidiDevice$Info;
    .end local v4    # "e":Ljavax/sound/midi/MidiUnavailableException;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 46
    :cond_0
    return-void
.end method
