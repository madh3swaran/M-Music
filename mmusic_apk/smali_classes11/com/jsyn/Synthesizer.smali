.class public interface abstract Lcom/jsyn/Synthesizer;
.super Ljava/lang/Object;
.source "Synthesizer.java"


# static fields
.field public static final FRAMES_PER_BLOCK:I = 0x8


# virtual methods
.method public abstract add(Lcom/jsyn/unitgen/UnitGenerator;)V
.end method

.method public abstract addAudioTask(Ljava/lang/Runnable;)V
.end method

.method public abstract clearCommandQueue()V
.end method

.method public abstract createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;
.end method

.method public abstract getAudioDeviceManager()Lcom/jsyn/devices/AudioDeviceManager;
.end method

.method public abstract getCurrentTime()D
.end method

.method public abstract getFrameCount()J
.end method

.method public abstract getFramePeriod()D
.end method

.method public abstract getFrameRate()I
.end method

.method public abstract getUsage()D
.end method

.method public abstract getVersion()Ljava/lang/String;
.end method

.method public abstract getVersionCode()I
.end method

.method public abstract isRealTime()Z
.end method

.method public abstract isRunning()Z
.end method

.method public abstract queueCommand(Lcom/softsynth/shared/time/ScheduledCommand;)V
.end method

.method public abstract remove(Lcom/jsyn/unitgen/UnitGenerator;)V
.end method

.method public abstract removeAudioTask(Ljava/lang/Runnable;)V
.end method

.method public abstract scheduleCommand(DLcom/softsynth/shared/time/ScheduledCommand;)V
.end method

.method public abstract scheduleCommand(Lcom/softsynth/shared/time/TimeStamp;Lcom/softsynth/shared/time/ScheduledCommand;)V
.end method

.method public abstract setRealTime(Z)V
.end method

.method public abstract sleepFor(D)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation
.end method

.method public abstract sleepUntil(D)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation
.end method

.method public abstract start()V
.end method

.method public abstract start(I)V
.end method

.method public abstract start(IIIII)V
.end method

.method public abstract startUnit(Lcom/jsyn/unitgen/UnitGenerator;)V
.end method

.method public abstract startUnit(Lcom/jsyn/unitgen/UnitGenerator;D)V
.end method

.method public abstract startUnit(Lcom/jsyn/unitgen/UnitGenerator;Lcom/softsynth/shared/time/TimeStamp;)V
.end method

.method public abstract stop()V
.end method

.method public abstract stopUnit(Lcom/jsyn/unitgen/UnitGenerator;)V
.end method

.method public abstract stopUnit(Lcom/jsyn/unitgen/UnitGenerator;D)V
.end method

.method public abstract stopUnit(Lcom/jsyn/unitgen/UnitGenerator;Lcom/softsynth/shared/time/TimeStamp;)V
.end method
