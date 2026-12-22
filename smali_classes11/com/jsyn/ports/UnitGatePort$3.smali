.class Lcom/jsyn/ports/UnitGatePort$3;
.super Ljava/lang/Object;
.source "UnitGatePort.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/ports/UnitGatePort;->trigger()V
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

    .line 81
    iput-object p1, p0, Lcom/jsyn/ports/UnitGatePort$3;->this$0:Lcom/jsyn/ports/UnitGatePort;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/jsyn/ports/UnitGatePort$3;->this$0:Lcom/jsyn/ports/UnitGatePort;

    invoke-static {v0}, Lcom/jsyn/ports/UnitGatePort;->access$100(Lcom/jsyn/ports/UnitGatePort;)V

    .line 85
    return-void
.end method
