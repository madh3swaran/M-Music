.class public Lcom/softsynth/math/PolynomialTableData;
.super Ljava/lang/Object;
.source "PolynomialTableData.java"


# instance fields
.field data:[D

.field polynomial:Lcom/softsynth/math/Polynomial;


# direct methods
.method public constructor <init>(Lcom/softsynth/math/Polynomial;I)V
    .locals 1
    .param p1, "polynomial"    # Lcom/softsynth/math/Polynomial;
    .param p2, "numFrames"    # I

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-array v0, p2, [D

    iput-object v0, p0, Lcom/softsynth/math/PolynomialTableData;->data:[D

    .line 41
    iput-object p1, p0, Lcom/softsynth/math/PolynomialTableData;->polynomial:Lcom/softsynth/math/Polynomial;

    .line 42
    invoke-virtual {p0}, Lcom/softsynth/math/PolynomialTableData;->buildData()V

    .line 43
    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 3
    .param p0, "args"    # [Ljava/lang/String;

    .line 61
    new-instance v0, Lcom/softsynth/math/PolynomialTableData;

    const/4 v1, 0x2

    invoke-static {v1}, Lcom/softsynth/math/ChebyshevPolynomial;->T(I)Lcom/softsynth/math/Polynomial;

    move-result-object v1

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/softsynth/math/PolynomialTableData;-><init>(Lcom/softsynth/math/Polynomial;I)V

    .line 62
    .local v0, "chebData":Lcom/softsynth/math/PolynomialTableData;
    return-void
.end method


# virtual methods
.method buildData()V
    .locals 8

    .line 50
    iget-object v0, p0, Lcom/softsynth/math/PolynomialTableData;->data:[D

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    int-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v0

    .line 52
    .local v2, "xInterval":D
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/softsynth/math/PolynomialTableData;->data:[D

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 53
    int-to-double v4, v0

    mul-double/2addr v4, v2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v4, v6

    .line 54
    .local v4, "x":D
    iget-object v1, p0, Lcom/softsynth/math/PolynomialTableData;->data:[D

    iget-object v6, p0, Lcom/softsynth/math/PolynomialTableData;->polynomial:Lcom/softsynth/math/Polynomial;

    invoke-virtual {v6, v4, v5}, Lcom/softsynth/math/Polynomial;->evaluate(D)D

    move-result-wide v6

    aput-wide v6, v1, v0

    .line 52
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 58
    .end local v0    # "i":I
    .end local v4    # "x":D
    :cond_0
    return-void
.end method

.method public getData()[D
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/softsynth/math/PolynomialTableData;->data:[D

    return-object v0
.end method
