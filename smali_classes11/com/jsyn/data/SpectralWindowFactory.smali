.class public Lcom/jsyn/data/SpectralWindowFactory;
.super Ljava/lang/Object;
.source "SpectralWindowFactory.java"


# static fields
.field private static final MIN_SIZE_LOG_2:I = 0x2

.field private static final NUM_WINDOWS:I = 0x10

.field private static hammingWindows:[Lcom/jsyn/data/HammingWindow;

.field private static hannWindows:[Lcom/jsyn/data/HannWindow;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 35
    const/16 v0, 0x10

    new-array v1, v0, [Lcom/jsyn/data/HammingWindow;

    sput-object v1, Lcom/jsyn/data/SpectralWindowFactory;->hammingWindows:[Lcom/jsyn/data/HammingWindow;

    .line 36
    new-array v0, v0, [Lcom/jsyn/data/HannWindow;

    sput-object v0, Lcom/jsyn/data/SpectralWindowFactory;->hannWindows:[Lcom/jsyn/data/HannWindow;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getHammingWindow(I)Lcom/jsyn/data/HammingWindow;
    .locals 4
    .param p0, "sizeLog2"    # I

    .line 40
    add-int/lit8 v0, p0, -0x2

    .line 41
    .local v0, "index":I
    sget-object v1, Lcom/jsyn/data/SpectralWindowFactory;->hammingWindows:[Lcom/jsyn/data/HammingWindow;

    aget-object v1, v1, v0

    if-nez v1, :cond_0

    .line 42
    sget-object v1, Lcom/jsyn/data/SpectralWindowFactory;->hammingWindows:[Lcom/jsyn/data/HammingWindow;

    new-instance v2, Lcom/jsyn/data/HammingWindow;

    const/4 v3, 0x1

    shl-int/2addr v3, p0

    invoke-direct {v2, v3}, Lcom/jsyn/data/HammingWindow;-><init>(I)V

    aput-object v2, v1, v0

    .line 44
    :cond_0
    sget-object v1, Lcom/jsyn/data/SpectralWindowFactory;->hammingWindows:[Lcom/jsyn/data/HammingWindow;

    aget-object v1, v1, v0

    return-object v1
.end method

.method public static getHannWindow(I)Lcom/jsyn/data/HannWindow;
    .locals 4
    .param p0, "sizeLog2"    # I

    .line 49
    add-int/lit8 v0, p0, -0x2

    .line 50
    .local v0, "index":I
    sget-object v1, Lcom/jsyn/data/SpectralWindowFactory;->hannWindows:[Lcom/jsyn/data/HannWindow;

    aget-object v1, v1, v0

    if-nez v1, :cond_0

    .line 51
    sget-object v1, Lcom/jsyn/data/SpectralWindowFactory;->hannWindows:[Lcom/jsyn/data/HannWindow;

    new-instance v2, Lcom/jsyn/data/HannWindow;

    const/4 v3, 0x1

    shl-int/2addr v3, p0

    invoke-direct {v2, v3}, Lcom/jsyn/data/HannWindow;-><init>(I)V

    aput-object v2, v1, v0

    .line 53
    :cond_0
    sget-object v1, Lcom/jsyn/data/SpectralWindowFactory;->hannWindows:[Lcom/jsyn/data/HannWindow;

    aget-object v1, v1, v0

    return-object v1
.end method
