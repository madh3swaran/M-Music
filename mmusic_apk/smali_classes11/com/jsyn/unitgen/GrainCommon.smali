.class public Lcom/jsyn/unitgen/GrainCommon;
.super Ljava/lang/Object;
.source "GrainCommon.java"


# instance fields
.field protected frameRate:D


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFrameRate()D
    .locals 2

    .line 23
    iget-wide v0, p0, Lcom/jsyn/unitgen/GrainCommon;->frameRate:D

    return-wide v0
.end method

.method public reset()V
    .locals 0

    .line 31
    return-void
.end method

.method public setFrameRate(D)V
    .locals 0
    .param p1, "frameRate"    # D

    .line 27
    iput-wide p1, p0, Lcom/jsyn/unitgen/GrainCommon;->frameRate:D

    .line 28
    return-void
.end method
