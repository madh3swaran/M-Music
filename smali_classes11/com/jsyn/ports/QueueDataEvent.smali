.class public Lcom/jsyn/ports/QueueDataEvent;
.super Ljava/util/EventObject;
.source "QueueDataEvent.java"


# static fields
.field private static final serialVersionUID:J = 0x274491367891fc5L


# instance fields
.field protected autoStop:Z

.field protected crossFadeIn:I

.field protected immediate:Z

.field protected loopsLeft:I

.field protected numFrames:I

.field protected numLoops:I

.field protected sequentialData:Lcom/jsyn/data/SequentialData;

.field protected skipIfOthers:Z

.field protected startFrame:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .param p1, "arg0"    # Ljava/lang/Object;

    .line 41
    invoke-direct {p0, p1}, Ljava/util/EventObject;-><init>(Ljava/lang/Object;)V

    .line 42
    return-void
.end method


# virtual methods
.method public getCrossFadeIn()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/jsyn/ports/QueueDataEvent;->crossFadeIn:I

    return v0
.end method

.method public getLoopsLeft()I
    .locals 1

    .line 73
    iget v0, p0, Lcom/jsyn/ports/QueueDataEvent;->loopsLeft:I

    return v0
.end method

.method public getNumFrames()I
    .locals 1

    .line 65
    iget v0, p0, Lcom/jsyn/ports/QueueDataEvent;->numFrames:I

    return v0
.end method

.method public getNumLoops()I
    .locals 1

    .line 69
    iget v0, p0, Lcom/jsyn/ports/QueueDataEvent;->numLoops:I

    return v0
.end method

.method public getSequentialData()Lcom/jsyn/data/SequentialData;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/jsyn/ports/QueueDataEvent;->sequentialData:Lcom/jsyn/data/SequentialData;

    return-object v0
.end method

.method public getStartFrame()I
    .locals 1

    .line 61
    iget v0, p0, Lcom/jsyn/ports/QueueDataEvent;->startFrame:I

    return v0
.end method

.method public isAutoStop()Z
    .locals 1

    .line 77
    iget-boolean v0, p0, Lcom/jsyn/ports/QueueDataEvent;->autoStop:Z

    return v0
.end method

.method public isImmediate()Z
    .locals 1

    .line 49
    iget-boolean v0, p0, Lcom/jsyn/ports/QueueDataEvent;->immediate:Z

    return v0
.end method

.method public isSkipIfOthers()Z
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/jsyn/ports/QueueDataEvent;->skipIfOthers:Z

    return v0
.end method
