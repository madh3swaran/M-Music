.class Lcom/mady/mmusic/service/MusicService$1;
.super Ljava/lang/Object;
.source "MusicService.java"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mady/mmusic/service/MusicService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mady/mmusic/service/MusicService;


# direct methods
.method constructor <init>(Lcom/mady/mmusic/service/MusicService;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mady/mmusic/service/MusicService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 51
    iput-object p1, p0, Lcom/mady/mmusic/service/MusicService$1;->this$0:Lcom/mady/mmusic/service/MusicService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioSessionIdChanged(I)V
    .locals 2
    .param p1, "audioSessionId"    # I

    .line 54
    iget-object v0, p0, Lcom/mady/mmusic/service/MusicService$1;->this$0:Lcom/mady/mmusic/service/MusicService;

    invoke-static {v0}, Lcom/mady/mmusic/service/MusicService;->-$$Nest$fgetprefs(Lcom/mady/mmusic/service/MusicService;)Lcom/mady/mmusic/data/PrefsManager;

    move-result-object v0

    .line 56
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getEqPresetIndex()I

    move-result v0

    iget-object v1, p0, Lcom/mady/mmusic/service/MusicService$1;->this$0:Lcom/mady/mmusic/service/MusicService;

    invoke-static {v1}, Lcom/mady/mmusic/service/MusicService;->-$$Nest$fgetprefs(Lcom/mady/mmusic/service/MusicService;)Lcom/mady/mmusic/data/PrefsManager;

    move-result-object v1

    .line 57
    invoke-virtual {v1}, Lcom/mady/mmusic/data/PrefsManager;->getBassBoostStrength()I

    move-result v1

    .line 54
    invoke-static {p1, v0, v1}, Lcom/mady/mmusic/player/AudioEffectsHelper;->attachToSession(III)V

    .line 59
    return-void
.end method
