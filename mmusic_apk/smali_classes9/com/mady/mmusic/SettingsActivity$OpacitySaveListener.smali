.class Lcom/mady/mmusic/SettingsActivity$OpacitySaveListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final activity:Lcom/mady/mmusic/SettingsActivity;

.field final seekBar:Landroid/widget/SeekBar;


# direct methods
.method constructor <init>(Lcom/mady/mmusic/SettingsActivity;Landroid/widget/SeekBar;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/SettingsActivity$OpacitySaveListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    iput-object p2, p0, Lcom/mady/mmusic/SettingsActivity$OpacitySaveListener;->seekBar:Landroid/widget/SeekBar;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity$OpacitySaveListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    const-string v1, "mmusic_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mady/mmusic/SettingsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/mady/mmusic/SettingsActivity$OpacitySaveListener;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    const-string v2, "bg_opacity"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity$OpacitySaveListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    invoke-virtual {v0}, Lcom/mady/mmusic/SettingsActivity;->recreate()V

    const/high16 v1, 0x10a0000

    const v2, 0x10a0001

    invoke-virtual {v0, v1, v2}, Lcom/mady/mmusic/SettingsActivity;->overridePendingTransition(II)V

    return-void
.end method
