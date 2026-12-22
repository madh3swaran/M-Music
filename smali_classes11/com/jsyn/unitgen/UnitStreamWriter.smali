.class public abstract Lcom/jsyn/unitgen/UnitStreamWriter;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "UnitStreamWriter.java"

# interfaces
.implements Lcom/jsyn/unitgen/UnitSink;


# instance fields
.field public input:Lcom/jsyn/ports/UnitInputPort;

.field protected outputStream:Lcom/jsyn/io/AudioOutputStream;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    return-void
.end method


# virtual methods
.method public getInput()Lcom/jsyn/ports/UnitInputPort;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitStreamWriter;->input:Lcom/jsyn/ports/UnitInputPort;

    return-object v0
.end method

.method public getOutputStream()Lcom/jsyn/io/AudioOutputStream;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitStreamWriter;->outputStream:Lcom/jsyn/io/AudioOutputStream;

    return-object v0
.end method

.method public isStartRequired()Z
    .locals 1

    .line 46
    const/4 v0, 0x1

    return v0
.end method

.method public setOutputStream(Lcom/jsyn/io/AudioOutputStream;)V
    .locals 0
    .param p1, "outputStream"    # Lcom/jsyn/io/AudioOutputStream;

    .line 38
    iput-object p1, p0, Lcom/jsyn/unitgen/UnitStreamWriter;->outputStream:Lcom/jsyn/io/AudioOutputStream;

    .line 39
    return-void
.end method
