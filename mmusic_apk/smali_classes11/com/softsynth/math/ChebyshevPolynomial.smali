.class public Lcom/softsynth/math/ChebyshevPolynomial;
.super Ljava/lang/Object;
.source "ChebyshevPolynomial.java"


# static fields
.field static final one:Lcom/softsynth/math/Polynomial;

.field static final oneX:Lcom/softsynth/math/Polynomial;

.field static final twoX:Lcom/softsynth/math/Polynomial;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 27
    new-instance v0, Lcom/softsynth/math/Polynomial;

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    const-wide/16 v3, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/softsynth/math/Polynomial;-><init>(DD)V

    sput-object v0, Lcom/softsynth/math/ChebyshevPolynomial;->twoX:Lcom/softsynth/math/Polynomial;

    .line 28
    new-instance v0, Lcom/softsynth/math/Polynomial;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2}, Lcom/softsynth/math/Polynomial;-><init>(D)V

    sput-object v0, Lcom/softsynth/math/ChebyshevPolynomial;->one:Lcom/softsynth/math/Polynomial;

    .line 29
    new-instance v0, Lcom/softsynth/math/Polynomial;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/softsynth/math/Polynomial;-><init>(DD)V

    sput-object v0, Lcom/softsynth/math/ChebyshevPolynomial;->oneX:Lcom/softsynth/math/Polynomial;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static T(I)Lcom/softsynth/math/Polynomial;
    .locals 2
    .param p0, "order"    # I

    .line 38
    if-nez p0, :cond_0

    .line 39
    sget-object v0, Lcom/softsynth/math/ChebyshevPolynomial;->one:Lcom/softsynth/math/Polynomial;

    return-object v0

    .line 40
    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    .line 41
    sget-object v0, Lcom/softsynth/math/ChebyshevPolynomial;->oneX:Lcom/softsynth/math/Polynomial;

    return-object v0

    .line 43
    :cond_1
    add-int/lit8 v0, p0, -0x1

    invoke-static {v0}, Lcom/softsynth/math/ChebyshevPolynomial;->T(I)Lcom/softsynth/math/Polynomial;

    move-result-object v0

    sget-object v1, Lcom/softsynth/math/ChebyshevPolynomial;->twoX:Lcom/softsynth/math/Polynomial;

    invoke-static {v0, v1}, Lcom/softsynth/math/Polynomial;->mult(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;

    move-result-object v0

    add-int/lit8 v1, p0, -0x2

    invoke-static {v1}, Lcom/softsynth/math/ChebyshevPolynomial;->T(I)Lcom/softsynth/math/Polynomial;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/softsynth/math/Polynomial;->minus(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;

    move-result-object v0

    return-object v0
.end method
