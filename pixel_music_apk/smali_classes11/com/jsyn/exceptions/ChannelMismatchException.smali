.class public Lcom/jsyn/exceptions/ChannelMismatchException;
.super Ljava/lang/RuntimeException;
.source "ChannelMismatchException.java"


# static fields
.field private static final serialVersionUID:J = -0x4a2e0d3d0079ae87L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "message"    # Ljava/lang/String;

    .line 27
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 28
    return-void
.end method
