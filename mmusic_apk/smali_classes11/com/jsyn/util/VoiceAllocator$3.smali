.class Lcom/jsyn/util/VoiceAllocator$3;
.super Ljava/lang/Object;
.source "VoiceAllocator.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/util/VoiceAllocator;->noteOn(IDDLcom/jsyn/util/VoiceOperation;Lcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/util/VoiceAllocator;

.field final synthetic val$amplitude:D

.field final synthetic val$frequency:D

.field final synthetic val$operation:Lcom/jsyn/util/VoiceOperation;

.field final synthetic val$tag:I


# direct methods
.method constructor <init>(Lcom/jsyn/util/VoiceAllocator;ILcom/jsyn/util/VoiceOperation;DD)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/util/VoiceAllocator;

    .line 208
    iput-object p1, p0, Lcom/jsyn/util/VoiceAllocator$3;->this$0:Lcom/jsyn/util/VoiceAllocator;

    iput p2, p0, Lcom/jsyn/util/VoiceAllocator$3;->val$tag:I

    iput-object p3, p0, Lcom/jsyn/util/VoiceAllocator$3;->val$operation:Lcom/jsyn/util/VoiceOperation;

    iput-wide p4, p0, Lcom/jsyn/util/VoiceAllocator$3;->val$frequency:D

    iput-wide p6, p0, Lcom/jsyn/util/VoiceAllocator$3;->val$amplitude:D

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 211
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator$3;->this$0:Lcom/jsyn/util/VoiceAllocator;

    iget v1, p0, Lcom/jsyn/util/VoiceAllocator$3;->val$tag:I

    invoke-static {v0, v1}, Lcom/jsyn/util/VoiceAllocator;->access$300(Lcom/jsyn/util/VoiceAllocator;I)Lcom/jsyn/util/VoiceAllocator$VoiceTracker;

    move-result-object v0

    .line 212
    .local v0, "voiceTracker":Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
    iget-object v1, p0, Lcom/jsyn/util/VoiceAllocator$3;->val$operation:Lcom/jsyn/util/VoiceOperation;

    iget-object v2, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;

    invoke-interface {v1, v2}, Lcom/jsyn/util/VoiceOperation;->operate(Lcom/jsyn/unitgen/UnitVoice;)V

    .line 213
    iget-object v3, v0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->voice:Lcom/jsyn/unitgen/UnitVoice;

    iget-wide v4, p0, Lcom/jsyn/util/VoiceAllocator$3;->val$frequency:D

    iget-wide v6, p0, Lcom/jsyn/util/VoiceAllocator$3;->val$amplitude:D

    iget-object v1, p0, Lcom/jsyn/util/VoiceAllocator$3;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-virtual {v1}, Lcom/jsyn/util/VoiceAllocator;->getSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v1

    invoke-interface {v1}, Lcom/jsyn/Synthesizer;->createTimeStamp()Lcom/softsynth/shared/time/TimeStamp;

    move-result-object v8

    invoke-interface/range {v3 .. v8}, Lcom/jsyn/unitgen/UnitVoice;->noteOn(DDLcom/softsynth/shared/time/TimeStamp;)V

    .line 214
    return-void
.end method
