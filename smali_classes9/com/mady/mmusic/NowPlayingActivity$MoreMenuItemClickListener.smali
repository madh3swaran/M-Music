.class Lcom/mady/mmusic/NowPlayingActivity$MoreMenuItemClickListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;

# instance fields
.field final activity:Lcom/mady/mmusic/NowPlayingActivity;

# direct methods
.method constructor <init>(Lcom/mady/mmusic/NowPlayingActivity;)V
    .locals 0
    .param p1, "activity"    # Lcom/mady/mmusic/NowPlayingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuItemClickListener;->activity:Lcom/mady/mmusic/NowPlayingActivity;

    return-void
.end method

# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 5
    .param p1, "item"    # Landroid/view/MenuItem;

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuItemClickListener;->activity:Lcom/mady/mmusic/NowPlayingActivity;

    sget v3, Lcom/mady/mmusic/R$id;->btnEqualizer:I

    invoke-virtual {v2, v3}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/view/View;->performClick()Z

    :cond_0
    return v1

    :cond_1
    if-ne v0, v1, :cond_3

    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuItemClickListener;->activity:Lcom/mady/mmusic/NowPlayingActivity;

    sget v3, Lcom/mady/mmusic/R$id;->btnSleepTimer:I

    invoke-virtual {v2, v3}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->performClick()Z

    :cond_2
    return v1

    :cond_3
    const/4 v2, 0x2

    if-ne v0, v2, :cond_5

    iget-object v2, p0, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuItemClickListener;->activity:Lcom/mady/mmusic/NowPlayingActivity;

    sget v3, Lcom/mady/mmusic/R$id;->btnSpeed:I

    invoke-virtual {v2, v3}, Lcom/mady/mmusic/NowPlayingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/view/View;->performClick()Z

    :cond_4
    return v1

    :cond_5
    const/4 v2, 0x3

    if-ne v0, v2, :cond_6

    new-instance v2, Landroid/content/Intent;

    iget-object v3, p0, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuItemClickListener;->activity:Lcom/mady/mmusic/NowPlayingActivity;

    const-class v4, Lcom/mady/mmusic/SettingsActivity;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v3, p0, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuItemClickListener;->activity:Lcom/mady/mmusic/NowPlayingActivity;

    invoke-virtual {v3, v2}, Lcom/mady/mmusic/NowPlayingActivity;->startActivity(Landroid/content/Intent;)V

    return v1

    :cond_6
    const/4 v2, 0x4

    if-ne v0, v2, :cond_8

    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mady/mmusic/player/PlayerController;->getCurrentSong()Lcom/mady/mmusic/model/Song;

    move-result-object v2

    if-eqz v2, :cond_7

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Title: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\nArtist: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getArtist()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\nAlbum: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getAlbum()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\nFormat: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuItemClickListener;->activity:Lcom/mady/mmusic/NowPlayingActivity;

    invoke-virtual {v4, v2}, Lcom/mady/mmusic/NowPlayingActivity;->getAudioFormatWithHzPublic(Lcom/mady/mmusic/model/Song;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\nPath: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getFilePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v4, p0, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuItemClickListener;->activity:Lcom/mady/mmusic/NowPlayingActivity;

    sget v0, Lcom/mady/mmusic/R$style;->ThemeOverlay_PixelMusic_RoundedDialog:I

    invoke-direct {v2, v4, v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    const-string v4, "Track Details"

    invoke-virtual {v2, v4}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    const-string v3, "OK"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    :cond_7
    return v1

    :cond_8
    const/4 v1, 0x0

    return v1
.end method
