.class public Lcom/softsynth/math/JustRatio;
.super Ljava/lang/Object;
.source "JustRatio.java"


# instance fields
.field public denominator:J

.field public numerator:J


# direct methods
.method public constructor <init>(II)V
    .locals 2
    .param p1, "numerator"    # I
    .param p2, "denominator"    # I

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    int-to-long v0, p1

    iput-wide v0, p0, Lcom/softsynth/math/JustRatio;->numerator:J

    .line 30
    int-to-long v0, p2

    iput-wide v0, p0, Lcom/softsynth/math/JustRatio;->denominator:J

    .line 31
    return-void
.end method

.method public constructor <init>(JJ)V
    .locals 0
    .param p1, "numerator"    # J
    .param p3, "denominator"    # J

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-wide p1, p0, Lcom/softsynth/math/JustRatio;->numerator:J

    .line 25
    iput-wide p3, p0, Lcom/softsynth/math/JustRatio;->denominator:J

    .line 26
    return-void
.end method


# virtual methods
.method public getValue()D
    .locals 4

    .line 34
    iget-wide v0, p0, Lcom/softsynth/math/JustRatio;->numerator:J

    long-to-double v0, v0

    iget-wide v2, p0, Lcom/softsynth/math/JustRatio;->denominator:J

    long-to-double v2, v2

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public invert()V
    .locals 4

    .line 38
    iget-wide v0, p0, Lcom/softsynth/math/JustRatio;->denominator:J

    .line 39
    .local v0, "temp":J
    iget-wide v2, p0, Lcom/softsynth/math/JustRatio;->numerator:J

    iput-wide v2, p0, Lcom/softsynth/math/JustRatio;->denominator:J

    .line 40
    iput-wide v0, p0, Lcom/softsynth/math/JustRatio;->numerator:J

    .line 41
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/softsynth/math/JustRatio;->numerator:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/softsynth/math/JustRatio;->denominator:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
