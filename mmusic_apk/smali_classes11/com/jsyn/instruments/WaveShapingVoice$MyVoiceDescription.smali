.class Lcom/jsyn/instruments/WaveShapingVoice$MyVoiceDescription;
.super Lcom/jsyn/util/VoiceDescription;
.source "WaveShapingVoice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/instruments/WaveShapingVoice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MyVoiceDescription"
.end annotation


# static fields
.field static presetNames:[Ljava/lang/String;

.field static tags:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 156
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "FastChebyshev"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "SlowChebyshev"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "BrightChebyshev"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    sput-object v1, Lcom/jsyn/instruments/WaveShapingVoice$MyVoiceDescription;->presetNames:[Ljava/lang/String;

    .line 159
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "electronic"

    aput-object v1, v0, v3

    const-string v1, "waveshaping"

    aput-object v1, v0, v4

    const-string v1, "clean"

    aput-object v1, v0, v5

    sput-object v0, Lcom/jsyn/instruments/WaveShapingVoice$MyVoiceDescription;->tags:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 164
    const-string v0, "Waveshaping"

    sget-object v1, Lcom/jsyn/instruments/WaveShapingVoice$MyVoiceDescription;->presetNames:[Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/jsyn/util/VoiceDescription;-><init>(Ljava/lang/String;[Ljava/lang/String;)V

    .line 165
    return-void
.end method


# virtual methods
.method public createUnitVoice()Lcom/jsyn/unitgen/UnitVoice;
    .locals 1

    .line 169
    new-instance v0, Lcom/jsyn/instruments/WaveShapingVoice;

    invoke-direct {v0}, Lcom/jsyn/instruments/WaveShapingVoice;-><init>()V

    return-object v0
.end method

.method public getTags(I)[Ljava/lang/String;
    .locals 1
    .param p1, "presetIndex"    # I

    .line 174
    sget-object v0, Lcom/jsyn/instruments/WaveShapingVoice$MyVoiceDescription;->tags:[Ljava/lang/String;

    return-object v0
.end method

.method public getVoiceClassName()Ljava/lang/String;
    .locals 1

    .line 179
    const-class v0, Lcom/jsyn/instruments/WaveShapingVoice;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
