.class public Lcom/jsyn/ports/UnitSpectralOutputPort;
.super Lcom/jsyn/ports/UnitPort;
.source "UnitSpectralOutputPort.java"

# interfaces
.implements Lcom/jsyn/ports/ConnectableOutput;


# instance fields
.field private available:Z

.field private spectrum:Lcom/jsyn/data/Spectrum;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    const-string v0, "Output"

    invoke-direct {p0, v0}, Lcom/jsyn/ports/UnitSpectralOutputPort;-><init>(Ljava/lang/String;)V

    .line 27
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "size"    # I

    .line 30
    const-string v0, "Output"

    invoke-direct {p0, v0, p1}, Lcom/jsyn/ports/UnitSpectralOutputPort;-><init>(Ljava/lang/String;I)V

    .line 31
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 34
    invoke-direct {p0, p1}, Lcom/jsyn/ports/UnitPort;-><init>(Ljava/lang/String;)V

    .line 35
    new-instance v0, Lcom/jsyn/data/Spectrum;

    invoke-direct {v0}, Lcom/jsyn/data/Spectrum;-><init>()V

    iput-object v0, p0, Lcom/jsyn/ports/UnitSpectralOutputPort;->spectrum:Lcom/jsyn/data/Spectrum;

    .line 36
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "size"    # I

    .line 39
    invoke-direct {p0, p1}, Lcom/jsyn/ports/UnitPort;-><init>(Ljava/lang/String;)V

    .line 40
    new-instance v0, Lcom/jsyn/data/Spectrum;

    invoke-direct {v0, p2}, Lcom/jsyn/data/Spectrum;-><init>(I)V

    iput-object v0, p0, Lcom/jsyn/ports/UnitSpectralOutputPort;->spectrum:Lcom/jsyn/data/Spectrum;

    .line 41
    return-void
.end method


# virtual methods
.method public advance()V
    .locals 1

    .line 52
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/ports/UnitSpectralOutputPort;->available:Z

    .line 53
    return-void
.end method

.method public connect(Lcom/jsyn/ports/ConnectableInput;)V
    .locals 0
    .param p1, "other"    # Lcom/jsyn/ports/ConnectableInput;

    .line 57
    invoke-interface {p1, p0}, Lcom/jsyn/ports/ConnectableInput;->connect(Lcom/jsyn/ports/ConnectableOutput;)V

    .line 58
    return-void
.end method

.method public disconnect(Lcom/jsyn/ports/ConnectableInput;)V
    .locals 0
    .param p1, "other"    # Lcom/jsyn/ports/ConnectableInput;

    .line 62
    invoke-interface {p1, p0}, Lcom/jsyn/ports/ConnectableInput;->disconnect(Lcom/jsyn/ports/ConnectableOutput;)V

    .line 63
    return-void
.end method

.method public getSpectrum()Lcom/jsyn/data/Spectrum;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/jsyn/ports/UnitSpectralOutputPort;->spectrum:Lcom/jsyn/data/Spectrum;

    return-object v0
.end method

.method public isAvailable()Z
    .locals 1

    .line 66
    iget-boolean v0, p0, Lcom/jsyn/ports/UnitSpectralOutputPort;->available:Z

    return v0
.end method

.method public setSize(I)V
    .locals 1
    .param p1, "size"    # I

    .line 44
    iget-object v0, p0, Lcom/jsyn/ports/UnitSpectralOutputPort;->spectrum:Lcom/jsyn/data/Spectrum;

    invoke-virtual {v0, p1}, Lcom/jsyn/data/Spectrum;->setSize(I)V

    .line 45
    return-void
.end method
