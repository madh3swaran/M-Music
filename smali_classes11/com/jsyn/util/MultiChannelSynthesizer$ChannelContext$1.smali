.class Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext$1;
.super Ljava/lang/Object;
.source "MultiChannelSynthesizer.java"

# interfaces
.implements Lcom/jsyn/util/VoiceOperation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;


# direct methods
.method constructor <init>(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;)V
    .locals 0
    .param p1, "this$1"    # Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    .line 104
    iput-object p1, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext$1;->this$1:Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public operate(Lcom/jsyn/unitgen/UnitVoice;)V
    .locals 1
    .param p1, "voice"    # Lcom/jsyn/unitgen/UnitVoice;

    .line 107
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext$1;->this$1:Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    invoke-static {v0}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->access$100(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;)I

    move-result v0

    invoke-interface {p1, v0}, Lcom/jsyn/unitgen/UnitVoice;->usePreset(I)V

    .line 108
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext$1;->this$1:Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    invoke-static {v0, p1}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->access$200(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;Lcom/jsyn/unitgen/UnitVoice;)V

    .line 109
    return-void
.end method
