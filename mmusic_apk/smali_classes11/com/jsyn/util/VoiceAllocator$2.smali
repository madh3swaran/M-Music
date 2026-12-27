.class Lcom/jsyn/util/VoiceAllocator$2;
.super Ljava/lang/Object;
.source "VoiceAllocator.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/util/VoiceAllocator;->noteOn(IDDLcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/util/VoiceAllocator;

.field final synthetic val$amplitude:D

.field final synthetic val$frequency:D

.field final synthetic val$tag:I


# direct methods
.method constructor <init>(Lcom/jsyn/util/VoiceAllocator;IDD)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/util/VoiceAllocator;

    .line 185
    iput-object p1, p0, Lcom/jsyn/util/VoiceAllocator$2;->this$0:Lcom/jsyn/util/VoiceAllocator;

    iput p2, p0, Lcom/jsyn/util/VoiceAllocator$2;->val$tag:I

    iput-wide p3, p0, Lcom/jsyn/util/VoiceAllocator$2;->val$frequency:D

    iput-wide p5, p0, Lcom/jsyn/util/VoiceAllocator$2;->val$amplitude:D

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 188
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator$2;->this$0:Lcom/jsyn/util/VoiceAllocator;

    iget v1, p0, Lcom/jsyn/util/VoiceAllocator$2;->val$tag:I

    invoke-static {v0, v1}, Lcom/jsyn/util/VoiceAllocator;->access$300(Lcom/jsyn/util/VoiceAllocator;I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    .line 189
    .local v0, "voiceTracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    iget v1, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->presetIndex:I

    iget-object v2, p0, Lcom/jsyn/util/VoiceAllocator$2;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-static {v2}, Lcom/jsyn/util/VoiceAllocator;->access$400(Lcom/jsyn/util/VoiceAllocator;)I

    move-result v2

    if-eq v1, v2, :cond_0

    .line 190
    iget-object v1, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;

    iget-object v2, p0, Lcom/jsyn/util/VoiceAllocator$2;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-static {v2}, Lcom/jsyn/util/VoiceAllocator;->access$400(Lcom/jsyn/util/VoiceAllocator;)I

    move-result v2

    invoke-interface {v1, v2}, Lcom/jsyn/unitgen/UnitVoice;->usePreset(I)V

    .line 191
    iget-object v1, p0, Lcom/jsyn/util/VoiceAllocator$2;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-static {v1}, Lcom/jsyn/util/VoiceAllocator;->access$400(Lcom/jsyn/util/VoiceAllocator;)I

    move-result v1

    iput v1, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->presetIndex:I

    .line 193
    :cond_0
    iget-object v2, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;

    iget-wide v3, p0, Lcom/jsyn/util/VoiceAllocator$2;->val$frequency:D

    iget-wide v5, p0, Lcom/jsyn/util/VoiceAllocator$2;->val$amplitude:D

    iget-object v1, p0, Lcom/jsyn/util/VoiceAllocator$2;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-virtual {v1}, Lcom/jsyn/util/VoiceAllocator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v1

    invoke-interface {v1}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v7

    invoke-interface/range {v2 .. v7}, Lcom/jsyn/unitgen/UnitVoice;->noteOn(DDLcom/softsynth/shared/time/TimeStamp;)V

    .line 194
    return-void
.end method
