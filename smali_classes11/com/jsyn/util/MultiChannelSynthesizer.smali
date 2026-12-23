.class public Lcom/jsyn/util/MultiChannelSynthesizer;
.super Ljava/lang/Object;
.source "MultiChannelSynthesizer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;,
        Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;
    }
.end annotation


# static fields
.field private static final DEFAULT_RHYTHM_CHANNEL:I = 0x9

.field private static final MAX_VELOCITY:I = 0x7f

.field private static final RHYTHM_PRESET:I = 0x80


# instance fields
.field private channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

.field private mMasterAmplitude:D

.field private outputUnit:Lcom/jsyn/unitgen/TwoInDualOut;

.field private synth:Lcom/jsyn/Synthesizer;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 255
    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/jsyn/util/MultiChannelSynthesizer;-><init>(I)V

    .line 256
    return-void
.end method

.method public constructor <init>(I)V
    .locals 3
    .param p1, "maxChannels"    # I

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    const-wide/high16 v0, 0x3fd0000000000000L    # 0.25

    iput-wide v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->mMasterAmplitude:D

    .line 259
    new-array v0, p1, [Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    iput-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    .line 260
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 261
    iget-object v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    new-instance v2, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    invoke-direct {v2, p0, v0}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;-><init>(Lcom/jsyn/util/MultiChannelSynthesizer;I)V

    aput-object v2, v1, v0

    .line 260
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 263
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/Synthesizer;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/util/MultiChannelSynthesizer;

    .line 52
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->synth:Lcom/jsyn/Synthesizer;

    return-object v0
.end method

.method static synthetic access$300(Lcom/jsyn/util/MultiChannelSynthesizer;)Lcom/jsyn/unitgen/TwoInDualOut;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/util/MultiChannelSynthesizer;

    .line 52
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->outputUnit:Lcom/jsyn/unitgen/TwoInDualOut;

    return-object v0
.end method


# virtual methods
.method public getMasterAmplitude()D
    .locals 2

    .line 436
    iget-wide v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->mMasterAmplitude:D

    return-wide v0
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 423
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->outputUnit:Lcom/jsyn/unitgen/TwoInDualOut;

    iget-object v0, v0, Lcom/jsyn/unitgen/TwoInDualOut;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public noteOff(IID)V
    .locals 3
    .param p1, "channel"    # I
    .param p2, "noteNumber"    # I
    .param p3, "amplitude"    # D

    .line 313
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 314
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    iget-wide v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->mMasterAmplitude:D

    mul-double/2addr v1, p3

    invoke-virtual {v0, p2, v1, v2}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->noteOff(ID)V

    .line 315
    return-void
.end method

.method public noteOff(IIDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 3
    .param p1, "channel"    # I
    .param p2, "noteNumber"    # I
    .param p3, "amplitude"    # D
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 325
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 326
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    iget-wide v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->mMasterAmplitude:D

    mul-double/2addr v1, p3

    invoke-virtual {v0, p2, v1, v2, p5}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->noteOff(IDLcom/softsynth/shared/time/TimeStamp;)V

    .line 327
    return-void
.end method

.method public noteOff(III)V
    .locals 4
    .param p1, "channel"    # I
    .param p2, "noteNumber"    # I
    .param p3, "velocity"    # I

    .line 301
    int-to-double v0, p3

    const-wide v2, 0x3f80204081020408L    # 0.007874015748031496

    mul-double/2addr v0, v2

    .line 302
    .local v0, "amplitude":D
    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/jsyn/util/MultiChannelSynthesizer;->noteOff(IID)V

    .line 303
    return-void
.end method

.method public noteOn(IID)V
    .locals 3
    .param p1, "channel"    # I
    .param p2, "noteNumber"    # I
    .param p3, "amplitude"    # D

    .line 361
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 362
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    iget-wide v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->mMasterAmplitude:D

    mul-double/2addr v1, p3

    invoke-virtual {v0, p2, v1, v2}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->noteOn(ID)V

    .line 363
    return-void
.end method

.method public noteOn(IIDLcom/softsynth/shared/time/TimeStamp;)V
    .locals 3
    .param p1, "channel"    # I
    .param p2, "noteNumber"    # I
    .param p3, "amplitude"    # D
    .param p5, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 349
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 350
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    iget-wide v1, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->mMasterAmplitude:D

    mul-double/2addr v1, p3

    invoke-virtual {v0, p2, v1, v2, p5}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->noteOn(IDLcom/softsynth/shared/time/TimeStamp;)V

    .line 351
    return-void
.end method

.method public noteOn(III)V
    .locals 4
    .param p1, "channel"    # I
    .param p2, "noteNumber"    # I
    .param p3, "velocity"    # I

    .line 337
    int-to-double v0, p3

    const-wide v2, 0x3f80204081020408L    # 0.007874015748031496

    mul-double/2addr v0, v2

    .line 338
    .local v0, "amplitude":D
    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/jsyn/util/MultiChannelSynthesizer;->noteOn(IID)V

    .line 339
    return-void
.end method

.method public programChange(II)V
    .locals 1
    .param p1, "channel"    # I
    .param p2, "program"    # I

    .line 289
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 290
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    invoke-virtual {v0, p2}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->programChange(I)V

    .line 291
    return-void
.end method

.method public setBendRange(ID)V
    .locals 1
    .param p1, "channel"    # I
    .param p2, "semitones"    # D

    .line 378
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 379
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    invoke-virtual {v0, p2, p3}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->setBendRange(D)V

    .line 380
    return-void
.end method

.method public setMasterAmplitude(D)V
    .locals 0
    .param p1, "masterAmplitude"    # D

    .line 432
    iput-wide p1, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->mMasterAmplitude:D

    .line 433
    return-void
.end method

.method public setPan(ID)V
    .locals 1
    .param p1, "channel"    # I
    .param p2, "pan"    # D

    .line 415
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 416
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    invoke-virtual {v0, p2, p3}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->setPan(D)V

    .line 417
    return-void
.end method

.method public setPitchBend(ID)V
    .locals 1
    .param p1, "channel"    # I
    .param p2, "offset"    # D

    .line 373
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 374
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    invoke-virtual {v0, p2, p3}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->setPitchBend(D)V

    .line 375
    return-void
.end method

.method public setPressure(ID)V
    .locals 1
    .param p1, "channel"    # I
    .param p2, "pressure"    # D

    .line 383
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 384
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    invoke-virtual {v0, p2, p3}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->setPressure(D)V

    .line 385
    return-void
.end method

.method public setTimbre(ID)V
    .locals 1
    .param p1, "channel"    # I
    .param p2, "timbre"    # D

    .line 393
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 394
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    invoke-virtual {v0, p2, p3}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->setTimbre(D)V

    .line 395
    return-void
.end method

.method public setVibratoDepth(ID)V
    .locals 1
    .param p1, "channel"    # I
    .param p2, "semitones"    # D

    .line 388
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 389
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    invoke-virtual {v0, p2, p3}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->setVibratoDepth(D)V

    .line 390
    return-void
.end method

.method public setVolume(ID)V
    .locals 1
    .param p1, "channel"    # I
    .param p2, "volume"    # D

    .line 404
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    aget-object v0, v0, p1

    .line 405
    .local v0, "channelContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;
    invoke-virtual {v0, p2, p3}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->setVolume(D)V

    .line 406
    return-void
.end method

.method public setup(Lcom/jsyn/Synthesizer;IIILcom/jsyn/util/VoiceDescription;)V
    .locals 5
    .param p1, "synth"    # Lcom/jsyn/Synthesizer;
    .param p2, "startChannel"    # I
    .param p3, "numChannels"    # I
    .param p4, "voicesPerChannel"    # I
    .param p5, "voiceDescription"    # Lcom/jsyn/util/VoiceDescription;

    .line 276
    iput-object p1, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->synth:Lcom/jsyn/Synthesizer;

    .line 277
    iget-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->outputUnit:Lcom/jsyn/unitgen/TwoInDualOut;

    if-nez v0, :cond_0

    .line 278
    new-instance v0, Lcom/jsyn/unitgen/TwoInDualOut;

    invoke-direct {v0}, Lcom/jsyn/unitgen/TwoInDualOut;-><init>()V

    iput-object v0, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->outputUnit:Lcom/jsyn/unitgen/TwoInDualOut;

    invoke-interface {p1, v0}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 280
    :cond_0
    mul-int v0, p3, p4

    .line 281
    .local v0, "voicesPerChannelGroupContext":I
    new-instance v1, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;

    invoke-direct {v1, p0, v0, p5}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;-><init>(Lcom/jsyn/util/MultiChannelSynthesizer;ILcom/jsyn/util/VoiceDescription;)V

    .line 283
    .local v1, "groupContext":Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, p3, :cond_1

    .line 284
    iget-object v3, p0, Lcom/jsyn/util/MultiChannelSynthesizer;->channels:[Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;

    add-int v4, p2, v2

    aget-object v3, v3, v4

    invoke-virtual {v3, v1}, Lcom/jsyn/util/MultiChannelSynthesizer$ChannelContext;->setup(Lcom/jsyn/util/MultiChannelSynthesizer$ChannelGroupContext;)V

    .line 283
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 286
    .end local v2    # "i":I
    :cond_1
    return-void
.end method
