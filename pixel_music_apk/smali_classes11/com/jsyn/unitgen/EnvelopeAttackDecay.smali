.class public Lcom/jsyn/unitgen/EnvelopeAttackDecay;
.super Lcom/jsyn/unitgen/UnitGate;
.source "EnvelopeAttackDecay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;
    }
.end annotation


# static fields
.field private static final MIN_DURATION:D = 1.0E-5

.field public static final THRESHOLD:D = 0.01


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public attack:Lcom/jsyn/ports/UnitInputPort;

.field public decay:Lcom/jsyn/ports/UnitInputPort;

.field private increment:D

.field private level:D

.field private scaler:D

.field private state:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;


# direct methods
.method public constructor <init>()V
    .locals 11

    .line 54
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGate;-><init>()V

    .line 48
    sget-object v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->IDLE:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    iput-object v0, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->state:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    .line 49
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->scaler:D

    .line 55
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Attack"

    invoke-direct {v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 56
    iget-object v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->attack:Lcom/jsyn/ports/UnitInputPort;

    const-wide v7, 0x3fa999999999999aL    # 0.05

    const-wide/high16 v9, 0x4020000000000000L    # 8.0

    const-wide v5, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-virtual/range {v4 .. v10}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 57
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Decay"

    invoke-direct {v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 58
    iget-object v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    const-wide v7, 0x3fc999999999999aL    # 0.2

    invoke-virtual/range {v4 .. v10}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 59
    new-instance v2, Lcom/jsyn/ports/UnitInputPort;

    const-string v3, "Amplitude"

    invoke-direct {v2, v3, v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v2, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v2}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 60
    invoke-direct {p0}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->startIdle()V

    .line 61
    return-void
.end method

.method private startAttack(I)V
    .locals 5
    .param p1, "i"    # I

    .line 122
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 123
    .local v0, "attacks":[D
    aget-wide v1, v0, p1

    .line 124
    .local v1, "duration":D
    const-wide v3, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v3, v1, v3

    if-gez v3, :cond_0

    .line 125
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    iput-wide v3, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    .line 126
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->startDecay(I)V

    goto :goto_0

    .line 129
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->getFramePeriod()D

    move-result-wide v3

    div-double/2addr v3, v1

    iput-wide v3, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->increment:D

    .line 130
    sget-object v3, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->ATTACKING:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    iput-object v3, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->state:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    .line 132
    :goto_0
    return-void
.end method

.method private startDecay(I)V
    .locals 5
    .param p1, "i"    # I

    .line 135
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 136
    .local v0, "decays":[D
    aget-wide v1, v0, p1

    .line 137
    .local v1, "duration":D
    const-wide v3, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v3, v1, v3

    if-gez v3, :cond_0

    .line 138
    invoke-direct {p0}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->startIdle()V

    goto :goto_0

    .line 140
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lcom/jsyn/engine/SynthesisEngine;->convertTimeToExponentialScaler(D)D

    move-result-wide v3

    iput-wide v3, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->scaler:D

    .line 141
    sget-object v3, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->DECAYING:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    iput-object v3, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->state:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    .line 143
    :goto_0
    return-void
.end method

.method private startIdle()V
    .locals 2

    .line 117
    sget-object v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->IDLE:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    iput-object v0, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->state:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    .line 118
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    .line 119
    return-void
.end method


# virtual methods
.method public export(Lcom/jsyn/unitgen/Circuit;Ljava/lang/String;)V
    .locals 3
    .param p1, "circuit"    # Lcom/jsyn/unitgen/Circuit;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 64
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->attack:Lcom/jsyn/ports/UnitInputPort;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->attack:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/jsyn/unitgen/Circuit;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 65
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->decay:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/jsyn/unitgen/Circuit;->addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V

    .line 66
    return-void
.end method

.method public generate(II)V
    .locals 8
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 70
    iget-object v0, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 71
    .local v0, "amplitudes":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 73
    .local v1, "outputs":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_5

    .line 74
    iget-object v3, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v3, v2}, Lcom/jsyn/ports/UnitGatePort;->checkGate(I)Z

    move-result v3

    .line 75
    .local v3, "triggered":Z
    sget-object v4, Lcom/jsyn/unitgen/EnvelopeAttackDecay$1;->$SwitchMap$com$jsyn$unitgen$EnvelopeAttackDecay$State:[I

    iget-object v5, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->state:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    invoke-virtual {v5}, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->ordinal()I

    move-result v5

    aget v4, v4, v5

    packed-switch v4, :pswitch_data_0

    goto :goto_4

    .line 99
    :goto_1
    :pswitch_0
    if-ge v2, p2, :cond_4

    .line 100
    iget-wide v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    aget-wide v6, v0, v2

    mul-double/2addr v4, v6

    aput-wide v4, v1, v2

    .line 101
    iget-wide v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    iget-wide v6, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->scaler:D

    mul-double/2addr v4, v6

    iput-wide v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    .line 102
    if-eqz v3, :cond_0

    .line 103
    invoke-direct {p0, v2}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->startAttack(I)V

    .line 104
    goto :goto_4

    .line 105
    :cond_0
    iget-wide v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    const-wide/high16 v6, 0x3f00000000000000L    # 3.0517578125E-5

    cmpg-double v4, v4, v6

    if-gez v4, :cond_1

    .line 106
    iget-object v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->input:Lcom/jsyn/ports/UnitGatePort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitGatePort;->checkAutoDisable()V

    .line 107
    invoke-direct {p0}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->startIdle()V

    .line 108
    goto :goto_4

    .line 99
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 86
    :goto_2
    :pswitch_1
    if-ge v2, p2, :cond_4

    .line 88
    iget-wide v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    iget-wide v6, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->increment:D

    add-double/2addr v4, v6

    iput-wide v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    .line 89
    iget-wide v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, v4, v6

    if-ltz v4, :cond_2

    .line 90
    iput-wide v6, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    .line 91
    iget-wide v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    aget-wide v6, v0, v2

    mul-double/2addr v4, v6

    aput-wide v4, v1, v2

    .line 92
    invoke-direct {p0, v2}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->startDecay(I)V

    .line 93
    goto :goto_4

    .line 95
    :cond_2
    iget-wide v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    aget-wide v6, v0, v2

    mul-double/2addr v4, v6

    aput-wide v4, v1, v2

    .line 86
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 77
    :goto_3
    :pswitch_2
    if-ge v2, p2, :cond_4

    .line 78
    iget-wide v4, p0, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->level:D

    aput-wide v4, v1, v2

    .line 79
    if-eqz v3, :cond_3

    .line 80
    invoke-direct {p0, v2}, Lcom/jsyn/unitgen/EnvelopeAttackDecay;->startAttack(I)V

    .line 81
    goto :goto_4

    .line 77
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 113
    .end local v3    # "triggered":Z
    :cond_4
    :goto_4
    goto :goto_0

    .line 114
    .end local v2    # "i":I
    :cond_5
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
