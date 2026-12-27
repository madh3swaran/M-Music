.class public Lcom/jsyn/instruments/JSynInstrumentLibrary;
.super Ljava/lang/Object;
.source "JSynInstrumentLibrary.java"

# interfaces
.implements Lcom/jsyn/util/InstrumentLibrary;


# static fields
.field static descriptions:[Lcom/jsyn/util/VoiceDescription;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 31
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/jsyn/util/VoiceDescription;

    .line 32
    invoke-static {}, Lcom/jsyn/instruments/WaveShapingVoice;->getVoiceDescription()Lcom/jsyn/util/VoiceDescription;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 33
    invoke-static {}, Lcom/jsyn/instruments/SubtractiveSynthVoice;->getVoiceDescription()Lcom/jsyn/util/VoiceDescription;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 34
    invoke-static {}, Lcom/jsyn/instruments/DualOscillatorSynthVoice;->getVoiceDescription()Lcom/jsyn/util/VoiceDescription;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 35
    invoke-static {}, Lcom/jsyn/instruments/NoiseHit;->getVoiceDescription()Lcom/jsyn/util/VoiceDescription;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 36
    invoke-static {}, Lcom/jsyn/instruments/DrumWoodFM;->getVoiceDescription()Lcom/jsyn/util/VoiceDescription;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sput-object v0, Lcom/jsyn/instruments/JSynInstrumentLibrary;->descriptions:[Lcom/jsyn/util/VoiceDescription;

    .line 31
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 46
    const-string v0, "JSynInstruments"

    return-object v0
.end method

.method public getVoiceDescriptions()[Lcom/jsyn/util/VoiceDescription;
    .locals 1

    .line 41
    sget-object v0, Lcom/jsyn/instruments/JSynInstrumentLibrary;->descriptions:[Lcom/jsyn/util/VoiceDescription;

    return-object v0
.end method
