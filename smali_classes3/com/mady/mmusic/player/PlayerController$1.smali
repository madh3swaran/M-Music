.class Lcom/mady/mmusic/player/PlayerController$1;
.super Ljava/lang/Object;
.source "PlayerController.java"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mady/mmusic/player/PlayerController;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mady/mmusic/player/PlayerController;


# direct methods
.method constructor <init>(Lcom/mady/mmusic/player/PlayerController;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mady/mmusic/player/PlayerController;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 59
    iput-object p1, p0, Lcom/mady/mmusic/player/PlayerController$1;->this$0:Lcom/mady/mmusic/player/PlayerController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEvents(Landroidx/media3/common/Player;Landroidx/media3/common/Player$Events;)V
    .locals 1
    .param p1, "player"    # Landroidx/media3/common/Player;
    .param p2, "events"    # Landroidx/media3/common/Player$Events;

    .line 62
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController$1;->this$0:Lcom/mady/mmusic/player/PlayerController;

    invoke-static {v0}, Lcom/mady/mmusic/player/PlayerController;->-$$Nest$mnotifyListeners(Lcom/mady/mmusic/player/PlayerController;)V

    .line 63
    return-void
.end method
