.class Lcom/jsyn/ports/UnitFunctionPort$NullFunction;
.super Ljava/lang/Object;
.source "UnitFunctionPort.java"

# interfaces
.implements Lcom/jsyn/data/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/ports/UnitFunctionPort;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NullFunction"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/jsyn/ports/UnitFunctionPort$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/jsyn/ports/UnitFunctionPort$1;

    .line 30
    invoke-direct {p0}, Lcom/jsyn/ports/UnitFunctionPort$NullFunction;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(D)D
    .locals 2
    .param p1, "input"    # D

    .line 33
    const-wide/16 v0, 0x0

    return-wide v0
.end method
