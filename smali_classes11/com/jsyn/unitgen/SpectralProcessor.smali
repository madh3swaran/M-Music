.class public abstract Lcom/jsyn/unitgen/SpectralProcessor;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "SpectralProcessor.java"


# instance fields
.field private counter:I

.field public input:Lcom/jsyn/ports/UnitSpectralInputPort;

.field public output:Lcom/jsyn/ports/UnitSpectralOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 37
    new-instance v0, Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-direct {v0}, Lcom/jsyn/ports/UnitSpectralOutputPort;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralProcessor;->output:Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SpectralProcessor;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 38
    new-instance v0, Lcom/jsyn/ports/UnitSpectralInputPort;

    invoke-direct {v0}, Lcom/jsyn/ports/UnitSpectralInputPort;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralProcessor;->input:Lcom/jsyn/ports/UnitSpectralInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SpectralProcessor;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 39
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "size"    # I

    .line 42
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 43
    new-instance v0, Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-direct {v0, p1}, Lcom/jsyn/ports/UnitSpectralOutputPort;-><init>(I)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralProcessor;->output:Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SpectralProcessor;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    new-instance v0, Lcom/jsyn/ports/UnitSpectralInputPort;

    invoke-direct {v0}, Lcom/jsyn/ports/UnitSpectralInputPort;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralProcessor;->input:Lcom/jsyn/ports/UnitSpectralInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SpectralProcessor;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 45
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 4
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 49
    move v0, p1

    .local v0, "i":I
    :goto_0
    if-ge v0, p2, :cond_2

    .line 50
    iget v1, p0, Lcom/jsyn/unitgen/SpectralProcessor;->counter:I

    if-nez v1, :cond_0

    .line 51
    iget-object v1, p0, Lcom/jsyn/unitgen/SpectralProcessor;->input:Lcom/jsyn/ports/UnitSpectralInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitSpectralInputPort;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 52
    iget-object v1, p0, Lcom/jsyn/unitgen/SpectralProcessor;->input:Lcom/jsyn/ports/UnitSpectralInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitSpectralInputPort;->getSpectrum()Lcom/jsyn/data/Spectrum;

    move-result-object v1

    .line 53
    .local v1, "inputSpectrum":Lcom/jsyn/data/Spectrum;
    iget-object v2, p0, Lcom/jsyn/unitgen/SpectralProcessor;->output:Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitSpectralOutputPort;->getSpectrum()Lcom/jsyn/data/Spectrum;

    move-result-object v2

    .line 54
    .local v2, "outputSpectrum":Lcom/jsyn/data/Spectrum;
    invoke-virtual {p0, v1, v2}, Lcom/jsyn/unitgen/SpectralProcessor;->processSpectrum(Lcom/jsyn/data/Spectrum;Lcom/jsyn/data/Spectrum;)V

    .line 56
    iget-object v3, p0, Lcom/jsyn/unitgen/SpectralProcessor;->output:Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitSpectralOutputPort;->advance()V

    .line 57
    invoke-virtual {v1}, Lcom/jsyn/data/Spectrum;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/jsyn/unitgen/SpectralProcessor;->counter:I

    .line 58
    .end local v1    # "inputSpectrum":Lcom/jsyn/data/Spectrum;
    .end local v2    # "outputSpectrum":Lcom/jsyn/data/Spectrum;
    goto :goto_1

    .line 60
    :cond_0
    iget v1, p0, Lcom/jsyn/unitgen/SpectralProcessor;->counter:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/jsyn/unitgen/SpectralProcessor;->counter:I

    .line 49
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 63
    .end local v0    # "i":I
    :cond_2
    return-void
.end method

.method public abstract processSpectrum(Lcom/jsyn/data/Spectrum;Lcom/jsyn/data/Spectrum;)V
.end method
