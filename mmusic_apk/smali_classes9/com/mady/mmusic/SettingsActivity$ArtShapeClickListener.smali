.class Lcom/mady/mmusic/SettingsActivity$ArtShapeClickListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field final activity:Lcom/mady/mmusic/SettingsActivity;

# direct methods
.method constructor <init>(Lcom/mady/mmusic/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/SettingsActivity$ArtShapeClickListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Square"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Rounded Corners Square"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Round (Circle)"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Old Radio Round"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Vinyl Record Disc"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Squircle"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Framed Card"

    aput-object v2, v0, v1

    new-instance v1, Lcom/mady/mmusic/data/PrefsManager;

    iget-object v2, p0, Lcom/mady/mmusic/SettingsActivity$ArtShapeClickListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    invoke-direct {v1, v2}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/mady/mmusic/data/PrefsManager;->getAlbumArtShape()I

    move-result v1

    new-instance v2, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v3, p0, Lcom/mady/mmusic/SettingsActivity$ArtShapeClickListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    sget v4, Lcom/mady/mmusic/R$style;->ThemeOverlay_MMusic_RoundedDialog:I

    invoke-direct {v2, v3, v4}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    const-string v3, "Album Art Style"

    invoke-virtual {v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    new-instance v3, Lcom/mady/mmusic/SettingsActivity$ArtShapeItemListener;

    iget-object v4, p0, Lcom/mady/mmusic/SettingsActivity$ArtShapeClickListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    invoke-direct {v3, v4}, Lcom/mady/mmusic/SettingsActivity$ArtShapeItemListener;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v2, v0, v1, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    const-string v3, "Cancel"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method
