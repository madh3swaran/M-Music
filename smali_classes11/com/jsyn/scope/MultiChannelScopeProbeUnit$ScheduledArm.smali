.class Lcom/jsyn/scope/MultiChannelScopeProbeUnit$ScheduledArm;
.super Ljava/lang/Object;
.source "MultiChannelScopeProbeUnit.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/scope/MultiChannelScopeProbeUnit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ScheduledArm"
.end annotation


# instance fields
.field private callback:Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;


# direct methods
.method constructor <init>(Lcom/jsyn/scope/MultiChannelScopeProbeUnit;Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/scope/MultiChannelScopeProbeUnit;
    .param p2, "callback"    # Ljava/lang/Runnable;

    .line 148
    iput-object p1, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$ScheduledArm;->this$0:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    iput-object p2, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$ScheduledArm;->callback:Ljava/lang/Runnable;

    .line 150
    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$ScheduledArm;->this$0:Lcom/jsyn/scope/MultiChannelScopeProbeUnit;

    iget-object v1, p0, Lcom/jsyn/scope/MultiChannelScopeProbeUnit$ScheduledArm;->callback:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Lcom/jsyn/scope/MultiChannelScopeProbeUnit;->access$000(Lcom/jsyn/scope/MultiChannelScopeProbeUnit;Ljava/lang/Runnable;)V

    .line 155
    return-void
.end method
