.class Lcom/jsyn/util/VoiceAllocator$VoiceTracker;
.super Ljava/lang/Object;
.source "VoiceAllocator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/util/VoiceAllocator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VoiceTracker"
.end annotation


# instance fields
.field on:Z

.field presetIndex:I

.field tag:I

.field final synthetic this$0:Lcom/jsyn/util/VoiceAllocator;

.field voice:Lcom/jsyn/unitgen/UnitVoice;

.field when:J


# direct methods
.method private constructor <init>(Lcom/jsyn/util/VoiceAllocator;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    const/4 p1, -0x1

    iput p1, p0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->tag:I

    .line 64
    iput p1, p0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->presetIndex:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/jsyn/util/VoiceAllocator;Lcom/jsyn/util/VoiceAllocator$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/jsyn/util/VoiceAllocator;
    .param p2, "x1"    # Lcom/jsyn/util/VoiceAllocator$1;

    .line 61
    invoke-direct {p0, p1}, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;-><init>(Lcom/jsyn/util/VoiceAllocator;)V

    return-void
.end method


# virtual methods
.method public off()V
    .locals 2

    .line 69
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->on:Z

    .line 70
    iget-object v0, p0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->this$0:Lcom/jsyn/util/VoiceAllocator;

    invoke-static {v0}, Lcom/jsyn/util/VoiceAllocator;->access$108(Lcom/jsyn/util/VoiceAllocator;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/util/VoiceAllocator$VoiceTracker;->when:J

    .line 71
    return-void
.end method
