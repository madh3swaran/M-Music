.class public Lcom/mady/mmusic/service/MusicService;
.super Landroidx/media3/session/MediaSessionService;
.source "MusicService.java"


# instance fields
.field private mediaSession:Landroidx/media3/session/MediaSession;

.field private player:Landroidx/media3/exoplayer/ExoPlayer;

.field private prefs:Lcom/mady/mmusic/data/PrefsManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetprefs(Lcom/mady/mmusic/service/MusicService;)Lcom/mady/mmusic/data/PrefsManager;
    .locals 0

    iget-object p0, p0, Lcom/mady/mmusic/service/MusicService;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroidx/media3/session/MediaSessionService;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 6

    .line 31
    invoke-super {p0}, Landroidx/media3/session/MediaSessionService;->onCreate()V

    .line 32
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mady/mmusic/service/MusicService;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    .line 34
    new-instance v0, Landroidx/media3/exoplayer/DefaultRenderersFactory;

    invoke-direct {v0, p0}, Landroidx/media3/exoplayer/DefaultRenderersFactory;-><init>(Landroid/content/Context;)V

    .line 35
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/DefaultRenderersFactory;->setExtensionRendererMode(I)Landroidx/media3/exoplayer/DefaultRenderersFactory;

    move-result-object v0

    .line 37
    .local v0, "renderersFactory":Landroidx/media3/exoplayer/DefaultRenderersFactory;
    new-instance v2, Landroidx/media3/common/AudioAttributes$Builder;

    invoke-direct {v2}, Landroidx/media3/common/AudioAttributes$Builder;-><init>()V

    .line 38
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroidx/media3/common/AudioAttributes$Builder;->setUsage(I)Landroidx/media3/common/AudioAttributes$Builder;

    move-result-object v2

    .line 39
    invoke-virtual {v2, v1}, Landroidx/media3/common/AudioAttributes$Builder;->setContentType(I)Landroidx/media3/common/AudioAttributes$Builder;

    move-result-object v1

    .line 40
    invoke-virtual {v1}, Landroidx/media3/common/AudioAttributes$Builder;->build()Landroidx/media3/common/AudioAttributes;

    move-result-object v1

    .line 42
    .local v1, "audioAttributes":Landroidx/media3/common/AudioAttributes;
    new-instance v2, Landroidx/media3/exoplayer/ExoPlayer$Builder;

    invoke-direct {v2, p0, v0}, Landroidx/media3/exoplayer/ExoPlayer$Builder;-><init>(Landroid/content/Context;Landroidx/media3/exoplayer/RenderersFactory;)V

    .line 43
    invoke-virtual {v2, v1, v3}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setAudioAttributes(Landroidx/media3/common/AudioAttributes;Z)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v2

    iget-object v4, p0, Lcom/mady/mmusic/service/MusicService;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    .line 44
    invoke-virtual {v4}, Lcom/mady/mmusic/data/PrefsManager;->isPauseOnUnplug()Z

    move-result v4

    invoke-virtual {v2, v4}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setHandleAudioBecomingNoisy(Z)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v2

    .line 45
    invoke-virtual {v2, v3}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setWakeMode(I)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v2

    .line 46
    invoke-virtual {v2}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->build()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v2

    iput-object v2, p0, Lcom/mady/mmusic/service/MusicService;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 48
    iget-object v2, p0, Lcom/mady/mmusic/service/MusicService;->player:Landroidx/media3/exoplayer/ExoPlayer;

    iget-object v3, p0, Lcom/mady/mmusic/service/MusicService;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v3}, Lcom/mady/mmusic/data/PrefsManager;->isSkipSilence()Z

    move-result v3

    invoke-interface {v2, v3}, Landroidx/media3/exoplayer/ExoPlayer;->setSkipSilenceEnabled(Z)V

    .line 49
    iget-object v2, p0, Lcom/mady/mmusic/service/MusicService;->player:Landroidx/media3/exoplayer/ExoPlayer;

    iget-object v3, p0, Lcom/mady/mmusic/service/MusicService;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v3}, Lcom/mady/mmusic/data/PrefsManager;->getPlaybackSpeed()F

    move-result v3

    invoke-interface {v2, v3}, Landroidx/media3/exoplayer/ExoPlayer;->setPlaybackSpeed(F)V

    .line 51
    iget-object v2, p0, Lcom/mady/mmusic/service/MusicService;->player:Landroidx/media3/exoplayer/ExoPlayer;

    new-instance v3, Lcom/mady/mmusic/service/MusicService$1;

    invoke-direct {v3, p0}, Lcom/mady/mmusic/service/MusicService$1;-><init>(Lcom/mady/mmusic/service/MusicService;)V

    invoke-interface {v2, v3}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 62
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/mady/mmusic/NowPlayingActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 63
    .local v2, "openIntent":Landroid/content/Intent;
    const/4 v3, 0x0

    const/high16 v4, 0xc000000

    invoke-static {p0, v3, v2, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 68
    .local v3, "sessionActivity":Landroid/app/PendingIntent;
    new-instance v4, Landroidx/media3/session/MediaSession$Builder;

    iget-object v5, p0, Lcom/mady/mmusic/service/MusicService;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-direct {v4, p0, v5}, Landroidx/media3/session/MediaSession$Builder;-><init>(Landroid/content/Context;Landroidx/media3/common/Player;)V

    .line 69
    invoke-virtual {v4, v3}, Landroidx/media3/session/MediaSession$Builder;->setSessionActivity(Landroid/app/PendingIntent;)Landroidx/media3/session/MediaSession$Builder;

    move-result-object v4

    .line 70
    invoke-virtual {v4}, Landroidx/media3/session/MediaSession$Builder;->build()Landroidx/media3/session/MediaSession;

    move-result-object v4

    iput-object v4, p0, Lcom/mady/mmusic/service/MusicService;->mediaSession:Landroidx/media3/session/MediaSession;

    .line 71
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 88
    invoke-static {}, Lcom/mady/mmusic/player/AudioEffectsHelper;->release()V

    .line 89
    iget-object v0, p0, Lcom/mady/mmusic/service/MusicService;->mediaSession:Landroidx/media3/session/MediaSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/mady/mmusic/service/MusicService;->mediaSession:Landroidx/media3/session/MediaSession;

    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->release()V

    .line 91
    iput-object v1, p0, Lcom/mady/mmusic/service/MusicService;->mediaSession:Landroidx/media3/session/MediaSession;

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/service/MusicService;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :cond_1

    .line 94
    iget-object v0, p0, Lcom/mady/mmusic/service/MusicService;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->release()V

    .line 95
    iput-object v1, p0, Lcom/mady/mmusic/service/MusicService;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 97
    :cond_1
    invoke-super {p0}, Landroidx/media3/session/MediaSessionService;->onDestroy()V

    .line 98
    return-void
.end method

.method public onGetSession(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/session/MediaSession;
    .locals 1
    .param p1, "controllerInfo"    # Landroidx/media3/session/MediaSession$ControllerInfo;

    .line 76
    iget-object v0, p0, Lcom/mady/mmusic/service/MusicService;->mediaSession:Landroidx/media3/session/MediaSession;

    return-object v0
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 1
    .param p1, "rootIntent"    # Landroid/content/Intent;

    .line 81
    iget-object v0, p0, Lcom/mady/mmusic/service/MusicService;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/service/MusicService;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getPlayWhenReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 82
    invoke-virtual {p0}, Lcom/mady/mmusic/service/MusicService;->stopSelf()V

    .line 84
    :cond_0
    return-void
.end method
