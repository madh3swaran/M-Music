.class Lcom/jsyn/ports/UnitVariablePort$1;
.super Ljava/lang/Object;
.source "UnitVariablePort.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/ports/UnitVariablePort;->set(IDLcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/ports/UnitVariablePort;

.field final synthetic val$value:D


# direct methods
.method constructor <init>(Lcom/jsyn/ports/UnitVariablePort;D)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/ports/UnitVariablePort;

    .line 57
    iput-object p1, p0, Lcom/jsyn/ports/UnitVariablePort$1;->this$0:Lcom/jsyn/ports/UnitVariablePort;

    iput-wide p2, p0, Lcom/jsyn/ports/UnitVariablePort$1;->val$value:D

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 60
    iget-object v0, p0, Lcom/jsyn/ports/UnitVariablePort$1;->this$0:Lcom/jsyn/ports/UnitVariablePort;

    iget-wide v1, p0, Lcom/jsyn/ports/UnitVariablePort$1;->val$value:D

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/ports/UnitVariablePort;->set(D)V

    .line 61
    return-void
.end method
