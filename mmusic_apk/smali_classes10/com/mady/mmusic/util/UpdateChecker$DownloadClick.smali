.class Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final activity:Landroid/app/Activity;

.field final bar:Landroid/widget/ProgressBar;

.field final btn:Landroid/widget/TextView;

.field final dialog:Landroid/app/Dialog;

.field final size:J

.field final statusTv:Landroid/widget/TextView;

.field final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;JLandroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Dialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->url:Ljava/lang/String;

    iput-wide p3, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->size:J

    iput-object p5, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->bar:Landroid/widget/ProgressBar;

    iput-object p6, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->statusTv:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->btn:Landroid/widget/TextView;

    iput-object p8, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->dialog:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->url:Ljava/lang/String;

    const-string v1, ".apk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->url:Ljava/lang/String;

    iget-wide v2, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->size:J

    iget-object v4, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->bar:Landroid/widget/ProgressBar;

    iget-object v5, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->statusTv:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->btn:Landroid/widget/TextView;

    iget-object v7, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->dialog:Landroid/app/Dialog;

    invoke-static/range {v0 .. v7}, Lcom/mady/mmusic/util/UpdateDownloader;->startDownload(Landroid/app/Activity;Ljava/lang/String;JLandroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Dialog;)V

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    iget-object v2, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->url:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object v1, p0, Lcom/mady/mmusic/util/UpdateChecker$DownloadClick;->activity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
