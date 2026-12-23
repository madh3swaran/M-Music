.class Lcom/jsyn/util/VoiceAllocator$5;
.super Ljava/lang/Object;
.source "VoiceAllocator.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/util/VoiceAllocator;->setPort(ILjava/lang/String;DLcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/util/VoiceAllocator;

.field final synthetic val$portName:Ljava/lang/String;

.field final synthetic val$tag:I

.field final synthetic val$value:D


# direct methods
.method constructor <init>(Lcom/jsyn/util/VoiceAllocator;ILjava/lang/String;D)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/util/VoiceAllocator;

    .line 237
    iput-object p1, p0, Lcom/jsyn/util/VoiceAllocator$5;->this$0:Lcom/jsyn/util/VoiceAllocator;

    iput p2, p0, Lcom/jsyn/util/VoiceAllocator$5;->val$tag:I

    iput-object p3, p0, Lcom/jsyn/util/VoiceAllocator$5;->val$portName:Ljava/lang/String;

    iput-wide p4, p0, Lcom/jsyn/util/VoiceAllocator$5;->val$value:D

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 240
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator$5;->this$0:Lcom/jsyn/util/VoiceAllocator;

    iget v1, p0, Lcom/jsyn/util/VoiceAllocator$5;->val$tag:I

    invoke-static {v0, v1}, Lcom/jsyn/util/VoiceAllocator;->access$500(Lcom/jsyn/util/VoiceAllocator;I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    .line 241
    .local v0, "voiceTracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    if-eqz v0, :cond_0

    .line 242
    iget-object v1, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;

    iget-object v2, p0, Lcom/jsyn/util/VoiceAllocator$5;->val$portName:Ljava/lang/String;

    iget-wide v3, p0, Lcom/jsyn/util/VoiceAllocator$5;->val$value:D

    iget-object v5, p0, Lcom/jsyn/util/VoiceAllocator$5;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-virtual {v5}, Lcom/jsyn/util/VoiceAllocator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v5

    invoke-interface {v5}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v5

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/jsyn/unitgen/UnitVoice;->setPort(Ljava/lang/String;DLcom/softsynth/shared/time/TimeStamp;)V

    .line 244
    :cond_0
    return-void
.end method
