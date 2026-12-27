.class Lcom/jsyn/swing/SoundTweaker$1;
.super Lcom/jsyn/swing/ASCIIMusicKeyboard;
.source "SoundTweaker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/SoundTweaker;->createPolyphonicKeyboard()Lcom/jsyn/swing/ASCIIMusicKeyboard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/swing/SoundTweaker;


# direct methods
.method constructor <init>(Lcom/jsyn/swing/SoundTweaker;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/swing/SoundTweaker;

    .line 90
    iput-object p1, p0, Lcom/jsyn/swing/SoundTweaker$1;->this$0:Lcom/jsyn/swing/SoundTweaker;

    invoke-direct {p0}, Lcom/jsyn/swing/ASCIIMusicKeyboard;-><init>()V

    return-void
.end method


# virtual methods
.method public keyOff(I)V
    .locals 2
    .param p1, "pitch"    # I

    .line 93
    iget-object v0, p0, Lcom/jsyn/swing/SoundTweaker$1;->this$0:Lcom/jsyn/swing/SoundTweaker;

    invoke-static {v0}, Lcom/jsyn/swing/SoundTweaker;->access$100(Lcom/jsyn/swing/SoundTweaker;)Lcom/jsyn/unitgen/UnitSource;

    move-result-object v0

    check-cast v0, Lcom/jsyn/util/Instrument;

    iget-object v1, p0, Lcom/jsyn/swing/SoundTweaker$1;->this$0:Lcom/jsyn/swing/SoundTweaker;

    invoke-static {v1}, Lcom/jsyn/swing/SoundTweaker;->access$000(Lcom/jsyn/swing/SoundTweaker;)Lcom/jsyn/Synthesizer;

    move-result-object v1

    invoke-interface {v1}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/jsyn/util/Instrument;->noteOff(ILcom/softsynth/shared/time/TimeStamp;)V

    .line 94
    return-void
.end method

.method public keyOn(I)V
    .locals 9
    .param p1, "pitch"    # I

    .line 98
    int-to-double v0, p1

    invoke-static {v0, v1}, Lcom/softsynth/math/AudioMath;->pitchToFrequency(D)D

    move-result-wide v0

    .line 99
    .local v0, "freq":D
    iget-object v2, p0, Lcom/jsyn/swing/SoundTweaker$1;->this$0:Lcom/jsyn/swing/SoundTweaker;

    invoke-static {v2}, Lcom/jsyn/swing/SoundTweaker;->access$100(Lcom/jsyn/swing/SoundTweaker;)Lcom/jsyn/unitgen/UnitSource;

    move-result-object v2

    check-cast v2, Lcom/jsyn/util/Instrument;

    iget-object v3, p0, Lcom/jsyn/swing/SoundTweaker$1;->this$0:Lcom/jsyn/swing/SoundTweaker;

    invoke-static {v3}, Lcom/jsyn/swing/SoundTweaker;->access$000(Lcom/jsyn/swing/SoundTweaker;)Lcom/jsyn/Synthesizer;

    move-result-object v3

    invoke-interface {v3}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v8

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    move v3, p1

    move-wide v4, v0

    invoke-interface/range {v2 .. v8}, Lcom/jsyn/util/Instrument;->noteOn(IDDLcom/softsynth/shared/time/TimeStamp;)V

    .line 100
    return-void
.end method
