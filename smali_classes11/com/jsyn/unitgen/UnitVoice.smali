.class public interface abstract Lcom/jsyn/unitgen/UnitVoice;
.super Ljava/lang/Object;
.source "UnitVoice.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSource;


# virtual methods
.method public abstract getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;
.end method

.method public abstract noteOff(Lcom/softsynth/shared/time/TimeStamp;)V
.end method

.method public abstract noteOn(DDLcom/softsynth/shared/time/TimeStamp;)V
.end method

.method public abstract setPort(Ljava/lang/String;DLcom/softsynth/shared/time/TimeStamp;)V
.end method

.method public abstract usePreset(I)V
.end method
