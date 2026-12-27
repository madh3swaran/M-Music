.class Lcom/jsyn/util/VoiceAllocator$4;
.super Ljava/lang/Object;
.source "VoiceAllocator.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/util/VoiceAllocator;->noteOff(ILcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/util/VoiceAllocator;

.field final synthetic val$tag:I


# direct methods
.method constructor <init>(Lcom/jsyn/util/VoiceAllocator;I)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/util/VoiceAllocator;

    .line 221
    iput-object p1, p0, Lcom/jsyn/util/VoiceAllocator$4;->this$0:Lcom/jsyn/util/VoiceAllocator;

    iput p2, p0, Lcom/jsyn/util/VoiceAllocator$4;->val$tag:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 224
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator$4;->this$0:Lcom/jsyn/util/VoiceAllocator;

    iget v1, p0, Lcom/jsyn/util/VoiceAllocator$4;->val$tag:I

    invoke-static {v0, v1}, Lcom/jsyn/util/VoiceAllocator;->access$500(Lcom/jsyn/util/VoiceAllocator;I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    .line 225
    .local v0, "voiceTracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    if-eqz v0, :cond_0

    .line 226
    iget-object v1, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;

    iget-object v2, p0, Lcom/jsyn/util/VoiceAllocator$4;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-virtual {v2}, Lcom/jsyn/util/VoiceAllocator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v2

    invoke-interface {v2}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/jsyn/unitgen/UnitVoice;->noteOff(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 227
    iget-object v1, p0, Lcom/jsyn/util/VoiceAllocator$4;->this$0:Lcom/jsyn/util/VoiceAllocator;

    iget v2, p0, Lcom/jsyn/util/VoiceAllocator$4;->val$tag:I

    invoke-virtual {v1, v2}, Lcom/jsyn/util/VoiceAllocator;->off(I)Lcom/jsyn/unitgen/UnitVoice;

    .line 229
    :cond_0
    return-void
.end method
