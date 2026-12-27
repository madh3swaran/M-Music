.class public Lcom/mady/mmusic/util/UpdateChecker;
.super Ljava/lang/Object;

# static fields
.field public static volatile sCheckedThisSession:Z
.field public static volatile sDialogShownThisSession:Z
.field public static volatile sPendingBody:Ljava/lang/String;
.field public static volatile sPendingSize:J
.field public static volatile sPendingTag:Ljava/lang/String;
.field public static volatile sPendingUrl:Ljava/lang/String;

# direct methods
.method public static checkForUpdates(Landroid/app/Activity;)V
    .locals 4
    .param p0, "activity"    # Landroid/app/Activity;

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lcom/mady/mmusic/util/UpdateChecker;->sCheckedThisSession:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/mady/mmusic/util/UpdateChecker;->sPendingTag:Ljava/lang/String;

    if-eqz v0, :cond_1

    sget-boolean v1, Lcom/mady/mmusic/util/UpdateChecker;->sDialogShownThisSession:Z

    if-nez v1, :cond_1

    const/4 v1, 0x1

    sput-boolean v1, Lcom/mady/mmusic/util/UpdateChecker;->sDialogShownThisSession:Z

    new-instance v1, Lcom/mady/mmusic/util/UpdateChecker$1;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/mady/mmusic/util/UpdateChecker$1;-><init>(Landroid/app/Activity;Z)V

    sget-object v2, Lcom/mady/mmusic/util/UpdateChecker;->sPendingBody:Ljava/lang/String;

    sget-object v3, Lcom/mady/mmusic/util/UpdateChecker;->sPendingUrl:Ljava/lang/String;

    invoke-static {p0, v1, v0, v2, v3}, Lcom/mady/mmusic/util/UpdateChecker;->showUpdateDialog(Landroid/app/Activity;Lcom/mady/mmusic/util/UpdateChecker$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mady/mmusic/util/UpdateChecker;->sCheckedThisSession:Z

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mady/mmusic/util/UpdateChecker$1;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/mady/mmusic/util/UpdateChecker$1;-><init>(Landroid/app/Activity;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static checkForUpdatesManual(Landroid/app/Activity;)V
    .locals 3
    .param p0, "activity"    # Landroid/app/Activity;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "Checking for updates..."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mady/mmusic/util/UpdateChecker$1;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/mady/mmusic/util/UpdateChecker$1;-><init>(Landroid/app/Activity;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static showUpdateDialog(Landroid/app/Activity;Lcom/mady/mmusic/util/UpdateChecker$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "worker"    # Lcom/mady/mmusic/util/UpdateChecker$1;
    .param p2, "tag"    # Ljava/lang/String;
    .param p3, "body"    # Ljava/lang/String;
    .param p4, "url"    # Ljava/lang/String;

    new-instance v0, Lcom/mady/mmusic/util/UpdateChecker$2;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/mady/mmusic/util/UpdateChecker$2;-><init>(Lcom/mady/mmusic/util/UpdateChecker$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
