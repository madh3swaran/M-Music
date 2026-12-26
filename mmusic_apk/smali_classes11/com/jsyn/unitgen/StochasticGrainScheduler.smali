.class public Lcom/jsyn/unitgen/StochasticGrainScheduler;
.super Ljava/lang/Object;
.source "StochasticGrainScheduler.java"

# interfaces
.implements Lcom/jsyn/unitgen/GrainScheduler;


# instance fields
.field pseudoRandom:Lcom/jsyn/util/PseudoRandom;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lcom/jsyn/util/PseudoRandom;

    invoke-direct {v0}, Lcom/jsyn/util/PseudoRandom;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/StochasticGrainScheduler;->pseudoRandom:Lcom/jsyn/util/PseudoRandom;

    return-void
.end method


# virtual methods
.method public nextDuration(D)D
    .locals 0
    .param p1, "duration"    # D

    .line 31
    return-wide p1
.end method

.method public nextGap(DD)D
    .locals 4
    .param p1, "duration"    # D
    .param p3, "density"    # D

    .line 36
    const-wide v0, 0x3e45798ee2308c3aL    # 1.0E-8

    cmpg-double v0, p3, v0

    if-gez v0, :cond_0

    .line 37
    const-wide p3, 0x3e45798ee2308c3aL    # 1.0E-8

    .line 39
    :cond_0
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v0, p3

    mul-double/2addr v0, p1

    div-double/2addr v0, p3

    .line 40
    .local v0, "gapRange":D
    iget-object v2, p0, Lcom/jsyn/unitgen/StochasticGrainScheduler;->pseudoRandom:Lcom/jsyn/util/PseudoRandom;

    invoke-virtual {v2}, Lcom/jsyn/util/PseudoRandom;->random()D

    move-result-wide v2

    mul-double/2addr v2, v0

    return-wide v2
.end method
