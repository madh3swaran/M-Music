.class Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;
.super Ljava/lang/Object;
.source "JavaSoundAudioDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/devices/javasound/JavaSoundAudioDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JavaSoundStream"
.end annotation


# instance fields
.field bytes:[B

.field deviceID:I

.field format:Ljavax/sound/sampled/AudioFormat;

.field frameRate:I

.field samplesPerFrame:I


# direct methods
.method public constructor <init>(III)V
    .locals 7
    .param p1, "deviceID"    # I
    .param p2, "frameRate"    # I
    .param p3, "samplesPerFrame"    # I

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    iput p1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;->deviceID:I

    .line 139
    iput p2, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;->frameRate:I

    .line 140
    iput p3, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;->samplesPerFrame:I

    .line 141
    new-instance v6, Ljavax/sound/sampled/AudioFormat;

    int-to-float v1, p2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v2, 0x10

    move-object v0, v6

    move v3, p3

    invoke-direct/range {v0 .. v5}, Ljavax/sound/sampled/AudioFormat;-><init>(FIIZZ)V

    iput-object v6, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;->format:Ljavax/sound/sampled/AudioFormat;

    .line 142
    return-void
.end method


# virtual methods
.method calculateBufferSize(D)I
    .locals 2
    .param p1, "suggestedOutputLatency"    # D

    .line 157
    iget v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;->frameRate:I

    int-to-double v0, v0

    mul-double/2addr v0, p1

    double-to-int v0, v0

    .line 158
    .local v0, "numFrames":I
    iget v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;->samplesPerFrame:I

    mul-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x2

    return v1
.end method

.method getDataLine(Ljavax/sound/sampled/DataLine$Info;)Ljavax/sound/sampled/Line;
    .locals 2
    .param p1, "info"    # Ljavax/sound/sampled/DataLine$Info;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/sound/sampled/LineUnavailableException;
        }
    .end annotation

    .line 146
    iget v0, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;->deviceID:I

    if-ltz v0, :cond_0

    .line 147
    invoke-static {}, Ljavax/sound/sampled/AudioSystem;->getMixerInfo()[Ljavax/sound/sampled/Mixer$Info;

    move-result-object v0

    .line 148
    .local v0, "mixers":[Ljavax/sound/sampled/Mixer$Info;
    iget v1, p0, Lcom/jsyn/devices/javasound/JavaSoundAudioDevice$JavaSoundStream;->deviceID:I

    aget-object v1, v0, v1

    invoke-static {v1}, Ljavax/sound/sampled/AudioSystem;->getMixer(Ljavax/sound/sampled/Mixer$Info;)Ljavax/sound/sampled/Mixer;

    move-result-object v1

    .line 149
    .local v1, "mixer":Ljavax/sound/sampled/Mixer;
    invoke-interface {v1, p1}, Ljavax/sound/sampled/Mixer;->getLine(Ljavax/sound/sampled/Line$Info;)Ljavax/sound/sampled/Line;

    move-result-object v0

    .line 150
    .end local v1    # "mixer":Ljavax/sound/sampled/Mixer;
    .local v0, "dataLine":Ljavax/sound/sampled/Line;
    goto :goto_0

    .line 151
    .end local v0    # "dataLine":Ljavax/sound/sampled/Line;
    :cond_0
    invoke-static {p1}, Ljavax/sound/sampled/AudioSystem;->getLine(Ljavax/sound/sampled/Line$Info;)Ljavax/sound/sampled/Line;

    move-result-object v0

    .line 153
    .restart local v0    # "dataLine":Ljavax/sound/sampled/Line;
    :goto_0
    return-object v0
.end method
