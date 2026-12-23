.class public abstract Lcom/jsyn/unitgen/FFTBase;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "FFTBase.java"


# instance fields
.field protected cursor:I

.field protected imaginaryInput:[D

.field protected imaginaryOutput:[D

.field public inputImaginary:Lcom/jsyn/ports/UnitInputPort;

.field public inputReal:Lcom/jsyn/ports/UnitInputPort;

.field public outputImaginary:Lcom/jsyn/ports/UnitOutputPort;

.field public outputReal:Lcom/jsyn/ports/UnitOutputPort;

.field protected realInput:[D

.field protected realOutput:[D


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 43
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "InputReal"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FFTBase;->inputReal:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FFTBase;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "InputImaginary"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FFTBase;->inputImaginary:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FFTBase;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 45
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "OutputReal"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FFTBase;->outputReal:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FFTBase;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 46
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "OutputImaginary"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FFTBase;->outputImaginary:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FFTBase;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 47
    const/16 v0, 0x200

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FFTBase;->setSize(I)V

    .line 48
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 10
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 64
    iget-object v0, p0, Lcom/jsyn/unitgen/FFTBase;->inputReal:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 65
    .local v0, "inputRs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/FFTBase;->inputImaginary:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 66
    .local v1, "inputIs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/FFTBase;->outputReal:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 67
    .local v2, "outputRs":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/FFTBase;->outputImaginary:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 68
    .local v3, "outputIs":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_1

    .line 69
    iget-object v5, p0, Lcom/jsyn/unitgen/FFTBase;->realInput:[D

    iget v6, p0, Lcom/jsyn/unitgen/FFTBase;->cursor:I

    aget-wide v7, v0, v4

    aput-wide v7, v5, v6

    .line 70
    iget-object v5, p0, Lcom/jsyn/unitgen/FFTBase;->imaginaryInput:[D

    iget v6, p0, Lcom/jsyn/unitgen/FFTBase;->cursor:I

    aget-wide v7, v1, v4

    aput-wide v7, v5, v6

    .line 71
    iget-object v5, p0, Lcom/jsyn/unitgen/FFTBase;->realOutput:[D

    iget v6, p0, Lcom/jsyn/unitgen/FFTBase;->cursor:I

    aget-wide v6, v5, v6

    aput-wide v6, v2, v4

    .line 72
    iget-object v5, p0, Lcom/jsyn/unitgen/FFTBase;->imaginaryOutput:[D

    iget v6, p0, Lcom/jsyn/unitgen/FFTBase;->cursor:I

    aget-wide v6, v5, v6

    aput-wide v6, v3, v4

    .line 73
    iget v5, p0, Lcom/jsyn/unitgen/FFTBase;->cursor:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/jsyn/unitgen/FFTBase;->cursor:I

    .line 75
    iget v5, p0, Lcom/jsyn/unitgen/FFTBase;->cursor:I

    iget-object v6, p0, Lcom/jsyn/unitgen/FFTBase;->realInput:[D

    array-length v6, v6

    if-ne v5, v6, :cond_0

    .line 77
    iget-object v5, p0, Lcom/jsyn/unitgen/FFTBase;->realInput:[D

    iget-object v6, p0, Lcom/jsyn/unitgen/FFTBase;->realOutput:[D

    iget-object v7, p0, Lcom/jsyn/unitgen/FFTBase;->realInput:[D

    array-length v7, v7

    const/4 v8, 0x0

    invoke-static {v5, v8, v6, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 78
    iget-object v5, p0, Lcom/jsyn/unitgen/FFTBase;->imaginaryInput:[D

    iget-object v6, p0, Lcom/jsyn/unitgen/FFTBase;->imaginaryOutput:[D

    iget-object v7, p0, Lcom/jsyn/unitgen/FFTBase;->imaginaryInput:[D

    array-length v7, v7

    invoke-static {v5, v8, v6, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 79
    invoke-virtual {p0}, Lcom/jsyn/unitgen/FFTBase;->getSign()I

    move-result v5

    iget-object v6, p0, Lcom/jsyn/unitgen/FFTBase;->realOutput:[D

    array-length v6, v6

    iget-object v7, p0, Lcom/jsyn/unitgen/FFTBase;->realOutput:[D

    iget-object v9, p0, Lcom/jsyn/unitgen/FFTBase;->imaginaryOutput:[D

    invoke-static {v5, v6, v7, v9}, Lcom/softsynth/math/FourierMath;->transform(II[D[D)V

    .line 80
    iput v8, p0, Lcom/jsyn/unitgen/FFTBase;->cursor:I

    .line 68
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 83
    .end local v4    # "i":I
    :cond_1
    return-void
.end method

.method protected abstract getSign()I
.end method

.method public getSize()I
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/jsyn/unitgen/FFTBase;->realInput:[D

    array-length v0, v0

    return v0
.end method

.method public setSize(I)V
    .locals 1
    .param p1, "size"    # I

    .line 51
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/unitgen/FFTBase;->realInput:[D

    .line 52
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/unitgen/FFTBase;->realOutput:[D

    .line 53
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/unitgen/FFTBase;->imaginaryInput:[D

    .line 54
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/unitgen/FFTBase;->imaginaryOutput:[D

    .line 55
    const/4 v0, 0x0

    iput v0, p0, Lcom/jsyn/unitgen/FFTBase;->cursor:I

    .line 56
    return-void
.end method
