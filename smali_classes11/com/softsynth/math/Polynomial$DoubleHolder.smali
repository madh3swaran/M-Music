.class Lcom/softsynth/math/Polynomial$DoubleHolder;
.super Ljava/lang/Object;
.source "Polynomial.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/softsynth/math/Polynomial;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DoubleHolder"
.end annotation


# instance fields
.field value:D


# direct methods
.method public constructor <init>(D)V
    .locals 0
    .param p1, "val"    # D

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-wide p1, p0, Lcom/softsynth/math/Polynomial$DoubleHolder;->value:D

    .line 40
    return-void
.end method


# virtual methods
.method public get()D
    .locals 2

    .line 43
    iget-wide v0, p0, Lcom/softsynth/math/Polynomial$DoubleHolder;->value:D

    return-wide v0
.end method

.method public set(D)V
    .locals 0
    .param p1, "val"    # D

    .line 47
    iput-wide p1, p0, Lcom/softsynth/math/Polynomial$DoubleHolder;->value:D

    .line 48
    return-void
.end method
