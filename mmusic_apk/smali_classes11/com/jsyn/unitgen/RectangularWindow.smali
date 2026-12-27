.class public Lcom/jsyn/unitgen/RectangularWindow;
.super Ljava/lang/Object;
.source "RectangularWindow.java"

# interfaces
.implements Lcom/jsyn/data/SpectralWindow;


# static fields
.field static instance:Lcom/jsyn/unitgen/RectangularWindow;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    new-instance v0, Lcom/jsyn/unitgen/RectangularWindow;

    invoke-direct {v0}, Lcom/jsyn/unitgen/RectangularWindow;-><init>()V

    sput-object v0, Lcom/jsyn/unitgen/RectangularWindow;->instance:Lcom/jsyn/unitgen/RectangularWindow;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/jsyn/unitgen/RectangularWindow;
    .locals 1

    .line 37
    sget-object v0, Lcom/jsyn/unitgen/RectangularWindow;->instance:Lcom/jsyn/unitgen/RectangularWindow;

    return-object v0
.end method


# virtual methods
.method public get(I)D
    .locals 2
    .param p1, "index"    # I

    .line 33
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0
.end method
