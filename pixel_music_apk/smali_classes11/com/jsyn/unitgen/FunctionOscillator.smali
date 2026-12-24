.class public Lcom/jsyn/unitgen/FunctionOscillator;
.super Lcom/jsyn/unitgen/UnitOscillator;
.source "FunctionOscillator.java"


# instance fields
.field public function:Lcom/jsyn/ports/UnitFunctionPort;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 31
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitOscillator;-><init>()V

    .line 32
    new-instance v0, Lcom/jsyn/ports/UnitFunctionPort;

    const-string v1, "Function"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitFunctionPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FunctionOscillator;->function:Lcom/jsyn/ports/UnitFunctionPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FunctionOscillator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 33
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 13
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 37
    iget-object v0, p0, Lcom/jsyn/unitgen/FunctionOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 38
    .local v0, "frequencies":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/FunctionOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v1

    .line 39
    .local v1, "amplitudes":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/FunctionOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v2

    .line 41
    .local v2, "outputs":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/FunctionOscillator;->function:Lcom/jsyn/ports/UnitFunctionPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitFunctionPort;->get()Lcom/jsyn/data/Function;

    move-result-object v3

    .line 44
    .local v3, "functionObject":Lcom/jsyn/data/Function;
    iget-object v4, p0, Lcom/jsyn/unitgen/FunctionOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitVariablePort;->getValue()D

    move-result-wide v4

    .line 46
    .local v4, "currentPhase":D
    move v6, p1

    .local v6, "i":I
    :goto_0
    if-ge v6, p2, :cond_0

    .line 48
    aget-wide v7, v0, v6

    invoke-virtual {p0, v7, v8}, Lcom/jsyn/unitgen/FunctionOscillator;->convertFrequencyToPhaseIncrement(D)D

    move-result-wide v7

    .line 49
    .local v7, "phaseIncrement":D
    invoke-virtual {p0, v4, v5, v7, v8}, Lcom/jsyn/unitgen/FunctionOscillator;->incrementWrapPhase(DD)D

    move-result-wide v4

    .line 50
    invoke-interface {v3, v4, v5}, Lcom/jsyn/data/Function;->evaluate(D)D

    move-result-wide v9

    .line 51
    .local v9, "value":D
    aget-wide v11, v1, v6

    mul-double/2addr v11, v9

    aput-wide v11, v2, v6

    .line 46
    .end local v7    # "phaseIncrement":D
    .end local v9    # "value":D
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 55
    .end local v6    # "i":I
    :cond_0
    iget-object v6, p0, Lcom/jsyn/unitgen/FunctionOscillator;->phase:Lcom/jsyn/ports/UnitVariablePort;

    invoke-virtual {v6, v4, v5}, Lcom/jsyn/ports/UnitVariablePort;->setValue(D)V

    .line 56
    return-void
.end method
