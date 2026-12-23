.class public Lcom/mady/mmusic/util/UpdateChecker;
.super Ljava/lang/Object;

# direct methods
.method public static checkForUpdates(Landroid/app/Activity;)V
    .locals 3
    .param p0, "activity"    # Landroid/app/Activity;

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
