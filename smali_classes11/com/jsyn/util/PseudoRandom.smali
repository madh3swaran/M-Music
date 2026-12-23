.class public Lcom/jsyn/util/PseudoRandom;
.super Ljava/lang/Object;
.source "PseudoRandom.java"


# static fields
.field private static final INT_TO_DOUBLE:D = 4.6566128730773926E-10


# instance fields
.field private seed:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/jsyn/util/PseudoRandom;-><init>(I)V

    .line 41
    return-void
.end method

.method public constructor <init>(I)V
    .locals 2
    .param p1, "seed"    # I

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const-wide/32 v0, 0x5f42a96

    iput-wide v0, p0, Lcom/jsyn/util/PseudoRandom;->seed:J

    .line 47
    invoke-virtual {p0, p1}, Lcom/jsyn/util/PseudoRandom;->setSeed(I)V

    .line 48
    return-void
.end method


# virtual methods
.method public choose(I)I
    .locals 6
    .param p1, "range"    # I

    .line 85
    invoke-virtual {p0}, Lcom/jsyn/util/PseudoRandom;->nextRandomInteger()I

    move-result v0

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    .line 86
    .local v0, "positiveInt":J
    int-to-long v2, p1

    mul-long/2addr v2, v0

    .line 87
    .local v2, "temp":J
    const/16 v4, 0x1f

    shr-long v4, v2, v4

    long-to-int v4, v4

    return v4
.end method

.method public getSeed()I
    .locals 2

    .line 55
    iget-wide v0, p0, Lcom/jsyn/util/PseudoRandom;->seed:J

    long-to-int v0, v0

    return v0
.end method

.method public nextRandomDouble()D
    .locals 4

    .line 74
    invoke-virtual {p0}, Lcom/jsyn/util/PseudoRandom;->nextRandomInteger()I

    move-result v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x3e00000000000000L    # 4.6566128730773926E-10

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method public nextRandomInteger()I
    .locals 4

    .line 80
    iget-wide v0, p0, Lcom/jsyn/util/PseudoRandom;->seed:J

    const-wide v2, 0x5851f42d4c957f2dL    # 2.8296655102636685E117

    mul-long/2addr v0, v2

    const-wide v2, 0x14057b7ef767814fL    # 3.190626645921225E-212

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/util/PseudoRandom;->seed:J

    .line 81
    iget-wide v0, p0, Lcom/jsyn/util/PseudoRandom;->seed:J

    const/16 v2, 0x20

    shr-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public random()D
    .locals 5

    .line 64
    invoke-virtual {p0}, Lcom/jsyn/util/PseudoRandom;->nextRandomInteger()I

    move-result v0

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    .line 65
    .local v0, "positiveInt":I
    int-to-double v1, v0

    const-wide/high16 v3, 0x3e00000000000000L    # 4.6566128730773926E-10

    mul-double/2addr v1, v3

    return-wide v1
.end method

.method public setSeed(I)V
    .locals 2
    .param p1, "seed"    # I

    .line 51
    int-to-long v0, p1

    iput-wide v0, p0, Lcom/jsyn/util/PseudoRandom;->seed:J

    .line 52
    return-void
.end method
