.class Lcom/mady/mmusic/player/PlayerController$2;
.super Landroid/os/CountDownTimer;
.source "PlayerController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mady/mmusic/player/PlayerController;->startSleepTimer(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mady/mmusic/player/PlayerController;


# direct methods
.method constructor <init>(Lcom/mady/mmusic/player/PlayerController;JJ)V
    .locals 0
    .param p1, "this$0"    # Lcom/mady/mmusic/player/PlayerController;
    .param p2, "millisInFuture"    # J
    .param p4, "countDownInterval"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lcom/mady/mmusic/player/PlayerController$2;->this$0:Lcom/mady/mmusic/player/PlayerController;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 3

    .line 233
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController$2;->this$0:Lcom/mady/mmusic/player/PlayerController;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/mady/mmusic/player/PlayerController;->-$$Nest$fputsleepRemainingMs(Lcom/mady/mmusic/player/PlayerController;J)V

    .line 234
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController$2;->this$0:Lcom/mady/mmusic/player/PlayerController;

    invoke-static {v0}, Lcom/mady/mmusic/player/PlayerController;->-$$Nest$fgetcontroller(Lcom/mady/mmusic/player/PlayerController;)Landroidx/media3/session/MediaController;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController$2;->this$0:Lcom/mady/mmusic/player/PlayerController;

    invoke-static {v0}, Lcom/mady/mmusic/player/PlayerController;->-$$Nest$fgetcontroller(Lcom/mady/mmusic/player/PlayerController;)Landroidx/media3/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 235
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController$2;->this$0:Lcom/mady/mmusic/player/PlayerController;

    invoke-static {v0}, Lcom/mady/mmusic/player/PlayerController;->-$$Nest$fgetcontroller(Lcom/mady/mmusic/player/PlayerController;)Landroidx/media3/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->pause()V

    .line 237
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController$2;->this$0:Lcom/mady/mmusic/player/PlayerController;

    invoke-static {v0}, Lcom/mady/mmusic/player/PlayerController;->-$$Nest$mnotifyListeners(Lcom/mady/mmusic/player/PlayerController;)V

    .line 238
    return-void
.end method

.method public onTick(J)V
    .locals 1
    .param p1, "millisUntilFinished"    # J

    .line 227
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController$2;->this$0:Lcom/mady/mmusic/player/PlayerController;

    invoke-static {v0, p1, p2}, Lcom/mady/mmusic/player/PlayerController;->-$$Nest$fputsleepRemainingMs(Lcom/mady/mmusic/player/PlayerController;J)V

    .line 228
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController$2;->this$0:Lcom/mady/mmusic/player/PlayerController;

    invoke-static {v0}, Lcom/mady/mmusic/player/PlayerController;->-$$Nest$mnotifyListeners(Lcom/mady/mmusic/player/PlayerController;)V

    .line 229
    return-void
.end method
