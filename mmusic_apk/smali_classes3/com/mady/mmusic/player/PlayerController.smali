.class public Lcom/mady/mmusic/player/PlayerController;
.super Ljava/lang/Object;
.source "PlayerController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mady/mmusic/player/PlayerController$Listener;
    }
.end annotation


# static fields
.field private static instance:Lcom/mady/mmusic/player/PlayerController;


# instance fields
.field private controller:Landroidx/media3/session/MediaController;

.field private controllerFuture:Lcom/google/common/util/concurrent/ListenableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Landroidx/media3/session/MediaController;",
            ">;"
        }
    .end annotation
.end field

.field private final currentQueue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;"
        }
    .end annotation
.end field

.field private final handler:Landroid/os/Handler;

.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mady/mmusic/player/PlayerController$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private pendingIndex:I

.field private pendingPrepareOnly:Z

.field private sleepRemainingMs:J

.field private sleepTimer:Landroid/os/CountDownTimer;


# direct methods
.method public static synthetic $r8$lambda$h32KyTV397_t4PoHz_Fv8z1jCM8(Lcom/mady/mmusic/player/PlayerController;)V
    .locals 0

    invoke-direct {p0}, Lcom/mady/mmusic/player/PlayerController;->lambda$init$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$jyVKOu6BK3aBc7jCSEobtwv890E(Lcom/mady/mmusic/player/PlayerController;)V
    .locals 0

    invoke-direct {p0}, Lcom/mady/mmusic/player/PlayerController;->lambda$notifyListeners$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$va46nOISdlqUWVG_IuLNIveeyJA(Lcom/mady/mmusic/player/PlayerController;Ljava/util/List;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mady/mmusic/player/PlayerController;->lambda$playSongs$2(Ljava/util/List;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetcontroller(Lcom/mady/mmusic/player/PlayerController;)Landroidx/media3/session/MediaController;
    .locals 0

    iget-object p0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputsleepRemainingMs(Lcom/mady/mmusic/player/PlayerController;J)V
    .locals 0

    iput-wide p1, p0, Lcom/mady/mmusic/player/PlayerController;->sleepRemainingMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyListeners(Lcom/mady/mmusic/player/PlayerController;)V
    .locals 0

    invoke-direct {p0}, Lcom/mady/mmusic/player/PlayerController;->notifyListeners()V

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->listeners:Ljava/util/List;

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->handler:Landroid/os/Handler;

    .line 40
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mady/mmusic/player/PlayerController;->sleepRemainingMs:J

    .line 42
    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/mady/mmusic/player/PlayerController;
    .locals 2

    const-class v0, Lcom/mady/mmusic/player/PlayerController;

    monitor-enter v0

    .line 45
    :try_start_0
    sget-object v1, Lcom/mady/mmusic/player/PlayerController;->instance:Lcom/mady/mmusic/player/PlayerController;

    if-nez v1, :cond_0

    .line 46
    new-instance v1, Lcom/mady/mmusic/player/PlayerController;

    invoke-direct {v1}, Lcom/mady/mmusic/player/PlayerController;-><init>()V

    sput-object v1, Lcom/mady/mmusic/player/PlayerController;->instance:Lcom/mady/mmusic/player/PlayerController;

    .line 48
    :cond_0
    sget-object v1, Lcom/mady/mmusic/player/PlayerController;->instance:Lcom/mady/mmusic/player/PlayerController;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 44
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private synthetic lambda$init$0()V
    .locals 2

    .line 58
    :try_start_0
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controllerFuture:Lcom/google/common/util/concurrent/ListenableFuture;

    invoke-interface {v0}, Lcom/google/common/util/concurrent/ListenableFuture;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/session/MediaController;

    iput-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    .line 59
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    new-instance v1, Lcom/mady/mmusic/player/PlayerController$1;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/player/PlayerController$1;-><init>(Lcom/mady/mmusic/player/PlayerController;)V

    invoke-virtual {v0, v1}, Landroidx/media3/session/MediaController;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 65
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_no_pending

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getMediaItemCount()I

    move-result v0

    if-nez v0, :cond_no_pending

    iget-boolean v0, p0, Lcom/mady/mmusic/player/PlayerController;->pendingPrepareOnly:Z

    if-eqz v0, :cond_play_pending

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mady/mmusic/player/PlayerController;->pendingPrepareOnly:Z

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    iget v1, p0, Lcom/mady/mmusic/player/PlayerController;->pendingIndex:I

    invoke-direct {p0, v0, v1}, Lcom/mady/mmusic/player/PlayerController;->playSongsInternal(Ljava/util/List;I)V

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->pause()V

    goto :goto_done_pending

    :cond_play_pending
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    iget v1, p0, Lcom/mady/mmusic/player/PlayerController;->pendingIndex:I

    invoke-direct {p0, v0, v1}, Lcom/mady/mmusic/player/PlayerController;->playSongsInternal(Ljava/util/List;I)V

    :goto_done_pending
    :cond_no_pending
    invoke-direct {p0}, Lcom/mady/mmusic/player/PlayerController;->notifyListeners()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 66
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 67
    return-void
.end method

.method private synthetic lambda$notifyListeners$1()V
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->listeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mady/mmusic/player/PlayerController$Listener;

    .line 83
    .local v1, "l":Lcom/mady/mmusic/player/PlayerController$Listener;
    invoke-interface {v1}, Lcom/mady/mmusic/player/PlayerController$Listener;->onPlaybackStateChanged()V

    .line 84
    .end local v1    # "l":Lcom/mady/mmusic/player/PlayerController$Listener;
    goto :goto_0

    .line 85
    :cond_0
    return-void
.end method

.method private synthetic lambda$playSongs$2(Ljava/util/List;I)V
    .locals 0
    .param p1, "songs"    # Ljava/util/List;
    .param p2, "startIndex"    # I

    .line 94
    invoke-direct {p0, p1, p2}, Lcom/mady/mmusic/player/PlayerController;->playSongsInternal(Ljava/util/List;I)V

    return-void
.end method

.method private notifyListeners()V
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda0;-><init>(Lcom/mady/mmusic/player/PlayerController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 86
    return-void
.end method

.method private playSongsInternal(Ljava/util/List;I)V
    .locals 8
    .param p2, "startIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;I)V"
        }
    .end annotation

    .line 101
    .local p1, "songs":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_0

    return-void

    .line 102
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 103
    .local v0, "items":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/MediaItem;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mady/mmusic/model/Song;

    .line 104
    .local v2, "s":Lcom/mady/mmusic/model/Song;
    new-instance v3, Landroidx/media3/common/MediaMetadata$Builder;

    invoke-direct {v3}, Landroidx/media3/common/MediaMetadata$Builder;-><init>()V

    .line 105
    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/media3/common/MediaMetadata$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/media3/common/MediaMetadata$Builder;

    move-result-object v3

    .line 106
    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getArtist()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/media3/common/MediaMetadata$Builder;->setArtist(Ljava/lang/CharSequence;)Landroidx/media3/common/MediaMetadata$Builder;

    move-result-object v3

    .line 107
    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getAlbum()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/media3/common/MediaMetadata$Builder;->setAlbumTitle(Ljava/lang/CharSequence;)Landroidx/media3/common/MediaMetadata$Builder;

    move-result-object v3

    .line 108
    .local v3, "meta":Landroidx/media3/common/MediaMetadata$Builder;
    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getAlbumArtUri()Landroid/net/Uri;

    move-result-object v4

    .line 109
    .local v4, "artUri":Landroid/net/Uri;
    if-eqz v4, :cond_1

    .line 110
    invoke-virtual {v3, v4}, Landroidx/media3/common/MediaMetadata$Builder;->setArtworkUri(Landroid/net/Uri;)Landroidx/media3/common/MediaMetadata$Builder;

    .line 112
    :cond_1
    new-instance v5, Landroidx/media3/common/MediaItem$Builder;

    invoke-direct {v5}, Landroidx/media3/common/MediaItem$Builder;-><init>()V

    .line 113
    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getId()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroidx/media3/common/MediaItem$Builder;->setMediaId(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v5

    .line 114
    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getContentUri()Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroidx/media3/common/MediaItem$Builder;->setUri(Landroid/net/Uri;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v5

    .line 115
    invoke-virtual {v3}, Landroidx/media3/common/MediaMetadata$Builder;->build()Landroidx/media3/common/MediaMetadata;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroidx/media3/common/MediaItem$Builder;->setMediaMetadata(Landroidx/media3/common/MediaMetadata;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v5

    .line 116
    invoke-virtual {v5}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object v5

    .line 117
    .local v5, "item":Landroidx/media3/common/MediaItem;
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    .end local v2    # "s":Lcom/mady/mmusic/model/Song;
    .end local v3    # "meta":Landroidx/media3/common/MediaMetadata$Builder;
    .end local v4    # "artUri":Landroid/net/Uri;
    .end local v5    # "item":Landroidx/media3/common/MediaItem;
    goto :goto_0

    .line 119
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 120
    .local v1, "safeIndex":I
    iget-object v2, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    const-wide/16 v3, 0x0

    invoke-virtual {v2, v0, v1, v3, v4}, Landroidx/media3/session/MediaController;->setMediaItems(Ljava/util/List;IJ)V

    .line 121
    iget-object v2, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->prepare()V

    .line 122
    iget-object v2, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->play()V

    .line 123
    invoke-direct {p0}, Lcom/mady/mmusic/player/PlayerController;->notifyListeners()V

    .line 124
    return-void
.end method


# virtual methods
.method public addListener(Lcom/mady/mmusic/player/PlayerController$Listener;)V
    .locals 1
    .param p1, "listener"    # Lcom/mady/mmusic/player/PlayerController$Listener;

    .line 71
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    :cond_0
    return-void
.end method

.method public cancelSleepTimer()V
    .locals 2

    .line 243
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->sleepTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    .line 244
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->sleepTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 245
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->sleepTimer:Landroid/os/CountDownTimer;

    .line 247
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mady/mmusic/player/PlayerController;->sleepRemainingMs:J

    .line 248
    invoke-direct {p0}, Lcom/mady/mmusic/player/PlayerController;->notifyListeners()V

    .line 249
    return-void
.end method

.method public cycleRepeatMode()V
    .locals 3

    .line 166
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_0

    return-void

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getRepeatMode()I

    move-result v0

    .line 168
    .local v0, "mode":I
    const/4 v1, 0x2

    if-nez v0, :cond_1

    .line 169
    iget-object v2, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v2, v1}, Landroidx/media3/session/MediaController;->setRepeatMode(I)V

    goto :goto_0

    .line 170
    :cond_1
    if-ne v0, v1, :cond_2

    .line 171
    iget-object v1, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/media3/session/MediaController;->setRepeatMode(I)V

    goto :goto_0

    .line 173
    :cond_2
    iget-object v1, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/media3/session/MediaController;->setRepeatMode(I)V

    .line 175
    :goto_0
    invoke-direct {p0}, Lcom/mady/mmusic/player/PlayerController;->notifyListeners()V

    .line 176
    return-void
.end method

.method public getCurrentPosition()J
    .locals 5

    .line 198
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getCurrentPosition()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    :cond_0
    return-wide v1
.end method

.method public getCurrentQueue()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;"
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    return-object v0
.end method

.method public getCurrentSong()Lcom/mady/mmusic/model/Song;
    .locals 3

    .line 208
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getCurrentMediaItemIndex()I

    move-result v0

    .line 210
    .local v0, "idx":I
    if-ltz v0, :cond_1

    iget-object v2, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 211
    iget-object v1, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mady/mmusic/model/Song;

    return-object v1

    .line 213
    :cond_1
    return-object v1

    .line 208
    .end local v0    # "idx":I
    :cond_2
    :goto_0
    return-object v1
.end method

.method public getDuration()J
    .locals 5

    .line 202
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    .line 203
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getDuration()J

    move-result-wide v3

    .line 204
    .local v3, "d":J
    cmp-long v0, v3, v1

    if-lez v0, :cond_1

    move-wide v1, v3

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/mady/mmusic/player/PlayerController;->getCurrentSong()Lcom/mady/mmusic/model/Song;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/mady/mmusic/player/PlayerController;->getCurrentSong()Lcom/mady/mmusic/model/Song;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getDurationMs()J

    move-result-wide v1

    :cond_2
    :goto_0
    return-wide v1
.end method

.method public getRepeatMode()I
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getRepeatMode()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getSleepRemainingMs()J
    .locals 2

    .line 252
    iget-wide v0, p0, Lcom/mady/mmusic/player/PlayerController;->sleepRemainingMs:J

    return-wide v0
.end method

.method public init(Landroid/content/Context;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;

    .line 52
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controllerFuture:Lcom/google/common/util/concurrent/ListenableFuture;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 54
    .local v0, "appCtx":Landroid/content/Context;
    new-instance v1, Landroidx/media3/session/SessionToken;

    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lcom/mady/mmusic/service/MusicService;

    invoke-direct {v2, v0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-direct {v1, v0, v2}, Landroidx/media3/session/SessionToken;-><init>(Landroid/content/Context;Landroid/content/ComponentName;)V

    .line 55
    .local v1, "token":Landroidx/media3/session/SessionToken;
    new-instance v2, Landroidx/media3/session/MediaController$Builder;

    invoke-direct {v2, v0, v1}, Landroidx/media3/session/MediaController$Builder;-><init>(Landroid/content/Context;Landroidx/media3/session/SessionToken;)V

    invoke-virtual {v2}, Landroidx/media3/session/MediaController$Builder;->buildAsync()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v2

    iput-object v2, p0, Lcom/mady/mmusic/player/PlayerController;->controllerFuture:Lcom/google/common/util/concurrent/ListenableFuture;

    .line 56
    iget-object v2, p0, Lcom/mady/mmusic/player/PlayerController;->controllerFuture:Lcom/google/common/util/concurrent/ListenableFuture;

    new-instance v3, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda1;-><init>(Lcom/mady/mmusic/player/PlayerController;)V

    .line 67
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    .line 56
    invoke-interface {v2, v3, v4}, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 68
    return-void

    .line 52
    .end local v0    # "appCtx":Landroid/content/Context;
    .end local v1    # "token":Landroidx/media3/session/SessionToken;
    :cond_1
    :goto_0
    return-void
.end method

.method public isPlaying()Z
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isShuffleEnabled()Z
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getShuffleModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()V
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->hasNextMediaItem()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 137
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->seekToNextMediaItem()V

    .line 139
    :cond_0
    return-void
.end method

.method public playSongs(Landroid/content/Context;Ljava/util/List;I)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p3, "startIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;I)V"
        }
    .end annotation

    .line 89
    .local p2, "songs":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    if-eqz p2, :cond_2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 90
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mady/mmusic/player/PlayerController;->pendingPrepareOnly:Z

    iput p3, p0, Lcom/mady/mmusic/player/PlayerController;->pendingIndex:I

    :try_start_save
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mady/mmusic/model/Song;

    invoke-virtual {v1}, Lcom/mady/mmusic/model/Song;->getId()J

    move-result-wide v1

    const-string v3, "mmusic_prefs"

    invoke-virtual {p1, v3, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "last_song_id"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_save
    .catch Ljava/lang/Throwable; {:try_start_save .. :try_end_save} :catch_save

    :catch_save
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 91
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 92
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_1

    .line 93
    invoke-virtual {p0, p1}, Lcom/mady/mmusic/player/PlayerController;->init(Landroid/content/Context;)V

    .line 94
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p2, p3}, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda2;-><init>(Lcom/mady/mmusic/player/PlayerController;Ljava/util/List;I)V

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 96
    :cond_1
    invoke-direct {p0, p2, p3}, Lcom/mady/mmusic/player/PlayerController;->playSongsInternal(Ljava/util/List;I)V

    .line 98
    :goto_0
    return-void

    .line 89
    :cond_2
    :goto_1
    return-void
.end method

.method public restoreLastSong(Landroid/content/Context;Ljava/util/List;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p3, "startIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;I)V"
        }
    .end annotation

    if-eqz p2, :cond_ret

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_ret

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->currentQueue:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mady/mmusic/player/PlayerController;->pendingPrepareOnly:Z

    iput p3, p0, Lcom/mady/mmusic/player/PlayerController;->pendingIndex:I

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_ready

    invoke-virtual {p0, p1}, Lcom/mady/mmusic/player/PlayerController;->init(Landroid/content/Context;)V

    goto :cond_ret

    :cond_ready
    invoke-direct {p0, p2, p3}, Lcom/mady/mmusic/player/PlayerController;->playSongsInternal(Ljava/util/List;I)V

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->pause()V

    :cond_ret
    return-void
.end method

.method public previous()V
    .locals 4

    .line 142
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_0

    return-void

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getCurrentPosition()J

    move-result-wide v0

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    const-wide/16 v1, 0x0

    if-lez v0, :cond_1

    .line 144
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0, v1, v2}, Landroidx/media3/session/MediaController;->seekTo(J)V

    goto :goto_0

    .line 145
    :cond_1
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->hasPreviousMediaItem()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 146
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->seekToPreviousMediaItem()V

    goto :goto_0

    .line 148
    :cond_2
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0, v1, v2}, Landroidx/media3/session/MediaController;->seekTo(J)V

    .line 150
    :goto_0
    return-void
.end method

.method public removeListener(Lcom/mady/mmusic/player/PlayerController$Listener;)V
    .locals 1
    .param p1, "listener"    # Lcom/mady/mmusic/player/PlayerController$Listener;

    .line 77
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 78
    return-void
.end method

.method public seekTo(J)V
    .locals 1
    .param p1, "positionMs"    # J

    .line 153
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0, p1, p2}, Landroidx/media3/session/MediaController;->seekTo(J)V

    .line 156
    :cond_0
    return-void
.end method

.method public setPlaybackSpeed(Landroid/content/Context;F)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "speed"    # F

    .line 179
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p1}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Lcom/mady/mmusic/data/PrefsManager;->setPlaybackSpeed(F)V

    .line 180
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_0

    .line 181
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0, p2}, Landroidx/media3/session/MediaController;->setPlaybackSpeed(F)V

    .line 183
    :cond_0
    return-void
.end method

.method public startSleepTimer(I)V
    .locals 10
    .param p1, "minutes"    # I

    .line 221
    invoke-virtual {p0}, Lcom/mady/mmusic/player/PlayerController;->cancelSleepTimer()V

    .line 222
    if-gtz p1, :cond_0

    return-void

    .line 223
    :cond_0
    int-to-long v0, p1

    const-wide/32 v2, 0xea60

    mul-long/2addr v0, v2

    .line 224
    .local v0, "totalMs":J
    new-instance v2, Lcom/mady/mmusic/player/PlayerController$2;

    const-wide/16 v8, 0x3e8

    move-object v4, v2

    move-object v5, p0

    move-wide v6, v0

    invoke-direct/range {v4 .. v9}, Lcom/mady/mmusic/player/PlayerController$2;-><init>(Lcom/mady/mmusic/player/PlayerController;JJ)V

    .line 239
    invoke-virtual {v2}, Lcom/mady/mmusic/player/PlayerController$2;->start()Landroid/os/CountDownTimer;

    move-result-object v2

    iput-object v2, p0, Lcom/mady/mmusic/player/PlayerController;->sleepTimer:Landroid/os/CountDownTimer;

    .line 240
    return-void
.end method

.method public togglePlayPause()V
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_0

    return-void

    .line 128
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 129
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->pause()V

    goto :goto_0

    .line 131
    :cond_1
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->play()V

    .line 133
    :goto_0
    return-void
.end method

.method public toggleShuffle()V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_0

    .line 160
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    iget-object v1, p0, Lcom/mady/mmusic/player/PlayerController;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v1}, Landroidx/media3/session/MediaController;->getShuffleModeEnabled()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/media3/session/MediaController;->setShuffleModeEnabled(Z)V

    .line 161
    invoke-direct {p0}, Lcom/mady/mmusic/player/PlayerController;->notifyListeners()V

    .line 163
    :cond_0
    return-void
.end method
