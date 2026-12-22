.class public Lcom/jsyn/unitgen/RangeConverter;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "RangeConverter.java"


# instance fields
.field public max:Lcom/jsyn/ports/UnitInputPort;

.field public min:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 33
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 34
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Min"

    const-wide/high16 v2, 0x4044000000000000L    # 40.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/RangeConverter;->min:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/RangeConverter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 35
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Max"

    const-wide v2, 0x409f400000000000L    # 2000.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/RangeConverter;->max:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/RangeConverter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 36
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 13
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 40
    iget-object v0, p0, Lcom/jsyn/unitgen/RangeConverter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 41
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/RangeConverter;->min:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 42
    .local v1, "mins":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/RangeConverter;->max:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 43
    .local v2, "maxs":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/RangeConverter;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 45
    .local v3, "outputs":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_0

    .line 46
    aget-wide v5, v1, v4

    .line 47
    .local v5, "low":D
    aget-wide v7, v2, v4

    sub-double/2addr v7, v5

    aget-wide v9, v0, v4

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    add-double/2addr v9, v11

    mul-double/2addr v7, v9

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v7, v9

    add-double/2addr v7, v5

    aput-wide v7, v3, v4

    .line 45
    .end local v5    # "low":D
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 49
    .end local v4    # "i":I
    :cond_0
    return-void
.end method
