.class Lcom/jsyn/ports/UnitGatePort$2;
.super Ljava/lang/Object;
.source "UnitGatePort.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/ports/UnitGatePort;->setOn(ZLcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/ports/UnitGatePort;

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lcom/jsyn/ports/UnitGatePort;Z)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/ports/UnitGatePort;

    .line 60
    iput-object p1, p0, Lcom/jsyn/ports/UnitGatePort$2;->this$0:Lcom/jsyn/ports/UnitGatePort;

    iput-boolean p2, p0, Lcom/jsyn/ports/UnitGatePort$2;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/jsyn/ports/UnitGatePort$2;->this$0:Lcom/jsyn/ports/UnitGatePort;

    iget-boolean v1, p0, Lcom/jsyn/ports/UnitGatePort$2;->val$on:Z

    invoke-static {v0, v1}, Lcom/jsyn/ports/UnitGatePort;->access$000(Lcom/jsyn/ports/UnitGatePort;Z)V

    .line 64
    return-void
.end method
