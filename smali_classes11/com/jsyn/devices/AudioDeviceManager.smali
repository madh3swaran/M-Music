.class public interface abstract Lcom/jsyn/devices/AudioDeviceManager;
.super Ljava/lang/Object;
.source "AudioDeviceManager.java"


# static fields
.field public static final USE_DEFAULT_DEVICE:I = -0x1


# virtual methods
.method public abstract createInputStream(III)Lcom/jsyn/devices/AudioDeviceInputStream;
.end method

.method public abstract createOutputStream(III)Lcom/jsyn/devices/AudioDeviceOutputStream;
.end method

.method public abstract getDefaultHighInputLatency(I)D
.end method

.method public abstract getDefaultHighOutputLatency(I)D
.end method

.method public abstract getDefaultInputDeviceID()I
.end method

.method public abstract getDefaultLowInputLatency(I)D
.end method

.method public abstract getDefaultLowOutputLatency(I)D
.end method

.method public abstract getDefaultOutputDeviceID()I
.end method

.method public abstract getDeviceCount()I
.end method

.method public abstract getDeviceName(I)Ljava/lang/String;
.end method

.method public abstract getMaxInputChannels(I)I
.end method

.method public abstract getMaxOutputChannels(I)I
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract setSuggestedInputLatency(D)I
.end method

.method public abstract setSuggestedOutputLatency(D)I
.end method
