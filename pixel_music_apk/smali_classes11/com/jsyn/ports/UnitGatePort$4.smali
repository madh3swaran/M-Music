.class Lcom/jsyn/ports/UnitGatePort$4;
.super Ljava/lang/Object;
.source "UnitGatePort.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/ports/UnitGatePort;->trigger(Lcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/ports/UnitGatePort;


# direct methods
.method constructor <init>(Lcom/jsyn/ports/UnitGatePort;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/ports/UnitGatePort;

    .line 90
    iput-object p1, p0, Lcom/jsyn/ports/UnitGatePort$4;->this$0:Lcom/jsyn/ports/UnitGatePort;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/jsyn/ports/UnitGatePort$4;->this$0:Lcom/jsyn/ports/UnitGatePort;

    invoke-static {v0}, Lcom/jsyn/ports/UnitGatePort;->access$100(Lcom/jsyn/ports/UnitGatePort;)V

    .line 94
    return-void
.end method
