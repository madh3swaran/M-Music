.class Lcom/jsyn/ports/UnitInputPort$2;
.super Ljava/lang/Object;
.source "UnitInputPort.java"

# interfaces
.implements Lcom/softsynth/shared/time/ScheduledCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/ports/UnitInputPort;->set(IDLcom/softsynth/shared/time/TimeStamp;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/ports/UnitInputPort;

.field final synthetic val$partNum:I

.field final synthetic val$value:D


# direct methods
.method constructor <init>(Lcom/jsyn/ports/UnitInputPort;ID)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/ports/UnitInputPort;

    .line 121
    iput-object p1, p0, Lcom/jsyn/ports/UnitInputPort$2;->this$0:Lcom/jsyn/ports/UnitInputPort;

    iput p2, p0, Lcom/jsyn/ports/UnitInputPort$2;->val$partNum:I

    iput-wide p3, p0, Lcom/jsyn/ports/UnitInputPort$2;->val$value:D

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 124
    iget-object v0, p0, Lcom/jsyn/ports/UnitInputPort$2;->this$0:Lcom/jsyn/ports/UnitInputPort;

    iget v1, p0, Lcom/jsyn/ports/UnitInputPort$2;->val$partNum:I

    iget-wide v2, p0, Lcom/jsyn/ports/UnitInputPort$2;->val$value:D

    invoke-virtual {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->setValueInternal(ID)V

    .line 125
    return-void
.end method
