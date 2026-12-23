.class final Landroidx/media3/decoder/midi/SonivoxVoiceDescription;
.super Lcom/jsyn/util/VoiceDescription;
.source "SonivoxVoiceDescription.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static final VOICE_CLASS_NAME:Ljava/lang/String; = "SonivoxVoiceDescription"

.field private static instance:Landroidx/media3/decoder/midi/SonivoxVoiceDescription;

.field private static final tags:[Ljava/lang/String;


# instance fields
.field private final waveTableData:[S


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 26
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string/jumbo v2, "wavetable"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "GM2"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string/jumbo v2, "ringtone"

    aput-object v2, v0, v1

    sput-object v0, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;->tags:[Ljava/lang/String;

    .line 28
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>([S)V
    .locals 2
    .param p1, "waveTableData"    # [S

    .line 43
    const-string v0, "SonivoxVoiceDescription"

    invoke-static {}, Landroidx/media3/decoder/midi/SonivoxWaveData;->getProgramNames()[Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/jsyn/util/VoiceDescription;-><init>(Ljava/lang/String;[Ljava/lang/String;)V

    .line 44
    iput-object p1, p0, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;->waveTableData:[S

    .line 45
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Landroidx/media3/decoder/midi/SonivoxVoiceDescription;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/decoder/midi/MidiDecoderException;
        }
    .end annotation

    .line 32
    sget-object v0, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;->instance:Landroidx/media3/decoder/midi/SonivoxVoiceDescription;

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;

    invoke-static {p0}, Landroidx/media3/decoder/midi/SonivoxWaveData;->loadWaveTableData(Landroid/content/Context;)[S

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;-><init>([S)V

    sput-object v1, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;->instance:Landroidx/media3/decoder/midi/SonivoxVoiceDescription;

    .line 36
    :cond_0
    sget-object v1, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;->instance:Landroidx/media3/decoder/midi/SonivoxVoiceDescription;

    monitor-exit v0

    return-object v1

    .line 37
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public createUnitVoice()Lcom/jsyn/unitgen/UnitVoice;
    .locals 2

    .line 50
    new-instance v0, Landroidx/media3/decoder/midi/SonivoxSynthVoice;

    iget-object v1, p0, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;->waveTableData:[S

    invoke-direct {v0, v1}, Landroidx/media3/decoder/midi/SonivoxSynthVoice;-><init>([S)V

    return-object v0
.end method

.method public getTags(I)[Ljava/lang/String;
    .locals 1
    .param p1, "presetIndex"    # I

    .line 55
    sget-object v0, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;->tags:[Ljava/lang/String;

    return-object v0
.end method

.method public getVoiceClassName()Ljava/lang/String;
    .locals 1

    .line 60
    const-string v0, "SonivoxVoiceDescription"

    return-object v0
.end method
