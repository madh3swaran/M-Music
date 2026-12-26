.class public Lcom/jsyn/ports/UnitFunctionPort;
.super Lcom/jsyn/ports/UnitPort;
.source "UnitFunctionPort.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/ports/UnitFunctionPort$NullFunction;
    }
.end annotation


# static fields
.field private static nullFunction:Lcom/jsyn/ports/UnitFunctionPort$NullFunction;


# instance fields
.field private function:Lcom/jsyn/data/Function;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    new-instance v0, Lcom/jsyn/ports/UnitFunctionPort$NullFunction;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitFunctionPort$NullFunction;-><init>(Lcom/jsyn/ports/UnitFunctionPort$1;)V

    sput-object v0, Lcom/jsyn/ports/UnitFunctionPort;->nullFunction:Lcom/jsyn/ports/UnitFunctionPort$NullFunction;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 38
    invoke-direct {p0, p1}, Lcom/jsyn/ports/UnitPort;-><init>(Ljava/lang/String;)V

    .line 28
    sget-object v0, Lcom/jsyn/ports/UnitFunctionPort;->nullFunction:Lcom/jsyn/ports/UnitFunctionPort$NullFunction;

    iput-object v0, p0, Lcom/jsyn/ports/UnitFunctionPort;->function:Lcom/jsyn/data/Function;

    .line 39
    return-void
.end method


# virtual methods
.method public get()Lcom/jsyn/data/Function;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/jsyn/ports/UnitFunctionPort;->function:Lcom/jsyn/data/Function;

    return-object v0
.end method

.method public set(Lcom/jsyn/data/Function;)V
    .locals 0
    .param p1, "function"    # Lcom/jsyn/data/Function;

    .line 42
    iput-object p1, p0, Lcom/jsyn/ports/UnitFunctionPort;->function:Lcom/jsyn/data/Function;

    .line 43
    return-void
.end method
