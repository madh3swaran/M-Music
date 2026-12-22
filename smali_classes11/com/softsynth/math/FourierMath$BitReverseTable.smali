.class Lcom/softsynth/math/FourierMath$BitReverseTable;
.super Ljava/lang/Object;
.source "FourierMath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/softsynth/math/FourierMath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BitReverseTable"
.end annotation


# instance fields
.field reversedBits:[I


# direct methods
.method constructor <init>(I)V
    .locals 3
    .param p1, "numBits"    # I

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    const/4 v0, 0x1

    shl-int/2addr v0, p1

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/softsynth/math/FourierMath$BitReverseTable;->reversedBits:[I

    .line 73
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/softsynth/math/FourierMath$BitReverseTable;->reversedBits:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 74
    iget-object v1, p0, Lcom/softsynth/math/FourierMath$BitReverseTable;->reversedBits:[I

    invoke-static {v0, p1}, Lcom/softsynth/math/FourierMath$BitReverseTable;->reverseBits(II)I

    move-result v2

    aput v2, v1, v0

    .line 73
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 76
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method static reverseBits(II)I
    .locals 4
    .param p0, "index"    # I
    .param p1, "numBits"    # I

    .line 81
    const/4 v0, 0x0

    move v1, v0

    .local v0, "i":I
    .local v1, "rev":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 82
    shl-int/lit8 v2, v1, 0x1

    and-int/lit8 v3, p0, 0x1

    or-int v1, v2, v3

    .line 83
    shr-int/lit8 p0, p0, 0x1

    .line 81
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 86
    :cond_0
    return v1
.end method
