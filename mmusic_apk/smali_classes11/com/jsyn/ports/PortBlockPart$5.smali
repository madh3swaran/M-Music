.class Lcom/jsyn/ports/PortBlockPart$5;
.super Ljava/lang/Object;
.source "PortBlockPart.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/ports/PortBlockPart;->disconnectAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/ports/PortBlockPart;


# direct methods
.method constructor <init>(Lcom/jsyn/ports/PortBlockPart;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/ports/PortBlockPart;

    .line 157
    iput-object p1, p0, Lcom/jsyn/ports/PortBlockPart$5;->this$0:Lcom/jsyn/ports/PortBlockPart;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart$5;->this$0:Lcom/jsyn/ports/PortBlockPart;

    invoke-static {v0}, Lcom/jsyn/ports/PortBlockPart;->access$200(Lcom/jsyn/ports/PortBlockPart;)V

    .line 161
    return-void
.end method
