.class Lcom/mady/mmusic/SettingsActivity$ThemeBgChoiceListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final activity:Lcom/mady/mmusic/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/mady/mmusic/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/SettingsActivity$ThemeBgChoiceListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    if-nez p2, :cond_0

    new-instance v0, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda6;

    iget-object v1, p0, Lcom/mady/mmusic/SettingsActivity$ThemeBgChoiceListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    invoke-direct {v0, v1}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda6;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-static {v1, v0}, Lcom/mady/mmusic/ui/ThemeStudioDialog;->showThemeSelector(Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity$ThemeBgChoiceListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    sget v1, Lcom/mady/mmusic/R$id;->rowBackgroundSettings:I

    invoke-virtual {v0, v1}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :cond_1
    return-void

    :cond_2
    const/4 v0, 0x2

    if-ne p2, v0, :cond_3

    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity$ThemeBgChoiceListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    new-instance v1, Landroid/widget/SeekBar;

    invoke-direct {v1, v0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x64

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setMax(I)V

    const-string v2, "mmusic_prefs"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/mady/mmusic/SettingsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "bg_opacity"

    const/16 v4, 0x37

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    const/16 v2, 0x30

    const/16 v3, 0x18

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/SeekBar;->setPadding(IIII)V

    new-instance v2, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v3, Lcom/mady/mmusic/R$style;->ThemeOverlay_MMusic_RoundedDialog:I

    invoke-direct {v2, v0, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    const-string v3, "Background Opacity (Theme Sync)"

    invoke-virtual {v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setView(Landroid/view/View;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    new-instance v3, Lcom/mady/mmusic/SettingsActivity$OpacitySaveListener;

    invoke-direct {v3, v0, v1}, Lcom/mady/mmusic/SettingsActivity$OpacitySaveListener;-><init>(Lcom/mady/mmusic/SettingsActivity;Landroid/widget/SeekBar;)V

    const-string v0, "Apply"

    invoke-virtual {v2, v0, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void

    :cond_3
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity$ThemeBgChoiceListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    new-instance v1, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v1, v0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    const-string v2, "match_theme"

    invoke-virtual {v1, v2}, Lcom/mady/mmusic/data/PrefsManager;->setBackgroundMode(Ljava/lang/String;)V

    const-string v2, ""

    invoke-virtual {v1, v2}, Lcom/mady/mmusic/data/PrefsManager;->setBackgroundImageUri(Ljava/lang/String;)V

    const-string v1, "Background image removed"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    invoke-virtual {v0}, Lcom/mady/mmusic/SettingsActivity;->recreate()V

    const/high16 v1, 0x10a0000

    const v2, 0x10a0001

    invoke-virtual {v0, v1, v2}, Lcom/mady/mmusic/SettingsActivity;->overridePendingTransition(II)V

    return-void
.end method
