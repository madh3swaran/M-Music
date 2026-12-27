.class public Lcom/jsyn/unitgen/MonoStreamWriter;
.super Lcom/jsyn/unitgen/UnitStreamWriter;
.source "MonoStreamWriter.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitStreamWriter;-><init>()V

    .line 33
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Input"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/MonoStreamWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/MonoStreamWriter;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 34
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 4
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 38
    iget-object v0, p0, Lcom/jsyn/unitgen/MonoStreamWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 39
    .local v0, "inputs":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/MonoStreamWriter;->outputStream:Lcom/jsyn/io/AudioOutputStream;

    .line 40
    .local v1, "output":Lcom/jsyn/io/AudioOutputStream;
    if-eqz v1, :cond_0

    .line 41
    sub-int v2, p2, p1

    .line 43
    .local v2, "count":I
    :try_start_0
    invoke-interface {v1, v0, p1, v2}, Lcom/jsyn/io/AudioOutputStream;->write([DII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    goto :goto_0

    .line 44
    :catch_0
    move-exception v3

    .line 47
    .end local v2    # "count":I
    :cond_0
    :goto_0
    return-void
.end method
