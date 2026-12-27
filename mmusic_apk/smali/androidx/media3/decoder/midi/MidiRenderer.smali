.class public final Landroidx/media3/decoder/midi/MidiRenderer;
.super Landroidx/media3/exoplayer/audio/DecoderAudioRenderer;
.source "MidiRenderer.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/media3/exoplayer/audio/DecoderAudioRenderer<",
        "Landroidx/media3/decoder/midi/MidiDecoder;",
        ">;"
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 34
    invoke-direct {p0}, Landroidx/media3/exoplayer/audio/DecoderAudioRenderer;-><init>()V

    .line 35
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/decoder/midi/MidiRenderer;->context:Landroid/content/Context;

    .line 36
    return-void
.end method


# virtual methods
.method protected bridge synthetic createDecoder(Landroidx/media3/common/Format;Landroidx/media3/decoder/CryptoConfig;)Landroidx/media3/decoder/Decoder;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/decoder/DecoderException;
        }
    .end annotation

    .line 28
    invoke-virtual {p0, p1, p2}, Landroidx/media3/decoder/midi/MidiRenderer;->createDecoder(Landroidx/media3/common/Format;Landroidx/media3/decoder/CryptoConfig;)Landroidx/media3/decoder/midi/MidiDecoder;

    move-result-object p1

    return-object p1
.end method

.method protected createDecoder(Landroidx/media3/common/Format;Landroidx/media3/decoder/CryptoConfig;)Landroidx/media3/decoder/midi/MidiDecoder;
    .locals 2
    .param p1, "format"    # Landroidx/media3/common/Format;
    .param p2, "cryptoConfig"    # Landroidx/media3/decoder/CryptoConfig;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/decoder/midi/MidiDecoderException;
        }
    .end annotation

    .line 64
    new-instance v0, Landroidx/media3/decoder/midi/MidiDecoder;

    iget-object v1, p0, Landroidx/media3/decoder/midi/MidiRenderer;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/media3/decoder/midi/MidiDecoder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 40
    const-string v0, "MidiRenderer"

    return-object v0
.end method

.method protected bridge synthetic getOutputFormat(Landroidx/media3/decoder/Decoder;)Landroidx/media3/common/Format;
    .locals 0

    .line 28
    check-cast p1, Landroidx/media3/decoder/midi/MidiDecoder;

    invoke-virtual {p0, p1}, Landroidx/media3/decoder/midi/MidiRenderer;->getOutputFormat(Landroidx/media3/decoder/midi/MidiDecoder;)Landroidx/media3/common/Format;

    move-result-object p1

    return-object p1
.end method

.method protected getOutputFormat(Landroidx/media3/decoder/midi/MidiDecoder;)Landroidx/media3/common/Format;
    .locals 1
    .param p1, "decoder"    # Landroidx/media3/decoder/midi/MidiDecoder;

    .line 74
    invoke-static {}, Landroidx/media3/decoder/midi/MidiDecoder;->getDecoderOutputFormat()Landroidx/media3/common/Format;

    move-result-object v0

    return-object v0
.end method

.method protected supportsFormatInternal(Landroidx/media3/common/Format;)I
    .locals 2
    .param p1, "format"    # Landroidx/media3/common/Format;

    .line 45
    const-string v0, "audio/x-exoplayer-midi"

    iget-object v1, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 46
    const/4 v0, 0x0

    return v0

    .line 49
    :cond_0
    invoke-static {}, Landroidx/media3/decoder/midi/MidiDecoder;->getDecoderOutputFormat()Landroidx/media3/common/Format;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/media3/decoder/midi/MidiRenderer;->sinkSupportsFormat(Landroidx/media3/common/Format;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 50
    const/4 v0, 0x1

    return v0

    .line 53
    :cond_1
    const/4 v0, 0x4

    return v0
.end method
