.class Lcom/jsyn/instruments/DrumWoodFM$MyVoiceDescription;
.super Lcom/jsyn/util/VoiceDescription;
.source "DrumWoodFM.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/instruments/DrumWoodFM;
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
    .locals 5

    .line 129
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "WoodBlockFM"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "ClaveFM"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sput-object v1, Lcom/jsyn/instruments/DrumWoodFM$MyVoiceDescription;->presetNames:[Ljava/lang/String;

    .line 132
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "electronic"

    aput-object v1, v0, v3

    const-string v1, "drum"

    aput-object v1, v0, v4

    sput-object v0, Lcom/jsyn/instruments/DrumWoodFM$MyVoiceDescription;->tags:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 137
    const-string v0, "DrumWoodFM"

    sget-object v1, Lcom/jsyn/instruments/DrumWoodFM$MyVoiceDescription;->presetNames:[Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/jsyn/util/VoiceDescription;-><init>(Ljava/lang/String;[Ljava/lang/String;)V

    .line 138
    return-void
.end method


# virtual methods
.method public createUnitVoice()Lcom/jsyn/unitgen/UnitVoice;
    .locals 1

    .line 142
    new-instance v0, Lcom/jsyn/instruments/DrumWoodFM;

    invoke-direct {v0}, Lcom/jsyn/instruments/DrumWoodFM;-><init>()V

    return-object v0
.end method

.method public getTags(I)[Ljava/lang/String;
    .locals 1
    .param p1, "presetIndex"    # I

    .line 147
    sget-object v0, Lcom/jsyn/instruments/DrumWoodFM$MyVoiceDescription;->tags:[Ljava/lang/String;

    return-object v0
.end method

.method public getVoiceClassName()Ljava/lang/String;
    .locals 1

    .line 152
    const-class v0, Lcom/jsyn/instruments/DrumWoodFM;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
