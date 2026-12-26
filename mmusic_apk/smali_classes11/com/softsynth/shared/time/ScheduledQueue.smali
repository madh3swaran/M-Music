.class public Lcom/softsynth/shared/time/ScheduledQueue;
.super Ljava/lang/Object;
.source "ScheduledQueue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final timeNodes:Ljava/util/SortedMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/SortedMap<",
            "Lcom/softsynth/shared/time/TimeStamp;",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    .local p0, "this":Lcom/softsynth/shared/time/ScheduledQueue;, "Lcom/softsynth/shared/time/ScheduledQueue<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    .line 32
    return-void
.end method


# virtual methods
.method public declared-synchronized add(Lcom/softsynth/shared/time/TimeStamp;Ljava/lang/Object;)V
    .locals 2
    .param p1, "time"    # Lcom/softsynth/shared/time/TimeStamp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/softsynth/shared/time/TimeStamp;",
            "TT;)V"
        }
    .end annotation

    .local p0, "this":Lcom/softsynth/shared/time/ScheduledQueue;, "Lcom/softsynth/shared/time/ScheduledQueue<TT;>;"
    .local p2, "obj":Ljava/lang/Object;, "TT;"
    monitor-enter p0

    .line 39
    :try_start_0
    iget-object v0, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v0, p1}, Ljava/util/SortedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 40
    .local v0, "timeList":Ljava/util/List;, "Ljava/util/List<TT;>;"
    if-nez v0, :cond_0

    .line 41
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    move-object v0, v1

    .line 42
    iget-object v1, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v1, p1, v0}, Ljava/util/SortedMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .end local p0    # "this":Lcom/softsynth/shared/time/ScheduledQueue;, "Lcom/softsynth/shared/time/ScheduledQueue<TT;>;"
    :cond_0
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    monitor-exit p0

    return-void

    .line 38
    .end local v0    # "timeList":Ljava/util/List;, "Ljava/util/List<TT;>;"
    .end local p1    # "time":Lcom/softsynth/shared/time/TimeStamp;
    .end local p2    # "obj":Ljava/lang/Object;, "TT;"
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized clear()V
    .locals 1

    .local p0, "this":Lcom/softsynth/shared/time/ScheduledQueue;, "Lcom/softsynth/shared/time/ScheduledQueue<TT;>;"
    monitor-enter p0

    .line 78
    :try_start_0
    iget-object v0, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v0}, Ljava/util/SortedMap;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 79
    monitor-exit p0

    return-void

    .line 77
    .end local p0    # "this":Lcom/softsynth/shared/time/ScheduledQueue;, "Lcom/softsynth/shared/time/ScheduledQueue<TT;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getNextTime()Lcom/softsynth/shared/time/TimeStamp;
    .locals 1

    .line 82
    .local p0, "this":Lcom/softsynth/shared/time/ScheduledQueue;, "Lcom/softsynth/shared/time/ScheduledQueue<TT;>;"
    iget-object v0, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v0}, Ljava/util/SortedMap;->firstKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/softsynth/shared/time/TimeStamp;

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 35
    .local p0, "this":Lcom/softsynth/shared/time/ScheduledQueue;, "Lcom/softsynth/shared/time/ScheduledQueue<TT;>;"
    iget-object v0, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v0}, Ljava/util/SortedMap;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public declared-synchronized removeNext(Lcom/softsynth/shared/time/TimeStamp;)Ljava/lang/Object;
    .locals 4
    .param p1, "time"    # Lcom/softsynth/shared/time/TimeStamp;

    .local p0, "this":Lcom/softsynth/shared/time/ScheduledQueue;, "Lcom/softsynth/shared/time/ScheduledQueue<TT;>;"
    monitor-enter p0

    .line 60
    const/4 v0, 0x0

    .line 61
    .local v0, "next":Ljava/lang/Object;
    :try_start_0
    iget-object v1, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v1}, Ljava/util/SortedMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 62
    iget-object v1, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v1}, Ljava/util/SortedMap;->firstKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/softsynth/shared/time/TimeStamp;

    .line 64
    .local v1, "lowestTime":Lcom/softsynth/shared/time/TimeStamp;
    invoke-virtual {v1, p1}, Lcom/softsynth/shared/time/TimeStamp;->compareTo(Lcom/softsynth/shared/time/TimeStamp;)I

    move-result v2

    if-gtz v2, :cond_0

    .line 65
    iget-object v2, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v2, v1}, Ljava/util/SortedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 66
    .local v2, "timeList":Ljava/util/List;, "Ljava/util/List<TT;>;"
    if-eqz v2, :cond_0

    .line 67
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    .line 68
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 69
    iget-object v3, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v3, v1}, Ljava/util/SortedMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    .end local v1    # "lowestTime":Lcom/softsynth/shared/time/TimeStamp;
    .end local v2    # "timeList":Ljava/util/List;, "Ljava/util/List<TT;>;"
    .end local p0    # "this":Lcom/softsynth/shared/time/ScheduledQueue;, "Lcom/softsynth/shared/time/ScheduledQueue<TT;>;"
    :cond_0
    monitor-exit p0

    return-object v0

    .line 59
    .end local v0    # "next":Ljava/lang/Object;
    .end local p1    # "time":Lcom/softsynth/shared/time/TimeStamp;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized removeNextList(Lcom/softsynth/shared/time/TimeStamp;)Ljava/util/List;
    .locals 3
    .param p1, "time"    # Lcom/softsynth/shared/time/TimeStamp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/softsynth/shared/time/TimeStamp;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .local p0, "this":Lcom/softsynth/shared/time/ScheduledQueue;, "Lcom/softsynth/shared/time/ScheduledQueue<TT;>;"
    monitor-enter p0

    .line 48
    const/4 v0, 0x0

    .line 49
    .local v0, "timeList":Ljava/util/List;, "Ljava/util/List<TT;>;"
    :try_start_0
    iget-object v1, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v1}, Ljava/util/SortedMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 50
    iget-object v1, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v1}, Ljava/util/SortedMap;->firstKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/softsynth/shared/time/TimeStamp;

    .line 52
    .local v1, "lowestTime":Lcom/softsynth/shared/time/TimeStamp;
    invoke-virtual {v1, p1}, Lcom/softsynth/shared/time/TimeStamp;->compareTo(Lcom/softsynth/shared/time/TimeStamp;)I

    move-result v2

    if-gtz v2, :cond_0

    .line 53
    iget-object v2, p0, Lcom/softsynth/shared/time/ScheduledQueue;->timeNodes:Ljava/util/SortedMap;

    invoke-interface {v2, v1}, Ljava/util/SortedMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v2

    .line 56
    .end local v1    # "lowestTime":Lcom/softsynth/shared/time/TimeStamp;
    .end local p0    # "this":Lcom/softsynth/shared/time/ScheduledQueue;, "Lcom/softsynth/shared/time/ScheduledQueue<TT;>;"
    :cond_0
    monitor-exit p0

    return-object v0

    .line 47
    .end local v0    # "timeList":Ljava/util/List;, "Ljava/util/List<TT;>;"
    .end local p1    # "time":Lcom/softsynth/shared/time/TimeStamp;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
