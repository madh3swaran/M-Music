.class public Lcom/jsyn/unitgen/IFFT;
.super Lcom/jsyn/unitgen/FFTBase;
.source "IFFT.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/jsyn/unitgen/FFTBase;-><init>()V

    .line 30
    return-void
.end method


# virtual methods
.method protected getSign()I
    .locals 1

    .line 34
    const/4 v0, -0x1

    return v0
.end method
