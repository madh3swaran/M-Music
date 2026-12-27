.class Lcom/mady/mmusic/SettingsActivity$TabSaveListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;

# instance fields
.field final activity:Lcom/mady/mmusic/SettingsActivity;

.field final checked:[Z

# direct methods
.method constructor <init>(Lcom/mady/mmusic/SettingsActivity;[Z)V
    .locals 0
    .param p1, "activity"    # Lcom/mady/mmusic/SettingsActivity;
    .param p2, "checked"    # [Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/SettingsActivity$TabSaveListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    iput-object p2, p0, Lcom/mady/mmusic/SettingsActivity$TabSaveListener;->checked:[Z

    return-void
.end method

# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    const/4 v0, 0x0

    .local v0, "mask":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lcom/mady/mmusic/SettingsActivity$TabSaveListener;->checked:[Z

    array-length v3, v2

    if-ge v1, v3, :cond_1

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    shl-int/2addr v2, v1

    or-int/2addr v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-nez v0, :cond_2

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/mady/mmusic/SettingsActivity$TabSaveListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    const-string v2, "At least one tab is required (Songs enabled)"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :cond_2
    new-instance v1, Lcom/mady/mmusic/data/PrefsManager;

    iget-object v2, p0, Lcom/mady/mmusic/SettingsActivity$TabSaveListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    invoke-direct {v1, v2}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Lcom/mady/mmusic/data/PrefsManager;->setEnabledTabsMask(I)V

    return-void
.end method
