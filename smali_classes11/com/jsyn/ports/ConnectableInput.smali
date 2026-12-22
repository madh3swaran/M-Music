.class public interface abstract Lcom/jsyn/ports/ConnectableInput;
.super Ljava/lang/Object;
.source "ConnectableInput.java"


# virtual methods
.method public abstract connect(Lcom/jsyn/ports/ConnectableOutput;)V
.end method

.method public abstract disconnect(Lcom/jsyn/ports/ConnectableOutput;)V
.end method

.method public abstract getPortBlockPart()Lcom/jsyn/ports/PortBlockPart;
.end method

.method public abstract pullData(JII)V
.end method
