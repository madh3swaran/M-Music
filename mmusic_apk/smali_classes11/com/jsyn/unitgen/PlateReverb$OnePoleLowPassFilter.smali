.class Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;
.super Ljava/lang/Object;
.source "PlateReverb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/unitgen/PlateReverb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OnePoleLowPassFilter"
.end annotation


# instance fields
.field private mCoefficient:F

.field private mDelay:F


# direct methods
.method constructor <init>(F)V
    .locals 0
    .param p1, "coefficient"    # F

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 183
    iput p1, p0, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;->mCoefficient:F

    .line 184
    return-void
.end method

.method static synthetic access$200(Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;F)F
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;
    .param p1, "x1"    # F

    .line 178
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;->process(F)F

    move-result v0

    return v0
.end method

.method private process(F)F
    .locals 4
    .param p1, "input"    # F

    .line 187
    iget v0, p0, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;->mCoefficient:F

    mul-float/2addr v0, p1

    iget v1, p0, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;->mDelay:F

    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, p0, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;->mCoefficient:F

    sub-float/2addr v2, v3

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 189
    .local v0, "output":F
    iput v0, p0, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;->mDelay:F

    .line 190
    return v0
.end method


# virtual methods
.method public setCoefficient(F)V
    .locals 0
    .param p1, "coefficient"    # F

    .line 194
    iput p1, p0, Lcom/jsyn/unitgen/PlateReverb$OnePoleLowPassFilter;->mCoefficient:F

    .line 195
    return-void
.end method
