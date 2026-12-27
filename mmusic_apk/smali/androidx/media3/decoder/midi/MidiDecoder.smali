.class final Landroidx/media3/decoder/midi/MidiDecoder;
.super Landroidx/media3/decoder/SimpleDecoder;
.source "MidiDecoder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/media3/decoder/SimpleDecoder<",
        "Landroidx/media3/decoder/DecoderInputBuffer;",
        "Landroidx/media3/decoder/SimpleDecoderOutputBuffer;",
        "Landroidx/media3/decoder/midi/MidiDecoderException;",
        ">;"
    }
.end annotation


# static fields
.field public static final CHANNEL_COUNT:I = 0x10

.field private static final DEFAULT_AUDIO_OUTPUT_BUFFER_SIZE:I = 0x2274

.field public static final DEFAULT_INPUT_BUFFER_COUNT:I = 0x10

.field public static final DEFAULT_OUTPUT_BUFFER_COUNT:I = 0x10

.field public static final DEFAULT_SAMPLE_RATE:I = 0xac44

.field public static final NUM_OUTPUT_CHANNELS:I = 0x2

.field private static final PCM_GENERATION_STEP_SECS:D = 0.1

.field private static final PCM_SAMPLE_SIZE_BYTES:I = 0x2


# instance fields
.field private audioStreamOutputBuffer:[D

.field private final context:Landroid/content/Context;

.field private lastReceivedTimestampUs:J

.field private midiSynthesizer:Lcom/jsyn/midi/MidiSynthesizer;

.field private multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

.field private outputTimeUs:J

.field private reader:Lcom/jsyn/util/AudioStreamReader;

.field private synth:Lcom/jsyn/Synthesizer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    const-string v0, "media3.decoder.midi"

    invoke-static {v0}, Landroidx/media3/common/MediaLibraryInfo;->registerModule(Ljava/lang/String;)V

    .line 45
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/decoder/midi/MidiDecoderException;
        }
    .end annotation

    .line 89
    const/16 v0, 0x10

    invoke-direct {p0, p1, v0, v0}, Landroidx/media3/decoder/midi/MidiDecoder;-><init>(Landroid/content/Context;II)V

    .line 93
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "inputBufferCount"    # I
    .param p3, "outputBufferCount"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/decoder/midi/MidiDecoderException;
        }
    .end annotation

    .line 105
    new-array v0, p2, [Landroidx/media3/decoder/DecoderInputBuffer;

    new-array v1, p3, [Landroidx/media3/decoder/SimpleDecoderOutputBuffer;

    invoke-direct {p0, v0, v1}, Landroidx/media3/decoder/SimpleDecoder;-><init>([Landroidx/media3/decoder/DecoderInputBuffer;[Landroidx/media3/decoder/DecoderOutputBuffer;)V

    .line 107
    iput-object p1, p0, Landroidx/media3/decoder/midi/MidiDecoder;->context:Landroid/content/Context;

    .line 108
    const/16 v0, 0x2274

    new-array v0, v0, [D

    iput-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->audioStreamOutputBuffer:[D

    .line 109
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->lastReceivedTimestampUs:J

    .line 110
    invoke-direct {p0}, Landroidx/media3/decoder/midi/MidiDecoder;->createSynthesizers()V

    .line 111
    return-void
.end method

.method private createSynthesizers()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/decoder/midi/MidiDecoderException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "synth",
            "multiSynth",
            "reader",
            "midiSynthesizer"
        }
    .end annotation

    .line 228
    invoke-static {}, Lcom/jsyn/JSyn;->createSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->synth:Lcom/jsyn/Synthesizer;

    .line 229
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->synth:Lcom/jsyn/Synthesizer;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->setRealTime(Z)V

    .line 230
    new-instance v0, Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-direct {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;-><init>()V

    iput-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    .line 231
    iget-object v2, p0, Landroidx/media3/decoder/midi/MidiDecoder;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    iget-object v3, p0, Landroidx/media3/decoder/midi/MidiDecoder;->synth:Lcom/jsyn/Synthesizer;

    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->context:Landroid/content/Context;

    .line 236
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroidx/media3/decoder/midi/SonivoxVoiceDescription;->getInstance(Landroid/content/Context;)Landroidx/media3/decoder/midi/SonivoxVoiceDescription;

    move-result-object v7

    .line 231
    const/4 v4, 0x0

    const/16 v5, 0x10

    const/4 v6, 0x4

    invoke-virtual/range {v2 .. v7}, Lcom/jsyn/util/MultiChannelSynthesizer;->setup(Lcom/jsyn/Synthesizer;IIILcom/jsyn/util/VoiceDescription;)V

    .line 237
    new-instance v0, Lcom/jsyn/midi/MidiSynthesizer;

    iget-object v2, p0, Landroidx/media3/decoder/midi/MidiDecoder;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-direct {v0, v2}, Lcom/jsyn/midi/MidiSynthesizer;-><init>(Lcom/jsyn/util/MultiChannelSynthesizer;)V

    iput-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->midiSynthesizer:Lcom/jsyn/midi/MidiSynthesizer;

    .line 238
    new-instance v0, Lcom/jsyn/util/AudioStreamReader;

    iget-object v2, p0, Landroidx/media3/decoder/midi/MidiDecoder;->synth:Lcom/jsyn/Synthesizer;

    const/4 v3, 0x2

    invoke-direct {v0, v2, v3}, Lcom/jsyn/util/AudioStreamReader;-><init>(Lcom/jsyn/Synthesizer;I)V

    iput-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->reader:Lcom/jsyn/util/AudioStreamReader;

    .line 239
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->getOutput()Lcom/jsyn/ports/UnitOutputPort;

    move-result-object v0

    iget-object v2, p0, Landroidx/media3/decoder/midi/MidiDecoder;->reader:Lcom/jsyn/util/AudioStreamReader;

    invoke-virtual {v2}, Lcom/jsyn/util/AudioStreamReader;->getInput()Lcom/jsyn/ports/UnitInputPort;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 240
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->getOutput()Lcom/jsyn/ports/UnitOutputPort;

    move-result-object v0

    iget-object v2, p0, Landroidx/media3/decoder/midi/MidiDecoder;->reader:Lcom/jsyn/util/AudioStreamReader;

    invoke-virtual {v2}, Lcom/jsyn/util/AudioStreamReader;->getInput()Lcom/jsyn/ports/UnitInputPort;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 241
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->synth:Lcom/jsyn/Synthesizer;

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->start()V

    .line 242
    return-void
.end method

.method public static getDecoderOutputFormat()Landroidx/media3/common/Format;
    .locals 3

    .line 72
    const/4 v0, 0x2

    const v1, 0xac44

    const/4 v2, 0x4

    invoke-static {v2, v0, v1}, Landroidx/media3/common/util/Util;->getPcmFormat(III)Landroidx/media3/common/Format;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$createOutputBuffer$0(Landroidx/media3/decoder/midi/MidiDecoder;Landroidx/media3/decoder/DecoderOutputBuffer;)V
    .locals 0
    .param p0, "rec$"    # Landroidx/media3/decoder/midi/MidiDecoder;
    .param p1, "x$0"    # Landroidx/media3/decoder/DecoderOutputBuffer;

    .line 125
    invoke-virtual {p0, p1}, Landroidx/media3/decoder/midi/MidiDecoder;->releaseOutputBuffer(Landroidx/media3/decoder/DecoderOutputBuffer;)V

    return-void
.end method

.method private resetSynthesizers()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/decoder/midi/MidiDecoderException;
        }
    .end annotation

    .line 220
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->synth:Lcom/jsyn/Synthesizer;

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->stop()V

    .line 221
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v0}, Lcom/jsyn/util/MultiChannelSynthesizer;->getOutput()Lcom/jsyn/ports/UnitOutputPort;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitOutputPort;->disconnectAll()V

    .line 222
    invoke-direct {p0}, Landroidx/media3/decoder/midi/MidiDecoder;->createSynthesizers()V

    .line 223
    return-void
.end method


# virtual methods
.method protected createInputBuffer()Landroidx/media3/decoder/DecoderInputBuffer;
    .locals 2

    .line 120
    new-instance v0, Landroidx/media3/decoder/DecoderInputBuffer;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroidx/media3/decoder/DecoderInputBuffer;-><init>(I)V

    return-object v0
.end method

.method protected bridge synthetic createOutputBuffer()Landroidx/media3/decoder/DecoderOutputBuffer;
    .locals 1

    .line 40
    invoke-virtual {p0}, Landroidx/media3/decoder/midi/MidiDecoder;->createOutputBuffer()Landroidx/media3/decoder/SimpleDecoderOutputBuffer;

    move-result-object v0

    return-object v0
.end method

.method protected createOutputBuffer()Landroidx/media3/decoder/SimpleDecoderOutputBuffer;
    .locals 2

    .line 125
    new-instance v0, Landroidx/media3/decoder/SimpleDecoderOutputBuffer;

    new-instance v1, Landroidx/media3/decoder/midi/MidiDecoder$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroidx/media3/decoder/midi/MidiDecoder$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/decoder/midi/MidiDecoder;)V

    invoke-direct {v0, v1}, Landroidx/media3/decoder/SimpleDecoderOutputBuffer;-><init>(Landroidx/media3/decoder/DecoderOutputBuffer$Owner;)V

    return-object v0
.end method

.method protected bridge synthetic createUnexpectedDecodeException(Ljava/lang/Throwable;)Landroidx/media3/decoder/DecoderException;
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Landroidx/media3/decoder/midi/MidiDecoder;->createUnexpectedDecodeException(Ljava/lang/Throwable;)Landroidx/media3/decoder/midi/MidiDecoderException;

    move-result-object p1

    return-object p1
.end method

.method protected createUnexpectedDecodeException(Ljava/lang/Throwable;)Landroidx/media3/decoder/midi/MidiDecoderException;
    .locals 2
    .param p1, "error"    # Ljava/lang/Throwable;

    .line 130
    new-instance v0, Landroidx/media3/decoder/midi/MidiDecoderException;

    const-string v1, "Unexpected decode error"

    invoke-direct {v0, v1, p1}, Landroidx/media3/decoder/midi/MidiDecoderException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method protected bridge synthetic decode(Landroidx/media3/decoder/DecoderInputBuffer;Landroidx/media3/decoder/DecoderOutputBuffer;Z)Landroidx/media3/decoder/DecoderException;
    .locals 0

    .line 40
    check-cast p2, Landroidx/media3/decoder/SimpleDecoderOutputBuffer;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/media3/decoder/midi/MidiDecoder;->decode(Landroidx/media3/decoder/DecoderInputBuffer;Landroidx/media3/decoder/SimpleDecoderOutputBuffer;Z)Landroidx/media3/decoder/midi/MidiDecoderException;

    move-result-object p1

    return-object p1
.end method

.method protected decode(Landroidx/media3/decoder/DecoderInputBuffer;Landroidx/media3/decoder/SimpleDecoderOutputBuffer;Z)Landroidx/media3/decoder/midi/MidiDecoderException;
    .locals 11
    .param p1, "inputBuffer"    # Landroidx/media3/decoder/DecoderInputBuffer;
    .param p2, "outputBuffer"    # Landroidx/media3/decoder/SimpleDecoderOutputBuffer;
    .param p3, "reset"    # Z

    .line 139
    iget-object v0, p1, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 140
    .local v0, "inputBufferData":Ljava/nio/ByteBuffer;
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz p3, :cond_0

    .line 141
    iput-wide v1, p0, Landroidx/media3/decoder/midi/MidiDecoder;->lastReceivedTimestampUs:J

    .line 143
    :try_start_0
    invoke-direct {p0}, Landroidx/media3/decoder/midi/MidiDecoder;->resetSynthesizers()V
    :try_end_0
    .catch Landroidx/media3/decoder/midi/MidiDecoderException; {:try_start_0 .. :try_end_0} :catch_0

    .line 146
    goto :goto_0

    .line 144
    :catch_0
    move-exception v1

    .line 145
    .local v1, "e":Landroidx/media3/decoder/midi/MidiDecoderException;
    return-object v1

    .line 148
    .end local v1    # "e":Landroidx/media3/decoder/midi/MidiDecoderException;
    :cond_0
    :goto_0
    iget-wide v3, p0, Landroidx/media3/decoder/midi/MidiDecoder;->lastReceivedTimestampUs:J

    cmp-long v3, v3, v1

    if-nez v3, :cond_1

    .line 149
    iget-wide v3, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    iput-wide v3, p0, Landroidx/media3/decoder/midi/MidiDecoder;->outputTimeUs:J

    .line 151
    :cond_1
    iget-wide v3, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    invoke-virtual {p0, v3, v4}, Landroidx/media3/decoder/midi/MidiDecoder;->isAtLeastOutputStartTimeUs(J)Z

    move-result v3

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    .line 153
    .local v3, "isDecodeOnly":Z
    if-nez v3, :cond_3

    .line 155
    :try_start_1
    iget-wide v5, p0, Landroidx/media3/decoder/midi/MidiDecoder;->lastReceivedTimestampUs:J

    cmp-long v1, v5, v1

    if-eqz v1, :cond_2

    .line 156
    iget-wide v1, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    iget-wide v5, p0, Landroidx/media3/decoder/midi/MidiDecoder;->lastReceivedTimestampUs:J

    sub-long/2addr v1, v5

    long-to-double v1, v1

    const-wide v5, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    mul-double/2addr v1, v5

    .line 157
    .local v1, "timeToSleepSecs":D
    iget-object v5, p0, Landroidx/media3/decoder/midi/MidiDecoder;->synth:Lcom/jsyn/Synthesizer;

    invoke-interface {v5, v1, v2}, Lcom/jsyn/Synthesizer;->sleepFor(D)V

    .line 159
    .end local v1    # "timeToSleepSecs":D
    :cond_2
    iget-wide v1, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    iput-wide v1, p0, Landroidx/media3/decoder/midi/MidiDecoder;->lastReceivedTimestampUs:J
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 161
    :catch_1
    move-exception v1

    .line 162
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 163
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 164
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :cond_3
    :goto_1
    nop

    .line 167
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-lez v1, :cond_4

    .line 168
    iget-object v1, p0, Landroidx/media3/decoder/midi/MidiDecoder;->midiSynthesizer:Lcom/jsyn/midi/MidiSynthesizer;

    .line 169
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    .line 170
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    .line 171
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    .line 168
    invoke-virtual {v1, v2, v5, v6}, Lcom/jsyn/midi/MidiSynthesizer;->onReceive([BII)V

    .line 174
    :cond_4
    iget-object v1, p0, Landroidx/media3/decoder/midi/MidiDecoder;->reader:Lcom/jsyn/util/AudioStreamReader;

    invoke-virtual {v1}, Lcom/jsyn/util/AudioStreamReader;->available()I

    move-result v1

    .line 176
    .local v1, "availableSamples":I
    if-eqz v3, :cond_6

    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    const/4 v4, 0x0

    :cond_6
    :goto_2
    invoke-static {v4}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 178
    iget-object v2, p0, Landroidx/media3/decoder/midi/MidiDecoder;->audioStreamOutputBuffer:[D

    array-length v2, v2

    if-le v1, v2, :cond_7

    .line 181
    mul-int/lit8 v2, v1, 0x7d

    div-int/lit8 v2, v2, 0x64

    .line 182
    .local v2, "newSize":I
    new-array v4, v2, [D

    iput-object v4, p0, Landroidx/media3/decoder/midi/MidiDecoder;->audioStreamOutputBuffer:[D

    .line 185
    .end local v2    # "newSize":I
    :cond_7
    const/4 v2, 0x0

    .line 186
    .local v2, "synthOutputSamplesRead":I
    :goto_3
    if-ge v2, v1, :cond_8

    .line 187
    iget-object v4, p0, Landroidx/media3/decoder/midi/MidiDecoder;->reader:Lcom/jsyn/util/AudioStreamReader;

    iget-object v5, p0, Landroidx/media3/decoder/midi/MidiDecoder;->audioStreamOutputBuffer:[D

    sub-int v6, v1, v2

    .line 188
    invoke-virtual {v4, v5, v2, v6}, Lcom/jsyn/util/AudioStreamReader;->read([DII)I

    move-result v4

    add-int/2addr v2, v4

    goto :goto_3

    .line 194
    :cond_8
    iget-wide v4, p0, Landroidx/media3/decoder/midi/MidiDecoder;->outputTimeUs:J

    mul-int/lit8 v6, v2, 0x2

    mul-int/lit8 v6, v6, 0x2

    invoke-virtual {p2, v4, v5, v6}, Landroidx/media3/decoder/SimpleDecoderOutputBuffer;->init(JI)Ljava/nio/ByteBuffer;

    .line 197
    iget-object v4, p2, Landroidx/media3/decoder/SimpleDecoderOutputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    .line 199
    .local v4, "outputBufferData":Ljava/nio/ByteBuffer;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_4
    if-ge v5, v2, :cond_9

    .line 200
    iget-object v6, p0, Landroidx/media3/decoder/midi/MidiDecoder;->audioStreamOutputBuffer:[D

    aget-wide v7, v6, v5

    double-to-float v6, v7

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 199
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 203
    .end local v5    # "i":I
    :cond_9
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 207
    iget-wide v5, p0, Landroidx/media3/decoder/midi/MidiDecoder;->outputTimeUs:J

    int-to-long v7, v2

    const-wide/32 v9, 0xf4240

    mul-long/2addr v7, v9

    const-wide/16 v9, 0x2

    div-long/2addr v7, v9

    const-wide/32 v9, 0xac44

    div-long/2addr v7, v9

    add-long/2addr v5, v7

    iput-wide v5, p0, Landroidx/media3/decoder/midi/MidiDecoder;->outputTimeUs:J

    .line 210
    const/4 v5, 0x0

    return-object v5
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 115
    const-string v0, "MidiDecoder"

    return-object v0
.end method

.method public release()V
    .locals 1

    .line 215
    iget-object v0, p0, Landroidx/media3/decoder/midi/MidiDecoder;->synth:Lcom/jsyn/Synthesizer;

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->stop()V

    .line 216
    invoke-super {p0}, Landroidx/media3/decoder/SimpleDecoder;->release()V

    .line 217
    return-void
.end method
