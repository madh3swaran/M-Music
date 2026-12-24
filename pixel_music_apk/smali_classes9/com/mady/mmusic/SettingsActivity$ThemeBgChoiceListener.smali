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
    .locals 2

    if-nez p2, :cond_0

    new-instance v0, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda6;

    iget-object v1, p0, Lcom/mady/mmusic/SettingsActivity$ThemeBgChoiceListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    invoke-direct {v0, v1}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda6;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-static {v1, v0}, Lcom/mady/mmusic/ui/ThemeStudioDialog;->showThemeSelector(Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity$ThemeBgChoiceListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    sget v1, Lcom/mady/mmusic/R$id;->rowBackgroundSettings:I

    invoke-virtual {v0, v1}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :cond_1
    return-void
.end method
