.class public Lcom/jsyn/midi/MidiConstants;
.super Ljava/lang/Object;
.source "MidiConstants.java"


# static fields
.field public static final CHANNEL_AFTERTOUCH:I = 0xd0

.field public static final CHANNEL_PRESSURE:I = 0xd0

.field static final CONCERT_A_FREQUENCY:D = 440.0

.field static final CONCERT_A_PITCH:D = 69.0

.field public static final CONTROLLER_BANK_SELECT:I = 0x0

.field public static final CONTROLLER_BREATH:I = 0x2

.field public static final CONTROLLER_DATA_DECREMENT:I = 0x61

.field public static final CONTROLLER_DATA_ENTRY:I = 0x6

.field public static final CONTROLLER_DATA_ENTRY_LSB:I = 0x26

.field public static final CONTROLLER_DATA_INCREMENT:I = 0x60

.field public static final CONTROLLER_LSB_OFFSET:I = 0x20

.field public static final CONTROLLER_MOD_WHEEL:I = 0x1

.field public static final CONTROLLER_NRPN_LSB:I = 0x62

.field public static final CONTROLLER_NRPN_MSB:I = 0x63

.field public static final CONTROLLER_PAN:I = 0xa

.field public static final CONTROLLER_RPN_LSB:I = 0x64

.field public static final CONTROLLER_RPN_MSB:I = 0x65

.field public static final CONTROLLER_TIMBRE:I = 0x4a

.field public static final CONTROLLER_VOLUME:I = 0x7

.field public static final CONTROL_CHANGE:I = 0xb0

.field public static final MAX_CHANNELS:I = 0x10

.field public static final NOTE_OFF:I = 0x80

.field public static final NOTE_ON:I = 0x90

.field public static final PITCH_BEND:I = 0xe0

.field public static final PITCH_BEND_CENTER:I = 0x2000

.field public static final PITCH_NAMES:[Ljava/lang/String;

.field public static final POLYPHONIC_AFTERTOUCH:I = 0xa0

.field public static final PROGRAM_CHANGE:I = 0xc0

.field public static final RPN_BEND_RANGE:I = 0x0

.field public static final RPN_FINE_TUNING:I = 0x1

.field public static final SYSTEM_COMMON:I = 0xf0


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 62
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "C"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "C#"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "D"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "D#"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "E"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "F"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "F#"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "G"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "G#"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "A"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "A#"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "B"

    aput-object v2, v0, v1

    sput-object v0, Lcom/jsyn/midi/MidiConstants;->PITCH_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertFrequencyToPitch(D)D
    .locals 4
    .param p0, "frequency"    # D

    .line 81
    const-wide v0, 0x407b800000000000L    # 440.0

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    const-wide v2, 0x4051400000000000L    # 69.0

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public static convertPitchToFrequency(D)D
    .locals 4
    .param p0, "pitch"    # D

    .line 74
    const-wide v0, 0x4051400000000000L    # 69.0

    sub-double v0, p0, v0

    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide v2, 0x407b800000000000L    # 440.0

    mul-double/2addr v0, v2

    return-wide v0
.end method
