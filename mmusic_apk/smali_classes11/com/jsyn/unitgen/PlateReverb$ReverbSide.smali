.class Lcom/jsyn/unitgen/PlateReverb$ReverbSide;
.super Ljava/lang/Object;
.source "PlateReverb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/unitgen/PlateReverb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReverbSide"
.end annotation


# instance fields
.field mAllPassDelay:Lcom/jsyn/dsp/AllPassDelay;

.field mDelay1:Lcom/jsyn/dsp/SimpleDelay;

.field mDelay2:Lcom/jsyn/dsp/SimpleDelay;

.field mLowPass:Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;

.field private mOutput:F

.field private outputScaler:F

.field final synthetic this$0:Lcom/jsyn/unitgen/PlateReverb;

.field variableDelay:Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;


# direct methods
.method constructor <init>(Lcom/jsyn/unitgen/PlateReverb;IIII)V
    .locals 2
    .param p2, "d1"    # I
    .param p3, "d2"    # I
    .param p4, "d3"    # I
    .param p5, "d4"    # I

    .line 208
    iput-object p1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->this$0:Lcom/jsyn/unitgen/PlateReverb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 201
    new-instance p1, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-direct {p1, v0}, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;-><init>(F)V

    iput-object p1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mLowPass:Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;

    .line 205
    const p1, 0x3f19999a    # 0.6f

    iput p1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->outputScaler:F

    .line 210
    new-instance p1, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;

    const v1, -0x40cccccd    # -0.7f

    invoke-direct {p1, p2, v1}, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;-><init>(IF)V

    iput-object p1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->variableDelay:Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;

    .line 211
    new-instance p1, Lcom/jsyn/dsp/SimpleDelay;

    invoke-direct {p1, p3}, Lcom/jsyn/dsp/SimpleDelay;-><init>(I)V

    iput-object p1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mDelay1:Lcom/jsyn/dsp/SimpleDelay;

    .line 212
    new-instance p1, Lcom/jsyn/dsp/AllPassDelay;

    invoke-direct {p1, p4, v0}, Lcom/jsyn/dsp/AllPassDelay;-><init>(IF)V

    iput-object p1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mAllPassDelay:Lcom/jsyn/dsp/AllPassDelay;

    .line 213
    new-instance p1, Lcom/jsyn/dsp/SimpleDelay;

    invoke-direct {p1, p5}, Lcom/jsyn/dsp/SimpleDelay;-><init>(I)V

    iput-object p1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mDelay2:Lcom/jsyn/dsp/SimpleDelay;

    .line 214
    return-void
.end method

.method static synthetic access$400(Lcom/jsyn/unitgen/PlateReverb$ReverbSide;F)F
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/unitgen/PlateReverb$ReverbSide;
    .param p1, "x1"    # F

    .line 199
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->process(F)F

    move-result v0

    return v0
.end method

.method static synthetic access$500(Lcom/jsyn/unitgen/PlateReverb$ReverbSide;)F
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/unitgen/PlateReverb$ReverbSide;

    .line 199
    invoke-direct {p0}, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->getOutput()F

    move-result v0

    return v0
.end method

.method private getOutput()F
    .locals 2

    .line 236
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mOutput:F

    iget v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->outputScaler:F

    mul-float/2addr v0, v1

    return v0
.end method

.method private process(F)F
    .locals 2
    .param p1, "input"    # F

    .line 221
    iget-object v0, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->variableDelay:Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;

    invoke-static {v0, p1}, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->access$100(Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;F)F

    move-result v0

    .line 222
    .local v0, "temp":F
    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mOutput:F

    .line 223
    iget-object v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mDelay1:Lcom/jsyn/dsp/SimpleDelay;

    invoke-virtual {v1, v0}, Lcom/jsyn/dsp/SimpleDelay;->process(F)F

    move-result v0

    .line 224
    iget v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mOutput:F

    sub-float/2addr v1, v0

    iput v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mOutput:F

    .line 225
    iget-object v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mLowPass:Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;

    invoke-static {v1, v0}, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;->access$200(Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;F)F

    move-result v0

    .line 226
    iget-object v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->this$0:Lcom/jsyn/unitgen/PlateReverb;

    invoke-static {v1}, Lcom/jsyn/unitgen/PlateReverb;->access$300(Lcom/jsyn/unitgen/PlateReverb;)F

    move-result v1

    mul-float/2addr v0, v1

    .line 227
    iget-object v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mAllPassDelay:Lcom/jsyn/dsp/AllPassDelay;

    invoke-virtual {v1, v0}, Lcom/jsyn/dsp/AllPassDelay;->process(F)F

    move-result v0

    .line 228
    iget v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mOutput:F

    add-float/2addr v1, v0

    iput v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mOutput:F

    .line 229
    iget-object v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mDelay2:Lcom/jsyn/dsp/SimpleDelay;

    invoke-virtual {v1, v0}, Lcom/jsyn/dsp/SimpleDelay;->process(F)F

    move-result v0

    .line 230
    iget-object v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->this$0:Lcom/jsyn/unitgen/PlateReverb;

    invoke-static {v1}, Lcom/jsyn/unitgen/PlateReverb;->access$300(Lcom/jsyn/unitgen/PlateReverb;)F

    move-result v1

    mul-float/2addr v0, v1

    .line 231
    iget v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mOutput:F

    sub-float/2addr v1, v0

    iput v1, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mOutput:F

    .line 232
    return v0
.end method


# virtual methods
.method public setDamping(F)V
    .locals 2
    .param p1, "damping"    # F

    .line 240
    iget-object v0, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->mLowPass:Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p1

    invoke-virtual {v0, v1}, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;->setCoefficient(F)V

    .line 241
    return-void
.end method

.method public setFrequency(FF)V
    .locals 1
    .param p1, "frequency"    # F
    .param p2, "sampleRate"    # F

    .line 217
    iget-object v0, p0, Lcom/jsyn/unitgen/PlateReverb$ReverbSide;->variableDelay:Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/unitgen/PlateReverb$VariableAllPassDelay;->setFrequency(FF)V

    .line 218
    return-void
.end method
