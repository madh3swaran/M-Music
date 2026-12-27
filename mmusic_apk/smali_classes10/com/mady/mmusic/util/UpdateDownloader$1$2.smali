.class Lcom/mady/mmusic/util/UpdateDownloader$1$2;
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

.field final synthetic val$apkUri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/mady/mmusic/util/UpdateDownloader$1;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 105
    iput-object p1, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$2;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    iput-object p2, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$2;->val$apkUri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 109
    :try_start_0
    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$2;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    iget-object v0, v0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 110
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 111
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 112
    iget-object v1, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$2;->val$apkUri:Landroid/net/Uri;

    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 113
    const v1, 0x10000001

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 114
    iget-object v1, p0, Lcom/mady/mmusic/util/UpdateDownloader$1$2;->this$0:Lcom/mady/mmusic/util/UpdateDownloader$1;

    iget-object v1, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 115
    return-void
.end method
