.class Lcom/mady/mmusic/NowPlayingActivity$MoreMenuClickListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field final activity:Lcom/mady/mmusic/NowPlayingActivity;

# direct methods
.method constructor <init>(Lcom/mady/mmusic/NowPlayingActivity;)V
    .locals 0
    .param p1, "activity"    # Lcom/mady/mmusic/NowPlayingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuClickListener;->activity:Lcom/mady/mmusic/NowPlayingActivity;

    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5
    .param p1, "v"    # Landroid/view/View;

    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuClickListener;->activity:Lcom/mady/mmusic/NowPlayingActivity;

    invoke-direct {v0, v1, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "Equalizer & Bass Boost"

    invoke-interface {v1, v2, v2, v2, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const/4 v4, 0x1

    const-string v3, "Sleep Timer"

    invoke-interface {v1, v2, v4, v4, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const/4 v4, 0x2

    const-string v3, "Playback Speed"

    invoke-interface {v1, v2, v4, v4, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const/4 v4, 0x3

    const-string v3, "Audio & App Settings"

    invoke-interface {v1, v2, v4, v4, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const/4 v4, 0x4

    const-string v3, "Track Details"

    invoke-interface {v1, v2, v4, v4, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    new-instance v2, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuItemClickListener;

    iget-object v3, p0, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuClickListener;->activity:Lcom/mady/mmusic/NowPlayingActivity;

    invoke-direct {v2, v3}, Lcom/mady/mmusic/NowPlayingActivity$MoreMenuItemClickListener;-><init>(Lcom/mady/mmusic/NowPlayingActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
