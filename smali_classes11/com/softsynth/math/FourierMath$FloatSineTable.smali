.class Lcom/softsynth/math/FourierMath$FloatSineTable;
.super Ljava/lang/Object;
.source "FourierMath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/softsynth/math/FourierMath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FloatSineTable"
.end annotation


# instance fields
.field sineValues:[F


# direct methods
.method constructor <init>(I)V
    .locals 7
    .param p1, "numBits"    # I

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    const/4 v0, 0x1

    shl-int v1, v0, p1

    .line 52
    .local v1, "len":I
    shl-int/2addr v0, p1

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/softsynth/math/FourierMath$FloatSineTable;->sineValues:[F

    .line 53
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, v1, :cond_0

    .line 54
    iget-object v2, p0, Lcom/softsynth/math/FourierMath$FloatSineTable;->sineValues:[F

    int-to-double v3, v0

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double/2addr v3, v5

    int-to-double v5, v1

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    aput v3, v2, v0

    .line 53
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 56
    .end local v0    # "i":I
    :cond_0
    return-void
.end method
