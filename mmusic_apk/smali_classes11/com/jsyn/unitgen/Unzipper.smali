.class public Lcom/jsyn/unitgen/Unzipper;
.super Ljava/lang/Object;
.source "Unzipper.java"


# static fields
.field private static final NUM_STEPS:I = 0x400


# instance fields
.field private counter:I

.field private current:D

.field private delta:D

.field private target:D


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public smooth(D)D
    .locals 4
    .param p1, "input"    # D

    .line 33
    iget-wide v0, p0, Lcom/jsyn/unitgen/Unzipper;->target:D

    cmpl-double v0, p1, v0

    if-eqz v0, :cond_0

    .line 34
    iput-wide p1, p0, Lcom/jsyn/unitgen/Unzipper;->target:D

    .line 35
    iget-wide v0, p0, Lcom/jsyn/unitgen/Unzipper;->target:D

    iget-wide v2, p0, Lcom/jsyn/unitgen/Unzipper;->current:D

    sub-double/2addr v0, v2

    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    div-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/Unzipper;->delta:D

    .line 36
    const/16 v0, 0x400

    iput v0, p0, Lcom/jsyn/unitgen/Unzipper;->counter:I

    .line 38
    :cond_0
    iget v0, p0, Lcom/jsyn/unitgen/Unzipper;->counter:I

    if-lez v0, :cond_2

    .line 39
    iget v0, p0, Lcom/jsyn/unitgen/Unzipper;->counter:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/jsyn/unitgen/Unzipper;->counter:I

    if-nez v0, :cond_1

    .line 40
    iget-wide v0, p0, Lcom/jsyn/unitgen/Unzipper;->target:D

    iput-wide v0, p0, Lcom/jsyn/unitgen/Unzipper;->current:D

    goto :goto_0

    .line 42
    :cond_1
    iget-wide v0, p0, Lcom/jsyn/unitgen/Unzipper;->current:D

    iget-wide v2, p0, Lcom/jsyn/unitgen/Unzipper;->delta:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jsyn/unitgen/Unzipper;->current:D

    .line 45
    :cond_2
    :goto_0
    iget-wide v0, p0, Lcom/jsyn/unitgen/Unzipper;->current:D

    return-wide v0
.end method
