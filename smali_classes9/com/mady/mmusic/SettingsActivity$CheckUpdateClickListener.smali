.class Lcom/mady/mmusic/SettingsActivity$CheckUpdateClickListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field final activity:Lcom/mady/mmusic/SettingsActivity;

# direct methods
.method constructor <init>(Lcom/mady/mmusic/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/SettingsActivity$CheckUpdateClickListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity$CheckUpdateClickListener;->activity:Lcom/mady/mmusic/SettingsActivity;

    invoke-static {v0}, Lcom/mady/mmusic/util/UpdateChecker;->checkForUpdatesManual(Landroid/app/Activity;)V

    return-void
.end method
