.class public Lcom/jsyn/unitgen/FunctionEvaluator;
.super Lcom/jsyn/unitgen/UnitFilter;
.source "FunctionEvaluator.java"


# instance fields
.field public amplitude:Lcom/jsyn/ports/UnitInputPort;

.field public function:Lcom/jsyn/ports/UnitFunctionPort;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 59
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitFilter;-><init>()V

    .line 60
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Amplitude"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FunctionEvaluator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FunctionEvaluator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 61
    new-instance v0, Lcom/jsyn/ports/UnitFunctionPort;

    const-string v1, "Function"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitFunctionPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FunctionEvaluator;->function:Lcom/jsyn/ports/UnitFunctionPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FunctionEvaluator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 62
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 9
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 66
    iget-object v0, p0, Lcom/jsyn/unitgen/FunctionEvaluator;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 67
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/FunctionEvaluator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 68
    .local v1, "amplitudes":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/FunctionEvaluator;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 69
    .local v2, "outputs":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/FunctionEvaluator;->function:Lcom/jsyn/ports/UnitFunctionPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitFunctionPort;->get()Lcom/jsyn/data/Function;

    move-result-object v3

    .line 71
    .local v3, "functionObject":Lcom/jsyn/data/Function;
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_0

    .line 72
    aget-wide v5, v0, v4

    invoke-interface {v3, v5, v6}, Lcom/jsyn/data/Function;->evaluate(D)D

    move-result-wide v5

    aget-wide v7, v1, v4

    mul-double/2addr v5, v7

    aput-wide v5, v2, v4

    .line 71
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 75
    .end local v4    # "i":I
    :cond_0
    return-void
.end method
