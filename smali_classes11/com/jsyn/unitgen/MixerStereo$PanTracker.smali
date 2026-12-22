.class Lcom/jsyn/unitgen/MixerStereo$PanTracker;
.super Ljava/lang/Object;
.source "MixerStereo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/unitgen/MixerStereo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PanTracker"
.end annotation


# instance fields
.field leftGain:D

.field previousPan:D

.field rightGain:D


# direct methods
.method constructor <init>()V
    .locals 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const-wide v0, 0x7fefffffffffffffL    # Double.MAX_VALUE

    iput-wide v0, p0, Lcom/jsyn/unitgen/MixerStereo$PanTracker;->previousPan:D

    return-void
.end method


# virtual methods
.method public update(D)V
    .locals 4
    .param p1, "pan"    # D

    .line 44
    iget-wide v0, p0, Lcom/jsyn/unitgen/MixerStereo$PanTracker;->previousPan:D

    cmpl-double v0, p1, v0

    if-eqz v0, :cond_0

    .line 47
    const-wide/high16 v0, 0x3fd0000000000000L    # 0.25

    mul-double v2, p1, v0

    add-double/2addr v2, v0

    .line 48
    .local v2, "phase":D
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Lcom/jsyn/unitgen/SineOscillator;->fastSin(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/unitgen/MixerStereo$PanTracker;->leftGain:D

    .line 49
    invoke-static {v2, v3}, Lcom/jsyn/unitgen/SineOscillator;->fastSin(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jsyn/unitgen/MixerStereo$PanTracker;->rightGain:D

    .line 50
    iput-wide p1, p0, Lcom/jsyn/unitgen/MixerStereo$PanTracker;->previousPan:D

    .line 52
    .end local v2    # "phase":D
    :cond_0
    return-void
.end method
