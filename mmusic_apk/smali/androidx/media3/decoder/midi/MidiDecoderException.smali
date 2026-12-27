.class public final Landroidx/media3/decoder/midi/MidiDecoderException;
.super Landroidx/media3/decoder/DecoderException;
.source "MidiDecoderException.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "cause"    # Ljava/lang/Throwable;

    .line 26
    invoke-direct {p0, p1, p2}, Landroidx/media3/decoder/DecoderException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 27
    return-void
.end method
