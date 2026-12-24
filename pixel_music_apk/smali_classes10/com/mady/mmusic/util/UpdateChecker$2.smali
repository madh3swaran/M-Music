.class Lcom/mady/mmusic/util/UpdateChecker$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field final body:Ljava/lang/String;
.field final parent:Lcom/mady/mmusic/util/UpdateChecker$1;
.field final tag:Ljava/lang/String;
.field final url:Ljava/lang/String;

# direct methods
.method constructor <init>(Lcom/mady/mmusic/util/UpdateChecker$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/util/UpdateChecker$2;->parent:Lcom/mady/mmusic/util/UpdateChecker$1;

    iput-object p2, p0, Lcom/mady/mmusic/util/UpdateChecker$2;->tag:Ljava/lang/String;

    iput-object p3, p0, Lcom/mady/mmusic/util/UpdateChecker$2;->body:Ljava/lang/String;

    iput-object p4, p0, Lcom/mady/mmusic/util/UpdateChecker$2;->url:Ljava/lang/String;

    return-void
.end method

# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateChecker$2;->parent:Lcom/mady/mmusic/util/UpdateChecker$1;

    iget-object v0, v0, Lcom/mady/mmusic/util/UpdateChecker$1;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v1, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v2, Lcom/mady/mmusic/R$style;->ThemeOverlay_MMusic_RoundedDialog:I

    invoke-direct {v1, v0, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Update Available ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mady/mmusic/util/UpdateChecker$2;->tag:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mady/mmusic/util/UpdateChecker$2;->body:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mady/mmusic/util/UpdateChecker$2;->url:Ljava/lang/String;

    const-string v3, ".apk"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "Download APK"

    goto :goto_0

    :cond_1
    const-string v3, "GitHub"

    :goto_0
    new-instance v4, Lcom/mady/mmusic/util/UpdateChecker$LinkClick;

    invoke-direct {v4, v0, v2}, Lcom/mady/mmusic/util/UpdateChecker$LinkClick;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v1, v3, v4}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    new-instance v2, Lcom/mady/mmusic/util/UpdateChecker$LinkClick;

    const-string v3, "https://t.me/+P4u9eSIGmFoxZTk1"

    invoke-direct {v2, v0, v3}, Lcom/mady/mmusic/util/UpdateChecker$LinkClick;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    const-string v3, "Telegram"

    invoke-virtual {v1, v3, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    const-string v2, "Later"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    :cond_2
    :goto_1
    return-void
.end method
