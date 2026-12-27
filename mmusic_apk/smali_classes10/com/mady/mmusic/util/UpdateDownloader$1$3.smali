.class Lcom/mady/mmusic/util/UpdateDownloader$1$3;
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

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/mady/mmusic/util/UpdateDownloader$1;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 121
    iput-object p1, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$3;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    iput-object p2, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$3;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 124
    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$3;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    iget-object v0, v0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$btn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 125
    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$3;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    iget-object v0, v0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$btn:Landroid/widget/TextView;

    const-string v1, "Retry Download"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$3;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    iget-object v0, v0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$bar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 127
    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$3;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    iget-object v0, v0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$statusTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$3;->val$t:Ljava/lang/Throwable;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Download failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 128
    return-void
.end method
