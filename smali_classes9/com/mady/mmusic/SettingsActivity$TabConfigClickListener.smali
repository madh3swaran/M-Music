.class Lcom/mady/mmusic/SettingsActivity$TabConfigClickListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field final activity:Lcom/mady/mmusic/SettingsActivity;

# direct methods
.method constructor <init>(Lcom/mady/mmusic/SettingsActivity;)V
    .locals 0
    .param p1, "activity"    # Lcom/mady/mmusic/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/SettingsActivity$TabConfigClickListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7
    .param p1, "v"    # Landroid/view/View;

    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "Songs"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "Albums"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "Artists"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "Folders"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "Favorites"

    aput-object v3, v1, v2

    new-instance v2, Lcom/mady/mmusic/data/PrefsManager;

    iget-object v3, p0, Lcom/mady/mmusic/SettingsActivity$TabConfigClickListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    invoke-direct {v2, v3}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/mady/mmusic/data/PrefsManager;->getEnabledTabsMask()I

    move-result v2

    new-array v3, v0, [Z

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_1

    const/4 v5, 0x1

    shl-int/2addr v5, v4

    and-int/2addr v5, v2

    if-eqz v5, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    :goto_1
    aput-boolean v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    new-instance v4, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v5, p0, Lcom/mady/mmusic/SettingsActivity$TabConfigClickListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    sget v6, Lcom/mady/mmusic/R$style;->ThemeOverlay_PixelMusic_RoundedDialog:I

    invoke-direct {v4, v5, v6}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    const-string v5, "Configure Tabs"

    invoke-virtual {v4, v5}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v4

    new-instance v5, Lcom/mady/mmusic/SettingsActivity$TabMultiChoiceListener;

    invoke-direct {v5, v3}, Lcom/mady/mmusic/SettingsActivity$TabMultiChoiceListener;-><init>([Z)V

    invoke-virtual {v4, v1, v3, v5}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v4

    new-instance v5, Lcom/mady/mmusic/SettingsActivity$TabSaveListener;

    iget-object v6, p0, Lcom/mady/mmusic/SettingsActivity$TabConfigClickListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    invoke-direct {v5, v6, v3}, Lcom/mady/mmusic/SettingsActivity$TabSaveListener;-><init>(Lcom/mady/mmusic/SettingsActivity;[Z)V

    const-string v6, "Save"

    invoke-virtual {v4, v6, v5}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v4

    const-string v5, "Cancel"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method
