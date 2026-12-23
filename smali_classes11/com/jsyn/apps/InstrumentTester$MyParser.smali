.class Lcom/jsyn/apps/InstrumentTester$MyParser;
.super Lcom/jsyn/midi/MessageParser;
.source "InstrumentTester.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/apps/InstrumentTester;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyParser"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/apps/InstrumentTester;


# direct methods
.method constructor <init>(Lcom/jsyn/apps/InstrumentTester;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/apps/InstrumentTester;

    .line 61
    iput-object p1, p0, Lcom/jsyn/apps/InstrumentTester$MyParser;->this$0:Lcom/jsyn/apps/InstrumentTester;

    invoke-direct {p0}, Lcom/jsyn/midi/MessageParser;-><init>()V

    return-void
.end method


# virtual methods
.method public controlChange(III)V
    .locals 0
    .param p1, "channel"    # I
    .param p2, "index"    # I
    .param p3, "value"    # I

    .line 65
    return-void
.end method

.method public noteOff(III)V
    .locals 2
    .param p1, "channel"    # I
    .param p2, "noteNumber"    # I
    .param p3, "velocity"    # I

    .line 69
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester$MyParser;->this$0:Lcom/jsyn/apps/InstrumentTester;

    iget-object v0, v0, Lcom/jsyn/apps/InstrumentTester;->instrument:Lcom/jsyn/util/PolyphonicInstrument;

    iget-object v1, p0, Lcom/jsyn/apps/InstrumentTester$MyParser;->this$0:Lcom/jsyn/apps/InstrumentTester;

    invoke-static {v1}, Lcom/jsyn/apps/InstrumentTester;->access$000(Lcom/jsyn/apps/InstrumentTester;)Lcom/jsyn/Synthesizer;

    move-result-object v1

    invoke-interface {v1}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Lcom/jsyn/util/PolyphonicInstrument;->noteOff(ILcom/softsynth/shared/time/TimeStamp;)V

    .line 70
    return-void
.end method

.method public noteOn(III)V
    .locals 12
    .param p1, "channel"    # I
    .param p2, "noteNumber"    # I
    .param p3, "velocity"    # I

    .line 74
    int-to-double v0, p2

    invoke-static {v0, v1}, Lcom/softsynth/math/AudioMath;->pitchToFrequency(D)D

    move-result-wide v0

    .line 75
    .local v0, "frequency":D
    int-to-double v2, p3

    const-wide/high16 v4, 0x4080000000000000L    # 512.0

    div-double v9, v2, v4

    .line 76
    .local v9, "amplitude":D
    iget-object v2, p0, Lcom/jsyn/apps/InstrumentTester$MyParser;->this$0:Lcom/jsyn/apps/InstrumentTester;

    invoke-static {v2}, Lcom/jsyn/apps/InstrumentTester;->access$000(Lcom/jsyn/apps/InstrumentTester;)Lcom/jsyn/Synthesizer;

    move-result-object v2

    invoke-interface {v2}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v11

    .line 77
    .local v11, "timeStamp":Lcom/softsynth/shared/time/TimeStamp;
    iget-object v2, p0, Lcom/jsyn/apps/InstrumentTester$MyParser;->this$0:Lcom/jsyn/apps/InstrumentTester;

    iget-object v2, v2, Lcom/jsyn/apps/InstrumentTester;->instrument:Lcom/jsyn/util/PolyphonicInstrument;

    move v3, p2

    move-wide v4, v0

    move-wide v6, v9

    move-object v8, v11

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/util/PolyphonicInstrument;->noteOn(IDDLcom/softsynth/shared/time/TimeStamp;)V

    .line 78
    return-void
.end method
