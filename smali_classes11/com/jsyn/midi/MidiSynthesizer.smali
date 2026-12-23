.class public Lcom/jsyn/midi/MidiSynthesizer;
.super Lcom/jsyn/midi/MessageParser;
.source "MidiSynthesizer.java"


# instance fields
.field private multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;


# direct methods
.method public constructor <init>(Lcom/jsyn/util/MultiChannelSynthesizer;)V
    .locals 0
    .param p1, "multiSynth"    # Lcom/jsyn/util/MultiChannelSynthesizer;

    .line 45
    invoke-direct {p0}, Lcom/jsyn/midi/MessageParser;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/jsyn/midi/MidiSynthesizer;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    .line 47
    return-void
.end method


# virtual methods
.method public channelPressure(II)V
    .locals 4
    .param p1, "channel"    # I
    .param p2, "value"    # I

    .line 92
    int-to-double v0, p2

    const-wide v2, 0x3f80204081020408L    # 0.007874015748031496

    mul-double/2addr v0, v2

    .line 93
    .local v0, "normalized":D
    iget-object v2, p0, Lcom/jsyn/midi/MidiSynthesizer;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v2, p1, v0, v1}, Lcom/jsyn/util/MultiChannelSynthesizer;->setPressure(ID)V

    .line 94
    return-void
.end method

.method public controlChange(III)V
    .locals 7
    .param p1, "channel"    # I
    .param p2, "index"    # I
    .param p3, "value"    # I

    .line 52
    int-to-double v0, p3

    const-wide v2, 0x3f80204081020408L    # 0.007874015748031496

    mul-double/2addr v0, v2

    .line 53
    .local v0, "normalized":D
    sparse-switch p2, :sswitch_data_0

    goto :goto_0

    .line 59
    :sswitch_0
    iget-object v2, p0, Lcom/jsyn/midi/MidiSynthesizer;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v2, p1, v0, v1}, Lcom/jsyn/util/MultiChannelSynthesizer;->setTimbre(ID)V

    .line 60
    goto :goto_0

    .line 66
    :sswitch_1
    iget-object v2, p0, Lcom/jsyn/midi/MidiSynthesizer;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    mul-double/2addr v3, v0

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v5

    invoke-virtual {v2, p1, v3, v4}, Lcom/jsyn/util/MultiChannelSynthesizer;->setPan(ID)V

    goto :goto_0

    .line 62
    :sswitch_2
    iget-object v2, p0, Lcom/jsyn/midi/MidiSynthesizer;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v2, p1, v0, v1}, Lcom/jsyn/util/MultiChannelSynthesizer;->setVolume(ID)V

    .line 63
    goto :goto_0

    .line 55
    :sswitch_3
    const-wide v2, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v2, v0

    .line 56
    .local v2, "vibratoDepth":D
    iget-object v4, p0, Lcom/jsyn/midi/MidiSynthesizer;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v4, p1, v2, v3}, Lcom/jsyn/util/MultiChannelSynthesizer;->setVibratoDepth(ID)V

    .line 57
    nop

    .line 69
    .end local v2    # "vibratoDepth":D
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_3
        0x7 -> :sswitch_2
        0xa -> :sswitch_1
        0x4a -> :sswitch_0
    .end sparse-switch
.end method

.method public noteOff(III)V
    .locals 1
    .param p1, "channel"    # I
    .param p2, "noteNumber"    # I
    .param p3, "velocity"    # I

    .line 98
    iget-object v0, p0, Lcom/jsyn/midi/MidiSynthesizer;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v0, p1, p2, p3}, Lcom/jsyn/util/MultiChannelSynthesizer;->noteOff(III)V

    .line 99
    return-void
.end method

.method public noteOn(III)V
    .locals 1
    .param p1, "channel"    # I
    .param p2, "noteNumber"    # I
    .param p3, "velocity"    # I

    .line 103
    iget-object v0, p0, Lcom/jsyn/midi/MidiSynthesizer;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v0, p1, p2, p3}, Lcom/jsyn/util/MultiChannelSynthesizer;->noteOn(III)V

    .line 104
    return-void
.end method

.method public onReceive([BII)V
    .locals 0
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .line 114
    invoke-virtual {p0, p1, p2, p3}, Lcom/jsyn/midi/MidiSynthesizer;->parse([BII)V

    .line 115
    return-void
.end method

.method public pitchBend(II)V
    .locals 4
    .param p1, "channel"    # I
    .param p2, "bend"    # I

    .line 108
    add-int/lit16 v0, p2, -0x2000

    int-to-double v0, v0

    const-wide/high16 v2, 0x3f20000000000000L    # 1.220703125E-4

    mul-double/2addr v0, v2

    .line 110
    .local v0, "offset":D
    iget-object v2, p0, Lcom/jsyn/midi/MidiSynthesizer;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v2, p1, v0, v1}, Lcom/jsyn/util/MultiChannelSynthesizer;->setPitchBend(ID)V

    .line 111
    return-void
.end method

.method public programChange(II)V
    .locals 1
    .param p1, "channel"    # I
    .param p2, "program"    # I

    .line 87
    iget-object v0, p0, Lcom/jsyn/midi/MidiSynthesizer;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/util/MultiChannelSynthesizer;->programChange(II)V

    .line 88
    return-void
.end method

.method public registeredParameter(III)V
    .locals 8
    .param p1, "channel"    # I
    .param p2, "index14"    # I
    .param p3, "value14"    # I

    .line 73
    packed-switch p2, :pswitch_data_0

    goto :goto_0

    .line 75
    :pswitch_0
    shr-int/lit8 v0, p3, 0x7

    .line 76
    .local v0, "semitones":I
    and-int/lit8 v1, p3, 0x7f

    .line 77
    .local v1, "cents":I
    int-to-double v2, v0

    int-to-double v4, v1

    const-wide v6, 0x3f847ae147ae147bL    # 0.01

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    .line 78
    .local v2, "bendRange":D
    iget-object v4, p0, Lcom/jsyn/midi/MidiSynthesizer;->multiSynth:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-virtual {v4, p1, v2, v3}, Lcom/jsyn/util/MultiChannelSynthesizer;->setBendRange(ID)V

    .line 79
    nop

    .line 83
    .end local v0    # "semitones":I
    .end local v1    # "cents":I
    .end local v2    # "bendRange":D
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
