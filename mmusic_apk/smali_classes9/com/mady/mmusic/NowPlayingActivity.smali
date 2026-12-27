.class public Lcom/mady/mmusic/NowPlayingActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "NowPlayingActivity.java"

# interfaces
.implements Lcom/mady/mmusic/player/PlayerController$Listener;


# instance fields
.field private btnFavorite:Landroid/widget/ImageButton;

.field private btnRepeat:Landroid/widget/ImageButton;

.field private btnShuffle:Landroid/widget/ImageButton;

.field private btnSpeed:Lcom/google/android/material/button/MaterialButton;

.field private cardAlbumArt:Lcom/google/android/material/card/MaterialCardView;

.field private fabPlayPause:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field private final handler:Landroid/os/Handler;

.field private ivNowArt:Landroid/widget/ImageView;

.field private prefs:Lcom/mady/mmusic/data/PrefsManager;

.field private seekBar:Landroid/widget/SeekBar;

.field private final speeds:[F

.field private tvArtist:Landroid/widget/TextView;

.field private tvCurrentTime:Landroid/widget/TextView;

.field private tvFormat:Landroid/widget/TextView;

.field private tvSleepBadge:Landroid/widget/TextView;

.field private tvTitle:Landroid/widget/TextView;

.field private tvTotalTime:Landroid/widget/TextView;

.field private final updateRunnable:Ljava/lang/Runnable;

.field private userSeeking:Z

.field private vinylAnimator:Landroid/animation/ObjectAnimator;


# direct methods
.method public static synthetic $r8$lambda$4F3o6DOh1m--WaLPzBUcGHtVuf0(Lcom/mady/mmusic/NowPlayingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/NowPlayingActivity;->lambda$onCreate$8(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EVj_HaFq5NETRxqErKTySfYWXmc(Lcom/mady/mmusic/NowPlayingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/NowPlayingActivity;->lambda$onCreate$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GE6V042T0D09yeldqAxTFrBF9cM(Lcom/mady/mmusic/NowPlayingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/NowPlayingActivity;->lambda$onCreate$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JIxF0VXGJUhV0RBpjYU_-is9Pb8(Lcom/mady/mmusic/NowPlayingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/NowPlayingActivity;->lambda$onCreate$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TwtgmWuQm2pw_EWSFbBYBJcrP0k(Lcom/mady/mmusic/NowPlayingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/NowPlayingActivity;->lambda$onCreate$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pUuB1Kbwmj1RyAz_iGcJEuylSLk(Lcom/mady/mmusic/NowPlayingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/NowPlayingActivity;->lambda$onCreate$9(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcom/mady/mmusic/NowPlayingActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/mady/mmusic/NowPlayingActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvCurrentTime(Lcom/mady/mmusic/NowPlayingActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvCurrentTime:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputuserSeeking(Lcom/mady/mmusic/NowPlayingActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/mady/mmusic/NowPlayingActivity;->userSeeking:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mformatMs(Lcom/mady/mmusic/NowPlayingActivity;J)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mady/mmusic/NowPlayingActivity;->formatMs(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mupdateProgress(Lcom/mady/mmusic/NowPlayingActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mady/mmusic/NowPlayingActivity;->updateProgress()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 31
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 43
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->userSeeking:Z

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->handler:Landroid/os/Handler;

    .line 45
    const/4 v0, 0x5

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->speeds:[F

    .line 47
    new-instance v0, Lcom/mady/mmusic/NowPlayingActivity$1;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/NowPlayingActivity$1;-><init>(Lcom/mady/mmusic/NowPlayingActivity;)V

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->updateRunnable:Ljava/lang/Runnable;

    return-void

    nop

    :array_0
    .array-data 4
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3fa00000    # 1.25f
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
    .end array-data
.end method

.method private formatMs(J)Ljava/lang/String;
    .locals 9
    .param p1, "ms"    # J

    .line 264
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 265
    .local v0, "totalSec":J
    const-wide/16 v2, 0x3c

    div-long v4, v0, v2

    .line 266
    .local v4, "m":J
    rem-long v2, v0, v2

    .line 267
    .local v2, "s":J
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%d:%02d"

    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    return-object v6
.end method

.method private synthetic lambda$onCreate$0(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 118
    invoke-virtual {p0}, Lcom/mady/mmusic/NowPlayingActivity;->finish()V

    return-void
.end method

.method private synthetic lambda$onCreate$1(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 119
    invoke-static {p0}, Lcom/mady/mmusic/ui/EqualizerBottomSheet;->show(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic lambda$onCreate$2(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 120
    invoke-direct {p0}, Lcom/mady/mmusic/NowPlayingActivity;->showSleepTimerDialog()V

    return-void
.end method

.method private synthetic lambda$onCreate$3(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 123
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->fabPlayPause:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->pulseView(Landroid/view/View;)V

    .line 124
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->togglePlayPause()V

    .line 125
    return-void
.end method

.method static synthetic lambda$onCreate$4(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 126
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->next()V

    return-void
.end method

.method static synthetic lambda$onCreate$5(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 127
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->previous()V

    return-void
.end method

.method static synthetic lambda$onCreate$6(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 128
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->toggleShuffle()V

    return-void
.end method

.method static synthetic lambda$onCreate$7(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 129
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->cycleRepeatMode()V

    return-void
.end method

.method private synthetic lambda$onCreate$8(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .line 132
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnFavorite:Landroid/widget/ImageButton;

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->pulseView(Landroid/view/View;)V

    .line 133
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->getCurrentSong()Lcom/mady/mmusic/model/Song;

    move-result-object v0

    .line 134
    .local v0, "s":Lcom/mady/mmusic/model/Song;
    if-eqz v0, :cond_0

    .line 135
    iget-object v1, p0, Lcom/mady/mmusic/NowPlayingActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/mady/mmusic/data/PrefsManager;->toggleFavorite(J)Z

    .line 136
    invoke-virtual {p0}, Lcom/mady/mmusic/NowPlayingActivity;->onPlaybackStateChanged()V

    .line 138
    :cond_0
    return-void
.end method

.method private synthetic lambda$onCreate$9(Landroid/view/View;)V
    .locals 6
    .param p1, "v"    # Landroid/view/View;

    .line 142
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getPlaybackSpeed()F

    move-result v0

    .line 143
    .local v0, "cur":F
    const/4 v1, 0x1

    .line 144
    .local v1, "nextIdx":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lcom/mady/mmusic/NowPlayingActivity;->speeds:[F

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 145
    iget-object v3, p0, Lcom/mady/mmusic/NowPlayingActivity;->speeds:[F

    aget v3, v3, v2

    sub-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3d4ccccd    # 0.05f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_0

    .line 146
    add-int/lit8 v3, v2, 0x1

    iget-object v4, p0, Lcom/mady/mmusic/NowPlayingActivity;->speeds:[F

    array-length v4, v4

    rem-int v1, v3, v4

    .line 147
    goto :goto_1

    .line 144
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 150
    .end local v2    # "i":I
    :cond_1
    :goto_1
    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity;->speeds:[F

    aget v2, v2, v1

    .line 151
    .local v2, "next":F
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v3

    invoke-virtual {v3, p0, v2}, Lcom/mady/mmusic/player/PlayerController;->setPlaybackSpeed(Landroid/content/Context;F)V

    .line 152
    iget-object v3, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnSpeed:Lcom/google/android/material/button/MaterialButton;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Speed "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    .line 153
    return-void
.end method

.method static synthetic lambda$showSleepTimerDialog$10([ILandroid/content/DialogInterface;I)V
    .locals 2
    .param p0, "mins"    # [I
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 176
    aget v0, p0, p2

    if-nez v0, :cond_0

    .line 177
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->cancelSleepTimer()V

    goto :goto_0

    .line 179
    :cond_0
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    aget v1, p0, p2

    invoke-virtual {v0, v1}, Lcom/mady/mmusic/player/PlayerController;->startSleepTimer(I)V

    .line 181
    :goto_0
    return-void
.end method

.method private showSleepTimerDialog()V
    .locals 6

    .line 171
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Off"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v3, "15 Minutes"

    aput-object v3, v0, v1

    const/4 v1, 0x2

    const-string v3, "30 Minutes"

    aput-object v3, v0, v1

    const/4 v1, 0x3

    const-string v3, "45 Minutes"

    aput-object v3, v0, v1

    const/4 v1, 0x4

    const-string v3, "60 Minutes"

    aput-object v3, v0, v1

    .line 172
    .local v0, "labels":[Ljava/lang/String;
    const/16 v1, 0x2d

    const/16 v3, 0x3c

    const/16 v4, 0xf

    const/16 v5, 0x1e

    filled-new-array {v2, v4, v5, v1, v3}, [I

    move-result-object v1

    .line 173
    .local v1, "mins":[I
    new-instance v2, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v3, Lcom/mady/mmusic/R$style;->ThemeOverlay_MMusic_RoundedDialog:I

    invoke-direct {v2, p0, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    .line 174
    const-string v3, "Sleep Timer"

    invoke-virtual {v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    new-instance v3, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1}, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda1;-><init>([I)V

    .line 175
    invoke-virtual {v2, v0, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    .line 182
    invoke-virtual {v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 183
    return-void
.end method

.method private updateProgress()V
    .locals 6

    .line 251
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->getDuration()J

    move-result-wide v0

    .line 252
    .local v0, "dur":J
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mady/mmusic/player/PlayerController;->getCurrentPosition()J

    move-result-wide v2

    .line 253
    .local v2, "pos":J
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-lez v4, :cond_1

    .line 254
    iget-object v4, p0, Lcom/mady/mmusic/NowPlayingActivity;->seekBar:Landroid/widget/SeekBar;

    long-to-int v5, v0

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setMax(I)V

    .line 255
    iget-boolean v4, p0, Lcom/mady/mmusic/NowPlayingActivity;->userSeeking:Z

    if-nez v4, :cond_0

    .line 256
    iget-object v4, p0, Lcom/mady/mmusic/NowPlayingActivity;->seekBar:Landroid/widget/SeekBar;

    long-to-int v5, v2

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 257
    iget-object v4, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvCurrentTime:Landroid/widget/TextView;

    invoke-direct {p0, v2, v3}, Lcom/mady/mmusic/NowPlayingActivity;->formatMs(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 259
    :cond_0
    iget-object v4, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvTotalTime:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/mady/mmusic/NowPlayingActivity;->formatMs(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    :cond_1
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 57
    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->applyTheme(Landroid/app/Activity;)V

    .line 58
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/mady/mmusic/NowPlayingActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_skip_theme_tag

    new-instance v1, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/mady/mmusic/data/PrefsManager;->getThemeId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "applied_theme"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_skip_theme_tag

    .line 59
    sget v0, Lcom/mady/mmusic/R$layout;->activity_now_playing:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->setContentView(I)V

    .line 61
    sget v0, Lcom/mady/mmusic/R$id;->nowRootContainer:I

    .line 62
    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mady/mmusic/R$id;->nowContentLayout:I

    .line 63
    invoke-virtual {p0, v1}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    sget v2, Lcom/mady/mmusic/R$id;->nowContentLayout:I

    .line 64
    invoke-virtual {p0, v2}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 61
    invoke-static {v0, v1, v2}, Lcom/mady/mmusic/util/ThemeManager;->applySystemBarInsets(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 66
    sget v0, Lcom/mady/mmusic/R$id;->nowRootContainer:I

    .line 68
    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mady/mmusic/R$id;->ivCustomBg:I

    .line 69
    invoke-virtual {p0, v1}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    sget v2, Lcom/mady/mmusic/R$id;->bgDimOverlay:I

    .line 70
    invoke-virtual {p0, v2}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 66
    invoke-static {p0, v0, v1, v2}, Lcom/mady/mmusic/util/ThemeManager;->applyBackground(Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Landroid/view/View;)V

    .line 73
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    .line 75
    sget v0, Lcom/mady/mmusic/R$id;->ivNowArt:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->ivNowArt:Landroid/widget/ImageView;

    .line 76
    sget v0, Lcom/mady/mmusic/R$id;->cardAlbumArt:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/card/MaterialCardView;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->cardAlbumArt:Lcom/google/android/material/card/MaterialCardView;

    .line 77
    sget v0, Lcom/mady/mmusic/R$id;->tvNowTitle:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvTitle:Landroid/widget/TextView;

    .line 78
    sget v0, Lcom/mady/mmusic/R$id;->tvNowArtist:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvArtist:Landroid/widget/TextView;

    .line 79
    sget v0, Lcom/mady/mmusic/R$id;->tvNowFormat:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvFormat:Landroid/widget/TextView;

    .line 80
    sget v0, Lcom/mady/mmusic/R$id;->tvCurrentTime:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvCurrentTime:Landroid/widget/TextView;

    .line 81
    sget v0, Lcom/mady/mmusic/R$id;->tvTotalTime:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvTotalTime:Landroid/widget/TextView;

    .line 82
    sget v0, Lcom/mady/mmusic/R$id;->tvSleepBadge:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvSleepBadge:Landroid/widget/TextView;

    .line 83
    sget v0, Lcom/mady/mmusic/R$id;->seekBar:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->seekBar:Landroid/widget/SeekBar;

    .line 84
    sget v0, Lcom/mady/mmusic/R$id;->fabPlayPause:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->fabPlayPause:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 85
    sget v0, Lcom/mady/mmusic/R$id;->btnShuffle:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnShuffle:Landroid/widget/ImageButton;

    .line 86
    sget v0, Lcom/mady/mmusic/R$id;->btnRepeat:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnRepeat:Landroid/widget/ImageButton;

    .line 87
    sget v0, Lcom/mady/mmusic/R$id;->btnNowFavorite:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnFavorite:Landroid/widget/ImageButton;

    .line 88
    sget v0, Lcom/mady/mmusic/R$id;->btnSpeed:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/button/MaterialButton;

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnSpeed:Lcom/google/android/material/button/MaterialButton;

    .line 90
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvTitle:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 92
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->isVinylArtMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->cardAlbumArt:Lcom/google/android/material/card/MaterialCardView;

    const v1, 0x4479c000    # 999.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    .line 94
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->cardAlbumArt:Lcom/google/android/material/card/MaterialCardView;

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    const-string v2, "rotation"

    invoke-static {v0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    .line 95
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    const-wide/16 v1, 0x2ee0

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 96
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 97
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 100
    :cond_0
    sget v0, Lcom/mady/mmusic/R$id;->btnBack:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 101
    .local v0, "btnBack":Landroid/view/View;
    sget v1, Lcom/mady/mmusic/R$id;->btnEqualizer:I

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 102
    .local v1, "btnEq":Landroid/view/View;
    sget v2, Lcom/mady/mmusic/R$id;->btnSleepTimer:I

    invoke-virtual {p0, v2}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 103
    .local v2, "btnSleep":Landroid/view/View;
    sget v3, Lcom/mady/mmusic/R$id;->btnNext:I

    invoke-virtual {p0, v3}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 104
    .local v3, "btnNext":Landroid/view/View;
    sget v4, Lcom/mady/mmusic/R$id;->btnPrev:I

    invoke-virtual {p0, v4}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 106
    .local v4, "btnPrev":Landroid/view/View;
    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 107
    invoke-static {v1}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 108
    invoke-static {v2}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 109
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->cardAlbumArt:Lcom/google/android/material/card/MaterialCardView;

    invoke-static {v5}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 110
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->fabPlayPause:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-static {v5}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 111
    invoke-static {v3}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 112
    invoke-static {v4}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 113
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnShuffle:Landroid/widget/ImageButton;

    invoke-static {v5}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 114
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnRepeat:Landroid/widget/ImageButton;

    invoke-static {v5}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 115
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnFavorite:Landroid/widget/ImageButton;

    invoke-static {v5}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 116
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnSpeed:Lcom/google/android/material/button/MaterialButton;

    invoke-static {v5}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/mady/mmusic/NowPlayingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "btnMorePlayer"

    const-string v7, "id"

    invoke-virtual {p0}, Lcom/mady/mmusic/NowPlayingActivity;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v6, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_more_done

    invoke-virtual {p0, v5}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_more_done

    invoke-static {v5}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    new-instance v6, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuClickListener;

    invoke-direct {v6, p0}, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuClickListener;-><init>(Lcom/mady/mmusic/NowPlayingActivity;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->isCartoonTheme(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_more_done

    move-object v6, v5

    check-cast v6, Landroid/widget/ImageView;

    const-string v7, "ic_cartoon_more"

    sget v8, Lcom/mady/mmusic/R$drawable;->ic_music_note:I

    invoke-static {p0, v7, v8}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    :cond_more_done
    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->isCartoonTheme(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_cartoon_np_done

    move-object v5, v1

    check-cast v5, Landroid/widget/ImageView;

    const-string v6, "ic_cartoon_equalizer"

    sget v7, Lcom/mady/mmusic/R$drawable;->ic_equalizer:I

    invoke-static {p0, v6, v7}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    move-object v5, v2

    check-cast v5, Landroid/widget/ImageView;

    const-string v6, "ic_cartoon_timer"

    sget v7, Lcom/mady/mmusic/R$drawable;->ic_timer:I

    invoke-static {p0, v6, v7}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    move-object v5, v3

    check-cast v5, Landroid/widget/ImageView;

    const-string v6, "ic_cartoon_next"

    sget v7, Lcom/mady/mmusic/R$drawable;->ic_next:I

    invoke-static {p0, v6, v7}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    move-object v5, v4

    check-cast v5, Landroid/widget/ImageView;

    const-string v6, "ic_cartoon_prev"

    sget v7, Lcom/mady/mmusic/R$drawable;->ic_prev:I

    invoke-static {p0, v6, v7}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnShuffle:Landroid/widget/ImageButton;

    const-string v6, "ic_cartoon_shuffle"

    sget v7, Lcom/mady/mmusic/R$drawable;->ic_shuffle:I

    invoke-static {p0, v6, v7}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setImageResource(I)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnRepeat:Landroid/widget/ImageButton;

    const-string v6, "ic_cartoon_repeat"

    sget v7, Lcom/mady/mmusic/R$drawable;->ic_repeat:I

    invoke-static {p0, v6, v7}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setImageResource(I)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->fabPlayPause:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v5, v6}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnFavorite:Landroid/widget/ImageButton;

    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    :cond_cartoon_np_done
    .line 118
    new-instance v5, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mady/mmusic/NowPlayingActivity;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    new-instance v5, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mady/mmusic/NowPlayingActivity;)V

    invoke-virtual {v1, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    new-instance v5, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mady/mmusic/NowPlayingActivity;)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->fabPlayPause:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    new-instance v6, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0}, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mady/mmusic/NowPlayingActivity;)V

    invoke-virtual {v5, v6}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    new-instance v5, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda5;

    invoke-direct {v5}, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    new-instance v5, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda6;

    invoke-direct {v5}, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnShuffle:Landroid/widget/ImageButton;

    new-instance v6, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda7;

    invoke-direct {v6}, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnRepeat:Landroid/widget/ImageButton;

    new-instance v6, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda8;

    invoke-direct {v6}, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda8;-><init>()V

    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnFavorite:Landroid/widget/ImageButton;

    new-instance v6, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda9;

    invoke-direct {v6, p0}, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mady/mmusic/NowPlayingActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnSpeed:Lcom/google/android/material/button/MaterialButton;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Speed "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mady/mmusic/NowPlayingActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v7}, Lcom/mady/mmusic/data/PrefsManager;->getPlaybackSpeed()F

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "x"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    .line 141
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnSpeed:Lcom/google/android/material/button/MaterialButton;

    new-instance v6, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda10;

    invoke-direct {v6, p0}, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mady/mmusic/NowPlayingActivity;)V

    invoke-virtual {v5, v6}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->seekBar:Landroid/widget/SeekBar;

    new-instance v6, Lcom/mady/mmusic/NowPlayingActivity$2;

    invoke-direct {v6, p0}, Lcom/mady/mmusic/NowPlayingActivity$2;-><init>(Lcom/mady/mmusic/NowPlayingActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    invoke-static {p0}, Lcom/mady/mmusic/util/UpdateChecker;->checkForUpdates(Landroid/app/Activity;)V

    .line 168
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data
.end method

.method protected onPause()V
    .locals 2

    .line 195
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 196
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mady/mmusic/player/PlayerController;->removeListener(Lcom/mady/mmusic/player/PlayerController$Listener;)V

    .line 197
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mady/mmusic/NowPlayingActivity;->updateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 198
    return-void
.end method

.method public onPlaybackStateChanged()V
    .locals 10

    .line 202
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->getCurrentSong()Lcom/mady/mmusic/model/Song;

    move-result-object v0

    .line 203
    .local v0, "s":Lcom/mady/mmusic/model/Song;
    if-eqz v0, :cond_1

    .line 204
    iget-object v1, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    iget-object v1, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvArtist:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getArtist()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getAlbum()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    iget-object v1, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvFormat:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->getAudioFormatWithHz(Lcom/mady/mmusic/model/Song;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    iget-object v1, p0, Lcom/mady/mmusic/NowPlayingActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/mady/mmusic/data/PrefsManager;->isFavorite(J)Z

    move-result v1

    .line 209
    .local v1, "fav":Z
    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnFavorite:Landroid/widget/ImageButton;

    if-eqz v1, :cond_0

    const-string v4, "ic_cartoon_heart"

    sget v3, Lcom/mady/mmusic/R$drawable;->ic_heart:I

    invoke-static {p0, v4, v3}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    goto :goto_0

    :cond_0
    const-string v4, "ic_cartoon_heart_outline"

    sget v3, Lcom/mady/mmusic/R$drawable;->ic_heart_outline:I

    invoke-static {p0, v4, v3}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 211
    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;

    move-result-object v2

    .line 212
    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getAlbumArtUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v2

    const-string v4, "ic_cartoon_music_note"

    sget v3, Lcom/mady/mmusic/R$drawable;->ic_music_note:I

    invoke-static {p0, v4, v3}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    .line 213
    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestBuilder;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v2

    check-cast v2, Lcom/bumptech/glide/RequestBuilder;

    .line 214
    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v2

    check-cast v2, Lcom/bumptech/glide/RequestBuilder;

    .line 215
    invoke-virtual {v2}, Lcom/bumptech/glide/RequestBuilder;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v2

    check-cast v2, Lcom/bumptech/glide/RequestBuilder;

    iget-object v3, p0, Lcom/mady/mmusic/NowPlayingActivity;->ivNowArt:Landroid/widget/ImageView;

    .line 216
    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    sget v2, Lcom/mady/mmusic/R$id;->nowRootContainer:I

    invoke-virtual {p0, v2}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->fabPlayPause:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget-object v6, p0, Lcom/mady/mmusic/NowPlayingActivity;->seekBar:Landroid/widget/SeekBar;

    iget-object v7, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvFormat:Landroid/widget/TextView;

    move-object v2, p0

    move-object v3, v0

    invoke-static/range {v2 .. v7}, Lcom/mady/mmusic/util/DynamicColorHelper;->applyFromSong(Landroid/app/Activity;Lcom/mady/mmusic/model/Song;Landroid/view/View;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/widget/SeekBar;Landroid/widget/TextView;)V

    .line 219
    .end local v1    # "fav":Z
    :cond_1
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mady/mmusic/player/PlayerController;->isPlaying()Z

    move-result v1

    .line 220
    .local v1, "playing":Z
    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity;->fabPlayPause:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    if-eqz v1, :cond_2

    const-string v4, "ic_cartoon_pause"

    sget v3, Lcom/mady/mmusic/R$drawable;->ic_pause:I

    invoke-static {p0, v4, v3}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    goto :goto_1

    :cond_2
    const-string v4, "ic_cartoon_play"

    sget v3, Lcom/mady/mmusic/R$drawable;->ic_play:I

    invoke-static {p0, v4, v3}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    :goto_1
    invoke-virtual {v2, v3}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setImageResource(I)V

    .line 222
    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    if-eqz v2, :cond_5

    .line 223
    if-eqz v1, :cond_4

    .line 224
    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->isStarted()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->start()V

    goto :goto_2

    .line 225
    :cond_3
    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->isPaused()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->resume()V

    goto :goto_2

    .line 226
    :cond_4
    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 227
    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->pause()V

    .line 231
    :cond_5
    :goto_2
    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->getAccentColor(Landroid/content/Context;)I

    move-result v2

    .line 232
    .local v2, "primary":I
    sget v3, Lcom/mady/mmusic/R$attr;->pmTextSecondary:I

    invoke-static {p0, v3}, Lcom/mady/mmusic/util/ThemeManager;->resolveAttrColor(Landroid/content/Context;I)I

    move-result v3

    .line 234
    .local v3, "secondary":I
    iget-object v4, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnShuffle:Landroid/widget/ImageButton;

    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v5

    invoke-virtual {v5}, Lcom/mady/mmusic/player/PlayerController;->isShuffleEnabled()Z

    move-result v5

    if-eqz v5, :cond_6

    move v5, v2

    goto :goto_3

    :cond_6
    move v5, v3

    :goto_3
    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 235
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mady/mmusic/player/PlayerController;->getRepeatMode()I

    move-result v4

    .line 236
    .local v4, "repeat":I
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnRepeat:Landroid/widget/ImageButton;

    if-eqz v4, :cond_7

    move v6, v2

    goto :goto_4

    :cond_7
    move v6, v3

    :goto_4
    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 237
    iget-object v5, p0, Lcom/mady/mmusic/NowPlayingActivity;->btnRepeat:Landroid/widget/ImageButton;

    const/4 v6, 0x1

    if-ne v4, v6, :cond_8

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_5

    :cond_8
    const v6, 0x3f59999a    # 0.85f

    :goto_5
    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setAlpha(F)V

    .line 239
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v5

    invoke-virtual {v5}, Lcom/mady/mmusic/player/PlayerController;->getSleepRemainingMs()J

    move-result-wide v5

    .line 240
    .local v5, "sleepMs":J
    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-lez v7, :cond_9

    .line 241
    iget-object v7, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvSleepBadge:Landroid/widget/TextView;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 242
    iget-object v7, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvSleepBadge:Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Sleep: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-direct {p0, v5, v6}, Lcom/mady/mmusic/NowPlayingActivity;->formatMs(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 244
    :cond_9
    iget-object v7, p0, Lcom/mady/mmusic/NowPlayingActivity;->tvSleepBadge:Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 247
    :goto_6
    invoke-direct {p0}, Lcom/mady/mmusic/NowPlayingActivity;->updateProgress()V

    .line 248
    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 187
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    if-eqz v0, :cond_theme_ok

    invoke-virtual {p0}, Lcom/mady/mmusic/NowPlayingActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_theme_ok

    const-string v2, "applied_theme"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getThemeId()Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_theme_ok

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_theme_ok

    invoke-virtual {p0}, Lcom/mady/mmusic/NowPlayingActivity;->recreate()V

    const/high16 v0, 0x10a0000

    const v1, 0x10a0001

    invoke-virtual {p0, v0, v1}, Lcom/mady/mmusic/NowPlayingActivity;->overridePendingTransition(II)V

    return-void

    :cond_theme_ok
    sget v0, Lcom/mady/mmusic/R$id;->nowRootContainer:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mady/mmusic/R$id;->ivCustomBg:I

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    sget v2, Lcom/mady/mmusic/R$id;->bgDimOverlay:I

    invoke-virtual {p0, v2}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/mady/mmusic/util/ThemeManager;->applyBackground(Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Landroid/view/View;)V

    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    if-eqz v0, :cond_shape_done

    iget-object v1, p0, Lcom/mady/mmusic/NowPlayingActivity;->cardAlbumArt:Lcom/google/android/material/card/MaterialCardView;

    if-eqz v1, :cond_shape_done

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getAlbumArtShape()I

    move-result v0

    invoke-virtual {p0}, Lcom/mady/mmusic/NowPlayingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    if-nez v0, :cond_s1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    goto :goto_shape_done

    :cond_s1
    const/4 v3, 0x1

    if-ne v0, v3, :cond_s2

    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    goto :goto_shape_done

    :cond_s2
    const/4 v3, 0x2

    if-ne v0, v3, :cond_s3

    const/high16 v3, 0x43340000    # 180.0f

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    goto :goto_shape_done

    :cond_s3
    const/4 v3, 0x3

    if-ne v0, v3, :cond_s4

    const/high16 v3, 0x43340000    # 180.0f

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    const v3, -0x2688fa

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(I)V

    goto :goto_shape_done

    :cond_s4
    const/4 v3, 0x4

    if-ne v0, v3, :cond_s5

    const/high16 v3, 0x43340000    # 180.0f

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    const v3, -0xeeeee9

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(I)V

    goto :goto_shape_done

    :cond_s5
    const/4 v3, 0x5

    if-ne v0, v3, :cond_s6

    const/high16 v3, 0x42400000    # 48.0f

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    const v3, 0x5538bdf8

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(I)V

    goto :goto_shape_done

    :cond_s6
    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    const v3, -0x70503

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(I)V

    :goto_shape_done
    :cond_shape_done

    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    if-eqz v0, :cond_vinyl_done

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->isVinylArtMode()Z

    move-result v0

    if-eqz v0, :cond_vinyl_off

    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->cardAlbumArt:Lcom/google/android/material/card/MaterialCardView;

    if-eqz v0, :cond_vinyl_done

    const v1, 0x4479c000    # 999.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRadius(F)V

    iget-object v1, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    if-nez v1, :cond_vinyl_done

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_vinyl_spin

    const-string v2, "rotation"

    invoke-static {v0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    const-wide/16 v1, 0x2ee0

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_vinyl_done

    :cond_vinyl_off
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_vinyl_reset_rot

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->vinylAnimator:Landroid/animation/ObjectAnimator;

    :cond_vinyl_reset_rot
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->cardAlbumArt:Lcom/google/android/material/card/MaterialCardView;

    if-eqz v0, :cond_vinyl_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setRotation(F)V

    :goto_vinyl_done
    :cond_vinyl_done

    .line 188
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mady/mmusic/player/PlayerController;->addListener(Lcom/mady/mmusic/player/PlayerController$Listener;)V

    .line 189
    invoke-virtual {p0}, Lcom/mady/mmusic/NowPlayingActivity;->onPlaybackStateChanged()V

    .line 190
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mady/mmusic/NowPlayingActivity;->updateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 191
    return-void

    nop

    :array_vinyl_spin
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data
.end method

.method private getAudioFormatWithHz(Lcom/mady/mmusic/model/Song;)Ljava/lang/String;
    .locals 8
    .param p1, "song"    # Lcom/mady/mmusic/model/Song;

    invoke-virtual {p1}, Lcom/mady/mmusic/model/Song;->getFormatExt()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-instance v2, Landroid/media/MediaExtractor;

    invoke-direct {v2}, Landroid/media/MediaExtractor;-><init>()V

    :try_start_0
    invoke-virtual {p1}, Lcom/mady/mmusic/model/Song;->getContentUri()Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v2, p0, v3, v4}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/mady/mmusic/model/Song;->getFilePath()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v2, v3}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v3

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_3

    invoke-virtual {v2, v4}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v5

    const-string v6, "mime"

    invoke-virtual {v5, v6}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    const-string v7, "audio/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v7, "sample-rate"

    invoke-virtual {v5, v7}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_2

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    :try_start_1
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catchall_0
    move-exception v3

    :try_start_2
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    throw v3

    :catch_0
    move-exception v3

    :try_start_3
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v1, :cond_4

    const-string v3, " \u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " Hz"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    :cond_4
    :goto_4
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public getAudioFormatWithHzPublic(Lcom/mady/mmusic/model/Song;)Ljava/lang/String;
    .locals 1
    .param p1, "song"    # Lcom/mady/mmusic/model/Song;

    invoke-direct {p0, p1}, Lcom/mady/mmusic/NowPlayingActivity;->getAudioFormatWithHz(Lcom/mady/mmusic/model/Song;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


