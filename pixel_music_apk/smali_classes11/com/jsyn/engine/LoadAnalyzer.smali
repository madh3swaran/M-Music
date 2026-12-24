.class public Lcom/jsyn/engine/LoadAnalyzer;
.super Ljava/lang/Object;
.source "LoadAnalyzer.java"


# instance fields
.field private averageOnTime:D

.field private averageTotalTime:D

.field private previousStopTime:J

.field private startTime:J

.field private stopTime:J


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/engine/LoadAnalyzer;->stopTime:J

    .line 29
    return-void
.end method


# virtual methods
.method public getAverageLoad()D
    .locals 4

    .line 55
    iget-wide v0, p0, Lcom/jsyn/engine/LoadAnalyzer;->averageTotalTime:D

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    .line 56
    iget-wide v0, p0, Lcom/jsyn/engine/LoadAnalyzer;->averageOnTime:D

    iget-wide v2, p0, Lcom/jsyn/engine/LoadAnalyzer;->averageTotalTime:D

    div-double/2addr v0, v2

    return-wide v0

    .line 58
    :cond_0
    return-wide v2
.end method

.method public start()V
    .locals 2

    .line 50
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/engine/LoadAnalyzer;->startTime:J

    .line 51
    return-void
.end method

.method public stop()V
    .locals 12

    .line 36
    iget-wide v0, p0, Lcom/jsyn/engine/LoadAnalyzer;->stopTime:J

    iput-wide v0, p0, Lcom/jsyn/engine/LoadAnalyzer;->previousStopTime:J

    .line 37
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/engine/LoadAnalyzer;->stopTime:J

    .line 38
    iget-wide v0, p0, Lcom/jsyn/engine/LoadAnalyzer;->stopTime:J

    iget-wide v2, p0, Lcom/jsyn/engine/LoadAnalyzer;->startTime:J

    sub-long/2addr v0, v2

    .line 39
    .local v0, "onTime":J
    iget-wide v2, p0, Lcom/jsyn/engine/LoadAnalyzer;->stopTime:J

    iget-wide v4, p0, Lcom/jsyn/engine/LoadAnalyzer;->previousStopTime:J

    sub-long/2addr v2, v4

    .line 40
    .local v2, "totalTime":J
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_0

    .line 42
    const-wide v4, 0x3f847ae147ae147bL    # 0.01

    .line 43
    .local v4, "rate":D
    iget-wide v6, p0, Lcom/jsyn/engine/LoadAnalyzer;->averageOnTime:D

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double v10, v8, v4

    mul-double/2addr v6, v10

    long-to-double v10, v0

    mul-double/2addr v10, v4

    add-double/2addr v6, v10

    iput-wide v6, p0, Lcom/jsyn/engine/LoadAnalyzer;->averageOnTime:D

    .line 44
    iget-wide v6, p0, Lcom/jsyn/engine/LoadAnalyzer;->averageTotalTime:D

    sub-double/2addr v8, v4

    mul-double/2addr v6, v8

    long-to-double v8, v2

    mul-double/2addr v8, v4

    add-double/2addr v6, v8

    iput-wide v6, p0, Lcom/jsyn/engine/LoadAnalyzer;->averageTotalTime:D

    .line 46
    .end local v4    # "rate":D
    :cond_0
    return-void
.end method
