.class Lcom/mady/mmusic/util/UpdateDownloader$1$1;
.super Ljava/lang/Object;
.source "UpdateDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mady/mmusic/util/UpdateDownloader$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

.field final synthetic val$d:J

.field final synthetic val$finalTotal:J


# direct methods
.method constructor <init>(Lcom/mady/mmusic/util/UpdateDownloader$1;JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 81
    iput-object p1, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    iput-wide p2, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->val$finalTotal:J

    iput-wide p4, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->val$d:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 84
    iget-wide v0, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->val$finalTotal:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    .line 90
    iget-object v1, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    .line 84
    if-lez v0, :cond_0

    .line 85
    iget-object v0, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$bar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 86
    iget-wide v0, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->val$d:J

    const-wide/16 v2, 0x64

    mul-long/2addr v0, v2

    iget-wide v2, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->val$finalTotal:J

    div-long/2addr v0, v2

    long-to-int v0, v0

    .line 87
    iget-object v1, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    iget-object v1, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$bar:Landroid/widget/ProgressBar;

    const/16 v2, 0x64

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 88
    iget-object v1, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    iget-object v1, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$statusTv:Landroid/widget/TextView;

    iget-wide v2, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->val$d:J

    invoke-static {v2, v3}, Lcom/mady/mmusic/util/UpdateDownloader;->formatSize(J)Ljava/lang/String;

    move-result-object v2

    iget-wide v3, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->val$finalTotal:J

    invoke-static {v3, v4}, Lcom/mady/mmusic/util/UpdateDownloader;->formatSize(J)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " / "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "%)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    goto :goto_0

    .line 90
    :cond_0
    iget-object v0, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$statusTv:Landroid/widget/TextView;

    iget-wide v1, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;->val$d:J

    invoke-static {v1, v2}, Lcom/mady/mmusic/util/UpdateDownloader;->formatSize(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Downloaded "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    :goto_0
    return-void
.end method
