.class Lcom/jsyn/engine/SynthesisEngine$1;
.super Ljava/lang/Object;
.source "SynthesisEngine.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/engine/SynthesisEngine;->startUnit(Lcom/jsyn/unitgen/UnitGenerator;Lcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/engine/SynthesisEngine;

.field final synthetic val$unit:Lcom/jsyn/unitgen/UnitGenerator;


# direct methods
.method constructor <init>(Lcom/jsyn/engine/SynthesisEngine;Lcom/jsyn/unitgen/UnitGenerator;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/engine/SynthesisEngine;

    .line 515
    iput-object p1, p0, Lcom/jsyn/engine/SynthesisEngine$1;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    iput-object p2, p0, Lcom/jsyn/engine/SynthesisEngine$1;->val$unit:Lcom/jsyn/unitgen/UnitGenerator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 518
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$1;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$1;->val$unit:Lcom/jsyn/unitgen/UnitGenerator;

    invoke-static {v0, v1}, Lcom/jsyn/engine/SynthesisEngine;->access$1000(Lcom/jsyn/engine/SynthesisEngine;Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 519
    return-void
.end method
