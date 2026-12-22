.class final Landroidx/media3/decoder/midi/TrackEvent;
.super Ljava/lang/Object;
.source "TrackEvent.java"


# static fields
.field private static final CHANNEL_BYTE_LENGTHS:[I

.field public static final DATA_FIELD_UNSET:I = -0x80000000

.field private static final META_END_OF_TRACK:I = 0x2f

.field private static final META_EVENT_STATUS:I = 0xff

.field private static final META_TEMPO_CHANGE:I = 0x51

.field public static final MIDI_MESSAGE_LENGTH_BYTES:I = 0x3

.field private static final SYSEX_BEGIN_STATUS:I = 0xf0

.field private static final SYSEX_END_STATUS:I = 0xf7

.field private static final SYSTEM_BYTE_LENGTHS:[I

.field private static final TICKS_UNSET:I = -0x1


# instance fields
.field private data1:I

.field private data2:I

.field public elapsedTimeDeltaTicks:J

.field public eventDecoderSizeBytes:I

.field public eventFileSizeBytes:I

.field private isPopulated:Z

.field public statusByte:I

.field public timestampSize:I

.field public usPerQuarterNote:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Landroidx/media3/decoder/midi/TrackEvent;->CHANNEL_BYTE_LENGTHS:[I

    .line 44
    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Landroidx/media3/decoder/midi/TrackEvent;->SYSTEM_BYTE_LENGTHS:[I

    return-void

    :array_0
    .array-data 4
        0x3
        0x3
        0x3
        0x3
        0x2
        0x2
        0x3
    .end array-data

    :array_1
    .array-data 4
        0x1
        0x2
        0x3
        0x2
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    invoke-virtual {p0}, Landroidx/media3/decoder/midi/TrackEvent;->reset()V

    .line 59
    return-void
.end method

.method private static getMidiMessageLengthBytes(I)I
    .locals 2
    .param p0, "status"    # I

    .line 200
    const/16 v0, 0x80

    if-lt p0, v0, :cond_2

    const/16 v0, 0xff

    if-le p0, v0, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    const/16 v0, 0xf0

    if-lt p0, v0, :cond_1

    .line 203
    sget-object v0, Landroidx/media3/decoder/midi/TrackEvent;->SYSTEM_BYTE_LENGTHS:[I

    and-int/lit8 v1, p0, 0xf

    aget v0, v0, v1

    return v0

    .line 205
    :cond_1
    sget-object v0, Landroidx/media3/decoder/midi/TrackEvent;->CHANNEL_BYTE_LENGTHS:[I

    shr-int/lit8 v1, p0, 0x4

    and-int/lit8 v1, v1, 0x7

    aget v0, v0, v1

    return v0

    .line 201
    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method private static readVariableLengthInt(Landroidx/media3/common/util/ParsableByteArray;)I
    .locals 5
    .param p0, "data"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 186
    const/4 v0, 0x0

    .line 188
    .local v0, "result":I
    const/4 v1, 0x0

    .line 191
    .local v1, "bytesRead":I
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    .line 192
    .local v2, "currentByte":I
    shl-int/lit8 v3, v0, 0x7

    and-int/lit8 v4, v2, 0x7f

    or-int v0, v3, v4

    .line 193
    add-int/lit8 v1, v1, 0x1

    .line 194
    and-int/lit16 v3, v2, 0x80

    if-eqz v3, :cond_1

    const/4 v3, 0x4

    if-le v1, v3, :cond_0

    .line 196
    :cond_1
    return v0
.end method


# virtual methods
.method public isMetaEvent()Z
    .locals 2

    .line 166
    iget v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->statusByte:I

    const/16 v1, 0xff

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isMidiEvent()Z
    .locals 2

    .line 157
    iget v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->statusByte:I

    const/16 v1, 0xff

    if-eq v0, v1, :cond_0

    iget v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->statusByte:I

    const/16 v1, 0xf0

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isNoteChannelEvent()Z
    .locals 2

    .line 161
    iget v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->statusByte:I

    ushr-int/lit8 v0, v0, 0x4

    .line 162
    .local v0, "highNibble":I
    invoke-virtual {p0}, Landroidx/media3/decoder/midi/TrackEvent;->isMidiEvent()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isPopulated()Z
    .locals 1

    .line 170
    iget-boolean v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->isPopulated:Z

    return v0
.end method

.method public populateFrom(Landroidx/media3/common/util/ParsableByteArray;I)Z
    .locals 10
    .param p1, "parsableTrackEventBytes"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p2, "previousEventStatus"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 70
    invoke-virtual {p0}, Landroidx/media3/decoder/midi/TrackEvent;->reset()V

    .line 72
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 75
    .local v0, "startingPosition":I
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_0

    .line 76
    return v3

    .line 79
    :cond_0
    invoke-static {p1}, Landroidx/media3/decoder/midi/TrackEvent;->readVariableLengthInt(Landroidx/media3/common/util/ParsableByteArray;)I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, p0, Landroidx/media3/decoder/midi/TrackEvent;->elapsedTimeDeltaTicks:J

    .line 80
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v1

    sub-int/2addr v1, v0

    iput v1, p0, Landroidx/media3/decoder/midi/TrackEvent;->timestampSize:I

    .line 82
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 83
    .local v1, "firstByte":I
    const/4 v2, 0x1

    iput v2, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventDecoderSizeBytes:I

    .line 85
    const/16 v4, 0xf0

    if-ne v1, v4, :cond_2

    .line 87
    iput v1, p0, Landroidx/media3/decoder/midi/TrackEvent;->statusByte:I

    .line 91
    :cond_1
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    .line 92
    .local v3, "currentByte":I
    const/16 v4, 0xf7

    if-ne v3, v4, :cond_1

    .line 93
    .end local v3    # "currentByte":I
    goto/16 :goto_2

    :cond_2
    const/16 v4, 0xff

    if-ne v1, v4, :cond_4

    .line 94
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    .line 95
    .local v4, "metaEventMessageType":I
    invoke-static {p1}, Landroidx/media3/decoder/midi/TrackEvent;->readVariableLengthInt(Landroidx/media3/common/util/ParsableByteArray;)I

    move-result v5

    .line 97
    .local v5, "eventLength":I
    iput v1, p0, Landroidx/media3/decoder/midi/TrackEvent;->statusByte:I

    .line 99
    sparse-switch v4, :sswitch_data_0

    .line 116
    invoke-virtual {p1, v5}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    goto :goto_0

    .line 101
    :sswitch_0
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v3

    int-to-long v6, v3

    iput-wide v6, p0, Landroidx/media3/decoder/midi/TrackEvent;->usPerQuarterNote:J

    .line 103
    iget-wide v6, p0, Landroidx/media3/decoder/midi/TrackEvent;->usPerQuarterNote:J

    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-lez v3, :cond_3

    .line 109
    add-int/lit8 v3, v5, -0x3

    invoke-virtual {p1, v3}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 110
    goto :goto_0

    .line 104
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Tempo event data value must be a non-zero positive value. Parsed value: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v6, p0, Landroidx/media3/decoder/midi/TrackEvent;->usPerQuarterNote:J

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroidx/media3/common/ParserException;->createForUnsupportedContainerFeature(Ljava/lang/String;)Landroidx/media3/common/ParserException;

    move-result-object v2

    throw v2

    .line 112
    :sswitch_1
    invoke-virtual {p1, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 113
    invoke-virtual {p0}, Landroidx/media3/decoder/midi/TrackEvent;->reset()V

    .line 114
    return v3

    .line 118
    .end local v4    # "metaEventMessageType":I
    .end local v5    # "eventLength":I
    :goto_0
    goto :goto_2

    .line 122
    :cond_4
    const/16 v4, 0x80

    if-ge v1, v4, :cond_5

    move v3, v2

    .line 123
    .local v3, "isRunningStatus":Z
    :cond_5
    if-eqz v3, :cond_7

    .line 124
    const/high16 v4, -0x80000000

    if-eq p2, v4, :cond_6

    .line 128
    iput v1, p0, Landroidx/media3/decoder/midi/TrackEvent;->data1:I

    .line 129
    move v1, p2

    .line 130
    iget v4, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventDecoderSizeBytes:I

    add-int/2addr v4, v2

    iput v4, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventDecoderSizeBytes:I

    goto :goto_1

    .line 125
    :cond_6
    const-string v2, "Running status in the first event."

    const/4 v4, 0x0

    invoke-static {v2, v4}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v2

    throw v2

    .line 133
    :cond_7
    :goto_1
    invoke-static {v1}, Landroidx/media3/decoder/midi/TrackEvent;->getMidiMessageLengthBytes(I)I

    move-result v4

    .line 134
    .local v4, "messageLength":I
    if-nez v3, :cond_8

    .line 135
    iget v5, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventDecoderSizeBytes:I

    if-le v4, v5, :cond_8

    .line 136
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v5

    iput v5, p0, Landroidx/media3/decoder/midi/TrackEvent;->data1:I

    .line 137
    iget v5, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventDecoderSizeBytes:I

    add-int/2addr v5, v2

    iput v5, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventDecoderSizeBytes:I

    .line 141
    :cond_8
    iget v5, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventDecoderSizeBytes:I

    if-le v4, v5, :cond_9

    .line 142
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v5

    iput v5, p0, Landroidx/media3/decoder/midi/TrackEvent;->data2:I

    .line 143
    iget v5, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventDecoderSizeBytes:I

    add-int/2addr v5, v2

    iput v5, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventDecoderSizeBytes:I

    .line 146
    :cond_9
    iput v1, p0, Landroidx/media3/decoder/midi/TrackEvent;->statusByte:I

    .line 149
    .end local v3    # "isRunningStatus":Z
    .end local v4    # "messageLength":I
    :goto_2
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v3

    sub-int/2addr v3, v0

    iput v3, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventFileSizeBytes:I

    .line 150
    invoke-virtual {p1, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 151
    iput-boolean v2, p0, Landroidx/media3/decoder/midi/TrackEvent;->isPopulated:Z

    .line 153
    return v2

    :sswitch_data_0
    .sparse-switch
        0x2f -> :sswitch_1
        0x51 -> :sswitch_0
    .end sparse-switch
.end method

.method public reset()V
    .locals 3

    .line 174
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->isPopulated:Z

    .line 175
    const/4 v0, -0x1

    iput v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->timestampSize:I

    .line 176
    const/high16 v1, -0x80000000

    iput v1, p0, Landroidx/media3/decoder/midi/TrackEvent;->statusByte:I

    .line 177
    iput v1, p0, Landroidx/media3/decoder/midi/TrackEvent;->data1:I

    .line 178
    iput v1, p0, Landroidx/media3/decoder/midi/TrackEvent;->data2:I

    .line 179
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Landroidx/media3/decoder/midi/TrackEvent;->elapsedTimeDeltaTicks:J

    .line 180
    iput v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventFileSizeBytes:I

    .line 181
    iput v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->eventDecoderSizeBytes:I

    .line 182
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->usPerQuarterNote:J

    .line 183
    return-void
.end method

.method public writeTo([B)V
    .locals 2
    .param p1, "data"    # [B

    .line 62
    iget v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->statusByte:I

    int-to-byte v0, v0

    const/4 v1, 0x0

    aput-byte v0, p1, v1

    .line 63
    iget v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->data1:I

    int-to-byte v0, v0

    const/4 v1, 0x1

    aput-byte v0, p1, v1

    .line 64
    iget v0, p0, Landroidx/media3/decoder/midi/TrackEvent;->data2:I

    int-to-byte v0, v0

    const/4 v1, 0x2

    aput-byte v0, p1, v1

    .line 65
    return-void
.end method
