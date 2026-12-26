.class Lcom/jsyn/instruments/SubtractiveSynthVoice$MyVoiceDescription;
.super Lcom/jsyn/util/VoiceDescription;
.source "SubtractiveSynthVoice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/instruments/SubtractiveSynthVoice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MyVoiceDescription"
.end annotation


# instance fields
.field tags:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 159
    const-string v0, "SubtractiveSynth"

    sget-object v1, Lcom/jsyn/instruments/SubtractiveSynthVoice;->presetNames:[Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/jsyn/util/VoiceDescription;-><init>(Ljava/lang/String;[Ljava/lang/String;)V

    .line 154
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "electronic"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "filter"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "clean"

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice$MyVoiceDescription;->tags:[Ljava/lang/String;

    .line 160
    return-void
.end method


# virtual methods
.method public createUnitVoice()Lcom/jsyn/unitgen/UnitVoice;
    .locals 1

    .line 164
    new-instance v0, Lcom/jsyn/instruments/SubtractiveSynthVoice;

    invoke-direct {v0}, Lcom/jsyn/instruments/SubtractiveSynthVoice;-><init>()V

    return-object v0
.end method

.method public getTags(I)[Ljava/lang/String;
    .locals 1
    .param p1, "presetIndex"    # I

    .line 169
    iget-object v0, p0, Lcom/jsyn/instruments/SubtractiveSynthVoice$MyVoiceDescription;->tags:[Ljava/lang/String;

    return-object v0
.end method

.method public getVoiceClassName()Ljava/lang/String;
    .locals 1

    .line 174
    const-class v0, Lcom/jsyn/instruments/SubtractiveSynthVoice;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
