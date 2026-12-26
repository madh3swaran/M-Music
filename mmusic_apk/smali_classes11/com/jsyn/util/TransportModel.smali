.class public Lcom/jsyn/util/TransportModel;
.super Ljava/lang/Object;
.source "TransportModel.java"


# static fields
.field public static final STATE_PAUSED:I = 0x1

.field public static final STATE_RUNNING:I = 0x2

.field public static final STATE_STOPPED:I


# instance fields
.field private listeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/jsyn/util/TransportListener;",
            ">;"
        }
    .end annotation
.end field

.field private position:J

.field private state:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/util/TransportModel;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 27
    const/4 v0, 0x0

    iput v0, p0, Lcom/jsyn/util/TransportModel;->state:I

    return-void
.end method


# virtual methods
.method public addTransportListener(Lcom/jsyn/util/TransportListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/jsyn/util/TransportListener;

    .line 31
    iget-object v0, p0, Lcom/jsyn/util/TransportModel;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 32
    return-void
.end method

.method public firePositionChanged(J)V
    .locals 2
    .param p1, "newPosition"    # J

    .line 63
    iget-object v0, p0, Lcom/jsyn/util/TransportModel;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/util/TransportListener;

    .line 64
    .local v1, "listener":Lcom/jsyn/util/TransportListener;
    invoke-interface {v1, p0, p1, p2}, Lcom/jsyn/util/TransportListener;->positionChanged(Lcom/jsyn/util/TransportModel;J)V

    .line 65
    .end local v1    # "listener":Lcom/jsyn/util/TransportListener;
    goto :goto_0

    .line 66
    :cond_0
    return-void
.end method

.method public fireStateChanged(I)V
    .locals 2
    .param p1, "newState"    # I

    .line 57
    iget-object v0, p0, Lcom/jsyn/util/TransportModel;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/util/TransportListener;

    .line 58
    .local v1, "listener":Lcom/jsyn/util/TransportListener;
    invoke-interface {v1, p0, p1}, Lcom/jsyn/util/TransportListener;->stateChanged(Lcom/jsyn/util/TransportModel;I)V

    .line 59
    .end local v1    # "listener":Lcom/jsyn/util/TransportListener;
    goto :goto_0

    .line 60
    :cond_0
    return-void
.end method

.method public getPosition()J
    .locals 2

    .line 53
    iget-wide v0, p0, Lcom/jsyn/util/TransportModel;->position:J

    return-wide v0
.end method

.method public getState()I
    .locals 1

    .line 44
    iget v0, p0, Lcom/jsyn/util/TransportModel;->state:I

    return v0
.end method

.method public removeTransportListener(Lcom/jsyn/util/TransportListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/jsyn/util/TransportListener;

    .line 35
    iget-object v0, p0, Lcom/jsyn/util/TransportModel;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 36
    return-void
.end method

.method public setPosition(J)V
    .locals 0
    .param p1, "newPosition"    # J

    .line 48
    iput-wide p1, p0, Lcom/jsyn/util/TransportModel;->position:J

    .line 49
    invoke-virtual {p0, p1, p2}, Lcom/jsyn/util/TransportModel;->firePositionChanged(J)V

    .line 50
    return-void
.end method

.method public setState(I)V
    .locals 0
    .param p1, "newState"    # I

    .line 39
    iput p1, p0, Lcom/jsyn/util/TransportModel;->state:I

    .line 40
    invoke-virtual {p0, p1}, Lcom/jsyn/util/TransportModel;->fireStateChanged(I)V

    .line 41
    return-void
.end method
