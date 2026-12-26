.class public Lcom/jsyn/data/HammingWindow;
.super Ljava/lang/Object;
.source "HammingWindow.java"

# interfaces
.implements Lcom/jsyn/data/SpectralWindow;


# instance fields
.field private data:[D


# direct methods
.method public constructor <init>(I)V
    .locals 6
    .param p1, "length"    # I

    .line 33
    const-wide v2, 0x3fe1642c8590b216L    # 0.5434782608695652

    const-wide v4, 0x3fdd37a6f4de9bd3L    # 0.45652173913043476

    move-object v0, p0

    move v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/jsyn/data/HammingWindow;-><init>(IDD)V

    .line 34
    return-void
.end method

.method public constructor <init>(IDD)V
    .locals 6
    .param p1, "length"    # I
    .param p2, "alpha"    # D
    .param p4, "beta"    # D

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-array v0, p1, [D

    iput-object v0, p0, Lcom/jsyn/data/HammingWindow;->data:[D

    .line 25
    add-int/lit8 v0, p1, -0x1

    int-to-double v0, v0

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    div-double/2addr v2, v0

    .line 26
    .local v2, "scaler":D
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 27
    iget-object v1, p0, Lcom/jsyn/data/HammingWindow;->data:[D

    int-to-double v4, v0

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    mul-double/2addr v4, p4

    sub-double v4, p2, v4

    aput-wide v4, v1, v0

    .line 26
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 29
    .end local v0    # "i":I
    :cond_0
    return-void
.end method


# virtual methods
.method public get(I)D
    .locals 3
    .param p1, "index"    # I

    .line 38
    iget-object v0, p0, Lcom/jsyn/data/HammingWindow;->data:[D

    aget-wide v1, v0, p1

    return-wide v1
.end method
