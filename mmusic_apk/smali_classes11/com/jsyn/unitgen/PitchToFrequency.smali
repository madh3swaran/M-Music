.class public Lcom/jsyn/unitgen/PitchToFrequency;
.super Lcom/jsyn/unitgen/PowerOfTwo;
.source "PitchToFrequency.java"


# direct methods
.method public constructor <init>()V
    .locals 7

    .line 7
    invoke-direct {p0}, Lcom/jsyn/unitgen/PowerOfTwo;-><init>()V

    .line 8
    iget-object v0, p0, Lcom/jsyn/unitgen/PitchToFrequency;->input:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v3, 0x404e000000000000L    # 60.0

    const-wide v5, 0x405fc00000000000L    # 127.0

    const-wide/16 v1, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 9
    return-void
.end method


# virtual methods
.method public adjustInput(D)D
    .locals 4
    .param p1, "in"    # D

    .line 16
    const-wide v0, 0x4051400000000000L    # 69.0

    sub-double v0, p1, v0

    const-wide v2, 0x3fb5555555555555L    # 0.08333333333333333

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method public adjustOutput(D)D
    .locals 2
    .param p1, "out"    # D

    .line 24
    invoke-static {}, Lcom/softsynth/math/AudioMath;->getConcertAFrequency()D

    move-result-wide v0

    mul-double/2addr v0, p1

    return-wide v0
.end method
