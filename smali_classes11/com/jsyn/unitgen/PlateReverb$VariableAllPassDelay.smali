.class Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;
.super Ljava/lang/Object;
.source "PlateReverb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/unitgen/PlateReverb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "VariableAllPassDelay"
.end annotation


# instance fields
.field private mBuffer:[F

.field private mCoefficient:F

.field private mCursor:I

.field private mLength:I

.field private mModulationDepth:I

.field mModulator:Lcom/jsyn/unitgen/PlateReverb$RandomModulator;


# direct methods
.method constructor <init>(IF)V
    .locals 2
    .param p1, "length"    # I
    .param p2, "coefficient"    # F

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    new-instance v0, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;-><init>(Lcom/jsyn/unitgen/PlateReverb$1;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mModulator:Lcom/jsyn/unitgen/PlateReverb$RandomModulator;

    .line 145
    const v0, 0x3f266666    # 0.65f

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mCoefficient:F

    .line 148
    iput p1, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mLength:I

    .line 149
    mul-int/lit8 v0, p1, 0x2

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mBuffer:[F

    .line 150
    iput p2, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mCoefficient:F

    .line 151
    const/16 v0, 0x28

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->setModulationDepth(I)V

    .line 152
    return-void
.end method

.method static synthetic access$100(Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;F)F
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;
    .param p1, "x1"    # F

    .line 139
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->process(F)F

    move-result v0

    return v0
.end method

.method private process(F)F
    .locals 5
    .param p1, "input"    # F

    .line 163
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mCursor:I

    iget v1, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mLength:I

    sub-int/2addr v0, v1

    .line 164
    .local v0, "readCursor":I
    iget-object v1, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mModulator:Lcom/jsyn/unitgen/PlateReverb$RandomModulator;

    invoke-virtual {v1}, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->generate()F

    move-result v1

    iget v2, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mModulationDepth:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    add-int/2addr v0, v1

    .line 165
    if-gez v0, :cond_0

    iget-object v1, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mBuffer:[F

    array-length v1, v1

    add-int/2addr v0, v1

    .line 167
    :cond_0
    iget-object v1, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mBuffer:[F

    aget v1, v1, v0

    .line 169
    .local v1, "z":F
    iget v2, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mCoefficient:F

    mul-float/2addr v2, v1

    sub-float v2, p1, v2

    .line 170
    .local v2, "x":F
    iget-object v3, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mBuffer:[F

    iget v4, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mCursor:I

    aput v2, v3, v4

    .line 171
    iget v3, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mCursor:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mCursor:I

    .line 172
    iget v3, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mCursor:I

    iget-object v4, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mBuffer:[F

    array-length v4, v4

    if-lt v3, v4, :cond_1

    const/4 v3, 0x0

    iput v3, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mCursor:I

    .line 173
    :cond_1
    iget v3, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mCoefficient:F

    mul-float/2addr v3, v2

    add-float/2addr v3, v1

    return v3
.end method


# virtual methods
.method setFrequency(FF)V
    .locals 1
    .param p1, "frequency"    # F
    .param p2, "sampleRate"    # F

    .line 159
    iget-object v0, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mModulator:Lcom/jsyn/unitgen/PlateReverb$RandomModulator;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/unitgen/PlateReverb$RandomModulator;->setFrequency(FF)V

    .line 160
    return-void
.end method

.method setModulationDepth(I)V
    .locals 1
    .param p1, "depthInFrames"    # I

    .line 155
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mLength:I

    div-int/lit8 v0, v0, 0x3

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->mModulationDepth:I

    .line 156
    return-void
.end method
