.class public Lcom/jsyn/unitgen/Pan;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "Pan.java"


# instance fields
.field public input:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field public pan:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 41
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 42
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Pan;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Pan;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 43
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Pan"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Pan;->pan:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Pan;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    iget-object v2, p0, Lcom/jsyn/unitgen/Pan;->pan:Lcom/jsyn/ports/UnitInputPort;

    const-wide/16 v5, 0x0

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 45
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const/4 v1, 0x2

    const-string v2, "Output"

    invoke-direct {v0, v1, v2}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/Pan;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/Pan;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 46
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 13
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 50
    iget-object v0, p0, Lcom/jsyn/unitgen/Pan;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 51
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/Pan;->pan:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 52
    .local v1, "panPtr":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/Pan;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v2

    .line 53
    .local v2, "outputs_0":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/Pan;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v3

    .line 55
    .local v3, "outputs_1":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_0

    .line 56
    aget-wide v5, v1, v4

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v5, v7

    add-double/2addr v5, v7

    .line 59
    .local v5, "gainB":D
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v7, v5

    .line 60
    .local v7, "gainA":D
    aget-wide v9, v0, v4

    .line 61
    .local v9, "inVal":D
    mul-double v11, v9, v7

    aput-wide v11, v2, v4

    .line 62
    mul-double v11, v9, v5

    aput-wide v11, v3, v4

    .line 55
    .end local v5    # "gainB":D
    .end local v7    # "gainA":D
    .end local v9    # "inVal":D
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 64
    .end local v4    # "i":I
    :cond_0
    return-void
.end method
