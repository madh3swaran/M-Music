.class public Lcom/jsyn/unitgen/MixerStereoRamped;
.super Lcom/jsyn/unitgen/MixerStereo;
.source "MixerStereoRamped.java"


# instance fields
.field private amplitudeUnzipper:Lcom/jsyn/unitgen/Unzipper;

.field private gainUnzippers:[Lcom/jsyn/unitgen/Unzipper;

.field private panUnzippers:[Lcom/jsyn/unitgen/Unzipper;


# direct methods
.method public constructor <init>(I)V
    .locals 3
    .param p1, "numInputs"    # I

    .line 31
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/MixerStereo;-><init>(I)V

    .line 32
    new-array v0, p1, [Lcom/jsyn/unitgen/Unzipper;

    iput-object v0, p0, Lcom/jsyn/unitgen/MixerStereoRamped;->gainUnzippers:[Lcom/jsyn/unitgen/Unzipper;

    .line 33
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 34
    iget-object v1, p0, Lcom/jsyn/unitgen/MixerStereoRamped;->gainUnzippers:[Lcom/jsyn/unitgen/Unzipper;

    new-instance v2, Lcom/jsyn/unitgen/Unzipper;

    invoke-direct {v2}, Lcom/jsyn/unitgen/Unzipper;-><init>()V

    aput-object v2, v1, v0

    .line 33
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 36
    .end local v0    # "i":I
    :cond_0
    new-array v0, p1, [Lcom/jsyn/unitgen/Unzipper;

    iput-object v0, p0, Lcom/jsyn/unitgen/MixerStereoRamped;->panUnzippers:[Lcom/jsyn/unitgen/Unzipper;

    .line 37
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1
    if-ge v0, p1, :cond_1

    .line 38
    iget-object v1, p0, Lcom/jsyn/unitgen/MixerStereoRamped;->panUnzippers:[Lcom/jsyn/unitgen/Unzipper;

    new-instance v2, Lcom/jsyn/unitgen/Unzipper;

    invoke-direct {v2}, Lcom/jsyn/unitgen/Unzipper;-><init>()V

    aput-object v2, v1, v0

    .line 37
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 40
    .end local v0    # "i":I
    :cond_1
    new-instance v0, Lcom/jsyn/unitgen/Unzipper;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Unzipper;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/MixerStereoRamped;->amplitudeUnzipper:Lcom/jsyn/unitgen/Unzipper;

    .line 41
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 24
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 45
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/MixerStereoRamped;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v1

    .line 46
    .local v1, "amplitudes":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/MixerStereoRamped;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3, v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v2

    .line 47
    .local v2, "outputs0":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/MixerStereoRamped;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v3

    .line 48
    .local v3, "outputs1":[D
    move/from16 v4, p1

    .local v4, "i":I
    :goto_0
    move/from16 v5, p2

    if-ge v4, v5, :cond_1

    .line 49
    const-wide/16 v6, 0x0

    .line 50
    .local v6, "sum0":D
    const-wide/16 v8, 0x0

    .line 51
    .local v8, "sum1":D
    const/4 v10, 0x0

    .local v10, "n":I
    :goto_1
    iget-object v11, v0, Lcom/jsyn/unitgen/MixerStereoRamped;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v11}, Lcom/jsyn/ports/UnitInputPort;->getNumParts()I

    move-result v11

    if-ge v10, v11, :cond_0

    .line 52
    iget-object v11, v0, Lcom/jsyn/unitgen/MixerStereoRamped;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v11, v10}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v11

    .line 53
    .local v11, "inputs":[D
    iget-object v12, v0, Lcom/jsyn/unitgen/MixerStereoRamped;->gain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v12, v10}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v12

    .line 54
    .local v12, "gains":[D
    iget-object v13, v0, Lcom/jsyn/unitgen/MixerStereoRamped;->pan:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v13, v10}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v13

    .line 56
    .local v13, "pans":[D
    iget-object v14, v0, Lcom/jsyn/unitgen/MixerStereoRamped;->panTrackers:[Lcom/jsyn/unitgen/MixerStereo$PanTracker;

    aget-object v14, v14, v10

    .line 57
    .local v14, "panTracker":Lcom/jsyn/unitgen/MixerStereo$PanTracker;
    iget-object v15, v0, Lcom/jsyn/unitgen/MixerStereoRamped;->panUnzippers:[Lcom/jsyn/unitgen/Unzipper;

    aget-object v15, v15, v10

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    .end local v2    # "outputs0":[D
    .end local v3    # "outputs1":[D
    .local v16, "outputs0":[D
    .local v17, "outputs1":[D
    aget-wide v2, v13, v4

    invoke-virtual {v15, v2, v3}, Lcom/jsyn/unitgen/Unzipper;->smooth(D)D

    move-result-wide v2

    .line 58
    .local v2, "smoothPan":D
    invoke-virtual {v14, v2, v3}, Lcom/jsyn/unitgen/MixerStereo$PanTracker;->update(D)V

    .line 60
    iget-object v15, v0, Lcom/jsyn/unitgen/MixerStereoRamped;->gainUnzippers:[Lcom/jsyn/unitgen/Unzipper;

    aget-object v15, v15, v10

    move-wide/from16 v18, v2

    .end local v2    # "smoothPan":D
    .local v18, "smoothPan":D
    aget-wide v2, v12, v4

    invoke-virtual {v15, v2, v3}, Lcom/jsyn/unitgen/Unzipper;->smooth(D)D

    move-result-wide v2

    .line 61
    .local v2, "smoothGain":D
    aget-wide v20, v11, v4

    mul-double v20, v20, v2

    .line 62
    .local v20, "scaledInput":D
    move-wide/from16 v22, v2

    .end local v2    # "smoothGain":D
    .local v22, "smoothGain":D
    iget-wide v2, v14, Lcom/jsyn/unitgen/MixerStereo$PanTracker;->leftGain:D

    mul-double v2, v2, v20

    add-double/2addr v6, v2

    .line 63
    iget-wide v2, v14, Lcom/jsyn/unitgen/MixerStereo$PanTracker;->rightGain:D

    mul-double v2, v2, v20

    add-double/2addr v8, v2

    .line 51
    .end local v11    # "inputs":[D
    .end local v12    # "gains":[D
    .end local v13    # "pans":[D
    .end local v14    # "panTracker":Lcom/jsyn/unitgen/MixerStereo$PanTracker;
    .end local v18    # "smoothPan":D
    .end local v20    # "scaledInput":D
    .end local v22    # "smoothGain":D
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    goto :goto_1

    .end local v16    # "outputs0":[D
    .end local v17    # "outputs1":[D
    .local v2, "outputs0":[D
    .restart local v3    # "outputs1":[D
    :cond_0
    move-object/from16 v16, v2

    move-object/from16 v17, v3

    .line 65
    .end local v2    # "outputs0":[D
    .end local v3    # "outputs1":[D
    .end local v10    # "n":I
    .restart local v16    # "outputs0":[D
    .restart local v17    # "outputs1":[D
    iget-object v2, v0, Lcom/jsyn/unitgen/MixerStereoRamped;->amplitudeUnzipper:Lcom/jsyn/unitgen/Unzipper;

    aget-wide v10, v1, v4

    invoke-virtual {v2, v10, v11}, Lcom/jsyn/unitgen/Unzipper;->smooth(D)D

    move-result-wide v2

    .line 66
    .local v2, "amp":D
    mul-double v10, v6, v2

    aput-wide v10, v16, v4

    .line 67
    mul-double v10, v8, v2

    aput-wide v10, v17, v4

    .line 48
    .end local v2    # "amp":D
    .end local v6    # "sum0":D
    .end local v8    # "sum1":D
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    goto :goto_0

    .line 69
    .end local v4    # "i":I
    .end local v16    # "outputs0":[D
    .end local v17    # "outputs1":[D
    .local v2, "outputs0":[D
    .restart local v3    # "outputs1":[D
    :cond_1
    return-void
.end method
