.class public Lcom/jsyn/io/AudioFifo;
.super Ljava/lang/Object;
.source "AudioFifo.java"

# interfaces
.implements Lcom/jsyn/io/AudioInputStream;
.implements Lcom/jsyn/io/AudioOutputStream;


# instance fields
.field private accessMask:I

.field private volatile buffer:[D

.field final lock:Ljava/util/concurrent/locks/Lock;

.field private volatile mOpen:Z

.field final notEmpty:Ljava/util/concurrent/locks/Condition;

.field final notFull:Ljava/util/concurrent/locks/Condition;

.field private volatile readIndex:I

.field private readWaitEnabled:Z

.field private sizeMask:I

.field private volatile writeIndex:I

.field private writeWaitEnabled:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->writeWaitEnabled:Z

    .line 39
    iput-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->readWaitEnabled:Z

    .line 40
    iput-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->mOpen:Z

    .line 41
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    .line 42
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->newCondition()Ljava/util/concurrent/locks/Condition;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/io/AudioFifo;->notFull:Ljava/util/concurrent/locks/Condition;

    .line 43
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->newCondition()Ljava/util/concurrent/locks/Condition;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/io/AudioFifo;->notEmpty:Ljava/util/concurrent/locks/Condition;

    return-void
.end method

.method public static isPowerOfTwo(I)Z
    .locals 1
    .param p0, "size"    # I

    .line 62
    add-int/lit8 v0, p0, -0x1

    and-int/2addr v0, p0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private readOneInternal()D
    .locals 4

    .line 117
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->buffer:[D

    iget v1, p0, Lcom/jsyn/io/AudioFifo;->readIndex:I

    iget v2, p0, Lcom/jsyn/io/AudioFifo;->accessMask:I

    and-int/2addr v1, v2

    aget-wide v1, v0, v1

    .line 118
    .local v1, "value":D
    iget v0, p0, Lcom/jsyn/io/AudioFifo;->readIndex:I

    add-int/lit8 v0, v0, 0x1

    iget v3, p0, Lcom/jsyn/io/AudioFifo;->sizeMask:I

    and-int/2addr v0, v3

    iput v0, p0, Lcom/jsyn/io/AudioFifo;->readIndex:I

    .line 119
    return-wide v1
.end method

.method private writeOneInternal(D)V
    .locals 3
    .param p1, "value"    # D

    .line 156
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->buffer:[D

    iget v1, p0, Lcom/jsyn/io/AudioFifo;->writeIndex:I

    iget v2, p0, Lcom/jsyn/io/AudioFifo;->accessMask:I

    and-int/2addr v1, v2

    aput-wide p1, v0, v1

    .line 157
    iget v0, p0, Lcom/jsyn/io/AudioFifo;->writeIndex:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/jsyn/io/AudioFifo;->sizeMask:I

    and-int/2addr v0, v1

    iput v0, p0, Lcom/jsyn/io/AudioFifo;->writeIndex:I

    .line 158
    return-void
.end method


# virtual methods
.method public allocate(I)V
    .locals 2
    .param p1, "size"    # I

    .line 49
    invoke-static {p1}, Lcom/jsyn/io/AudioFifo;->isPowerOfTwo(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 52
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/io/AudioFifo;->buffer:[D

    .line 53
    add-int/lit8 v0, p1, -0x1

    iput v0, p0, Lcom/jsyn/io/AudioFifo;->accessMask:I

    .line 54
    mul-int/lit8 v0, p1, 0x2

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/jsyn/io/AudioFifo;->sizeMask:I

    .line 55
    return-void

    .line 50
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Size must be a power of two."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public available()I
    .locals 2

    .line 68
    iget v0, p0, Lcom/jsyn/io/AudioFifo;->writeIndex:I

    iget v1, p0, Lcom/jsyn/io/AudioFifo;->readIndex:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/jsyn/io/AudioFifo;->sizeMask:I

    and-int/2addr v0, v1

    return v0
.end method

.method public close()V
    .locals 1

    .line 74
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->mOpen:Z

    .line 75
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 76
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->notEmpty:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Condition;->signal()V

    .line 77
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->notFull:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Condition;->signal()V

    .line 78
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 79
    return-void
.end method

.method public isReadWaitEnabled()Z
    .locals 1

    .line 212
    iget-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->readWaitEnabled:Z

    return v0
.end method

.method public isWriteWaitEnabled()Z
    .locals 1

    .line 208
    iget-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->writeWaitEnabled:Z

    return v0
.end method

.method public read()D
    .locals 5

    .line 83
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 84
    .local v0, "value":D
    iget-boolean v2, p0, Lcom/jsyn/io/AudioFifo;->readWaitEnabled:Z

    if-eqz v2, :cond_2

    .line 85
    iget-object v2, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 87
    :goto_0
    :try_start_0
    iget-boolean v2, p0, Lcom/jsyn/io/AudioFifo;->mOpen:Z

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/jsyn/io/AudioFifo;->available()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x1

    if-ge v2, v3, :cond_0

    .line 89
    :try_start_1
    iget-object v2, p0, Lcom/jsyn/io/AudioFifo;->notEmpty:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Condition;->await()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 92
    goto :goto_0

    .line 90
    :catch_0
    move-exception v2

    .line 91
    .local v2, "e":Ljava/lang/InterruptedException;
    nop

    .line 98
    iget-object v3, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 91
    const-wide/high16 v3, 0x7ff8000000000000L    # Double.NaN

    return-wide v3

    .line 94
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :cond_0
    :try_start_2
    iget-boolean v2, p0, Lcom/jsyn/io/AudioFifo;->mOpen:Z

    if-eqz v2, :cond_1

    .line 95
    invoke-direct {p0}, Lcom/jsyn/io/AudioFifo;->readOneInternal()D

    move-result-wide v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-wide v0, v2

    .line 98
    :cond_1
    iget-object v2, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 99
    goto :goto_1

    .line 98
    :catchall_0
    move-exception v2

    iget-object v3, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 99
    throw v2

    .line 102
    :cond_2
    iget-boolean v2, p0, Lcom/jsyn/io/AudioFifo;->mOpen:Z

    if-eqz v2, :cond_3

    iget v2, p0, Lcom/jsyn/io/AudioFifo;->readIndex:I

    iget v3, p0, Lcom/jsyn/io/AudioFifo;->writeIndex:I

    if-eq v2, v3, :cond_3

    .line 103
    invoke-direct {p0}, Lcom/jsyn/io/AudioFifo;->readOneInternal()D

    move-result-wide v0

    .line 107
    :cond_3
    :goto_1
    iget-boolean v2, p0, Lcom/jsyn/io/AudioFifo;->writeWaitEnabled:Z

    if-eqz v2, :cond_4

    .line 108
    iget-object v2, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 109
    iget-object v2, p0, Lcom/jsyn/io/AudioFifo;->notFull:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Condition;->signal()V

    .line 110
    iget-object v2, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 113
    :cond_4
    return-wide v0
.end method

.method public read([D)I
    .locals 2
    .param p1, "buffer"    # [D

    .line 162
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/io/AudioFifo;->read([DII)I

    move-result v0

    return v0
.end method

.method public read([DII)I
    .locals 5
    .param p1, "buffer"    # [D
    .param p2, "start"    # I
    .param p3, "count"    # I

    .line 167
    iget-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->mOpen:Z

    if-nez v0, :cond_0

    .line 168
    const/4 v0, 0x0

    return v0

    .line 170
    :cond_0
    iget-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->readWaitEnabled:Z

    if-nez v0, :cond_1

    .line 171
    invoke-virtual {p0}, Lcom/jsyn/io/AudioFifo;->available()I

    move-result v0

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 173
    :cond_1
    const/4 v0, 0x0

    .line 174
    .local v0, "numRead":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-boolean v2, p0, Lcom/jsyn/io/AudioFifo;->mOpen:Z

    if-eqz v2, :cond_3

    if-ge v1, p3, :cond_3

    .line 175
    invoke-virtual {p0}, Lcom/jsyn/io/AudioFifo;->read()D

    move-result-wide v2

    .line 176
    .local v2, "value":D
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    .line 177
    :cond_2
    add-int v4, v1, p2

    aput-wide v2, p1, v4

    .line 178
    nop

    .end local v2    # "value":D
    add-int/lit8 v0, v0, 0x1

    .line 174
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 180
    .end local v1    # "i":I
    :cond_3
    :goto_1
    return v0
.end method

.method public setReadWaitEnabled(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 203
    iput-boolean p1, p0, Lcom/jsyn/io/AudioFifo;->readWaitEnabled:Z

    .line 205
    return-void
.end method

.method public setWriteWaitEnabled(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 197
    iput-boolean p1, p0, Lcom/jsyn/io/AudioFifo;->writeWaitEnabled:Z

    .line 199
    return-void
.end method

.method public size()I
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->buffer:[D

    array-length v0, v0

    return v0
.end method

.method public write(D)V
    .locals 2
    .param p1, "value"    # D

    .line 124
    iget-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->writeWaitEnabled:Z

    if-eqz v0, :cond_2

    .line 125
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 127
    :goto_0
    :try_start_0
    iget-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->mOpen:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/jsyn/io/AudioFifo;->available()I

    move-result v0

    iget-object v1, p0, Lcom/jsyn/io/AudioFifo;->buffer:[D

    array-length v1, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v1, :cond_0

    .line 130
    :try_start_1
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->notFull:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Condition;->await()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 133
    goto :goto_0

    .line 131
    :catch_0
    move-exception v0

    .line 139
    .local v0, "e":Ljava/lang/InterruptedException;
    iget-object v1, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 132
    return-void

    .line 135
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_0
    :try_start_2
    iget-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->mOpen:Z

    if-eqz v0, :cond_1

    .line 136
    invoke-direct {p0, p1, p2}, Lcom/jsyn/io/AudioFifo;->writeOneInternal(D)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 139
    :cond_1
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 140
    goto :goto_1

    .line 139
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 140
    throw v0

    .line 143
    :cond_2
    invoke-virtual {p0}, Lcom/jsyn/io/AudioFifo;->available()I

    move-result v0

    iget-object v1, p0, Lcom/jsyn/io/AudioFifo;->buffer:[D

    array-length v1, v1

    if-eq v0, v1, :cond_3

    .line 144
    invoke-direct {p0, p1, p2}, Lcom/jsyn/io/AudioFifo;->writeOneInternal(D)V

    .line 148
    :cond_3
    :goto_1
    iget-boolean v0, p0, Lcom/jsyn/io/AudioFifo;->readWaitEnabled:Z

    if-eqz v0, :cond_4

    .line 149
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 150
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->notEmpty:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Condition;->signal()V

    .line 151
    iget-object v0, p0, Lcom/jsyn/io/AudioFifo;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 153
    :cond_4
    return-void
.end method

.method public write([D)V
    .locals 2
    .param p1, "buffer"    # [D

    .line 185
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jsyn/io/AudioFifo;->write([DII)V

    .line 186
    return-void
.end method

.method public write([DII)V
    .locals 3
    .param p1, "buffer"    # [D
    .param p2, "start"    # I
    .param p3, "count"    # I

    .line 190
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_0

    .line 191
    add-int v1, v0, p2

    aget-wide v1, p1, v1

    invoke-virtual {p0, v1, v2}, Lcom/jsyn/io/AudioFifo;->write(D)V

    .line 190
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 193
    .end local v0    # "i":I
    :cond_0
    return-void
.end method
