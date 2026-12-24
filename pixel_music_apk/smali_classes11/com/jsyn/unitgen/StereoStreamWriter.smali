.class public Lcom/jsyn/unitgen/StereoStreamWriter;
.super Lcom/jsyn/unitgen/UnitStreamWriter;
.source "StereoStreamWriter.java"


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 32
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitStreamWriter;-><init>()V

    .line 33
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x2

    const-string v2, "Input"

    invoke-direct {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/StereoStreamWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/StereoStreamWriter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 34
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 6
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 38
    iget-object v0, p0, Lcom/jsyn/unitgen/StereoStreamWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v0

    .line 39
    .local v0, "leftInputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/StereoStreamWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v1

    .line 40
    .local v1, "rightInputs":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/StereoStreamWriter;->outputStream:Lcom/jsyn/io/AudioOutputStream;

    .line 41
    .local v2, "output":Lcom/jsyn/io/AudioOutputStream;
    if-eqz v2, :cond_1

    .line 43
    move v3, p1

    .local v3, "i":I
    :goto_0
    if-ge v3, p2, :cond_0

    .line 44
    :try_start_0
    aget-wide v4, v0, v3

    invoke-interface {v2, v4, v5}, Lcom/jsyn/io/AudioOutputStream;->write(D)V

    .line 45
    aget-wide v4, v1, v3

    invoke-interface {v2, v4, v5}, Lcom/jsyn/io/AudioOutputStream;->write(D)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 47
    .end local v3    # "i":I
    :catch_0
    move-exception v3

    .line 48
    .local v3, "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 49
    const/4 v2, 0x0

    goto :goto_1

    .line 50
    .end local v3    # "e":Ljava/io/IOException;
    :cond_0
    nop

    .line 52
    :cond_1
    :goto_1
    return-void
.end method
