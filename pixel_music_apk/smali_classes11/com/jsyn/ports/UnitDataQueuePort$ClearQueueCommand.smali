.class Lcom/jsyn/ports/UnitDataQueuePort$ClearQueueCommand;
.super Ljava/lang/Object;
.source "UnitDataQueuePort.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/ports/UnitDataQueuePort;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ClearQueueCommand"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/ports/UnitDataQueuePort;


# direct methods
.method constructor <init>(Lcom/jsyn/ports/UnitDataQueuePort;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/ports/UnitDataQueuePort;

    .line 255
    iput-object p1, p0, Lcom/jsyn/ports/UnitDataQueuePort$ClearQueueCommand;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/jsyn/ports/UnitDataQueuePort$ClearQueueCommand;->this$0:Lcom/jsyn/ports/UnitDataQueuePort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitDataQueuePort;->clearQueue()V

    .line 259
    return-void
.end method
