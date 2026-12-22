.class Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAStream;
.super Ljava/lang/Object;
.source "JPortAudioDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/devices/jportaudio/JPortAudioDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JPAStream"
.end annotation


# instance fields
.field blockingStream:Lcom/portaudio/BlockingStream;

.field floatBuffer:[F

.field samplesPerFrame:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAStream;->floatBuffer:[F

    return-void
.end method

.method synthetic constructor <init>(Lcom/jsyn/devices/jportaudio/JPortAudioDevice$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/jsyn/devices/jportaudio/JPortAudioDevice$1;

    .line 133
    invoke-direct {p0}, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAStream;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAStream;->blockingStream:Lcom/portaudio/BlockingStream;

    invoke-virtual {v0}, Lcom/portaudio/BlockingStream;->close()V

    .line 140
    return-void
.end method

.method public start()V
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAStream;->blockingStream:Lcom/portaudio/BlockingStream;

    invoke-virtual {v0}, Lcom/portaudio/BlockingStream;->start()V

    .line 144
    return-void
.end method

.method public stop()V
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/jsyn/devices/jportaudio/JPortAudioDevice$JPAStream;->blockingStream:Lcom/portaudio/BlockingStream;

    invoke-virtual {v0}, Lcom/portaudio/BlockingStream;->stop()V

    .line 148
    return-void
.end method
