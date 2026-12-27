.class Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;
.super Ljava/lang/Object;
.source "SynthesisEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/engine/SynthesisEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "InterleavingBuffer"
.end annotation


# instance fields
.field blockBuffers:[Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

.field private final interleavedBuffer:[D

.field final synthetic this$0:Lcom/jsyn/engine/SynthesisEngine;


# direct methods
.method constructor <init>(Lcom/jsyn/engine/SynthesisEngine;III)V
    .locals 3
    .param p1, "this$0"    # Lcom/jsyn/engine/SynthesisEngine;
    .param p2, "framesPerBuffer"    # I
    .param p3, "framesPerBlock"    # I
    .param p4, "samplesPerFrame"    # I

    .line 149
    iput-object p1, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 150
    mul-int v0, p2, p4

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->interleavedBuffer:[D

    .line 152
    new-array v0, p4, [Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->blockBuffers:[Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    .line 153
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->blockBuffers:[Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 154
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->blockBuffers:[Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    new-instance v2, Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    invoke-direct {v2, p3}, Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;-><init>(I)V

    aput-object v2, v1, v0

    .line 153
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 156
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method static synthetic access$600(Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;)[D
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    .line 145
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->interleavedBuffer:[D

    return-object v0
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 183
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->blockBuffers:[Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 184
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->blockBuffers:[Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;->clear()V

    .line 183
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 186
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method deinterleave(I)I
    .locals 8
    .param p1, "inIndex"    # I

    .line 159
    const/4 v0, 0x0

    .local v0, "jf":I
    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_1

    .line 160
    const/4 v1, 0x0

    .local v1, "iob":I
    :goto_1
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->blockBuffers:[Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 161
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->blockBuffers:[Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    aget-object v2, v2, v1

    .line 162
    .local v2, "buffer":Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;
    invoke-static {v2}, Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;->access$000(Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;)[D

    move-result-object v3

    iget-object v4, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->interleavedBuffer:[D

    add-int/lit8 v5, p1, 0x1

    .end local p1    # "inIndex":I
    .local v5, "inIndex":I
    aget-wide v6, v4, p1

    aput-wide v6, v3, v0

    .line 160
    .end local v2    # "buffer":Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;
    add-int/lit8 v1, v1, 0x1

    move p1, v5

    goto :goto_1

    .line 159
    .end local v1    # "iob":I
    .end local v5    # "inIndex":I
    .restart local p1    # "inIndex":I
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 165
    .end local v0    # "jf":I
    :cond_1
    return p1
.end method

.method public getChannelBuffer(I)[D
    .locals 1
    .param p1, "i"    # I

    .line 179
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->blockBuffers:[Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    aget-object v0, v0, p1

    invoke-static {v0}, Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;->access$000(Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;)[D

    move-result-object v0

    return-object v0
.end method

.method interleave(I)I
    .locals 8
    .param p1, "outIndex"    # I

    .line 169
    const/4 v0, 0x0

    .local v0, "jf":I
    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_1

    .line 170
    const/4 v1, 0x0

    .local v1, "iob":I
    :goto_1
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->blockBuffers:[Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 171
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->blockBuffers:[Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;

    aget-object v2, v2, v1

    .line 172
    .local v2, "buffer":Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;
    iget-object v3, p0, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->interleavedBuffer:[D

    add-int/lit8 v4, p1, 0x1

    .end local p1    # "outIndex":I
    .local v4, "outIndex":I
    invoke-static {v2}, Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;->access$000(Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;)[D

    move-result-object v5

    aget-wide v6, v5, v0

    aput-wide v6, v3, p1

    .line 170
    .end local v2    # "buffer":Lcom/jsyn/engine/SynthesisEngine$ChannelBlockBuffer;
    add-int/lit8 v1, v1, 0x1

    move p1, v4

    goto :goto_1

    .line 169
    .end local v1    # "iob":I
    .end local v4    # "outIndex":I
    .restart local p1    # "outIndex":I
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 175
    .end local v0    # "jf":I
    :cond_1
    return p1
.end method
