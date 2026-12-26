.class public abstract Lcom/jsyn/unitgen/TunableFilter;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "TunableFilter.java"


# static fields
.field static final DEFAULT_FREQUENCY:D = 400.0


# instance fields
.field public frequency:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 36
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 37
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Frequency"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/TunableFilter;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/TunableFilter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 38
    iget-object v2, p0, Lcom/jsyn/unitgen/TunableFilter;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v5, 0x4079000000000000L    # 400.0

    const-wide v7, 0x40b7700000000000L    # 6000.0

    const-wide/high16 v3, 0x4044000000000000L    # 40.0

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 39
    return-void
.end method
