.class Lcom/jsyn/unitgen/GrainFarm$GrainState;
.super Ljava/lang/Object;
.source "GrainFarm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/unitgen/GrainFarm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GrainState"
.end annotation


# static fields
.field static final STATE_GAP:I = 0x1

.field static final STATE_IDLE:I = 0x0

.field static final STATE_RUNNING:I = 0x2


# instance fields
.field countdown:I

.field private gapError:D

.field grain:Lcom/jsyn/unitgen/Grain;

.field lastDuration:D

.field state:I

.field final synthetic this$0:Lcom/jsyn/unitgen/GrainFarm;


# direct methods
.method private constructor <init>(Lcom/jsyn/unitgen/GrainFarm;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->this$0:Lcom/jsyn/unitgen/GrainFarm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    const/4 p1, 0x0

    iput p1, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->state:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/jsyn/unitgen/GrainFarm;Lcom/jsyn/unitgen/GrainFarm$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/jsyn/unitgen/GrainFarm;
    .param p2, "x1"    # Lcom/jsyn/unitgen/GrainFarm$1;

    .line 67
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/GrainFarm$GrainState;-><init>(Lcom/jsyn/unitgen/GrainFarm;)V

    return-void
.end method

.method private nextDuration(I)D
    .locals 3
    .param p1, "i"    # I

    .line 105
    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->this$0:Lcom/jsyn/unitgen/GrainFarm;

    iget-object v0, v0, Lcom/jsyn/unitgen/GrainFarm;->duration:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    aget-wide v1, v0, p1

    .line 106
    .local v1, "dur":D
    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->this$0:Lcom/jsyn/unitgen/GrainFarm;

    invoke-static {v0}, Lcom/jsyn/unitgen/GrainFarm;->access$000(Lcom/jsyn/unitgen/GrainFarm;)Lcom/jsyn/unitgen/GrainScheduler;

    move-result-object v0

    invoke-interface {v0, v1, v2}, Lcom/jsyn/unitgen/GrainScheduler;->nextDuration(D)D

    move-result-wide v0

    .line 107
    .end local v1    # "dur":D
    .local v0, "dur":D
    iput-wide v0, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->lastDuration:D

    .line 108
    return-wide v0
.end method

.method private startGap(I)V
    .locals 7
    .param p1, "i"    # I

    .line 112
    const/4 v0, 0x1

    iput v0, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->state:I

    .line 113
    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->this$0:Lcom/jsyn/unitgen/GrainFarm;

    iget-object v0, v0, Lcom/jsyn/unitgen/GrainFarm;->density:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    aget-wide v1, v0, p1

    .line 114
    .local v1, "dens":D
    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->this$0:Lcom/jsyn/unitgen/GrainFarm;

    invoke-static {v0}, Lcom/jsyn/unitgen/GrainFarm;->access$000(Lcom/jsyn/unitgen/GrainFarm;)Lcom/jsyn/unitgen/GrainScheduler;

    move-result-object v0

    iget-wide v3, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->lastDuration:D

    invoke-interface {v0, v3, v4, v1, v2}, Lcom/jsyn/unitgen/GrainScheduler;->nextGap(DD)D

    move-result-wide v3

    iget-object v0, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->this$0:Lcom/jsyn/unitgen/GrainFarm;

    invoke-virtual {v0}, Lcom/jsyn/unitgen/GrainFarm;->getFrameRate()I

    move-result v0

    int-to-double v5, v0

    mul-double/2addr v3, v5

    .line 115
    .local v3, "gap":D
    iget-wide v5, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->gapError:D

    add-double/2addr v3, v5

    .line 116
    double-to-int v0, v3

    iput v0, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->countdown:I

    .line 117
    iget v0, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->countdown:I

    int-to-double v5, v0

    sub-double v5, v3, v5

    iput-wide v5, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->gapError:D

    .line 118
    return-void
.end method


# virtual methods
.method public next(I)D
    .locals 5
    .param p1, "i"    # I

    .line 78
    const-wide/16 v0, 0x0

    .line 79
    .local v0, "output":D
    iget v2, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 80
    iget-object v2, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->grain:Lcom/jsyn/unitgen/Grain;

    invoke-virtual {v2}, Lcom/jsyn/unitgen/Grain;->hasMoreValues()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 81
    iget-object v2, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->grain:Lcom/jsyn/unitgen/Grain;

    invoke-virtual {v2}, Lcom/jsyn/unitgen/Grain;->next()D

    move-result-wide v0

    goto :goto_0

    .line 83
    :cond_0
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/GrainFarm$GrainState;->startGap(I)V

    goto :goto_0

    .line 85
    :cond_1
    iget v2, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->state:I

    const/4 v4, 0x1

    if-ne v2, v4, :cond_3

    .line 86
    iget v2, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->countdown:I

    if-lez v2, :cond_2

    .line 87
    iget v2, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->countdown:I

    sub-int/2addr v2, v4

    iput v2, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->countdown:I

    goto :goto_0

    .line 88
    :cond_2
    iget v2, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->countdown:I

    if-nez v2, :cond_4

    .line 89
    iput v3, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->state:I

    .line 90
    iget-object v2, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->grain:Lcom/jsyn/unitgen/Grain;

    invoke-virtual {v2}, Lcom/jsyn/unitgen/Grain;->reset()V

    .line 92
    iget-object v2, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->this$0:Lcom/jsyn/unitgen/GrainFarm;

    iget-object v3, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->grain:Lcom/jsyn/unitgen/Grain;

    invoke-virtual {v2, v3, p1}, Lcom/jsyn/unitgen/GrainFarm;->setupGrain(Lcom/jsyn/unitgen/Grain;I)V

    .line 94
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/GrainFarm$GrainState;->nextDuration(I)D

    move-result-wide v2

    .line 95
    .local v2, "dur":D
    iget-object v4, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->grain:Lcom/jsyn/unitgen/Grain;

    invoke-virtual {v4, v2, v3}, Lcom/jsyn/unitgen/Grain;->setDuration(D)V

    .line 96
    .end local v2    # "dur":D
    goto :goto_0

    .line 97
    :cond_3
    iget v2, p0, Lcom/jsyn/unitgen/GrainFarm$GrainState;->state:I

    if-nez v2, :cond_4

    .line 98
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/GrainFarm$GrainState;->nextDuration(I)D

    .line 99
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/GrainFarm$GrainState;->startGap(I)V

    .line 101
    :cond_4
    :goto_0
    return-wide v0
.end method
