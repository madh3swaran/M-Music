.class public interface abstract Lcom/jsyn/unitgen/UnitSink;
.super Ljava/lang/Object;
.source "UnitSink.java"


# virtual methods
.method public abstract getInput()Lcom/jsyn/ports/UnitInputPort;
.end method

.method public abstract getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;
.end method

.method public abstract start()V
.end method

.method public abstract start(Lcom/softsynth/shared/time/TimeStamp;)V
.end method

.method public abstract stop()V
.end method

.method public abstract stop(Lcom/softsynth/shared/time/TimeStamp;)V
.end method
