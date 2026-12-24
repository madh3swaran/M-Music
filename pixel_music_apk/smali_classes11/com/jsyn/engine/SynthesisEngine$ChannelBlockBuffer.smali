.class Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;
.super Ljava/lang/Object;
.source "SynthesisEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/engine/SynthesisEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ChannelBlockBuffer"
.end annotation


# instance fields
.field private final values:[D


# direct methods
.method constructor <init>(I)V
    .locals 1
    .param p1, "framesPerBlock"    # I

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;->values:[D

    .line 194
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;)[D
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    .line 189
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;->values:[D

    return-object v0
.end method


# virtual methods
.method clear()V
    .locals 4

    .line 197
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;->values:[D

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 198
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;->values:[D

    const-wide/16 v2, 0x0

    aput-wide v2, v1, v0

    .line 197
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 200
    .end local v0    # "i":I
    :cond_0
    return-void
.end method
