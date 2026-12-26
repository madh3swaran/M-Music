.class Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;
.super Ljava/lang/Object;
.source "MultiChannelSynthesizer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/util/MultiChannelSynthesizer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChannelGroupContext"
.end annotation


# instance fields
.field private allocator:Lcom/jsyn/util/VoiceAllocator;

.field final synthetic this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

.field private voiceDescription:Lcom/jsyn/util/VoiceDescription;

.field private voices:[Lcom/jsyn/unitgen/UnitVoice;


# direct methods
.method constructor <init>(Lcom/jsyn/util/MultiChannelSynthesizer;ILcom/jsyn/util/VoiceDescription;)V
    .locals 4
    .param p2, "numVoices"    # I
    .param p3, "voiceDescription"    # Lcom/jsyn/util/VoiceDescription;

    .line 67
    iput-object p1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->this$0:Lcom/jsyn/util/MultiChannelSynthesizer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p3, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->voiceDescription:Lcom/jsyn/util/VoiceDescription;

    .line 70
    new-array v0, p2, [Lcom/jsyn/unitgen/UnitVoice;

    iput-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->voices:[Lcom/jsyn/unitgen/UnitVoice;

    .line 71
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p2, :cond_0

    .line 72
    invoke-virtual {p3}, Lcom/jsyn/util/VoiceDescription;->createUnitVoice()Lcom/jsyn/unitgen/UnitVoice;

    move-result-object v1

    .line 73
    .local v1, "voice":Lcom/jsyn/unitgen/UnitVoice;
    invoke-interface {v1}, Lcom/jsyn/unitgen/UnitVoice;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v2

    .line 74
    .local v2, "ugen":Lcom/jsyn/unitgen/UnitGenerator;
    invoke-static {p1}, Lcom/jsyn/util/MultiChannelSynthesizer;->access$000(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/Synthesizer;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 75
    iget-object v3, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->voices:[Lcom/jsyn/unitgen/UnitVoice;

    aput-object v1, v3, v0

    .line 71
    .end local v1    # "voice":Lcom/jsyn/unitgen/UnitVoice;
    .end local v2    # "ugen":Lcom/jsyn/unitgen/UnitGenerator;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 77
    .end local v0    # "i":I
    :cond_0
    new-instance p1, Lcom/jsyn/util/VoiceAllocator;

    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->voices:[Lcom/jsyn/unitgen/UnitVoice;

    invoke-direct {p1, v0}, Lcom/jsyn/util/VoiceAllocator;-><init>([Lcom/jsyn/unitgen/UnitVoice;)V

    iput-object p1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->allocator:Lcom/jsyn/util/VoiceAllocator;

    .line 78
    return-void
.end method

.method static synthetic access$400(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;)Lcom/jsyn/util/VoiceDescription;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;

    .line 62
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->voiceDescription:Lcom/jsyn/util/VoiceDescription;

    return-object v0
.end method

.method static synthetic access$500(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;)Lcom/jsyn/util/VoiceAllocator;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;

    .line 62
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;->allocator:Lcom/jsyn/util/VoiceAllocator;

    return-object v0
.end method
