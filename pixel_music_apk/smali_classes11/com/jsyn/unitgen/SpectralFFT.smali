.class public Lcom/jsyn/unitgen/SpectralFFT;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "SpectralFFT.java"


# instance fields
.field private buffer:[D

.field private cursor:I

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field private offset:I

.field public output:Lcom/jsyn/ports/UnitSpectralOutputPort;

.field private running:Z

.field private sizeLog2:I

.field private window:Lcom/jsyn/data/SpectralWindow;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    const/16 v0, 0x9

    invoke-direct {p0, v0}, Lcom/jsyn/unitgen/SpectralFFT;-><init>(I)V

    .line 52
    return-void
.end method

.method public constructor <init>(I)V
    .locals 3
    .param p1, "sizeLog2"    # I

    .line 57
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 44
    invoke-static {}, Lcom/jsyn/unitgen/RectangularWindow;->getInstance()Lcom/jsyn/unitgen/RectangularWindow;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->window:Lcom/jsyn/data/SpectralWindow;

    .line 58
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SpectralFFT;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 59
    new-instance v0, Lcom/jsyn/ports/UnitSpectralOutputPort;

    const/4 v1, 0x1

    shl-int/2addr v1, p1

    const-string v2, "Output"

    invoke-direct {v0, v2, v1}, Lcom/jsyn/ports/UnitSpectralOutputPort;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->output:Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SpectralFFT;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 60
    invoke-virtual {p0, p1}, Lcom/jsyn/unitgen/SpectralFFT;->setSizeLog2(I)V

    .line 61
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 10
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 81
    iget-boolean v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->running:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 82
    iget v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->sizeLog2:I

    shl-int v0, v2, v0

    sub-int/2addr v0, v2

    .line 83
    .local v0, "mask":I
    invoke-virtual {p0}, Lcom/jsyn/unitgen/SpectralFFT;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v3

    invoke-virtual {v3}, Lcom/jsyn/engine/SynthesisEngine;->getFrameCount()J

    move-result-wide v3

    iget v5, p0, Lcom/jsyn/unitgen/SpectralFFT;->offset:I

    int-to-long v5, v5

    sub-long/2addr v3, v5

    int-to-long v5, v0

    and-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_0

    .line 84
    iput-boolean v2, p0, Lcom/jsyn/unitgen/SpectralFFT;->running:Z

    .line 85
    iput v1, p0, Lcom/jsyn/unitgen/SpectralFFT;->cursor:I

    .line 89
    .end local v0    # "mask":I
    :cond_0
    iget-boolean v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->running:Z

    if-eqz v0, :cond_2

    .line 90
    iget-object v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 91
    .local v0, "inputs":[D
    move v3, p1

    .local v3, "i":I
    :goto_0
    if-ge v3, p2, :cond_2

    .line 92
    iget-object v4, p0, Lcom/jsyn/unitgen/SpectralFFT;->buffer:[D

    iget v5, p0, Lcom/jsyn/unitgen/SpectralFFT;->cursor:I

    aget-wide v6, v0, v3

    iget-object v8, p0, Lcom/jsyn/unitgen/SpectralFFT;->window:Lcom/jsyn/data/SpectralWindow;

    iget v9, p0, Lcom/jsyn/unitgen/SpectralFFT;->cursor:I

    invoke-interface {v8, v9}, Lcom/jsyn/data/SpectralWindow;->get(I)D

    move-result-wide v8

    mul-double/2addr v6, v8

    aput-wide v6, v4, v5

    .line 93
    iget v4, p0, Lcom/jsyn/unitgen/SpectralFFT;->cursor:I

    add-int/2addr v4, v2

    iput v4, p0, Lcom/jsyn/unitgen/SpectralFFT;->cursor:I

    .line 95
    iget v4, p0, Lcom/jsyn/unitgen/SpectralFFT;->cursor:I

    iget-object v5, p0, Lcom/jsyn/unitgen/SpectralFFT;->buffer:[D

    array-length v5, v5

    if-ne v4, v5, :cond_1

    .line 96
    iget-object v4, p0, Lcom/jsyn/unitgen/SpectralFFT;->output:Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitSpectralOutputPort;->getSpectrum()Lcom/jsyn/data/Spectrum;

    move-result-object v4

    .line 97
    .local v4, "spectrum":Lcom/jsyn/data/Spectrum;
    invoke-virtual {v4}, Lcom/jsyn/data/Spectrum;->getImaginary()[D

    move-result-object v5

    const-wide/16 v6, 0x0

    invoke-static {v5, v6, v7}, Ljava/util/Arrays;->fill([DD)V

    .line 98
    iget-object v5, p0, Lcom/jsyn/unitgen/SpectralFFT;->buffer:[D

    array-length v5, v5

    invoke-virtual {v4}, Lcom/jsyn/data/Spectrum;->getReal()[D

    move-result-object v6

    invoke-virtual {v4}, Lcom/jsyn/data/Spectrum;->getImaginary()[D

    move-result-object v7

    invoke-static {v5, v6, v7}, Lcom/softsynth/math/FourierMath;->fft(I[D[D)V

    .line 99
    iget-object v5, p0, Lcom/jsyn/unitgen/SpectralFFT;->output:Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-virtual {v5}, Lcom/jsyn/ports/UnitSpectralOutputPort;->advance()V

    .line 100
    iput v1, p0, Lcom/jsyn/unitgen/SpectralFFT;->cursor:I

    .line 91
    .end local v4    # "spectrum":Lcom/jsyn/data/Spectrum;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 104
    .end local v0    # "inputs":[D
    .end local v3    # "i":I
    :cond_2
    return-void
.end method

.method public getOffset()I
    .locals 1

    .line 127
    iget v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->offset:I

    return v0
.end method

.method public getSizeLog2()I
    .locals 1

    .line 76
    iget v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->sizeLog2:I

    return v0
.end method

.method public getWindow()Lcom/jsyn/data/SpectralWindow;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->window:Lcom/jsyn/data/SpectralWindow;

    return-object v0
.end method

.method public setOffset(I)V
    .locals 0
    .param p1, "offset"    # I

    .line 123
    iput p1, p0, Lcom/jsyn/unitgen/SpectralFFT;->offset:I

    .line 124
    return-void
.end method

.method public setSizeLog2(I)V
    .locals 2
    .param p1, "sizeLog2"    # I

    .line 69
    iput p1, p0, Lcom/jsyn/unitgen/SpectralFFT;->sizeLog2:I

    .line 70
    iget-object v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->output:Lcom/jsyn/ports/UnitSpectralOutputPort;

    const/4 v1, 0x1

    shl-int/2addr v1, p1

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitSpectralOutputPort;->setSize(I)V

    .line 71
    iget-object v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->output:Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitSpectralOutputPort;->getSpectrum()Lcom/jsyn/data/Spectrum;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/data/Spectrum;->getReal()[D

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->buffer:[D

    .line 72
    const/4 v0, 0x0

    iput v0, p0, Lcom/jsyn/unitgen/SpectralFFT;->cursor:I

    .line 73
    return-void
.end method

.method public setWindow(Lcom/jsyn/data/SpectralWindow;)V
    .locals 0
    .param p1, "window"    # Lcom/jsyn/data/SpectralWindow;

    .line 114
    iput-object p1, p0, Lcom/jsyn/unitgen/SpectralFFT;->window:Lcom/jsyn/data/SpectralWindow;

    .line 115
    return-void
.end method
