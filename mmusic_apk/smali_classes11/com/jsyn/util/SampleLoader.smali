.class public Lcom/jsyn/util/SampleLoader;
.super Ljava/lang/Object;
.source "SampleLoader.java"


# static fields
.field private static final JS_LOADER_NAME:Ljava/lang/String; = "com.jsyn.util.JavaSoundSampleLoader"

.field private static javaSoundPreferred:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jsyn/util/SampleLoader;->javaSoundPreferred:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createLoader()Lcom/jsyn/util/AudioSampleLoader;
    .locals 2

    .line 53
    const/4 v0, 0x0

    .line 55
    .local v0, "loader":Lcom/jsyn/util/AudioSampleLoader;
    :try_start_0
    sget-boolean v1, Lcom/jsyn/util/SampleLoader;->javaSoundPreferred:Z

    if-eqz v1, :cond_0

    .line 56
    const-string v1, "com.jsyn.util.JavaSoundSampleLoader"

    invoke-static {v1}, Lcom/jsyn/util/JavaTools;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/util/AudioSampleLoader;

    move-object v0, v1

    goto :goto_0

    .line 58
    :cond_0
    new-instance v1, Lcom/jsyn/util/soundfile/CustomSampleLoader;

    invoke-direct {v1}, Lcom/jsyn/util/soundfile/CustomSampleLoader;-><init>()V
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 64
    :goto_0
    goto :goto_1

    .line 62
    :catch_0
    move-exception v1

    .line 63
    .local v1, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_1

    .line 60
    .end local v1    # "e":Ljava/lang/IllegalAccessException;
    :catch_1
    move-exception v1

    .line 61
    .local v1, "e":Ljava/lang/InstantiationException;
    invoke-virtual {v1}, Ljava/lang/InstantiationException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/InstantiationException;
    goto :goto_0

    .line 65
    :goto_1
    return-object v0
.end method

.method public static decodeBigF32ToF32([BII[FI)V
    .locals 6
    .param p0, "audioBytes"    # [B
    .param p1, "offset"    # I
    .param p2, "numBytes"    # I
    .param p3, "data"    # [F
    .param p4, "outputOffset"    # I

    .line 148
    add-int v0, p1, p2

    .line 149
    .local v0, "lastByte":I
    move v1, p1

    .line 150
    .local v1, "byteCursor":I
    move v2, p4

    .line 151
    .local v2, "floatCursor":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 152
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "byteCursor":I
    .local v3, "byteCursor":I
    aget-byte v1, p0, v1

    .line 153
    .local v1, "bits":I
    shl-int/lit8 v4, v1, 0x8

    add-int/lit8 v5, v3, 0x1

    .end local v3    # "byteCursor":I
    .local v5, "byteCursor":I
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    or-int v1, v4, v3

    .line 154
    shl-int/lit8 v3, v1, 0x8

    add-int/lit8 v4, v5, 0x1

    .end local v5    # "byteCursor":I
    .local v4, "byteCursor":I
    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    or-int v1, v3, v5

    .line 155
    shl-int/lit8 v3, v1, 0x8

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "byteCursor":I
    .restart local v5    # "byteCursor":I
    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    or-int v1, v3, v4

    .line 156
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "floatCursor":I
    .local v3, "floatCursor":I
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    aput v4, p3, v2

    .line 157
    .end local v1    # "bits":I
    move v2, v3

    move v1, v5

    goto :goto_0

    .line 158
    .end local v3    # "floatCursor":I
    .end local v5    # "byteCursor":I
    .local v1, "byteCursor":I
    .restart local v2    # "floatCursor":I
    :cond_0
    return-void
.end method

.method public static decodeBigI16ToF32([BII[FI)V
    .locals 9
    .param p0, "audioBytes"    # [B
    .param p1, "offset"    # I
    .param p2, "numBytes"    # I
    .param p3, "data"    # [F
    .param p4, "outputOffset"    # I

    .line 135
    add-int v0, p1, p2

    .line 136
    .local v0, "lastByte":I
    move v1, p1

    .line 137
    .local v1, "byteCursor":I
    move v2, p4

    .line 138
    .local v2, "floatCursor":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 139
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "byteCursor":I
    .local v3, "byteCursor":I
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 140
    .local v1, "hi":I
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "byteCursor":I
    .local v4, "byteCursor":I
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    .line 141
    .local v3, "lo":I
    shl-int/lit8 v5, v1, 0x8

    or-int/2addr v5, v3

    int-to-short v5, v5

    .line 142
    .local v5, "value":S
    add-int/lit8 v6, v2, 0x1

    .end local v2    # "floatCursor":I
    .local v6, "floatCursor":I
    int-to-float v7, v5

    const/high16 v8, 0x38000000

    mul-float/2addr v7, v8

    aput v7, p3, v2

    .line 143
    .end local v1    # "hi":I
    .end local v3    # "lo":I
    .end local v5    # "value":S
    move v1, v4

    move v2, v6

    goto :goto_0

    .line 144
    .end local v4    # "byteCursor":I
    .end local v6    # "floatCursor":I
    .local v1, "byteCursor":I
    .restart local v2    # "floatCursor":I
    :cond_0
    return-void
.end method

.method public static decodeBigI24ToF32([BII[FI)V
    .locals 10
    .param p0, "audioBytes"    # [B
    .param p1, "offset"    # I
    .param p2, "numBytes"    # I
    .param p3, "data"    # [F
    .param p4, "outputOffset"    # I

    .line 121
    add-int v0, p1, p2

    .line 122
    .local v0, "lastByte":I
    move v1, p1

    .line 123
    .local v1, "byteCursor":I
    move v2, p4

    .line 124
    .local v2, "floatCursor":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 125
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "byteCursor":I
    .local v3, "byteCursor":I
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 126
    .local v1, "hi":I
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "byteCursor":I
    .local v4, "byteCursor":I
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    .line 127
    .local v3, "mid":I
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "byteCursor":I
    .local v5, "byteCursor":I
    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    .line 128
    .local v4, "lo":I
    shl-int/lit8 v6, v1, 0x18

    shl-int/lit8 v7, v3, 0x10

    or-int/2addr v6, v7

    shl-int/lit8 v7, v4, 0x8

    or-int/2addr v6, v7

    .line 129
    .local v6, "value":I
    add-int/lit8 v7, v2, 0x1

    .end local v2    # "floatCursor":I
    .local v7, "floatCursor":I
    int-to-float v8, v6

    const/high16 v9, 0x30000000

    mul-float/2addr v8, v9

    aput v8, p3, v2

    .line 130
    .end local v1    # "hi":I
    .end local v3    # "mid":I
    .end local v4    # "lo":I
    .end local v6    # "value":I
    move v1, v5

    move v2, v7

    goto :goto_0

    .line 131
    .end local v5    # "byteCursor":I
    .end local v7    # "floatCursor":I
    .local v1, "byteCursor":I
    .restart local v2    # "floatCursor":I
    :cond_0
    return-void
.end method

.method public static decodeBigI32ToF32([BII[FI)V
    .locals 7
    .param p0, "audioBytes"    # [B
    .param p1, "offset"    # I
    .param p2, "numBytes"    # I
    .param p3, "data"    # [F
    .param p4, "outputOffset"    # I

    .line 162
    add-int v0, p1, p2

    .line 163
    .local v0, "lastByte":I
    move v1, p1

    .line 164
    .local v1, "byteCursor":I
    move v2, p4

    .line 165
    .local v2, "floatCursor":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 166
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "byteCursor":I
    .local v3, "byteCursor":I
    aget-byte v1, p0, v1

    .line 167
    .local v1, "value":I
    shl-int/lit8 v4, v1, 0x8

    add-int/lit8 v5, v3, 0x1

    .end local v3    # "byteCursor":I
    .local v5, "byteCursor":I
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    or-int v1, v4, v3

    .line 168
    shl-int/lit8 v3, v1, 0x8

    add-int/lit8 v4, v5, 0x1

    .end local v5    # "byteCursor":I
    .local v4, "byteCursor":I
    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    or-int v1, v3, v5

    .line 169
    shl-int/lit8 v3, v1, 0x8

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "byteCursor":I
    .restart local v5    # "byteCursor":I
    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    or-int v1, v3, v4

    .line 170
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "floatCursor":I
    .local v3, "floatCursor":I
    int-to-float v4, v1

    const/high16 v6, 0x30000000

    mul-float/2addr v4, v6

    aput v4, p3, v2

    .line 171
    .end local v1    # "value":I
    move v2, v3

    move v1, v5

    goto :goto_0

    .line 172
    .end local v3    # "floatCursor":I
    .end local v5    # "byteCursor":I
    .local v1, "byteCursor":I
    .restart local v2    # "floatCursor":I
    :cond_0
    return-void
.end method

.method public static decodeLittleF32ToF32([BII[FI)V
    .locals 6
    .param p0, "audioBytes"    # [B
    .param p1, "offset"    # I
    .param p2, "numBytes"    # I
    .param p3, "data"    # [F
    .param p4, "outputOffset"    # I

    .line 176
    add-int v0, p1, p2

    .line 177
    .local v0, "lastByte":I
    move v1, p1

    .line 178
    .local v1, "byteCursor":I
    move v2, p4

    .line 179
    .local v2, "floatCursor":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 180
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "byteCursor":I
    .local v3, "byteCursor":I
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 181
    .local v1, "bits":I
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "byteCursor":I
    .local v4, "byteCursor":I
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    add-int/2addr v1, v3

    .line 182
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "byteCursor":I
    .restart local v3    # "byteCursor":I
    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    add-int/2addr v1, v4

    .line 183
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "byteCursor":I
    .restart local v4    # "byteCursor":I
    aget-byte v3, p0, v3

    shl-int/lit8 v3, v3, 0x18

    add-int/2addr v1, v3

    .line 184
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "floatCursor":I
    .local v3, "floatCursor":I
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    aput v5, p3, v2

    .line 185
    .end local v1    # "bits":I
    move v2, v3

    move v1, v4

    goto :goto_0

    .line 186
    .end local v3    # "floatCursor":I
    .end local v4    # "byteCursor":I
    .local v1, "byteCursor":I
    .restart local v2    # "floatCursor":I
    :cond_0
    return-void
.end method

.method public static decodeLittleI16ToF32([BII[FI)V
    .locals 8
    .param p0, "audioBytes"    # [B
    .param p1, "offset"    # I
    .param p2, "numBytes"    # I
    .param p3, "data"    # [F
    .param p4, "outputOffset"    # I

    .line 218
    add-int v0, p1, p2

    .line 219
    .local v0, "lastByte":I
    move v1, p1

    .line 220
    .local v1, "byteCursor":I
    move v2, p4

    .line 221
    .local v2, "floatCursor":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 222
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "byteCursor":I
    .local v3, "byteCursor":I
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 223
    .local v1, "lo":I
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "byteCursor":I
    .local v4, "byteCursor":I
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    .line 224
    .local v3, "hi":I
    shl-int/lit8 v5, v3, 0x8

    or-int/2addr v5, v1

    int-to-short v5, v5

    .line 225
    .local v5, "value":S
    int-to-float v6, v5

    const/high16 v7, 0x38000000

    mul-float/2addr v6, v7

    .line 226
    .local v6, "sample":F
    add-int/lit8 v7, v2, 0x1

    .end local v2    # "floatCursor":I
    .local v7, "floatCursor":I
    aput v6, p3, v2

    .line 227
    .end local v1    # "lo":I
    .end local v3    # "hi":I
    .end local v5    # "value":S
    .end local v6    # "sample":F
    move v1, v4

    move v2, v7

    goto :goto_0

    .line 228
    .end local v4    # "byteCursor":I
    .end local v7    # "floatCursor":I
    .local v1, "byteCursor":I
    .restart local v2    # "floatCursor":I
    :cond_0
    return-void
.end method

.method public static decodeLittleI24ToF32([BII[FI)V
    .locals 10
    .param p0, "audioBytes"    # [B
    .param p1, "offset"    # I
    .param p2, "numBytes"    # I
    .param p3, "data"    # [F
    .param p4, "outputOffset"    # I

    .line 204
    add-int v0, p1, p2

    .line 205
    .local v0, "lastByte":I
    move v1, p1

    .line 206
    .local v1, "byteCursor":I
    move v2, p4

    .line 207
    .local v2, "floatCursor":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 208
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "byteCursor":I
    .local v3, "byteCursor":I
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 209
    .local v1, "lo":I
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "byteCursor":I
    .local v4, "byteCursor":I
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    .line 210
    .local v3, "mid":I
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "byteCursor":I
    .local v5, "byteCursor":I
    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    .line 211
    .local v4, "hi":I
    shl-int/lit8 v6, v4, 0x18

    shl-int/lit8 v7, v3, 0x10

    or-int/2addr v6, v7

    shl-int/lit8 v7, v1, 0x8

    or-int/2addr v6, v7

    .line 212
    .local v6, "value":I
    add-int/lit8 v7, v2, 0x1

    .end local v2    # "floatCursor":I
    .local v7, "floatCursor":I
    int-to-float v8, v6

    const/high16 v9, 0x30000000

    mul-float/2addr v8, v9

    aput v8, p3, v2

    .line 213
    .end local v1    # "lo":I
    .end local v3    # "mid":I
    .end local v4    # "hi":I
    .end local v6    # "value":I
    move v1, v5

    move v2, v7

    goto :goto_0

    .line 214
    .end local v5    # "byteCursor":I
    .end local v7    # "floatCursor":I
    .local v1, "byteCursor":I
    .restart local v2    # "floatCursor":I
    :cond_0
    return-void
.end method

.method public static decodeLittleI32ToF32([BII[FI)V
    .locals 7
    .param p0, "audioBytes"    # [B
    .param p1, "offset"    # I
    .param p2, "numBytes"    # I
    .param p3, "data"    # [F
    .param p4, "outputOffset"    # I

    .line 190
    add-int v0, p1, p2

    .line 191
    .local v0, "lastByte":I
    move v1, p1

    .line 192
    .local v1, "byteCursor":I
    move v2, p4

    .line 193
    .local v2, "floatCursor":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 194
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "byteCursor":I
    .local v3, "byteCursor":I
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 195
    .local v1, "value":I
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "byteCursor":I
    .local v4, "byteCursor":I
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    add-int/2addr v1, v3

    .line 196
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "byteCursor":I
    .restart local v3    # "byteCursor":I
    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    add-int/2addr v1, v4

    .line 197
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "byteCursor":I
    .restart local v4    # "byteCursor":I
    aget-byte v3, p0, v3

    shl-int/lit8 v3, v3, 0x18

    add-int/2addr v1, v3

    .line 198
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "floatCursor":I
    .local v3, "floatCursor":I
    int-to-float v5, v1

    const/high16 v6, 0x30000000

    mul-float/2addr v5, v6

    aput v5, p3, v2

    .line 199
    .end local v1    # "value":I
    move v2, v3

    move v1, v4

    goto :goto_0

    .line 200
    .end local v3    # "floatCursor":I
    .end local v4    # "byteCursor":I
    .local v1, "byteCursor":I
    .restart local v2    # "floatCursor":I
    :cond_0
    return-void
.end method

.method public static isJavaSoundPreferred()Z
    .locals 1

    .line 93
    sget-boolean v0, Lcom/jsyn/util/SampleLoader;->javaSoundPreferred:Z

    return v0
.end method

.method public static loadFloatSample(Ljava/io/File;)Lcom/jsyn/data/FloatSample;
    .locals 2
    .param p0, "fileIn"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    invoke-static {}, Lcom/jsyn/util/SampleLoader;->createLoader()Lcom/jsyn/util/AudioSampleLoader;

    move-result-object v0

    .line 73
    .local v0, "loader":Lcom/jsyn/util/AudioSampleLoader;
    invoke-interface {v0, p0}, Lcom/jsyn/util/AudioSampleLoader;->loadFloatSample(Ljava/io/File;)Lcom/jsyn/data/FloatSample;

    move-result-object v1

    return-object v1
.end method

.method public static loadFloatSample(Ljava/io/InputStream;)Lcom/jsyn/data/FloatSample;
    .locals 2
    .param p0, "inputStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    invoke-static {}, Lcom/jsyn/util/SampleLoader;->createLoader()Lcom/jsyn/util/AudioSampleLoader;

    move-result-object v0

    .line 81
    .local v0, "loader":Lcom/jsyn/util/AudioSampleLoader;
    invoke-interface {v0, p0}, Lcom/jsyn/util/AudioSampleLoader;->loadFloatSample(Ljava/io/InputStream;)Lcom/jsyn/data/FloatSample;

    move-result-object v1

    return-object v1
.end method

.method public static loadFloatSample(Ljava/net/URL;)Lcom/jsyn/data/FloatSample;
    .locals 2
    .param p0, "url"    # Ljava/net/URL;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    invoke-static {}, Lcom/jsyn/util/SampleLoader;->createLoader()Lcom/jsyn/util/AudioSampleLoader;

    move-result-object v0

    .line 89
    .local v0, "loader":Lcom/jsyn/util/AudioSampleLoader;
    invoke-interface {v0, p0}, Lcom/jsyn/util/AudioSampleLoader;->loadFloatSample(Ljava/net/URL;)Lcom/jsyn/data/FloatSample;

    move-result-object v1

    return-object v1
.end method

.method public static setJavaSoundPreferred(Z)V
    .locals 0
    .param p0, "javaSoundPreferred"    # Z

    .line 106
    sput-boolean p0, Lcom/jsyn/util/SampleLoader;->javaSoundPreferred:Z

    .line 107
    return-void
.end method
