.class public Lcom/jsyn/unitgen/EnvelopeDAHDSR;
.super Lcom/jsyn/unitgen/UnitGate;
.source "EnvelopeDAHDSR.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;
    }
.end annotation


# static fields
.field private static final MIN_DURATION:D = 1.0E-5


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public attack:Lcom/jsyn/ports/UnitInputPort;

.field private countdown:D

.field public decay:Lcom/jsyn/ports/UnitInputPort;

.field public delay:Lcom/jsyn/ports/UnitInputPort;

.field public hold:Lcom/jsyn/ports/UnitInputPort;

.field private increment:D

.field private level:D

.field public release:Lcom/jsyn/ports/UnitInputPort;

.field private scaler:D

.field private state:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

.field public sustain:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 15

    .line 82
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGate;-><init>()V

    .line 75
    sget-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->IDLE:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    iput-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->state:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    .line 77
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->scaler:D

    .line 83
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Delay"

    const-wide/16 v4, 0x0

    invoke-direct {v2, v3, v4, v5}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v2, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->delay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 84
    iget-object v6, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->delay:Lcom/jsyn/ports/UnitInputPort;

    const-wide/16 v9, 0x0

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    const-wide/16 v7, 0x0

    invoke-virtual/range {v6 .. v12}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 85
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Attack"

    const-wide v6, 0x3fb999999999999aL    # 0.1

    invoke-direct {v2, v3, v6, v7}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v2, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 86
    iget-object v8, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v11, 0x3fb999999999999aL    # 0.1

    const-wide/high16 v13, 0x4020000000000000L    # 8.0

    const-wide v9, 0x3f847ae147ae147bL    # 0.01

    invoke-virtual/range {v8 .. v14}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 87
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Hold"

    invoke-direct {v2, v3, v4, v5}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v2, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->hold:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 88
    iget-object v6, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->hold:Lcom/jsyn/ports/UnitInputPort;

    const-wide/16 v9, 0x0

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    const-wide/16 v7, 0x0

    invoke-virtual/range {v6 .. v12}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 89
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Decay"

    const-wide v4, 0x3fc999999999999aL    # 0.2

    invoke-direct {v2, v3, v4, v5}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v2, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 90
    iget-object v6, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v9, 0x3fc999999999999aL    # 0.2

    const-wide/high16 v11, 0x4020000000000000L    # 8.0

    const-wide v7, 0x3f847ae147ae147bL    # 0.01

    invoke-virtual/range {v6 .. v12}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 91
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Sustain"

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    invoke-direct {v2, v3, v4, v5}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v2, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 92
    iget-object v6, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    const-wide/16 v7, 0x0

    invoke-virtual/range {v6 .. v12}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 93
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Release"

    const-wide v4, 0x3fd3333333333333L    # 0.3

    invoke-direct {v2, v3, v4, v5}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v2, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 94
    iget-object v6, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    const-wide v9, 0x3fd3333333333333L    # 0.3

    const-wide/high16 v11, 0x4020000000000000L    # 8.0

    const-wide v7, 0x3f847ae147ae147bL    # 0.01

    invoke-virtual/range {v6 .. v12}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 95
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Amplitude"

    invoke-direct {v2, v3, v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v2, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 96
    return-void
.end method

.method private startAttack(I)V
    .locals 5
    .param p1, "i"    # I

    .line 236
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 237
    .local v0, "attacks":[D
    aget-wide v1, v0, p1

    .line 238
    .local v1, "duration":D
    const-wide v3, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v3, v1, v3

    if-gez v3, :cond_0

    .line 239
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    iput-wide v3, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    .line 240
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startHold(I)V

    goto :goto_0

    .line 242
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->getFramePeriod()D

    move-result-wide v3

    div-double/2addr v3, v1

    iput-wide v3, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->increment:D

    .line 243
    sget-object v3, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->ATTACKING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    iput-object v3, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->state:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    .line 245
    :goto_0
    return-void
.end method

.method private startDecay(I)V
    .locals 5
    .param p1, "i"    # I

    .line 258
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 259
    .local v0, "decays":[D
    aget-wide v1, v0, p1

    .line 260
    .local v1, "duration":D
    const-wide v3, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v3, v1, v3

    if-gez v3, :cond_0

    .line 261
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startSustain(I)V

    goto :goto_0

    .line 263
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lcom/jsyn/engine/SynthesisEngine;->convertTimeToExponentialScaler(D)D

    move-result-wide v3

    iput-wide v3, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->scaler:D

    .line 264
    sget-object v3, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->DECAYING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    iput-object v3, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->state:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    .line 266
    :goto_0
    return-void
.end method

.method private startDelay(I)V
    .locals 5
    .param p1, "i"    # I

    .line 226
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->delay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 227
    .local v0, "delays":[D
    aget-wide v1, v0, p1

    const-wide/16 v3, 0x0

    cmpg-double v1, v1, v3

    if-gtz v1, :cond_0

    .line 228
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startAttack(I)V

    goto :goto_0

    .line 230
    :cond_0
    aget-wide v1, v0, p1

    invoke-virtual {p0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->getFrameRate()I

    move-result v3

    int-to-double v3, v3

    mul-double/2addr v1, v3

    double-to-int v1, v1

    int-to-double v1, v1

    iput-wide v1, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->countdown:D

    .line 231
    sget-object v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->DELAYING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    iput-object v1, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->state:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    .line 233
    :goto_0
    return-void
.end method

.method private startHold(I)V
    .locals 5
    .param p1, "i"    # I

    .line 248
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->hold:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 249
    .local v0, "holds":[D
    aget-wide v1, v0, p1

    const-wide/16 v3, 0x0

    cmpg-double v1, v1, v3

    if-gtz v1, :cond_0

    .line 250
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startDecay(I)V

    goto :goto_0

    .line 252
    :cond_0
    aget-wide v1, v0, p1

    invoke-virtual {p0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->getFrameRate()I

    move-result v3

    int-to-double v3, v3

    mul-double/2addr v1, v3

    double-to-int v1, v1

    int-to-double v1, v1

    iput-wide v1, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->countdown:D

    .line 253
    sget-object v1, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->HOLDING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    iput-object v1, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->state:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    .line 255
    :goto_0
    return-void
.end method

.method private startIdle()V
    .locals 2

    .line 221
    sget-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->IDLE:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    iput-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->state:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    .line 222
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    .line 223
    return-void
.end method

.method private startRelease(I)V
    .locals 5
    .param p1, "i"    # I

    .line 273
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 274
    .local v0, "releases":[D
    aget-wide v1, v0, p1

    .line 275
    .local v1, "duration":D
    const-wide v3, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v3, v1, v3

    if-gez v3, :cond_0

    .line 276
    const-wide v1, 0x3ee4f8b588e368f1L    # 1.0E-5

    .line 278
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lcom/jsyn/engine/SynthesisEngine;->convertTimeToExponentialScaler(D)D

    move-result-wide v3

    iput-wide v3, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->scaler:D

    .line 279
    sget-object v3, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->RELEASING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    iput-object v3, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->state:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    .line 280
    return-void
.end method

.method private startSustain(I)V
    .locals 1
    .param p1, "i"    # I

    .line 269
    sget-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->SUSTAINING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    iput-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->state:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    .line 270
    return-void
.end method


# virtual methods
.method public export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V
    .locals 3
    .param p1, "circuit"    # Lcom/jsyn/unitgen/Circuit;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 283
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/jsyn/unitgen/Circuit;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 284
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/jsyn/unitgen/Circuit;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 285
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/jsyn/unitgen/Circuit;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 286
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->release:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/jsyn/unitgen/Circuit;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 287
    return-void
.end method

.method public generate(II)V
    .locals 16
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 100
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-object v2, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->sustain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 101
    .local v2, "sustains":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v3

    .line 102
    .local v3, "amplitudes":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v4

    .line 104
    .local v4, "outputs":[D
    move/from16 v5, p1

    .local v5, "i":I
    :goto_0
    if-ge v5, v1, :cond_10

    .line 105
    iget-object v6, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v6, v5}, Lcom/jsyn/ports/UnitGatePort;->checkGate(I)Z

    move-result v6

    .line 106
    .local v6, "triggered":Z
    sget-object v7, Lcom/jsyn/unitgen/EnvelopeDAHDSR$1;->$SwitchMap$com$jsyn$unitgen$EnvelopeDAHDSR$State:[I

    iget-object v8, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->state:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    invoke-virtual {v8}, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->ordinal()I

    move-result v8

    aget v7, v7, v8

    const-wide v8, 0x3ef09e6a4f05e621L    # 1.5848931924611107E-5

    const-wide/16 v10, 0x0

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    packed-switch v7, :pswitch_data_0

    goto/16 :goto_8

    .line 203
    :goto_1
    :pswitch_0
    if-ge v5, v1, :cond_f

    .line 204
    iget-wide v10, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    aget-wide v12, v3, v5

    mul-double/2addr v10, v12

    aput-wide v10, v4, v5

    .line 205
    iget-wide v10, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    iget-wide v12, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->scaler:D

    mul-double/2addr v10, v12

    iput-wide v10, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    .line 206
    if-eqz v6, :cond_0

    .line 207
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startDelay(I)V

    .line 208
    goto/16 :goto_8

    .line 209
    :cond_0
    iget-wide v10, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    cmpg-double v7, v10, v8

    if-gez v7, :cond_1

    .line 210
    iget-object v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v7}, Lcom/jsyn/ports/UnitGatePort;->checkAutoDisable()V

    .line 211
    invoke-direct/range {p0 .. p0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startIdle()V

    .line 212
    goto/16 :goto_8

    .line 203
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 189
    :goto_2
    :pswitch_1
    if-ge v5, v1, :cond_f

    .line 190
    aget-wide v7, v2, v5

    iput-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    .line 191
    iget-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    aget-wide v9, v3, v5

    mul-double/2addr v7, v9

    aput-wide v7, v4, v5

    .line 192
    if-eqz v6, :cond_2

    .line 193
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startDelay(I)V

    .line 194
    goto/16 :goto_8

    .line 195
    :cond_2
    iget-object v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v7}, Lcom/jsyn/ports/UnitGatePort;->isOff()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 196
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startRelease(I)V

    .line 197
    goto/16 :goto_8

    .line 189
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 167
    :goto_3
    :pswitch_2
    if-ge v5, v1, :cond_f

    .line 168
    iget-wide v10, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    aget-wide v12, v3, v5

    mul-double/2addr v10, v12

    aput-wide v10, v4, v5

    .line 169
    iget-wide v10, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    iget-wide v12, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->scaler:D

    mul-double/2addr v10, v12

    iput-wide v10, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    .line 170
    if-eqz v6, :cond_4

    .line 171
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startDelay(I)V

    .line 172
    goto/16 :goto_8

    .line 173
    :cond_4
    iget-wide v10, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    aget-wide v12, v2, v5

    cmpg-double v7, v10, v12

    if-gez v7, :cond_5

    .line 174
    aget-wide v7, v2, v5

    iput-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    .line 175
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startSustain(I)V

    .line 176
    goto/16 :goto_8

    .line 177
    :cond_5
    iget-wide v10, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    cmpg-double v7, v10, v8

    if-gez v7, :cond_6

    .line 178
    iget-object v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v7}, Lcom/jsyn/ports/UnitGatePort;->checkAutoDisable()V

    .line 179
    invoke-direct/range {p0 .. p0}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startIdle()V

    .line 180
    goto/16 :goto_8

    .line 181
    :cond_6
    iget-object v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v7}, Lcom/jsyn/ports/UnitGatePort;->isOff()Z

    move-result v7

    if-eqz v7, :cond_7

    .line 182
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startRelease(I)V

    .line 183
    goto/16 :goto_8

    .line 167
    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 153
    :goto_4
    :pswitch_3
    if-ge v5, v1, :cond_f

    .line 154
    aget-wide v7, v3, v5

    aput-wide v7, v4, v5

    .line 155
    iget-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->countdown:D

    sub-double/2addr v7, v12

    iput-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->countdown:D

    .line 156
    iget-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->countdown:D

    cmpg-double v7, v7, v10

    if-gtz v7, :cond_8

    .line 157
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startDecay(I)V

    .line 158
    goto/16 :goto_8

    .line 159
    :cond_8
    iget-object v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v7}, Lcom/jsyn/ports/UnitGatePort;->isOff()Z

    move-result v7

    if-eqz v7, :cond_9

    .line 160
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startRelease(I)V

    .line 161
    goto/16 :goto_8

    .line 153
    :cond_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 134
    :goto_5
    :pswitch_4
    if-ge v5, v1, :cond_f

    .line 136
    iget-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    iget-wide v9, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->increment:D

    add-double/2addr v7, v9

    iput-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    .line 137
    iget-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    cmpl-double v7, v7, v12

    if-ltz v7, :cond_a

    .line 138
    iput-wide v12, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    .line 139
    iget-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    aget-wide v9, v3, v5

    mul-double/2addr v7, v9

    aput-wide v7, v4, v5

    .line 140
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startHold(I)V

    .line 141
    goto :goto_8

    .line 143
    :cond_a
    iget-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    aget-wide v9, v3, v5

    mul-double/2addr v7, v9

    aput-wide v7, v4, v5

    .line 144
    iget-object v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v7}, Lcom/jsyn/ports/UnitGatePort;->isOff()Z

    move-result v7

    if-eqz v7, :cond_b

    .line 145
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startRelease(I)V

    .line 146
    goto :goto_8

    .line 134
    :cond_b
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 118
    :goto_6
    :pswitch_5
    if-ge v5, v1, :cond_f

    .line 119
    iget-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    aget-wide v14, v3, v5

    mul-double/2addr v7, v14

    aput-wide v7, v4, v5

    .line 120
    iget-object v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v7}, Lcom/jsyn/ports/UnitGatePort;->isOff()Z

    move-result v7

    if-eqz v7, :cond_c

    .line 121
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startRelease(I)V

    .line 122
    goto :goto_8

    .line 124
    :cond_c
    iget-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->countdown:D

    sub-double/2addr v7, v12

    iput-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->countdown:D

    .line 125
    iget-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->countdown:D

    cmpg-double v7, v7, v10

    if-gtz v7, :cond_d

    .line 126
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startAttack(I)V

    .line 127
    goto :goto_8

    .line 118
    :cond_d
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 108
    :goto_7
    :pswitch_6
    if-ge v5, v1, :cond_f

    .line 109
    iget-wide v7, v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->level:D

    aget-wide v9, v3, v5

    mul-double/2addr v7, v9

    aput-wide v7, v4, v5

    .line 110
    if-eqz v6, :cond_e

    .line 111
    invoke-direct {v0, v5}, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->startDelay(I)V

    .line 112
    goto :goto_8

    .line 108
    :cond_e
    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    .line 217
    .end local v6    # "triggered":Z
    :cond_f
    :goto_8
    goto/16 :goto_0

    .line 218
    .end local v5    # "i":I
    :cond_10
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 291
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeDAHDSR;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method
