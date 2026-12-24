.class public Lcom/jsyn/unitgen/SpectralFilter;
.super Lcom/jsyn/unitgen/Circuit;
.source "SpectralFilter.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSink;
.implements Lcom/jsyn/unitgen/UnitSource;


# instance fields
.field private ffts:[Lcom/jsyn/unitgen/SpectralFFT;

.field private iffts:[Lcom/jsyn/unitgen/SpectralIFFT;

.field private inlet:Lcom/jsyn/unitgen/PassThrough;

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field private sum:Lcom/jsyn/unitgen/PassThrough;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 59
    const/4 v0, 0x2

    const/16 v1, 0x9

    invoke-direct {p0, v0, v1}, Lcom/jsyn/unitgen/SpectralFilter;-><init>(II)V

    .line 60
    return-void
.end method

.method public constructor <init>(II)V
    .locals 4
    .param p1, "numFFTs"    # I
    .param p2, "sizeLog2"    # I

    .line 66
    invoke-direct {p0}, Lcom/jsyn/unitgen/Circuit;-><init>()V

    .line 67
    new-instance v0, Lcom/jsyn/unitgen/PassThrough;

    invoke-direct {v0}, Lcom/jsyn/unitgen/PassThrough;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralFilter;->inlet:Lcom/jsyn/unitgen/PassThrough;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SpectralFilter;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 68
    new-instance v0, Lcom/jsyn/unitgen/PassThrough;

    invoke-direct {v0}, Lcom/jsyn/unitgen/PassThrough;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralFilter;->sum:Lcom/jsyn/unitgen/PassThrough;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/SpectralFilter;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 69
    new-array v0, p1, [Lcom/jsyn/unitgen/SpectralFFT;

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralFilter;->ffts:[Lcom/jsyn/unitgen/SpectralFFT;

    .line 70
    new-array v0, p1, [Lcom/jsyn/unitgen/SpectralIFFT;

    iput-object v0, p0, Lcom/jsyn/unitgen/SpectralFilter;->iffts:[Lcom/jsyn/unitgen/SpectralIFFT;

    .line 71
    const/4 v0, 0x1

    shl-int/2addr v0, p2

    div-int/2addr v0, p1

    .line 72
    .local v0, "offset":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, p1, :cond_0

    .line 73
    iget-object v2, p0, Lcom/jsyn/unitgen/SpectralFilter;->ffts:[Lcom/jsyn/unitgen/SpectralFFT;

    new-instance v3, Lcom/jsyn/unitgen/SpectralFFT;

    invoke-direct {v3, p2}, Lcom/jsyn/unitgen/SpectralFFT;-><init>(I)V

    aput-object v3, v2, v1

    invoke-virtual {p0, v3}, Lcom/jsyn/unitgen/SpectralFilter;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 74
    iget-object v2, p0, Lcom/jsyn/unitgen/SpectralFilter;->inlet:Lcom/jsyn/unitgen/PassThrough;

    iget-object v2, v2, Lcom/jsyn/unitgen/PassThrough;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v3, p0, Lcom/jsyn/unitgen/SpectralFilter;->ffts:[Lcom/jsyn/unitgen/SpectralFFT;

    aget-object v3, v3, v1

    iget-object v3, v3, Lcom/jsyn/unitgen/SpectralFFT;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 75
    iget-object v2, p0, Lcom/jsyn/unitgen/SpectralFilter;->ffts:[Lcom/jsyn/unitgen/SpectralFFT;

    aget-object v2, v2, v1

    mul-int v3, v1, v0

    invoke-virtual {v2, v3}, Lcom/jsyn/unitgen/SpectralFFT;->setOffset(I)V

    .line 77
    iget-object v2, p0, Lcom/jsyn/unitgen/SpectralFilter;->iffts:[Lcom/jsyn/unitgen/SpectralIFFT;

    new-instance v3, Lcom/jsyn/unitgen/SpectralIFFT;

    invoke-direct {v3}, Lcom/jsyn/unitgen/SpectralIFFT;-><init>()V

    aput-object v3, v2, v1

    invoke-virtual {p0, v3}, Lcom/jsyn/unitgen/SpectralFilter;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 78
    iget-object v2, p0, Lcom/jsyn/unitgen/SpectralFilter;->iffts:[Lcom/jsyn/unitgen/SpectralIFFT;

    aget-object v2, v2, v1

    iget-object v2, v2, Lcom/jsyn/unitgen/SpectralIFFT;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v3, p0, Lcom/jsyn/unitgen/SpectralFilter;->sum:Lcom/jsyn/unitgen/PassThrough;

    iget-object v3, v3, Lcom/jsyn/unitgen/PassThrough;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 72
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 80
    .end local v1    # "i":I
    :cond_0
    invoke-static {p2}, Lcom/jsyn/data/SpectralWindowFactory;->getHammingWindow(I)Lcom/jsyn/data/HammingWindow;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/SpectralFilter;->setWindow(Lcom/jsyn/data/SpectralWindow;)V

    .line 82
    iget-object v1, p0, Lcom/jsyn/unitgen/SpectralFilter;->inlet:Lcom/jsyn/unitgen/PassThrough;

    iget-object v1, v1, Lcom/jsyn/unitgen/PassThrough;->input:Lcom/jsyn/ports/UnitInputPort;

    iput-object v1, p0, Lcom/jsyn/unitgen/SpectralFilter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/SpectralFilter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 83
    iget-object v1, p0, Lcom/jsyn/unitgen/SpectralFilter;->sum:Lcom/jsyn/unitgen/PassThrough;

    iget-object v1, v1, Lcom/jsyn/unitgen/PassThrough;->output:Lcom/jsyn/ports/UnitOutputPort;

    iput-object v1, p0, Lcom/jsyn/unitgen/SpectralFilter;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v1}, Lcom/jsyn/unitgen/SpectralFilter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 84
    return-void
.end method


# virtual methods
.method public getInput()Lcom/jsyn/ports/UnitInputPort;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/jsyn/unitgen/SpectralFilter;->input:Lcom/jsyn/ports/UnitInputPort;

    return-object v0
.end method

.method public getOutput()Lcom/jsyn/ports/UnitOutputPort;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/jsyn/unitgen/SpectralFilter;->output:Lcom/jsyn/ports/UnitOutputPort;

    return-object v0
.end method

.method public getSpectralInput(I)Lcom/jsyn/ports/UnitSpectralInputPort;
    .locals 1
    .param p1, "i"    # I

    .line 128
    iget-object v0, p0, Lcom/jsyn/unitgen/SpectralFilter;->iffts:[Lcom/jsyn/unitgen/SpectralIFFT;

    aget-object v0, v0, p1

    iget-object v0, v0, Lcom/jsyn/unitgen/SpectralIFFT;->input:Lcom/jsyn/ports/UnitSpectralInputPort;

    return-object v0
.end method

.method public getSpectralOutput(I)Lcom/jsyn/ports/UnitSpectralOutputPort;
    .locals 1
    .param p1, "i"    # I

    .line 120
    iget-object v0, p0, Lcom/jsyn/unitgen/SpectralFilter;->ffts:[Lcom/jsyn/unitgen/SpectralFFT;

    aget-object v0, v0, p1

    iget-object v0, v0, Lcom/jsyn/unitgen/SpectralFFT;->output:Lcom/jsyn/ports/UnitSpectralOutputPort;

    return-object v0
.end method

.method public getWindow()Lcom/jsyn/data/SpectralWindow;
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/jsyn/unitgen/SpectralFilter;->ffts:[Lcom/jsyn/unitgen/SpectralFFT;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/jsyn/unitgen/SpectralFFT;->getWindow()Lcom/jsyn/data/SpectralWindow;

    move-result-object v0

    return-object v0
.end method

.method public setWindow(Lcom/jsyn/data/SpectralWindow;)V
    .locals 2
    .param p1, "window"    # Lcom/jsyn/data/SpectralWindow;

    .line 99
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/jsyn/unitgen/SpectralFilter;->ffts:[Lcom/jsyn/unitgen/SpectralFFT;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 100
    iget-object v1, p0, Lcom/jsyn/unitgen/SpectralFilter;->ffts:[Lcom/jsyn/unitgen/SpectralFFT;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/jsyn/unitgen/SpectralFFT;->setWindow(Lcom/jsyn/data/SpectralWindow;)V

    .line 101
    iget-object v1, p0, Lcom/jsyn/unitgen/SpectralFilter;->iffts:[Lcom/jsyn/unitgen/SpectralIFFT;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/jsyn/unitgen/SpectralIFFT;->setWindow(Lcom/jsyn/data/SpectralWindow;)V

    .line 99
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 103
    .end local v0    # "i":I
    :cond_0
    return-void
.end method
