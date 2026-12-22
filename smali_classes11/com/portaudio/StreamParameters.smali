.class public Lcom/portaudio/StreamParameters;
.super Ljava/lang/Object;
.source "StreamParameters.java"


# instance fields
.field public channelCount:I

.field public device:I

.field public sampleFormat:I

.field public suggestedLatency:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const/4 v0, 0x0

    iput v0, p0, Lcom/portaudio/StreamParameters;->device:I

    .line 48
    const/4 v0, 0x2

    iput v0, p0, Lcom/portaudio/StreamParameters;->channelCount:I

    .line 49
    const/4 v0, 0x1

    iput v0, p0, Lcom/portaudio/StreamParameters;->sampleFormat:I

    .line 50
    const-wide v0, 0x3fa999999999999aL    # 0.05

    iput-wide v0, p0, Lcom/portaudio/StreamParameters;->suggestedLatency:D

    .line 45
    return-void
.end method
