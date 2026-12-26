.class public Lcom/jsyn/data/DoubleTable;
.super Ljava/lang/Object;
.source "DoubleTable.java"

# interfaces
.implements Lcom/jsyn/data/Function;


# instance fields
.field private table:[D


# direct methods
.method public constructor <init>(I)V
    .locals 0
    .param p1, "numFrames"    # I

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    invoke-virtual {p0, p1}, Lcom/jsyn/data/DoubleTable;->allocate(I)V

    .line 32
    return-void
.end method

.method public constructor <init>(Lcom/jsyn/data/ShortSample;)V
    .locals 5
    .param p1, "shortSample"    # Lcom/jsyn/data/ShortSample;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    invoke-virtual {p1}, Lcom/jsyn/data/ShortSample;->getChannelsPerFrame()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 43
    const/16 v0, 0x100

    new-array v0, v0, [S

    .line 44
    .local v0, "buffer":[S
    invoke-virtual {p1}, Lcom/jsyn/data/ShortSample;->getNumFrames()I

    move-result v1

    .line 45
    .local v1, "framesLeft":I
    invoke-virtual {p0, v1}, Lcom/jsyn/data/DoubleTable;->allocate(I)V

    .line 46
    const/4 v2, 0x0

    .line 47
    .local v2, "cursor":I
    :goto_0
    if-lez v1, :cond_1

    .line 48
    move v3, v1

    .line 49
    .local v3, "numTransfer":I
    array-length v4, v0

    if-le v3, v4, :cond_0

    .line 50
    array-length v3, v0

    .line 52
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {p1, v2, v0, v4, v3}, Lcom/jsyn/data/ShortSample;->read(I[SII)V

    .line 53
    invoke-virtual {p0, v2, v0, v4, v3}, Lcom/jsyn/data/DoubleTable;->write(I[SII)V

    .line 54
    add-int/2addr v2, v3

    .line 55
    sub-int/2addr v1, v3

    .line 56
    .end local v3    # "numTransfer":I
    goto :goto_0

    .line 57
    :cond_1
    return-void

    .line 41
    .end local v0    # "buffer":[S
    .end local v1    # "framesLeft":I
    .end local v2    # "cursor":I
    :cond_2
    new-instance v0, Lcom/jsyn/exceptions/ChannelMismatchException;

    const-string v1, "DoubleTable can only be built from mono samples."

    invoke-direct {v0, v1}, Lcom/jsyn/exceptions/ChannelMismatchException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor <init>([D)V
    .locals 1
    .param p1, "data"    # [D

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    array-length v0, p1

    invoke-virtual {p0, v0}, Lcom/jsyn/data/DoubleTable;->allocate(I)V

    .line 36
    invoke-virtual {p0, p1}, Lcom/jsyn/data/DoubleTable;->write([D)V

    .line 37
    return-void
.end method


# virtual methods
.method public allocate(I)V
    .locals 1
    .param p1, "numFrames"    # I

    .line 60
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/data/DoubleTable;->table:[D

    .line 61
    return-void
.end method

.method public evaluate(D)D
    .locals 12
    .param p1, "input"    # D

    .line 93
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_0

    .line 94
    iget-object v0, p0, Lcom/jsyn/data/DoubleTable;->table:[D

    const/4 v1, 0x0

    aget-wide v1, v0, v1

    .local v1, "interp":D
    goto :goto_0

    .line 95
    .end local v1    # "interp":D
    :cond_0
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpg-double v2, p1, v2

    if-gez v2, :cond_1

    .line 96
    iget-object v2, p0, Lcom/jsyn/data/DoubleTable;->table:[D

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    int-to-double v2, v2

    sub-double v0, p1, v0

    mul-double/2addr v2, v0

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v0

    .line 98
    .local v2, "fractionalIndex":D
    double-to-int v0, v2

    .line 99
    .local v0, "index":I
    int-to-double v4, v0

    sub-double v4, v2, v4

    .line 101
    .local v4, "fraction":D
    iget-object v1, p0, Lcom/jsyn/data/DoubleTable;->table:[D

    aget-wide v6, v1, v0

    .line 102
    .local v6, "s1":D
    iget-object v1, p0, Lcom/jsyn/data/DoubleTable;->table:[D

    add-int/lit8 v8, v0, 0x1

    aget-wide v8, v1, v8

    .line 103
    .local v8, "s2":D
    sub-double v10, v8, v6

    mul-double/2addr v10, v4

    add-double v1, v10, v6

    .line 104
    .end local v0    # "index":I
    .end local v2    # "fractionalIndex":D
    .end local v4    # "fraction":D
    .end local v6    # "s1":D
    .end local v8    # "s2":D
    .restart local v1    # "interp":D
    goto :goto_0

    .line 105
    .end local v1    # "interp":D
    :cond_1
    iget-object v0, p0, Lcom/jsyn/data/DoubleTable;->table:[D

    iget-object v1, p0, Lcom/jsyn/data/DoubleTable;->table:[D

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget-wide v1, v0, v1

    .line 107
    .restart local v1    # "interp":D
    :goto_0
    return-wide v1
.end method

.method public length()I
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/jsyn/data/DoubleTable;->table:[D

    array-length v0, v0

    return v0
.end method

.method public write(I[DII)V
    .locals 5
    .param p1, "startFrame"    # I
    .param p2, "data"    # [D
    .param p3, "startIndex"    # I
    .param p4, "numFrames"    # I

    .line 78
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p4, :cond_0

    .line 79
    iget-object v1, p0, Lcom/jsyn/data/DoubleTable;->table:[D

    add-int v2, p1, v0

    add-int v3, p3, v0

    aget-wide v3, p2, v3

    aput-wide v3, v1, v2

    .line 78
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 81
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public write(I[SII)V
    .locals 7
    .param p1, "startFrame"    # I
    .param p2, "data"    # [S
    .param p3, "startIndex"    # I
    .param p4, "numFrames"    # I

    .line 72
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p4, :cond_0

    .line 73
    iget-object v1, p0, Lcom/jsyn/data/DoubleTable;->table:[D

    add-int v2, p1, v0

    add-int v3, p3, v0

    aget-short v3, p2, v3

    int-to-double v3, v3

    const-wide/high16 v5, 0x3f00000000000000L    # 3.0517578125E-5

    mul-double/2addr v3, v5

    aput-wide v3, v1, v2

    .line 72
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 75
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public write([D)V
    .locals 2
    .param p1, "data"    # [D

    .line 68
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, v0, p1, v0, v1}, Lcom/jsyn/data/DoubleTable;->write(I[DII)V

    .line 69
    return-void
.end method
