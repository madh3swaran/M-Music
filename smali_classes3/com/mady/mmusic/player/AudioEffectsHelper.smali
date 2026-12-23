.class public Lcom/mady/mmusic/player/AudioEffectsHelper;
.super Ljava/lang/Object;
.source "AudioEffectsHelper.java"


# static fields
.field public static final PRESETS:[Ljava/lang/String;

.field private static bassBoost:Landroid/media/audiofx/BassBoost;

.field private static currentSessionId:I

.field private static equalizer:Landroid/media/audiofx/Equalizer;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 9
    const/4 v0, 0x0

    sput v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->currentSessionId:I

    .line 11
    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "Flat"

    aput-object v2, v1, v0

    const/4 v0, 0x1

    const-string v2, "Bass Boost"

    aput-object v2, v1, v0

    const/4 v0, 0x2

    const-string v2, "Rock"

    aput-object v2, v1, v0

    const/4 v0, 0x3

    const-string v2, "Pop"

    aput-object v2, v1, v0

    const/4 v0, 0x4

    const-string v2, "Jazz"

    aput-object v2, v1, v0

    const/4 v0, 0x5

    const-string v2, "Vocal / Anime"

    aput-object v2, v1, v0

    const/4 v0, 0x6

    const-string v2, "Classical"

    aput-object v2, v1, v0

    sput-object v1, Lcom/mady/mmusic/player/AudioEffectsHelper;->PRESETS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyPreset(I)V
    .locals 11
    .param p0, "presetIndex"    # I

    .line 35
    sget-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->equalizer:Landroid/media/audiofx/Equalizer;

    if-nez v0, :cond_0

    return-void

    .line 37
    :cond_0
    :try_start_0
    sget-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v0}, Landroid/media/audiofx/Equalizer;->getNumberOfBands()S

    move-result v0

    .line 38
    .local v0, "bands":S
    sget-object v1, Lcom/mady/mmusic/player/AudioEffectsHelper;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v1}, Landroid/media/audiofx/Equalizer;->getBandLevelRange()[S

    move-result-object v1

    .line 39
    .local v1, "range":[S
    const/4 v2, 0x0

    aget-short v2, v1, v2

    .line 40
    .local v2, "min":S
    const/4 v3, 0x1

    aget-short v3, v1, v3

    .line 41
    .local v3, "max":S
    add-int v4, v2, v3

    div-int/lit8 v4, v4, 0x2

    int-to-short v4, v4

    .line 44
    .local v4, "mid":S
    const/4 v5, 0x5

    packed-switch p0, :pswitch_data_0

    .line 65
    goto :goto_0

    .line 61
    :pswitch_0
    new-array v5, v5, [F

    fill-array-data v5, :array_0

    .line 62
    .local v5, "gains":[F
    goto :goto_1

    .line 58
    .end local v5    # "gains":[F
    :pswitch_1
    new-array v5, v5, [F

    fill-array-data v5, :array_1

    .line 59
    .restart local v5    # "gains":[F
    goto :goto_1

    .line 55
    .end local v5    # "gains":[F
    :pswitch_2
    new-array v5, v5, [F

    fill-array-data v5, :array_2

    .line 56
    .restart local v5    # "gains":[F
    goto :goto_1

    .line 52
    .end local v5    # "gains":[F
    :pswitch_3
    new-array v5, v5, [F

    fill-array-data v5, :array_3

    .line 53
    .restart local v5    # "gains":[F
    goto :goto_1

    .line 49
    .end local v5    # "gains":[F
    :pswitch_4
    new-array v5, v5, [F

    fill-array-data v5, :array_4

    .line 50
    .restart local v5    # "gains":[F
    goto :goto_1

    .line 46
    .end local v5    # "gains":[F
    :pswitch_5
    new-array v5, v5, [F

    fill-array-data v5, :array_5

    .line 47
    .restart local v5    # "gains":[F
    goto :goto_1

    .line 65
    .end local v5    # "gains":[F
    :goto_0
    new-array v5, v5, [F

    fill-array-data v5, :array_6

    .line 69
    .restart local v5    # "gains":[F
    :goto_1
    const/4 v6, 0x0

    .local v6, "i":S
    :goto_2
    if-ge v6, v0, :cond_2

    .line 70
    array-length v7, v5

    if-ge v6, v7, :cond_1

    aget v7, v5, v6

    goto :goto_3

    :cond_1
    const/4 v7, 0x0

    .line 71
    .local v7, "g":F
    :goto_3
    int-to-float v8, v4

    sub-int v9, v3, v4

    int-to-float v9, v9

    mul-float/2addr v9, v7

    const/high16 v10, 0x3f400000    # 0.75f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    float-to-int v8, v8

    int-to-short v8, v8

    .line 72
    .local v8, "level":S
    invoke-static {v3, v8}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    int-to-short v8, v9

    .line 73
    sget-object v9, Lcom/mady/mmusic/player/AudioEffectsHelper;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v9, v6, v8}, Landroid/media/audiofx/Equalizer;->setBandLevel(SS)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    .end local v7    # "g":F
    .end local v8    # "level":S
    add-int/lit8 v7, v6, 0x1

    int-to-short v6, v7

    goto :goto_2

    .end local v0    # "bands":S
    .end local v1    # "range":[S
    .end local v2    # "min":S
    .end local v3    # "max":S
    .end local v4    # "mid":S
    .end local v5    # "gains":[F
    .end local v6    # "i":S
    :cond_2
    goto :goto_4

    .line 75
    :catch_0
    move-exception v0

    :goto_4
    nop

    .line 76
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 4
        0x3ee66666    # 0.45f
        0x3e800000    # 0.25f
        0x0
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
    .end array-data

    :array_1
    .array-data 4
        -0x41b33333    # -0.2f
        0x3e19999a    # 0.15f
        0x3f266666    # 0.65f
        0x3f0ccccd    # 0.55f
        0x3e800000    # 0.25f
    .end array-data

    :array_2
    .array-data 4
        0x3ecccccd    # 0.4f
        0x3e4ccccd    # 0.2f
        -0x42333333    # -0.1f
        0x3e99999a    # 0.3f
        0x3ee66666    # 0.45f
    .end array-data

    :array_3
    .array-data 4
        -0x42333333    # -0.1f
        0x3eb33333    # 0.35f
        0x3f0ccccd    # 0.55f
        0x3e99999a    # 0.3f
        -0x42333333    # -0.1f
    .end array-data

    :array_4
    .array-data 4
        0x3f19999a    # 0.6f
        0x3e800000    # 0.25f
        -0x41e66666    # -0.15f
        0x3eb33333    # 0.35f
        0x3f266666    # 0.65f
    .end array-data

    :array_5
    .array-data 4
        0x3f4ccccd    # 0.8f
        0x3f0ccccd    # 0.55f
        0x3dcccccd    # 0.1f
        0x0
        0x3e19999a    # 0.15f
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public static attachToSession(III)V
    .locals 3
    .param p0, "audioSessionId"    # I
    .param p1, "presetIndex"    # I
    .param p2, "bassStrength"    # I

    .line 16
    if-gtz p0, :cond_0

    return-void

    .line 17
    :cond_0
    sget v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->currentSessionId:I

    if-ne v0, p0, :cond_1

    sget-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->equalizer:Landroid/media/audiofx/Equalizer;

    if-eqz v0, :cond_1

    .line 18
    invoke-static {p1}, Lcom/mady/mmusic/player/AudioEffectsHelper;->applyPreset(I)V

    .line 19
    invoke-static {p2}, Lcom/mady/mmusic/player/AudioEffectsHelper;->setBassBoost(I)V

    .line 20
    return-void

    .line 22
    :cond_1
    invoke-static {}, Lcom/mady/mmusic/player/AudioEffectsHelper;->release()V

    .line 24
    :try_start_0
    sput p0, Lcom/mady/mmusic/player/AudioEffectsHelper;->currentSessionId:I

    .line 25
    new-instance v0, Landroid/media/audiofx/Equalizer;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Landroid/media/audiofx/Equalizer;-><init>(II)V

    sput-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->equalizer:Landroid/media/audiofx/Equalizer;

    .line 26
    sget-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->equalizer:Landroid/media/audiofx/Equalizer;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/media/audiofx/Equalizer;->setEnabled(Z)I

    .line 27
    new-instance v0, Landroid/media/audiofx/BassBoost;

    invoke-direct {v0, v1, p0}, Landroid/media/audiofx/BassBoost;-><init>(II)V

    sput-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->bassBoost:Landroid/media/audiofx/BassBoost;

    .line 28
    sget-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->bassBoost:Landroid/media/audiofx/BassBoost;

    invoke-virtual {v0, v2}, Landroid/media/audiofx/BassBoost;->setEnabled(Z)I

    .line 29
    invoke-static {p1}, Lcom/mady/mmusic/player/AudioEffectsHelper;->applyPreset(I)V

    .line 30
    invoke-static {p2}, Lcom/mady/mmusic/player/AudioEffectsHelper;->setBassBoost(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 31
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 32
    return-void
.end method

.method public static release()V
    .locals 2

    .line 90
    :try_start_0
    sget-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->equalizer:Landroid/media/audiofx/Equalizer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 91
    sget-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v0}, Landroid/media/audiofx/Equalizer;->release()V

    .line 92
    sput-object v1, Lcom/mady/mmusic/player/AudioEffectsHelper;->equalizer:Landroid/media/audiofx/Equalizer;

    .line 94
    :cond_0
    sget-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->bassBoost:Landroid/media/audiofx/BassBoost;

    if-eqz v0, :cond_1

    .line 95
    sget-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->bassBoost:Landroid/media/audiofx/BassBoost;

    invoke-virtual {v0}, Landroid/media/audiofx/BassBoost;->release()V

    .line 96
    sput-object v1, Lcom/mady/mmusic/player/AudioEffectsHelper;->bassBoost:Landroid/media/audiofx/BassBoost;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 98
    :catch_0
    move-exception v0

    :cond_1
    :goto_0
    nop

    .line 99
    const/4 v0, 0x0

    sput v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->currentSessionId:I

    .line 100
    return-void
.end method

.method public static setBassBoost(I)V
    .locals 2
    .param p0, "strength0to1000"    # I

    .line 79
    sget-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->bassBoost:Landroid/media/audiofx/BassBoost;

    if-nez v0, :cond_0

    return-void

    .line 81
    :cond_0
    :try_start_0
    sget-object v0, Lcom/mady/mmusic/player/AudioEffectsHelper;->bassBoost:Landroid/media/audiofx/BassBoost;

    invoke-virtual {v0}, Landroid/media/audiofx/BassBoost;->getStrengthSupported()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 82
    const/16 v0, 0x3e8

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-short v0, v0

    .line 83
    .local v0, "s":S
    sget-object v1, Lcom/mady/mmusic/player/AudioEffectsHelper;->bassBoost:Landroid/media/audiofx/BassBoost;

    invoke-virtual {v1, v0}, Landroid/media/audiofx/BassBoost;->setStrength(S)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 85
    .end local v0    # "s":S
    :catch_0
    move-exception v0

    :cond_1
    :goto_0
    nop

    .line 86
    return-void
.end method
