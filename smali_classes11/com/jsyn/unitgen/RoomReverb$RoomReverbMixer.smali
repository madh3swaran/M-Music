.class Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "RoomReverb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/unitgen/RoomReverb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "RoomReverbMixer"
.end annotation


# instance fields
.field public diffusionGain:Lcom/jsyn/ports/UnitInputPort;

.field public diffusionInput:Lcom/jsyn/ports/UnitInputPort;

.field public multiTapGain:Lcom/jsyn/ports/UnitInputPort;

.field public multiTapInput:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 18

    .line 148
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 149
    new-instance v1, Lcom/jsyn/ports/UnitInputPort;

    const-string v2, "MultiTapInput"

    invoke-direct {v1, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->multiTapInput:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 150
    new-instance v1, Lcom/jsyn/ports/UnitInputPort;

    const-string v2, "DiffusionInput"

    const/4 v3, 0x2

    invoke-direct {v1, v3, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v1, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->diffusionInput:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 151
    new-instance v1, Lcom/jsyn/ports/UnitInputPort;

    const-string v2, "MultiTap"

    invoke-direct {v1, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->multiTapGain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 152
    new-instance v1, Lcom/jsyn/ports/UnitInputPort;

    const-string v2, "Diffusion"

    invoke-direct {v1, v3, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v1, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->diffusionGain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 153
    iget-object v4, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->multiTapGain:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    const-wide/16 v5, 0x0

    invoke-virtual/range {v4 .. v10}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 154
    iget-object v11, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->diffusionGain:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const-wide/16 v12, 0x0

    invoke-virtual/range {v11 .. v17}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 155
    new-instance v1, Lcom/jsyn/ports/UnitOutputPort;

    const-string v2, "Output"

    invoke-direct {v1, v3, v2}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;)V

    iput-object v1, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 156
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 16
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 160
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->multiTapInput:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 161
    .local v1, "multiTapInputs":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->diffusionInput:Lcom/jsyn/ports/UnitInputPort;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v2

    .line 162
    .local v2, "diffusionInputs0":[D
    iget-object v4, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->diffusionInput:Lcom/jsyn/ports/UnitInputPort;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v4

    .line 163
    .local v4, "diffusionInputs1":[D
    iget-object v6, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->multiTapGain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v6

    aget-wide v7, v6, p1

    .line 164
    .local v7, "multiTapGainValue":D
    iget-object v6, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->diffusionGain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v6

    aget-wide v9, v6, p1

    .line 165
    .local v9, "diffusionGainValue":D
    iget-object v6, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v6, v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v3

    .line 166
    .local v3, "outputs0":[D
    iget-object v6, v0, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v6, v5}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v5

    .line 168
    .local v5, "outputs1":[D
    move/from16 v6, p1

    .local v6, "i":I
    :goto_0
    move/from16 v11, p2

    if-ge v6, v11, :cond_0

    .line 169
    aget-wide v12, v1, v6

    mul-double/2addr v12, v7

    .line 170
    .local v12, "multiTapScaled":D
    aget-wide v14, v2, v6

    mul-double/2addr v14, v9

    add-double/2addr v14, v12

    aput-wide v14, v3, v6

    .line 171
    aget-wide v14, v4, v6

    mul-double/2addr v14, v9

    add-double/2addr v14, v12

    aput-wide v14, v5, v6

    .line 168
    .end local v12    # "multiTapScaled":D
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 173
    .end local v6    # "i":I
    :cond_0
    return-void
.end method
