.class Lcom/jsyn/apps/InstrumentTester$1;
.super Ljava/lang/Object;
.source "InstrumentTester.java"

# interfaces
.implements Lcom/jsyn/swing/PresetSelectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/apps/InstrumentTester;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/apps/InstrumentTester;


# direct methods
.method constructor <init>(Lcom/jsyn/apps/InstrumentTester;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/apps/InstrumentTester;

    .line 125
    iput-object p1, p0, Lcom/jsyn/apps/InstrumentTester$1;->this$0:Lcom/jsyn/apps/InstrumentTester;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public presetSelected(Lcom/jsyn/util/VoiceDescription;I)V
    .locals 4
    .param p1, "voiceDescription"    # Lcom/jsyn/util/VoiceDescription;
    .param p2, "presetIndex"    # I

    .line 129
    const/16 v0, 0x8

    new-array v0, v0, [Lcom/jsyn/unitgen/UnitVoice;

    .line 130
    .local v0, "voices":[Lcom/jsyn/unitgen/UnitVoice;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 131
    invoke-virtual {p1}, Lcom/jsyn/util/VoiceDescription;->createUnitVoice()Lcom/jsyn/unitgen/UnitVoice;

    move-result-object v2

    aput-object v2, v0, v1

    .line 130
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 133
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/jsyn/apps/InstrumentTester$1;->this$0:Lcom/jsyn/apps/InstrumentTester;

    new-instance v2, Lcom/jsyn/util/PolyphonicInstrument;

    invoke-direct {v2, v0}, Lcom/jsyn/util/PolyphonicInstrument;-><init>([Lcom/jsyn/unitgen/UnitVoice;)V

    iput-object v2, v1, Lcom/jsyn/apps/InstrumentTester;->instrument:Lcom/jsyn/util/PolyphonicInstrument;

    .line 134
    iget-object v1, p0, Lcom/jsyn/apps/InstrumentTester$1;->this$0:Lcom/jsyn/apps/InstrumentTester;

    invoke-static {v1}, Lcom/jsyn/apps/InstrumentTester;->access$000(Lcom/jsyn/apps/InstrumentTester;)Lcom/jsyn/Synthesizer;

    move-result-object v1

    iget-object v2, p0, Lcom/jsyn/apps/InstrumentTester$1;->this$0:Lcom/jsyn/apps/InstrumentTester;

    iget-object v2, v2, Lcom/jsyn/apps/InstrumentTester;->instrument:Lcom/jsyn/util/PolyphonicInstrument;

    invoke-interface {v1, v2}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 135
    iget-object v1, p0, Lcom/jsyn/apps/InstrumentTester$1;->this$0:Lcom/jsyn/apps/InstrumentTester;

    iget-object v1, v1, Lcom/jsyn/apps/InstrumentTester;->instrument:Lcom/jsyn/util/PolyphonicInstrument;

    iget-object v2, p0, Lcom/jsyn/apps/InstrumentTester$1;->this$0:Lcom/jsyn/apps/InstrumentTester;

    invoke-static {v2}, Lcom/jsyn/apps/InstrumentTester;->access$000(Lcom/jsyn/apps/InstrumentTester;)Lcom/jsyn/Synthesizer;

    move-result-object v2

    invoke-interface {v2}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v2

    invoke-virtual {v1, p2, v2}, Lcom/jsyn/util/PolyphonicInstrument;->usePreset(ILcom/softsynth/shared/time/TimeStamp;)V

    .line 136
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/jsyn/util/VoiceDescription;->getVoiceClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 137
    invoke-virtual {p1}, Lcom/jsyn/util/VoiceDescription;->getPresetNames()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 138
    .local v1, "title":Ljava/lang/String;
    iget-object v2, p0, Lcom/jsyn/apps/InstrumentTester$1;->this$0:Lcom/jsyn/apps/InstrumentTester;

    iget-object v3, p0, Lcom/jsyn/apps/InstrumentTester$1;->this$0:Lcom/jsyn/apps/InstrumentTester;

    iget-object v3, v3, Lcom/jsyn/apps/InstrumentTester;->instrument:Lcom/jsyn/util/PolyphonicInstrument;

    invoke-static {v2, v3, v1}, Lcom/jsyn/apps/InstrumentTester;->access$200(Lcom/jsyn/apps/InstrumentTester;Lcom/jsyn/unitgen/UnitSource;Ljava/lang/String;)V

    .line 139
    return-void
.end method
