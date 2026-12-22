.class Lcom/mady/mmusic/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mady/mmusic/MainActivity;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mady/mmusic/MainActivity;


# direct methods
.method constructor <init>(Lcom/mady/mmusic/MainActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mady/mmusic/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 205
    iput-object p1, p0, Lcom/mady/mmusic/MainActivity$3;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFavoriteToggle(Lcom/mady/mmusic/model/Song;I)V
    .locals 3
    .param p1, "song"    # Lcom/mady/mmusic/model/Song;
    .param p2, "position"    # I

    .line 213
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$3;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$fgetprefs(Lcom/mady/mmusic/MainActivity;)Lcom/mady/mmusic/data/PrefsManager;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mady/mmusic/model/Song;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/mady/mmusic/data/PrefsManager;->toggleFavorite(J)Z

    .line 214
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$3;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$fgetcurrentTab(Lcom/mady/mmusic/MainActivity;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 215
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$3;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$mrenderCurrentTab(Lcom/mady/mmusic/MainActivity;)V

    goto :goto_0

    .line 217
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$3;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$fgetsongAdapter(Lcom/mady/mmusic/MainActivity;)Lcom/mady/mmusic/ui/SongAdapter;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/mady/mmusic/ui/SongAdapter;->notifyItemChanged(I)V

    .line 219
    :goto_0
    return-void
.end method

.method public onSongClick(Lcom/mady/mmusic/model/Song;I)V
    .locals 3
    .param p1, "song"    # Lcom/mady/mmusic/model/Song;
    .param p2, "position"    # I

    .line 208
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    iget-object v1, p0, Lcom/mady/mmusic/MainActivity$3;->this$0:Lcom/mady/mmusic/MainActivity;

    iget-object v2, p0, Lcom/mady/mmusic/MainActivity$3;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v2}, Lcom/mady/mmusic/MainActivity;->-$$Nest$fgetsongAdapter(Lcom/mady/mmusic/MainActivity;)Lcom/mady/mmusic/ui/SongAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mady/mmusic/ui/SongAdapter;->getSongs()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p2}, Lcom/mady/mmusic/player/PlayerController;->playSongs(Landroid/content/Context;Ljava/util/List;I)V

    .line 209
    return-void
.end method
