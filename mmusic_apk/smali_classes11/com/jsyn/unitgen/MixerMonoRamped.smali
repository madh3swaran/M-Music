.class public Lcom/jsyn/unitgen/MixerMonoRamped;
.super Lcom/jsyn/unitgen/MixerMono;
.source "MixerMonoRamped.java"


# instance fields
.field private amplitudeUnzipper:Lcom/jsyn/unitgen/Unzipper;

.field private unzippers:[Lcom/jsyn/unitgen/Unzipper;


# direct methods
.method public constructor <init>(I)V
    .locals 3
    .param p1, "numInputs"    # I

    .line 30
    invoke-direct {p0, p1}, Lcom/jsyn/unitgen/MixerMono;-><init>(I)V

    .line 31
    new-array v0, p1, [Lcom/jsyn/unitgen/Unzipper;

    iput-object v0, p0, Lcom/jsyn/unitgen/MixerMonoRamped;->unzippers:[Lcom/jsyn/unitgen/Unzipper;

    .line 32
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 33
    iget-object v1, p0, Lcom/jsyn/unitgen/MixerMonoRamped;->unzippers:[Lcom/jsyn/unitgen/Unzipper;

    new-instance v2, Lcom/jsyn/unitgen/Unzipper;

    invoke-direct {v2}, Lcom/jsyn/unitgen/Unzipper;-><init>()V

    aput-object v2, v1, v0

    .line 32
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 35
    .end local v0    # "i":I
    :cond_0
    new-instance v0, Lcom/jsyn/unitgen/Unzipper;

    invoke-direct {v0}, Lcom/jsyn/unitgen/Unzipper;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/MixerMonoRamped;->amplitudeUnzipper:Lcom/jsyn/unitgen/Unzipper;

    .line 36
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 12
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 40
    iget-object v0, p0, Lcom/jsyn/unitgen/MixerMonoRamped;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v0

    .line 41
    .local v0, "amplitudes":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/MixerMonoRamped;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2, v1}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v1

    .line 42
    .local v1, "outputs":[D
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_1

    .line 43
    const-wide/16 v3, 0x0

    .line 44
    .local v3, "sum":D
    const/4 v5, 0x0

    .local v5, "n":I
    :goto_1
    iget-object v6, p0, Lcom/jsyn/unitgen/MixerMonoRamped;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6}, Lcom/jsyn/ports/UnitInputPort;->getNumParts()I

    move-result v6

    if-ge v5, v6, :cond_0

    .line 45
    iget-object v6, p0, Lcom/jsyn/unitgen/MixerMonoRamped;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v6, v5}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v6

    .line 46
    .local v6, "inputs":[D
    iget-object v7, p0, Lcom/jsyn/unitgen/MixerMonoRamped;->gain:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v7, v5}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v7

    .line 47
    .local v7, "gains":[D
    iget-object v8, p0, Lcom/jsyn/unitgen/MixerMonoRamped;->unzippers:[Lcom/jsyn/unitgen/Unzipper;

    aget-object v8, v8, v5

    aget-wide v9, v7, v2

    invoke-virtual {v8, v9, v10}, Lcom/jsyn/unitgen/Unzipper;->smooth(D)D

    move-result-wide v8

    .line 48
    .local v8, "smoothGain":D
    aget-wide v10, v6, v2

    mul-double/2addr v10, v8

    add-double/2addr v3, v10

    .line 44
    .end local v6    # "inputs":[D
    .end local v7    # "gains":[D
    .end local v8    # "smoothGain":D
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 50
    .end local v5    # "n":I
    :cond_0
    iget-object v5, p0, Lcom/jsyn/unitgen/MixerMonoRamped;->amplitudeUnzipper:Lcom/jsyn/unitgen/Unzipper;

    aget-wide v6, v0, v2

    invoke-virtual {v5, v6, v7}, Lcom/jsyn/unitgen/Unzipper;->smooth(D)D

    move-result-wide v5

    mul-double/2addr v5, v3

    aput-wide v5, v1, v2

    .line 42
    .end local v3    # "sum":D
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 52
    .end local v2    # "i":I
    :cond_1
    return-void
.end method
