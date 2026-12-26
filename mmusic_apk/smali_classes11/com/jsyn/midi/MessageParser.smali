.class public Lcom/jsyn/midi/MessageParser;
.super Ljava/lang/Object;
.source "MessageParser.java"


# instance fields
.field private BIT_NON_RPM:I

.field private MASK_14BIT:I

.field private parameterIndices:[I

.field private parameterValues:[I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const/16 v0, 0x10

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/jsyn/midi/MessageParser;->parameterIndices:[I

    .line 26
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/jsyn/midi/MessageParser;->parameterValues:[I

    .line 27
    const/16 v0, 0x4000

    iput v0, p0, Lcom/jsyn/midi/MessageParser;->BIT_NON_RPM:I

    .line 28
    const/16 v0, 0x3fff

    iput v0, p0, Lcom/jsyn/midi/MessageParser;->MASK_14BIT:I

    return-void
.end method

.method private checkMessageLength(II)V
    .locals 3
    .param p1, "expectedLength"    # I
    .param p2, "actualLength"    # I

    .line 135
    if-lt p2, p1, :cond_0

    .line 139
    return-void

    .line 136
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected message of at least "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bytes but got "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bytes."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private fireParameterChange(I)V
    .locals 3
    .param p1, "channel"    # I

    .line 126
    iget-object v0, p0, Lcom/jsyn/midi/MessageParser;->parameterIndices:[I

    aget v0, v0, p1

    .line 127
    .local v0, "paramIndex":I
    iget v1, p0, Lcom/jsyn/midi/MessageParser;->BIT_NON_RPM:I

    and-int/2addr v1, v0

    if-nez v1, :cond_0

    .line 128
    iget-object v1, p0, Lcom/jsyn/midi/MessageParser;->parameterValues:[I

    aget v1, v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/midi/MessageParser;->registeredParameter(III)V

    goto :goto_0

    .line 130
    :cond_0
    iget v1, p0, Lcom/jsyn/midi/MessageParser;->MASK_14BIT:I

    and-int/2addr v1, v0

    iget-object v2, p0, Lcom/jsyn/midi/MessageParser;->parameterValues:[I

    aget v2, v2, p1

    invoke-virtual {p0, p1, v1, v2}, Lcom/jsyn/midi/MessageParser;->nonRegisteredParameter(III)V

    .line 132
    :goto_0
    return-void
.end method


# virtual methods
.method public channelPressure(II)V
    .locals 0
    .param p1, "channel"    # I
    .param p2, "pressure"    # I

    .line 157
    return-void
.end method

.method public controlChange(III)V
    .locals 0
    .param p1, "channel"    # I
    .param p2, "index"    # I
    .param p3, "value"    # I

    .line 160
    return-void
.end method

.method public nonRegisteredParameter(III)V
    .locals 0
    .param p1, "channel"    # I
    .param p2, "index14"    # I
    .param p3, "value14"    # I

    .line 142
    return-void
.end method

.method public noteOff(III)V
    .locals 0
    .param p1, "channel"    # I
    .param p2, "pitch"    # I
    .param p3, "velocity"    # I

    .line 167
    return-void
.end method

.method public noteOn(III)V
    .locals 0
    .param p1, "channel"    # I
    .param p2, "pitch"    # I
    .param p3, "velocity"    # I

    .line 163
    return-void
.end method

.method public parse([B)V
    .locals 2
    .param p1, "message"    # [B

    .line 31
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/midi/MessageParser;->parse([BII)V

    .line 32
    return-void
.end method

.method public parse([BII)V
    .locals 5
    .param p1, "message"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .line 35
    const/4 v0, 0x1

    invoke-direct {p0, v0, p3}, Lcom/jsyn/midi/MessageParser;->checkMessageLength(II)V

    .line 36
    aget-byte v0, p1, p2

    .line 37
    .local v0, "status":I
    and-int/lit16 v1, v0, 0xf0

    .line 38
    .local v1, "command":I
    and-int/lit8 v2, v0, 0xf

    .line 40
    .local v2, "channel":I
    const/4 v3, 0x3

    const/4 v4, 0x2

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    .line 77
    :sswitch_0
    invoke-direct {p0, v3, p3}, Lcom/jsyn/midi/MessageParser;->checkMessageLength(II)V

    .line 78
    add-int/lit8 v3, p2, 0x2

    aget-byte v3, p1, v3

    shl-int/lit8 v3, v3, 0x7

    add-int/lit8 v4, p2, 0x1

    aget-byte v4, p1, v4

    add-int/2addr v3, v4

    .line 79
    .local v3, "bend":I
    invoke-virtual {p0, v2, v3}, Lcom/jsyn/midi/MessageParser;->pitchBend(II)V

    .line 80
    goto :goto_0

    .line 62
    .end local v3    # "bend":I
    :sswitch_1
    invoke-direct {p0, v4, p3}, Lcom/jsyn/midi/MessageParser;->checkMessageLength(II)V

    .line 63
    add-int/lit8 v3, p2, 0x1

    aget-byte v3, p1, v3

    invoke-virtual {p0, v2, v3}, Lcom/jsyn/midi/MessageParser;->channelPressure(II)V

    .line 64
    goto :goto_0

    .line 72
    :sswitch_2
    invoke-direct {p0, v4, p3}, Lcom/jsyn/midi/MessageParser;->checkMessageLength(II)V

    .line 73
    add-int/lit8 v3, p2, 0x1

    aget-byte v3, p1, v3

    invoke-virtual {p0, v2, v3}, Lcom/jsyn/midi/MessageParser;->programChange(II)V

    .line 74
    goto :goto_0

    .line 67
    :sswitch_3
    invoke-direct {p0, v3, p3}, Lcom/jsyn/midi/MessageParser;->checkMessageLength(II)V

    .line 68
    add-int/lit8 v3, p2, 0x1

    aget-byte v3, p1, v3

    add-int/lit8 v4, p2, 0x2

    aget-byte v4, p1, v4

    invoke-virtual {p0, v2, v3, v4}, Lcom/jsyn/midi/MessageParser;->rawControlChange(III)V

    .line 69
    goto :goto_0

    .line 57
    :sswitch_4
    invoke-direct {p0, v3, p3}, Lcom/jsyn/midi/MessageParser;->checkMessageLength(II)V

    .line 58
    add-int/lit8 v3, p2, 0x1

    aget-byte v3, p1, v3

    add-int/lit8 v4, p2, 0x2

    aget-byte v4, p1, v4

    invoke-virtual {p0, v2, v3, v4}, Lcom/jsyn/midi/MessageParser;->polyphonicAftertouch(III)V

    .line 59
    goto :goto_0

    .line 42
    :sswitch_5
    invoke-direct {p0, v3, p3}, Lcom/jsyn/midi/MessageParser;->checkMessageLength(II)V

    .line 43
    add-int/lit8 v3, p2, 0x2

    aget-byte v3, p1, v3

    .line 44
    .local v3, "velocity":I
    if-nez v3, :cond_0

    .line 45
    add-int/lit8 v4, p2, 0x1

    aget-byte v4, p1, v4

    invoke-virtual {p0, v2, v4, v3}, Lcom/jsyn/midi/MessageParser;->noteOff(III)V

    goto :goto_0

    .line 47
    :cond_0
    add-int/lit8 v4, p2, 0x1

    aget-byte v4, p1, v4

    invoke-virtual {p0, v2, v4, v3}, Lcom/jsyn/midi/MessageParser;->noteOn(III)V

    .line 49
    goto :goto_0

    .line 52
    .end local v3    # "velocity":I
    :sswitch_6
    invoke-direct {p0, v3, p3}, Lcom/jsyn/midi/MessageParser;->checkMessageLength(II)V

    .line 53
    add-int/lit8 v3, p2, 0x1

    aget-byte v3, p1, v3

    add-int/lit8 v4, p2, 0x2

    aget-byte v4, p1, v4

    invoke-virtual {p0, v2, v3, v4}, Lcom/jsyn/midi/MessageParser;->noteOff(III)V

    .line 54
    nop

    .line 85
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x80 -> :sswitch_6
        0x90 -> :sswitch_5
        0xa0 -> :sswitch_4
        0xb0 -> :sswitch_3
        0xc0 -> :sswitch_2
        0xd0 -> :sswitch_1
        0xe0 -> :sswitch_0
    .end sparse-switch
.end method

.method public pitchBend(II)V
    .locals 0
    .param p1, "channel"    # I
    .param p2, "bend"    # I

    .line 148
    return-void
.end method

.method public polyphonicAftertouch(III)V
    .locals 0
    .param p1, "channel"    # I
    .param p2, "pitch"    # I
    .param p3, "pressure"    # I

    .line 154
    return-void
.end method

.method public programChange(II)V
    .locals 0
    .param p1, "channel"    # I
    .param p2, "program"    # I

    .line 151
    return-void
.end method

.method public rawControlChange(III)V
    .locals 3
    .param p1, "channel"    # I
    .param p2, "index"    # I
    .param p3, "value"    # I

    .line 90
    sparse-switch p2, :sswitch_data_0

    .line 118
    invoke-virtual {p0, p1, p2, p3}, Lcom/jsyn/midi/MessageParser;->controlChange(III)V

    goto :goto_0

    .line 115
    :sswitch_0
    iget-object v0, p0, Lcom/jsyn/midi/MessageParser;->parameterIndices:[I

    shl-int/lit8 v1, p3, 0x7

    aput v1, v0, p1

    .line 116
    goto :goto_0

    .line 110
    :sswitch_1
    iget-object v0, p0, Lcom/jsyn/midi/MessageParser;->parameterIndices:[I

    aget v0, v0, p1

    and-int/lit8 v0, v0, -0x80

    .line 111
    .local v0, "paramIndex":I
    or-int/2addr v0, p3

    .line 112
    iget-object v1, p0, Lcom/jsyn/midi/MessageParser;->parameterIndices:[I

    aput v0, v1, p1

    .line 113
    goto :goto_0

    .line 107
    .end local v0    # "paramIndex":I
    :sswitch_2
    iget-object v0, p0, Lcom/jsyn/midi/MessageParser;->parameterIndices:[I

    shl-int/lit8 v1, p3, 0x7

    iget v2, p0, Lcom/jsyn/midi/MessageParser;->BIT_NON_RPM:I

    or-int/2addr v1, v2

    aput v1, v0, p1

    .line 108
    goto :goto_0

    .line 102
    :sswitch_3
    iget-object v0, p0, Lcom/jsyn/midi/MessageParser;->parameterIndices:[I

    aget v0, v0, p1

    and-int/lit8 v0, v0, -0x80

    .line 103
    .restart local v0    # "paramIndex":I
    iget v1, p0, Lcom/jsyn/midi/MessageParser;->BIT_NON_RPM:I

    or-int/2addr v1, p3

    or-int/2addr v0, v1

    .line 104
    iget-object v1, p0, Lcom/jsyn/midi/MessageParser;->parameterIndices:[I

    aput v0, v1, p1

    .line 105
    goto :goto_0

    .line 96
    .end local v0    # "paramIndex":I
    :sswitch_4
    iget-object v0, p0, Lcom/jsyn/midi/MessageParser;->parameterValues:[I

    aget v0, v0, p1

    and-int/lit8 v0, v0, -0x80

    .line 97
    .local v0, "paramValue":I
    or-int/2addr v0, p3

    .line 98
    iget-object v1, p0, Lcom/jsyn/midi/MessageParser;->parameterValues:[I

    aput v0, v1, p1

    .line 99
    invoke-direct {p0, p1}, Lcom/jsyn/midi/MessageParser;->fireParameterChange(I)V

    .line 100
    goto :goto_0

    .line 92
    .end local v0    # "paramValue":I
    :sswitch_5
    iget-object v0, p0, Lcom/jsyn/midi/MessageParser;->parameterValues:[I

    shl-int/lit8 v1, p3, 0x7

    aput v1, v0, p1

    .line 93
    invoke-direct {p0, p1}, Lcom/jsyn/midi/MessageParser;->fireParameterChange(I)V

    .line 94
    nop

    .line 122
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_5
        0x26 -> :sswitch_4
        0x62 -> :sswitch_3
        0x63 -> :sswitch_2
        0x64 -> :sswitch_1
        0x65 -> :sswitch_0
    .end sparse-switch
.end method

.method public registeredParameter(III)V
    .locals 0
    .param p1, "channel"    # I
    .param p2, "index14"    # I
    .param p3, "value14"    # I

    .line 145
    return-void
.end method
