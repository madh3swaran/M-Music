.class Lcom/jsyn/util/VoiceAllocator$6;
.super Ljava/lang/Object;
.source "VoiceAllocator.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/util/VoiceAllocator;->usePreset(ILcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/util/VoiceAllocator;

.field final synthetic val$presetIndex:I


# direct methods
.method constructor <init>(Lcom/jsyn/util/VoiceAllocator;I)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/util/VoiceAllocator;

    .line 250
    iput-object p1, p0, Lcom/jsyn/util/VoiceAllocator$6;->this$0:Lcom/jsyn/util/VoiceAllocator;

    iput p2, p0, Lcom/jsyn/util/VoiceAllocator$6;->val$presetIndex:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator$6;->this$0:Lcom/jsyn/util/VoiceAllocator;

    iget v1, p0, Lcom/jsyn/util/VoiceAllocator$6;->val$presetIndex:I

    invoke-static {v0, v1}, Lcom/jsyn/util/VoiceAllocator;->access$402(Lcom/jsyn/util/VoiceAllocator;I)I

    .line 254
    return-void
.end method
