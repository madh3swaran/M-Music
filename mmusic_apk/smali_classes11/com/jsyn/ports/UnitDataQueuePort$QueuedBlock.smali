.class Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;
.super Lcom/jsyn/ports/QueueDataCommand;
.source "UnitDataQueuePort.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/ports/UnitDataQueuePort;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "QueuedBlock"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/ports/UnitDataQueuePort;


# direct methods
.method public constructor <init>(Lcom/jsyn/ports/UnitDataQueuePort;Lcom/jsyn/data/SequentialData;II)V
    .locals 0
    .param p2, "queueableData"    # Lcom/jsyn/data/SequentialData;
    .param p3, "startFrame"    # I
    .param p4, "numFrames"    # I

    .line 52
    iput-object p1, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    .line 53
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/jsyn/ports/QueueDataCommand;-><init>(Lcom/jsyn/ports/UnitDataQueuePort;Lcom/jsyn/data/SequentialData;II)V

    .line 54
    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 58
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-static {v0}, Lcom/jsyn/ports/UnitDataQueuePort;->access$000(Lcom/jsyn/ports/UnitDataQueuePort;)Ljava/util/LinkedList;

    move-result-object v0

    monitor-enter v0

    .line 60
    :try_start_0
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-static {v1}, Lcom/jsyn/ports/UnitDataQueuePort;->access$000(Lcom/jsyn/ports/UnitDataQueuePort;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 61
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-static {v1}, Lcom/jsyn/ports/UnitDataQueuePort;->access$000(Lcom/jsyn/ports/UnitDataQueuePort;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/ports/QueueDataEvent;

    .line 62
    .local v1, "lastBlock":Lcom/jsyn/ports/QueueDataEvent;
    invoke-virtual {v1}, Lcom/jsyn/ports/QueueDataEvent;->isSkipIfOthers()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 63
    iget-object v2, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-static {v2}, Lcom/jsyn/ports/UnitDataQueuePort;->access$000(Lcom/jsyn/ports/UnitDataQueuePort;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    .line 69
    .end local v1    # "lastBlock":Lcom/jsyn/ports/QueueDataEvent;
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->getCrossFadeIn()I

    move-result v1

    if-lez v1, :cond_2

    .line 70
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->isImmediate()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 72
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-static {v1}, Lcom/jsyn/ports/UnitDataQueuePort;->access$100(Lcom/jsyn/ports/UnitDataQueuePort;)Lcom/jsyn/ports/QueueDataCommand;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 73
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    iget-object v2, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-static {v2}, Lcom/jsyn/ports/UnitDataQueuePort;->access$100(Lcom/jsyn/ports/UnitDataQueuePort;)Lcom/jsyn/ports/QueueDataCommand;

    move-result-object v2

    iget-object v3, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-static {v3}, Lcom/jsyn/ports/UnitDataQueuePort;->access$200(Lcom/jsyn/ports/UnitDataQueuePort;)I

    move-result v3

    invoke-virtual {v1, v2, v3, p0}, Lcom/jsyn/ports/UnitDataQueuePort;->setupCrossFade(Lcom/jsyn/ports/QueueDataCommand;ILcom/jsyn/ports/QueueDataCommand;)V

    goto :goto_0

    .line 77
    :cond_1
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitDataQueuePort;->getEndBlock()Lcom/jsyn/ports/QueueDataCommand;

    move-result-object v1

    .line 78
    .local v1, "endBlock":Lcom/jsyn/ports/QueueDataCommand;
    if-eqz v1, :cond_2

    .line 79
    iget-object v2, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    .line 80
    invoke-virtual {v1}, Lcom/jsyn/ports/QueueDataCommand;->getStartFrame()I

    move-result v3

    invoke-virtual {v1}, Lcom/jsyn/ports/QueueDataCommand;->getNumFrames()I

    move-result v4

    add-int/2addr v3, v4

    .line 79
    invoke-virtual {v2, v1, v3, p0}, Lcom/jsyn/ports/UnitDataQueuePort;->setupCrossFade(Lcom/jsyn/ports/QueueDataCommand;ILcom/jsyn/ports/QueueDataCommand;)V

    .line 85
    .end local v1    # "endBlock":Lcom/jsyn/ports/QueueDataCommand;
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->isImmediate()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 86
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitDataQueuePort;->clearQueue()V

    .line 89
    :cond_3
    iget-object v1, p0, Lcom/jsyn/ports/UnitDataQueuePort$QueuedBlock;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-static {v1}, Lcom/jsyn/ports/UnitDataQueuePort;->access$000(Lcom/jsyn/ports/UnitDataQueuePort;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 90
    monitor-exit v0

    .line 91
    return-void

    .line 90
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
