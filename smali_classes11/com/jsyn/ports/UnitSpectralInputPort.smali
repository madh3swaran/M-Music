.class public Lcom/jsyn/ports/UnitSpectralInputPort;
.super Lcom/jsyn/ports/UnitPort;
.source "UnitSpectralInputPort.java"

# interfaces
.implements Lcom/jsyn/ports/ConnectableInput;


# instance fields
.field private other:Lcom/jsyn/ports/UnitSpectralOutputPort;

.field private spectrum:Lcom/jsyn/data/Spectrum;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    const-string v0, "Output"

    invoke-direct {p0, v0}, Lcom/jsyn/ports/UnitSpectralInputPort;-><init>(Ljava/lang/String;)V

    .line 28
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .line 31
    invoke-direct {p0, p1}, Lcom/jsyn/ports/UnitPort;-><init>(Ljava/lang/String;)V

    .line 32
    return-void
.end method


# virtual methods
.method public connect(Lcom/jsyn/ports/ConnectableOutput;)V
    .locals 2
    .param p1, "other"    # Lcom/jsyn/ports/ConnectableOutput;

    .line 48
    instance-of v0, p1, Lcom/jsyn/ports/UnitSpectralOutputPort;

    if-eqz v0, :cond_0

    .line 49
    move-object v0, p1

    check-cast v0, Lcom/jsyn/ports/UnitSpectralOutputPort;

    iput-object v0, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->other:Lcom/jsyn/ports/UnitSpectralOutputPort;

    .line 54
    return-void

    .line 51
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Can only connect UnitSpectralOutputPort to UnitSpectralInputPort!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public disconnect(Lcom/jsyn/ports/ConnectableOutput;)V
    .locals 1
    .param p1, "other"    # Lcom/jsyn/ports/ConnectableOutput;

    .line 58
    iget-object v0, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->other:Lcom/jsyn/ports/UnitSpectralOutputPort;

    if-ne v0, p1, :cond_0

    .line 59
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->other:Lcom/jsyn/ports/UnitSpectralOutputPort;

    .line 61
    :cond_0
    return-void
.end method

.method public getPortBlockPart()Lcom/jsyn/ports/PortBlockPart;
    .locals 1

    .line 65
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSpectrum()Lcom/jsyn/data/Spectrum;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->other:Lcom/jsyn/ports/UnitSpectralOutputPort;

    if-nez v0, :cond_0

    .line 40
    iget-object v0, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->spectrum:Lcom/jsyn/data/Spectrum;

    return-object v0

    .line 42
    :cond_0
    iget-object v0, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->other:Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitSpectralOutputPort;->getSpectrum()Lcom/jsyn/data/Spectrum;

    move-result-object v0

    return-object v0
.end method

.method public isAvailable()Z
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->other:Lcom/jsyn/ports/UnitSpectralOutputPort;

    if-eqz v0, :cond_0

    .line 77
    iget-object v0, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->other:Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitSpectralOutputPort;->isAvailable()Z

    move-result v0

    return v0

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->spectrum:Lcom/jsyn/data/Spectrum;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public pullData(JII)V
    .locals 1
    .param p1, "frameCount"    # J
    .param p3, "start"    # I
    .param p4, "limit"    # I

    .line 70
    iget-object v0, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->other:Lcom/jsyn/ports/UnitSpectralOutputPort;

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->other:Lcom/jsyn/ports/UnitSpectralOutputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitSpectralOutputPort;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/jsyn/unitgen/UnitGenerator;->pullData(JII)V

    .line 73
    :cond_0
    return-void
.end method

.method public setSpectrum(Lcom/jsyn/data/Spectrum;)V
    .locals 0
    .param p1, "spectrum"    # Lcom/jsyn/data/Spectrum;

    .line 35
    iput-object p1, p0, Lcom/jsyn/ports/UnitSpectralInputPort;->spectrum:Lcom/jsyn/data/Spectrum;

    .line 36
    return-void
.end method
