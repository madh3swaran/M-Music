.class public Lcom/jsyn/unitgen/RoomReverb;
.super Lcom/jsyn/unitgen/Circuit;
.source "RoomReverb.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;
    }
.end annotation


# static fields
.field private static final SIZE_SCALER_MAX:D = 5.0

.field private static final SIZE_SCALER_MIN:D = 0.05

.field private static final kGains:[F

.field private static final kPositions:[I


# instance fields
.field public damping:Lcom/jsyn/ports/UnitInputPort;

.field public diffusion:Lcom/jsyn/ports/UnitInputPort;

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field private final mMultiTapDelay:Lcom/jsyn/unitgen/MultiTapDelay;

.field private final mPlateReverb:Lcom/jsyn/unitgen/PlateReverb;

.field private final mRoomReverbMixer:Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;

.field public multiTap:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field public preDelayMillis:Lcom/jsyn/ports/UnitInputPort;

.field public time:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 33
    const/16 v0, 0xc

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/jsyn/unitgen/RoomReverb;->kPositions:[I

    .line 40
    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lcom/jsyn/unitgen/RoomReverb;->kGains:[F

    return-void

    nop

    :array_0
    .array-data 4
        0xa
        0xc5
        0x191
        0x209
        0x2dd
        0x45d
        0x5c9
        0xaab
        0x1051
        0x17b9
        0x1ef7
        0x24f7
    .end array-data

    :array_1
    .array-data 4
        0x3e3c6a7f    # 0.184f
        -0x41e1ff2e    # -0.1543f
        -0x41f9c0ec    # -0.1311f
        0x3df6c8b4    # 0.1205f
        -0x4228240b    # -0.1054f
        -0x425013a9    # -0.0859f
        -0x426a4a8c    # -0.0731f
        -0x42b9c0ec    # -0.0484f
        0x3d0e2196    # 0.0347f
        0x3cd013a9    # 0.0254f
        0x3ca4a8c1    # 0.0201f
        -0x4373eab3    # -0.0171f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 90
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-direct {p0, v0, v1}, Lcom/jsyn/unitgen/RoomReverb;-><init>(D)V

    .line 91
    return-void
.end method

.method public constructor <init>(D)V
    .locals 5
    .param p1, "size"    # D

    .line 103
    invoke-direct {p0}, Lcom/jsyn/unitgen/Circuit;-><init>()V

    .line 104
    const-wide/high16 v0, 0x4014000000000000L    # 5.0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide v2, 0x3fa999999999999aL    # 0.05

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    .line 106
    sget-object v0, Lcom/jsyn/unitgen/RoomReverb;->kPositions:[I

    array-length v0, v0

    new-array v0, v0, [I

    .line 107
    .local v0, "positions":[I
    const/4 v1, 0x0

    .local v1, "tap":I
    :goto_0
    sget-object v2, Lcom/jsyn/unitgen/RoomReverb;->kPositions:[I

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 108
    sget-object v2, Lcom/jsyn/unitgen/RoomReverb;->kPositions:[I

    aget v2, v2, v1

    int-to-double v2, v2

    mul-double/2addr v2, p1

    double-to-int v2, v2

    aput v2, v0, v1

    .line 107
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 110
    .end local v1    # "tap":I
    :cond_0
    new-instance v1, Lcom/jsyn/unitgen/MultiTapDelay;

    sget-object v2, Lcom/jsyn/unitgen/RoomReverb;->kGains:[F

    const-wide v3, 0x40af400000000000L    # 4000.0

    mul-double/2addr v3, p1

    double-to-int v3, v3

    invoke-direct {v1, v0, v2, v3}, Lcom/jsyn/unitgen/MultiTapDelay;-><init>([I[FI)V

    iput-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mMultiTapDelay:Lcom/jsyn/unitgen/MultiTapDelay;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/RoomReverb;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 112
    new-instance v1, Lcom/jsyn/unitgen/PlateReverb;

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v1, v2, v3}, Lcom/jsyn/unitgen/PlateReverb;-><init>(D)V

    iput-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mPlateReverb:Lcom/jsyn/unitgen/PlateReverb;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/RoomReverb;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 113
    new-instance v1, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;

    invoke-direct {v1}, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;-><init>()V

    iput-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mRoomReverbMixer:Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/RoomReverb;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 115
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mMultiTapDelay:Lcom/jsyn/unitgen/MultiTapDelay;

    iget-object v1, v1, Lcom/jsyn/unitgen/MultiTapDelay;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, p0, Lcom/jsyn/unitgen/RoomReverb;->mPlateReverb:Lcom/jsyn/unitgen/PlateReverb;

    iget-object v2, v2, Lcom/jsyn/unitgen/PlateReverb;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 116
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mMultiTapDelay:Lcom/jsyn/unitgen/MultiTapDelay;

    iget-object v1, v1, Lcom/jsyn/unitgen/MultiTapDelay;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, p0, Lcom/jsyn/unitgen/RoomReverb;->mRoomReverbMixer:Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;

    iget-object v2, v2, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->multiTapInput:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 117
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mPlateReverb:Lcom/jsyn/unitgen/PlateReverb;

    iget-object v1, v1, Lcom/jsyn/unitgen/PlateReverb;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, p0, Lcom/jsyn/unitgen/RoomReverb;->mRoomReverbMixer:Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;

    iget-object v2, v2, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->diffusionInput:Lcom/jsyn/ports/UnitInputPort;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 118
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mPlateReverb:Lcom/jsyn/unitgen/PlateReverb;

    iget-object v1, v1, Lcom/jsyn/unitgen/PlateReverb;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, p0, Lcom/jsyn/unitgen/RoomReverb;->mRoomReverbMixer:Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;

    iget-object v2, v2, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->diffusionInput:Lcom/jsyn/ports/UnitInputPort;

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 121
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mMultiTapDelay:Lcom/jsyn/unitgen/MultiTapDelay;

    iget-object v1, v1, Lcom/jsyn/unitgen/MultiTapDelay;->input:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->input:Lcom/jsyn/ports/UnitInputPort;

    .line 122
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/RoomReverb;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 123
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mMultiTapDelay:Lcom/jsyn/unitgen/MultiTapDelay;

    iget-object v1, v1, Lcom/jsyn/unitgen/MultiTapDelay;->preDelayMillis:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->preDelayMillis:Lcom/jsyn/ports/UnitInputPort;

    .line 124
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->preDelayMillis:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/RoomReverb;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 125
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mPlateReverb:Lcom/jsyn/unitgen/PlateReverb;

    iget-object v1, v1, Lcom/jsyn/unitgen/PlateReverb;->time:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->time:Lcom/jsyn/ports/UnitInputPort;

    .line 126
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->time:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/RoomReverb;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 127
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mPlateReverb:Lcom/jsyn/unitgen/PlateReverb;

    iget-object v1, v1, Lcom/jsyn/unitgen/PlateReverb;->damping:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->damping:Lcom/jsyn/ports/UnitInputPort;

    .line 128
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->damping:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/RoomReverb;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 129
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mRoomReverbMixer:Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;

    iget-object v1, v1, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->multiTapGain:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->multiTap:Lcom/jsyn/ports/UnitInputPort;

    .line 130
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->multiTap:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/RoomReverb;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 131
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mRoomReverbMixer:Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;

    iget-object v1, v1, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->diffusionGain:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->diffusion:Lcom/jsyn/ports/UnitInputPort;

    .line 132
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->diffusion:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/RoomReverb;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 133
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->mRoomReverbMixer:Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;

    iget-object v1, v1, Lcom/jsyn/unitgen/RoomReverb$RoomReverbMixer;->output:Lcom/jsyn/ports/UnitOutputPort;

    iput-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->output:Lcom/jsyn/ports/UnitOutputPort;

    .line 134
    iget-object v1, p0, Lcom/jsyn/unitgen/RoomReverb;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/RoomReverb;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 135
    return-void
.end method
