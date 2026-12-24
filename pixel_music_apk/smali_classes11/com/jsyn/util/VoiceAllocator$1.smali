.class Lcom/jsyn/util/VoiceAllocator$1;
.super Ljava/lang/Object;
.source "VoiceAllocator.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/util/VoiceAllocator;->allNotesOff(Lcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/util/VoiceAllocator;


# direct methods
.method constructor <init>(Lcom/jsyn/util/VoiceAllocator;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/util/VoiceAllocator;

    .line 165
    iput-object p1, p0, Lcom/jsyn/util/VoiceAllocator$1;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 168
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator$1;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-static {v0}, Lcom/jsyn/util/VoiceAllocator;->access$200(Lcom/jsyn/util/VoiceAllocator;)[Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 169
    .local v3, "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    iget-boolean v4, v3, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->on:Z

    if-eqz v4, :cond_0

    .line 170
    iget-object v4, v3, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;

    iget-object v5, p0, Lcom/jsyn/util/VoiceAllocator$1;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-virtual {v5}, Lcom/jsyn/util/VoiceAllocator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v5

    invoke-interface {v5}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/jsyn/unitgen/UnitVoice;->noteOff(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 171
    invoke-virtual {v3}, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->off()V

    .line 168
    .end local v3    # "tracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 174
    :cond_1
    return-void
.end method
