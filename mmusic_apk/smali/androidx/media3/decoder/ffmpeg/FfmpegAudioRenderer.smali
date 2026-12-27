.class public final Landroidx/media3/decoder/ffmpeg/FfmpegAudioRenderer;
.super Landroidx/media3/exoplayer/audio/DecoderAudioRenderer;
.source "FfmpegAudioRenderer.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/media3/exoplayer/audio/DecoderAudioRenderer<",
        "Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;",
        ">;"
    }
.end annotation


# static fields
.field private static final DEFAULT_INPUT_BUFFER_SIZE:I = 0x1680

.field private static final NUM_BUFFERS:I = 0x10

.field private static final TAG:Ljava/lang/String; = "FfmpegAudioRenderer"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 52
    const/4 v0, 0x0

    new-array v0, v0, [Landroidx/media3/common/audio/AudioProcessor;

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v0}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioRenderer;-><init>(Landroid/os/Handler;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;[Landroidx/media3/common/audio/AudioProcessor;)V

    .line 53
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/audio/AudioSink;)V
    .locals 0
    .param p1, "eventHandler"    # Landroid/os/Handler;
    .param p2, "eventListener"    # Landroidx/media3/exoplayer/audio/AudioRendererEventListener;
    .param p3, "audioSink"    # Landroidx/media3/exoplayer/audio/AudioSink;

    .line 85
    invoke-direct {p0, p1, p2, p3}, Landroidx/media3/exoplayer/audio/DecoderAudioRenderer;-><init>(Landroid/os/Handler;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/audio/AudioSink;)V

    .line 86
    return-void
.end method

.method public varargs constructor <init>(Landroid/os/Handler;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;[Landroidx/media3/common/audio/AudioProcessor;)V
    .locals 1
    .param p1, "eventHandler"    # Landroid/os/Handler;
    .param p2, "eventListener"    # Landroidx/media3/exoplayer/audio/AudioRendererEventListener;
    .param p3, "audioProcessors"    # [Landroidx/media3/common/audio/AudioProcessor;

    .line 67
    new-instance v0, Landroidx/media3/exoplayer/audio/DefaultAudioSink$Builder;

    invoke-direct {v0}, Landroidx/media3/exoplayer/audio/DefaultAudioSink$Builder;-><init>()V

    .line 70
    invoke-virtual {v0, p3}, Landroidx/media3/exoplayer/audio/DefaultAudioSink$Builder;->setAudioProcessors([Landroidx/media3/common/audio/AudioProcessor;)Landroidx/media3/exoplayer/audio/DefaultAudioSink$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/exoplayer/audio/DefaultAudioSink$Builder;->build()Landroidx/media3/exoplayer/audio/DefaultAudioSink;

    move-result-object v0

    .line 67
    invoke-direct {p0, p1, p2, v0}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioRenderer;-><init>(Landroid/os/Handler;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/audio/AudioSink;)V

    .line 71
    return-void
.end method

.method private shouldOutputFloat(Landroidx/media3/common/Format;)Z
    .locals 4
    .param p1, "inputFormat"    # Landroidx/media3/common/Format;

    .line 158
    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioRenderer;->sinkSupportsFormat(Landroidx/media3/common/Format;I)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 160
    return v1

    .line 164
    :cond_0
    iget v0, p1, Landroidx/media3/common/Format;->channelCount:I

    iget v2, p1, Landroidx/media3/common/Format;->sampleRate:I

    .line 166
    const/4 v3, 0x4

    invoke-static {v3, v0, v2}, Landroidx/media3/common/util/Util;->getPcmFormat(III)Landroidx/media3/common/Format;

    move-result-object v0

    .line 165
    invoke-virtual {p0, v0}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioRenderer;->getSinkFormatSupport(Landroidx/media3/common/Format;)I

    move-result v0

    .line 168
    .local v0, "formatSupport":I
    packed-switch v0, :pswitch_data_0

    .line 177
    const/4 v1, 0x0

    return v1

    .line 172
    :pswitch_0
    const-string v2, "audio/ac3"

    iget-object v3, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v1, v2

    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method private sinkSupportsFormat(Landroidx/media3/common/Format;I)Z
    .locals 2
    .param p1, "inputFormat"    # Landroidx/media3/common/Format;
    .param p2, "pcmEncoding"    # I

    .line 153
    iget v0, p1, Landroidx/media3/common/Format;->channelCount:I

    iget v1, p1, Landroidx/media3/common/Format;->sampleRate:I

    .line 154
    invoke-static {p2, v0, v1}, Landroidx/media3/common/util/Util;->getPcmFormat(III)Landroidx/media3/common/Format;

    move-result-object v0

    .line 153
    invoke-virtual {p0, v0}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioRenderer;->sinkSupportsFormat(Landroidx/media3/common/Format;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected bridge synthetic createDecoder(Landroidx/media3/common/Format;Landroidx/media3/decoder/CryptoConfig;)Landroidx/media3/decoder/Decoder;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/decoder/DecoderException;
        }
    .end annotation

    .line 40
    invoke-virtual {p0, p1, p2}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioRenderer;->createDecoder(Landroidx/media3/common/Format;Landroidx/media3/decoder/CryptoConfig;)Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;

    move-result-object p1

    return-object p1
.end method

.method protected createDecoder(Landroidx/media3/common/Format;Landroidx/media3/decoder/CryptoConfig;)Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;
    .locals 7
    .param p1, "format"    # Landroidx/media3/common/Format;
    .param p2, "cryptoConfig"    # Landroidx/media3/decoder/CryptoConfig;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/decoder/ffmpeg/FfmpegDecoderException;
        }
    .end annotation

    .line 122
    const-string v0, "createFfmpegAudioDecoder"

    invoke-static {v0}, Landroidx/media3/common/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 124
    iget v0, p1, Landroidx/media3/common/Format;->maxInputSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v0, p1, Landroidx/media3/common/Format;->maxInputSize:I

    goto :goto_0

    :cond_0
    const/16 v0, 0x1680

    :goto_0
    move v5, v0

    .line 125
    .local v5, "initialInputBufferSize":I
    new-instance v0, Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;

    .line 127
    invoke-direct {p0, p1}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioRenderer;->shouldOutputFloat(Landroidx/media3/common/Format;)Z

    move-result v6

    const/16 v3, 0x10

    const/16 v4, 0x10

    move-object v1, v0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;-><init>(Landroidx/media3/common/Format;IIIZ)V

    .line 128
    .local v0, "decoder":Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;
    invoke-static {}, Landroidx/media3/common/util/TraceUtil;->endSection()V

    .line 129
    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 90
    const-string v0, "FfmpegAudioRenderer"

    return-object v0
.end method

.method protected bridge synthetic getOutputFormat(Landroidx/media3/decoder/Decoder;)Landroidx/media3/common/Format;
    .locals 0

    .line 40
    check-cast p1, Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;

    invoke-virtual {p0, p1}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioRenderer;->getOutputFormat(Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;)Landroidx/media3/common/Format;

    move-result-object p1

    return-object p1
.end method

.method protected getOutputFormat(Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;)Landroidx/media3/common/Format;
    .locals 2
    .param p1, "decoder"    # Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;

    .line 139
    invoke-static {p1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    new-instance v0, Landroidx/media3/common/Format$Builder;

    invoke-direct {v0}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 141
    const-string v1, "audio/raw"

    invoke-virtual {v0, v1}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    .line 142
    invoke-virtual {p1}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;->getChannelCount()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/media3/common/Format$Builder;->setChannelCount(I)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    .line 143
    invoke-virtual {p1}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;->getSampleRate()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/media3/common/Format$Builder;->setSampleRate(I)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    .line 144
    invoke-virtual {p1}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioDecoder;->getEncoding()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/media3/common/Format$Builder;->setPcmEncoding(I)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    .line 145
    invoke-virtual {v0}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v0

    .line 140
    return-object v0
.end method

.method protected supportsFormatInternal(Landroidx/media3/common/Format;)I
    .locals 4
    .param p1, "format"    # Landroidx/media3/common/Format;

    .line 95
    iget-object v0, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 96
    .local v0, "mimeType":Ljava/lang/String;
    invoke-static {}, Landroidx/media3/decoder/ffmpeg/FfmpegLibrary;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {v0}, Landroidx/media3/common/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 98
    :cond_0
    invoke-static {v0}, Landroidx/media3/decoder/ffmpeg/FfmpegLibrary;->supportsFormat(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 99
    const/4 v1, 0x2

    invoke-direct {p0, p1, v1}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioRenderer;->sinkSupportsFormat(Landroidx/media3/common/Format;I)Z

    move-result v2

    const/4 v3, 0x4

    if-nez v2, :cond_1

    .line 100
    invoke-direct {p0, p1, v3}, Landroidx/media3/decoder/ffmpeg/FfmpegAudioRenderer;->sinkSupportsFormat(Landroidx/media3/common/Format;I)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 102
    :cond_1
    iget v2, p1, Landroidx/media3/common/Format;->cryptoType:I

    if-eqz v2, :cond_2

    .line 103
    return v1

    .line 105
    :cond_2
    return v3

    .line 101
    :cond_3
    :goto_0
    const/4 v1, 0x1

    return v1

    .line 97
    :cond_4
    :goto_1
    const/4 v1, 0x0

    return v1
.end method

.method public supportsMixedMimeTypeAdaptation()I
    .locals 1

    .line 111
    const/16 v0, 0x8

    return v0
.end method
