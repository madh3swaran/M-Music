.class public Lcom/jsyn/unitgen/SpectralIFFT;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "SpectralIFFT.java"


# instance fields
.field private buffer:[D

.field private cursor:I

.field public input:Lcom/jsyn/ports/UnitSpectralInputPort;

.field private localSpectrum:Lcom/jsyn/data/Spectrum;

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field private window:Lcom/jsyn/data/SpectralWindow;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 38
    invoke-static {}, Lcom/jsyn/unitgen/RectangularWindow;->getInstance()Lcom/jsyn/unitgen/RectangularWindow;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralIFFT;->window:Lcom/jsyn/data/SpectralWindow;

    .line 42
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    invoke-direct {v0}, Lcom/jsyn/ports/UnitOutputPort;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralIFFT;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SpectralIFFT;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 43
    new-instance v0, Lcom/jsyn/ports/UnitSpectralInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitSpectralInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralIFFT;->input:Lcom/jsyn/ports/UnitSpectralInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SpectralIFFT;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 8
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 48
    iget-object v0, p0, Lcom/jsyn/unitgen/SpectralIFFT;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v0

    .line 50
    .local v0, "outputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/SpectralIFFT;->buffer:[D

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 51
    iget-object v1, p0, Lcom/jsyn/unitgen/SpectralIFFT;->input:Lcom/jsyn/ports/UnitSpectralInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitSpectralInputPort;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 52
    iget-object v1, p0, Lcom/jsyn/unitgen/SpectralIFFT;->input:Lcom/jsyn/ports/UnitSpectralInputPort;

    invoke-virtual {v1}, Lcom/jsyn/ports/UnitSpectralInputPort;->getSpectrum()Lcom/jsyn/data/Spectrum;

    move-result-object v1

    .line 53
    .local v1, "spectrum":Lcom/jsyn/data/Spectrum;
    invoke-virtual {v1}, Lcom/jsyn/data/Spectrum;->size()I

    move-result v3

    .line 54
    .local v3, "size":I
    new-instance v4, Lcom/jsyn/data/Spectrum;

    invoke-direct {v4, v3}, Lcom/jsyn/data/Spectrum;-><init>(I)V

    iput-object v4, p0, Lcom/jsyn/unitgen/SpectralIFFT;->localSpectrum:Lcom/jsyn/data/Spectrum;

    .line 55
    iget-object v4, p0, Lcom/jsyn/unitgen/SpectralIFFT;->localSpectrum:Lcom/jsyn/data/Spectrum;

    invoke-virtual {v4}, Lcom/jsyn/data/Spectrum;->getReal()[D

    move-result-object v4

    iput-object v4, p0, Lcom/jsyn/unitgen/SpectralIFFT;->buffer:[D

    .line 56
    iput v2, p0, Lcom/jsyn/unitgen/SpectralIFFT;->cursor:I

    .line 57
    .end local v1    # "spectrum":Lcom/jsyn/data/Spectrum;
    .end local v3    # "size":I
    goto :goto_1

    .line 58
    :cond_0
    move v1, p1

    .local v1, "i":I
    :goto_0
    if-ge v1, p2, :cond_1

    .line 59
    const-wide/16 v3, 0x0

    aput-wide v3, v0, v1

    .line 58
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 64
    .end local v1    # "i":I
    :cond_1
    :goto_1
    iget-object v1, p0, Lcom/jsyn/unitgen/SpectralIFFT;->buffer:[D

    if-eqz v1, :cond_4

    .line 65
    move v1, p1

    .restart local v1    # "i":I
    :goto_2
    if-ge v1, p2, :cond_4

    .line 66
    iget v3, p0, Lcom/jsyn/unitgen/SpectralIFFT;->cursor:I

    if-nez v3, :cond_2

    .line 67
    iget-object v3, p0, Lcom/jsyn/unitgen/SpectralIFFT;->input:Lcom/jsyn/ports/UnitSpectralInputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitSpectralInputPort;->getSpectrum()Lcom/jsyn/data/Spectrum;

    move-result-object v3

    .line 68
    .local v3, "spectrum":Lcom/jsyn/data/Spectrum;
    iget-object v4, p0, Lcom/jsyn/unitgen/SpectralIFFT;->localSpectrum:Lcom/jsyn/data/Spectrum;

    invoke-virtual {v3, v4}, Lcom/jsyn/data/Spectrum;->copyTo(Lcom/jsyn/data/Spectrum;)V

    .line 69
    iget-object v4, p0, Lcom/jsyn/unitgen/SpectralIFFT;->buffer:[D

    array-length v4, v4

    iget-object v5, p0, Lcom/jsyn/unitgen/SpectralIFFT;->localSpectrum:Lcom/jsyn/data/Spectrum;

    invoke-virtual {v5}, Lcom/jsyn/data/Spectrum;->getReal()[D

    move-result-object v5

    iget-object v6, p0, Lcom/jsyn/unitgen/SpectralIFFT;->localSpectrum:Lcom/jsyn/data/Spectrum;

    .line 70
    invoke-virtual {v6}, Lcom/jsyn/data/Spectrum;->getImaginary()[D

    move-result-object v6

    .line 69
    invoke-static {v4, v5, v6}, Lcom/softsynth/math/FourierMath;->ifft(I[D[D)V

    .line 73
    .end local v3    # "spectrum":Lcom/jsyn/data/Spectrum;
    :cond_2
    iget-object v3, p0, Lcom/jsyn/unitgen/SpectralIFFT;->buffer:[D

    iget v4, p0, Lcom/jsyn/unitgen/SpectralIFFT;->cursor:I

    aget-wide v4, v3, v4

    iget-object v3, p0, Lcom/jsyn/unitgen/SpectralIFFT;->window:Lcom/jsyn/data/SpectralWindow;

    iget v6, p0, Lcom/jsyn/unitgen/SpectralIFFT;->cursor:I

    invoke-interface {v3, v6}, Lcom/jsyn/data/SpectralWindow;->get(I)D

    move-result-wide v6

    mul-double/2addr v4, v6

    aput-wide v4, v0, v1

    .line 74
    iget v3, p0, Lcom/jsyn/unitgen/SpectralIFFT;->cursor:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/jsyn/unitgen/SpectralIFFT;->cursor:I

    .line 75
    iget v3, p0, Lcom/jsyn/unitgen/SpectralIFFT;->cursor:I

    iget-object v4, p0, Lcom/jsyn/unitgen/SpectralIFFT;->buffer:[D

    array-length v4, v4

    if-ne v3, v4, :cond_3

    .line 76
    iput v2, p0, Lcom/jsyn/unitgen/SpectralIFFT;->cursor:I

    .line 65
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 80
    .end local v1    # "i":I
    :cond_4
    return-void
.end method

.method public getWindow()Lcom/jsyn/data/SpectralWindow;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/jsyn/unitgen/SpectralIFFT;->window:Lcom/jsyn/data/SpectralWindow;

    return-object v0
.end method

.method public setWindow(Lcom/jsyn/data/SpectralWindow;)V
    .locals 0
    .param p1, "window"    # Lcom/jsyn/data/SpectralWindow;

    .line 90
    iput-object p1, p0, Lcom/jsyn/unitgen/SpectralIFFT;->window:Lcom/jsyn/data/SpectralWindow;

    .line 91
    return-void
.end method
