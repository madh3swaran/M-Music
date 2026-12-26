.class public Lcom/jsyn/unitgen/ZeroCrossingCounter;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "ZeroCrossingCounter.java"


# static fields
.field private static final THRESHOLD:D = 1.0E-4


# instance fields
.field private armed:Z

.field private count:J

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 37
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/ZeroCrossingCounter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ZeroCrossingCounter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 38
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/ZeroCrossingCounter;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/ZeroCrossingCounter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 39
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 11
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 43
    iget-object v0, p0, Lcom/jsyn/unitgen/ZeroCrossingCounter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 44
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/ZeroCrossingCounter;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v1

    .line 46
    .local v1, "outputs":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_3

    .line 47
    aget-wide v3, v0, v2

    .line 48
    .local v3, "value":D
    const-wide v5, -0x40e5c91d14e3bcd3L    # -1.0E-4

    cmpg-double v5, v3, v5

    const/4 v6, 0x1

    if-gez v5, :cond_0

    .line 49
    iput-boolean v6, p0, Lcom/jsyn/unitgen/ZeroCrossingCounter;->armed:Z

    goto :goto_2

    .line 50
    :cond_0
    iget-boolean v5, p0, Lcom/jsyn/unitgen/ZeroCrossingCounter;->armed:Z

    const-wide v7, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpl-double v7, v3, v7

    const/4 v8, 0x0

    if-lez v7, :cond_1

    goto :goto_1

    :cond_1
    move v6, v8

    :goto_1
    and-int/2addr v5, v6

    if-eqz v5, :cond_2

    .line 51
    iget-wide v5, p0, Lcom/jsyn/unitgen/ZeroCrossingCounter;->count:J

    const-wide/16 v9, 0x1

    add-long/2addr v5, v9

    iput-wide v5, p0, Lcom/jsyn/unitgen/ZeroCrossingCounter;->count:J

    .line 52
    iput-boolean v8, p0, Lcom/jsyn/unitgen/ZeroCrossingCounter;->armed:Z

    .line 54
    :cond_2
    :goto_2
    aput-wide v3, v1, v2

    .line 46
    .end local v3    # "value":D
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 56
    .end local v2    # "i":I
    :cond_3
    return-void
.end method

.method public getCount()J
    .locals 2

    .line 59
    iget-wide v0, p0, Lcom/jsyn/unitgen/ZeroCrossingCounter;->count:J

    return-wide v0
.end method
