.class public Lcom/softsynth/shared/time/TimeStamp;
.super Ljava/lang/Object;
.source "TimeStamp.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/softsynth/shared/time/TimeStamp;",
        ">;"
    }
.end annotation


# instance fields
.field private final time:D


# direct methods
.method public constructor <init>(D)V
    .locals 0
    .param p1, "time"    # D

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-wide p1, p0, Lcom/softsynth/shared/time/TimeStamp;->time:D

    .line 27
    return-void
.end method


# virtual methods
.method public compareTo(Lcom/softsynth/shared/time/TimeStamp;)I
    .locals 4
    .param p1, "t2"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 38
    iget-wide v0, p0, Lcom/softsynth/shared/time/TimeStamp;->time:D

    iget-wide v2, p1, Lcom/softsynth/shared/time/TimeStamp;->time:D

    cmpg-double v0, v0, v2

    if-gez v0, :cond_0

    .line 39
    const/4 v0, -0x1

    return v0

    .line 40
    :cond_0
    iget-wide v0, p0, Lcom/softsynth/shared/time/TimeStamp;->time:D

    iget-wide v2, p1, Lcom/softsynth/shared/time/TimeStamp;->time:D

    cmpl-double v0, v0, v2

    if-nez v0, :cond_1

    .line 41
    const/4 v0, 0x0

    return v0

    .line 43
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 22
    check-cast p1, Lcom/softsynth/shared/time/TimeStamp;

    invoke-virtual {p0, p1}, Lcom/softsynth/shared/time/TimeStamp;->compareTo(Lcom/softsynth/shared/time/TimeStamp;)I

    move-result p1

    return p1
.end method

.method public getTime()D
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/softsynth/shared/time/TimeStamp;->time:D

    return-wide v0
.end method

.method public makeRelative(D)Lcom/softsynth/shared/time/TimeStamp;
    .locals 3
    .param p1, "delta"    # D

    .line 53
    new-instance v0, Lcom/softsynth/shared/time/TimeStamp;

    iget-wide v1, p0, Lcom/softsynth/shared/time/TimeStamp;->time:D

    add-double/2addr v1, p1

    invoke-direct {v0, v1, v2}, Lcom/softsynth/shared/time/TimeStamp;-><init>(D)V

    return-object v0
.end method
