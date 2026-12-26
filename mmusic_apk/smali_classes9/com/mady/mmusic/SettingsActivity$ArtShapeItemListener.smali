.class Lcom/mady/mmusic/SettingsActivity$ArtShapeItemListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;

# instance fields
.field final activity:Lcom/mady/mmusic/SettingsActivity;

# direct methods
.method constructor <init>(Lcom/mady/mmusic/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/SettingsActivity$ArtShapeItemListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    return-void
.end method

# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    iget-object v1, p0, Lcom/mady/mmusic/SettingsActivity$ArtShapeItemListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    invoke-direct {v0, v1}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Lcom/mady/mmusic/data/PrefsManager;->setAlbumArtShape(I)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity$ArtShapeItemListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    const-string v1, "Album art shape updated"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
