.class public Lcom/jsyn/data/Spectrum;
.super Ljava/lang/Object;
.source "Spectrum.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final DEFAULT_SIZE:I = 0x200

.field public static final DEFAULT_SIZE_LOG_2:I = 0x9


# instance fields
.field private imaginary:[D

.field private real:[D


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 41
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 48
    const/16 v0, 0x200

    invoke-direct {p0, v0}, Lcom/jsyn/data/Spectrum;-><init>(I)V

    .line 49
    return-void
.end method

.method public constructor <init>(I)V
    .locals 0
    .param p1, "size"    # I

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-virtual {p0, p1}, Lcom/jsyn/data/Spectrum;->setSize(I)V

    .line 53
    return-void
.end method


# virtual methods
.method public clear()V
    .locals 4

    .line 92
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/jsyn/data/Spectrum;->real:[D

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 93
    iget-object v1, p0, Lcom/jsyn/data/Spectrum;->real:[D

    const-wide/16 v2, 0x0

    aput-wide v2, v1, v0

    .line 94
    iget-object v1, p0, Lcom/jsyn/data/Spectrum;->imaginary:[D

    aput-wide v2, v1, v0

    .line 92
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 96
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public copyTo(Lcom/jsyn/data/Spectrum;)V
    .locals 4
    .param p1, "destination"    # Lcom/jsyn/data/Spectrum;

    .line 86
    invoke-virtual {p0}, Lcom/jsyn/data/Spectrum;->size()I

    move-result v0

    invoke-virtual {p1}, Lcom/jsyn/data/Spectrum;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 87
    iget-object v0, p0, Lcom/jsyn/data/Spectrum;->real:[D

    iget-object v1, p1, Lcom/jsyn/data/Spectrum;->real:[D

    iget-object v2, p0, Lcom/jsyn/data/Spectrum;->real:[D

    array-length v2, v2

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 88
    iget-object v0, p0, Lcom/jsyn/data/Spectrum;->imaginary:[D

    iget-object v1, p1, Lcom/jsyn/data/Spectrum;->imaginary:[D

    iget-object v2, p0, Lcom/jsyn/data/Spectrum;->imaginary:[D

    array-length v2, v2

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 89
    return-void

    .line 86
    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public getImaginary()[D
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/jsyn/data/Spectrum;->imaginary:[D

    return-object v0
.end method

.method public getReal()[D
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/jsyn/data/Spectrum;->real:[D

    return-object v0
.end method

.method public setSize(I)V
    .locals 1
    .param p1, "size"    # I

    .line 70
    iget-object v0, p0, Lcom/jsyn/data/Spectrum;->real:[D

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jsyn/data/Spectrum;->real:[D

    array-length v0, v0

    if-eq v0, p1, :cond_1

    .line 71
    :cond_0
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/data/Spectrum;->real:[D

    .line 72
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/data/Spectrum;->imaginary:[D

    .line 74
    :cond_1
    return-void
.end method

.method public size()I
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/jsyn/data/Spectrum;->real:[D

    array-length v0, v0

    return v0
.end method
