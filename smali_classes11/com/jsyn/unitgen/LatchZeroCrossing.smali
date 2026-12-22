.class public Lcom/jsyn/unitgen/LatchZeroCrossing;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "LatchZeroCrossing.java"


# instance fields
.field private crossed:Z

.field public gate:Lcom/jsyn/ports/UnitInputPort;

.field private held:D

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 41
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 42
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/LatchZeroCrossing;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 43
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Gate"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->gate:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/LatchZeroCrossing;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitOutputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/LatchZeroCrossing;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 45
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 10
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 49
    iget-object v0, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 50
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->gate:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 51
    .local v1, "gates":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 53
    .local v2, "outputs":[D
    move v3, p1

    .local v3, "i":I
    :goto_0
    if-ge v3, p2, :cond_3

    .line 54
    aget-wide v4, v0, v3

    .line 55
    .local v4, "current":D
    aget-wide v6, v1, v3

    const-wide/16 v8, 0x0

    cmpl-double v6, v6, v8

    if-lez v6, :cond_0

    .line 56
    iput-wide v4, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->held:D

    .line 57
    const/4 v6, 0x0

    iput-boolean v6, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->crossed:Z

    goto :goto_1

    .line 60
    :cond_0
    iget-boolean v6, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->crossed:Z

    if-nez v6, :cond_2

    .line 61
    iget-wide v6, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->held:D

    mul-double/2addr v6, v4

    cmpg-double v6, v6, v8

    if-gtz v6, :cond_1

    .line 62
    iput-wide v8, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->held:D

    .line 63
    const/4 v6, 0x1

    iput-boolean v6, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->crossed:Z

    goto :goto_1

    .line 65
    :cond_1
    iput-wide v4, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->held:D

    .line 69
    :cond_2
    :goto_1
    iget-wide v6, p0, Lcom/jsyn/unitgen/LatchZeroCrossing;->held:D

    aput-wide v6, v2, v3

    .line 53
    .end local v4    # "current":D
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 71
    .end local v3    # "i":I
    :cond_3
    return-void
.end method
