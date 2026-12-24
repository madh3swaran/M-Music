.class public Lcom/mady/mmusic/util/RustCore;
.super Ljava/lang/Object;

# static fields
.field private static loaded:Z

# direct methods
.method static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "mmusic_core"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/mady/mmusic/util/RustCore;->loaded:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    sput-boolean v0, Lcom/mady/mmusic/util/RustCore;->loaded:Z

    :goto_0
    return-void
.end method

.method public static isNativeLoaded()Z
    .locals 1

    sget-boolean v0, Lcom/mady/mmusic/util/RustCore;->loaded:Z

    return v0
.end method

.method public static native nativeMagicNumber()I
.end method

.method public static native nativeMixSeed(IJ)J
.end method
