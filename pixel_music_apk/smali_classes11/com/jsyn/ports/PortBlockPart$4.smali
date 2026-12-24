.class Lcom/jsyn/ports/PortBlockPart$4;
.super Ljava/lang/Object;
.source "PortBlockPart.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/ports/PortBlockPart;->disconnect(Lcom/jsyn/ports/PortBlockPart;Lcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/ports/PortBlockPart;

.field final synthetic val$destination:Lcom/jsyn/ports/PortBlockPart;


# direct methods
.method constructor <init>(Lcom/jsyn/ports/PortBlockPart;Lcom/jsyn/ports/PortBlockPart;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/ports/PortBlockPart;

    .line 148
    iput-object p1, p0, Lcom/jsyn/ports/PortBlockPart$4;->this$0:Lcom/jsyn/ports/PortBlockPart;

    iput-object p2, p0, Lcom/jsyn/ports/PortBlockPart$4;->val$destination:Lcom/jsyn/ports/PortBlockPart;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/jsyn/ports/PortBlockPart$4;->this$0:Lcom/jsyn/ports/PortBlockPart;

    iget-object v1, p0, Lcom/jsyn/ports/PortBlockPart$4;->val$destination:Lcom/jsyn/ports/PortBlockPart;

    invoke-static {v0, v1}, Lcom/jsyn/ports/PortBlockPart;->access$100(Lcom/jsyn/ports/PortBlockPart;Lcom/jsyn/ports/PortBlockPart;)V

    .line 152
    return-void
.end method
