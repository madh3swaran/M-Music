.class public abstract Lcom/jsyn/util/VoiceDescription;
.super Ljava/lang/Object;
.source "VoiceDescription.java"


# instance fields
.field private name:Ljava/lang/String;

.field private presetNames:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "presetNames"    # [Ljava/lang/String;

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/jsyn/util/VoiceDescription;->name:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lcom/jsyn/util/VoiceDescription;->presetNames:[Ljava/lang/String;

    .line 34
    return-void
.end method


# virtual methods
.method public abstract createUnitVoice()Lcom/jsyn/unitgen/UnitVoice;
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/jsyn/util/VoiceDescription;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPresetCount()I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/jsyn/util/VoiceDescription;->presetNames:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getPresetNames()[Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/jsyn/util/VoiceDescription;->presetNames:[Ljava/lang/String;

    return-object v0
.end method

.method public abstract getTags(I)[Ljava/lang/String;
.end method

.method public abstract getVoiceClassName()Ljava/lang/String;
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .line 41
    iput-object p1, p0, Lcom/jsyn/util/VoiceDescription;->name:Ljava/lang/String;

    .line 42
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/jsyn/util/VoiceDescription;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/jsyn/util/VoiceDescription;->getPresetCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
