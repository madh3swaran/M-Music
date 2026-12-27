.class public Lcom/jsyn/unitgen/MixerStereo;
.super Lcom/jsyn/unitgen/MixerMono;
.source "MixerStereo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/unitgen/MixerStereo$PanTracker;
    }
.end annotation


# instance fields
.field public pan:Lcom/jsyn/ports/UnitInputPort;

.field protected panTrackers:[Lcom/jsyn/unitgen/MixerStereo$PanTracker;


# direct methods
.method public constructor <init>(I)V
    .locals 9
    .param p1, "numInputs"    # I

    .line 56
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/MixerMono;-><init>(I)V

    .line 57
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Pan"

    invoke-direct {v0, p1, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MixerStereo;->pan:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MixerStereo;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 58
    iget-object v2, p0, Lcom/jsyn/unitgen/MixerStereo;->pan:Lcom/jsyn/ports/UnitInputPort;

    const-wide/16 v5, 0x0

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 59
    new-array v0, p1, [Lcom/jsyn/unitgen/MixerStereo$PanTracker;

    iput-object v0, p0, Lcom/jsyn/unitgen/MixerStereo;->panTrackers:[Lcom/jsyn/unitgen/MixerStereo$PanTracker;

    .line 60
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 61
    iget-object v1, p0, Lcom/jsyn/unitgen/MixerStereo;->panTrackers:[Lcom/jsyn/unitgen/MixerStereo$PanTracker;

    new-instance v2, Lcom/jsyn/unitgen/MixerStereo$PanTracker;

    invoke-direct {v2}, Lcom/jsyn/unitgen/MixerStereo$PanTracker;-><init>()V

    aput-object v2, v1, v0

    .line 60
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 63
    .end local v0    # "i":I
    :cond_0
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 19
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 72
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/MixerStereo;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v1

    .line 73
    .local v1, "amplitudes":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/MixerStereo;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3, v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v2

    .line 74
    .local v2, "outputs0":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/MixerStereo;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v3

    .line 75
    .local v3, "outputs1":[D
    move/from16 v4, p1

    .local v4, "i":I
    :goto_0
    move/from16 v5, p2

    if-ge v4, v5, :cond_1

    .line 76
    const-wide/16 v6, 0x0

    .line 77
    .local v6, "sum0":D
    const-wide/16 v8, 0x0

    .line 78
    .local v8, "sum1":D
    const/4 v10, 0x0

    .local v10, "n":I
    :goto_1
    iget-object v11, v0, Lcom/jsyn/unitgen/MixerStereo;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v11}, Lcom/jsyn/ports/UnitInputPort;->getNumParts()I

    move-result v11

    if-ge v10, v11, :cond_0

    .line 79
    iget-object v11, v0, Lcom/jsyn/unitgen/MixerStereo;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v11, v10}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v11

    .line 80
    .local v11, "inputs":[D
    iget-object v12, v0, Lcom/jsyn/unitgen/MixerStereo;->gain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v12, v10}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v12

    .line 81
    .local v12, "gains":[D
    iget-object v13, v0, Lcom/jsyn/unitgen/MixerStereo;->pan:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v13, v10}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v13

    .line 82
    .local v13, "pans":[D
    iget-object v14, v0, Lcom/jsyn/unitgen/MixerStereo;->panTrackers:[Lcom/jsyn/unitgen/MixerStereo$PanTracker;

    aget-object v14, v14, v10

    .line 83
    .local v14, "panTracker":Lcom/jsyn/unitgen/MixerStereo$PanTracker;
    move-object v15, v2

    move-object/from16 v16, v3

    .end local v2    # "outputs0":[D
    .end local v3    # "outputs1":[D
    .local v15, "outputs0":[D
    .local v16, "outputs1":[D
    aget-wide v2, v13, v4

    invoke-virtual {v14, v2, v3}, Lcom/jsyn/unitgen/MixerStereo$PanTracker;->update(D)V

    .line 84
    aget-wide v2, v11, v4

    aget-wide v17, v12, v4

    mul-double v2, v2, v17

    .line 85
    .local v2, "scaledInput":D
    move-object/from16 v17, v11

    move-object/from16 v18, v12

    .end local v11    # "inputs":[D
    .end local v12    # "gains":[D
    .local v17, "inputs":[D
    .local v18, "gains":[D
    iget-wide v11, v14, Lcom/jsyn/unitgen/MixerStereo$PanTracker;->leftGain:D

    mul-double/2addr v11, v2

    add-double/2addr v6, v11

    .line 86
    iget-wide v11, v14, Lcom/jsyn/unitgen/MixerStereo$PanTracker;->rightGain:D

    mul-double/2addr v11, v2

    add-double/2addr v8, v11

    .line 78
    .end local v2    # "scaledInput":D
    .end local v13    # "pans":[D
    .end local v14    # "panTracker":Lcom/jsyn/unitgen/MixerStereo$PanTracker;
    .end local v17    # "inputs":[D
    .end local v18    # "gains":[D
    add-int/lit8 v10, v10, 0x1

    move-object v2, v15

    move-object/from16 v3, v16

    goto :goto_1

    .end local v15    # "outputs0":[D
    .end local v16    # "outputs1":[D
    .local v2, "outputs0":[D
    .restart local v3    # "outputs1":[D
    :cond_0
    move-object v15, v2

    move-object/from16 v16, v3

    .line 88
    .end local v2    # "outputs0":[D
    .end local v3    # "outputs1":[D
    .end local v10    # "n":I
    .restart local v15    # "outputs0":[D
    .restart local v16    # "outputs1":[D
    aget-wide v2, v1, v4

    .line 89
    .local v2, "amp":D
    mul-double v10, v6, v2

    aput-wide v10, v15, v4

    .line 90
    mul-double v10, v8, v2

    aput-wide v10, v16, v4

    .line 75
    .end local v2    # "amp":D
    .end local v6    # "sum0":D
    .end local v8    # "sum1":D
    add-int/lit8 v4, v4, 0x1

    move-object v2, v15

    move-object/from16 v3, v16

    goto :goto_0

    .line 92
    .end local v4    # "i":I
    .end local v15    # "outputs0":[D
    .end local v16    # "outputs1":[D
    .local v2, "outputs0":[D
    .restart local v3    # "outputs1":[D
    :cond_1
    return-void
.end method

.method public getNumOutputs()I
    .locals 1

    .line 67
    const/4 v0, 0x2

    return v0
.end method
