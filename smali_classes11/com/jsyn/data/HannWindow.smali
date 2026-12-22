.class public Lcom/jsyn/data/HannWindow;
.super Lcom/jsyn/data/HammingWindow;
.source "HannWindow.java"


# direct methods
.method public constructor <init>(I)V
    .locals 6
    .param p1, "length"    # I

    .line 33
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    move-object v0, p0

    move v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/jsyn/data/HammingWindow;-><init>(IDD)V

    .line 34
    return-void
.end method
