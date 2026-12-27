.class Lcom/mady/mmusic/util/UpdateDownloader$1;
.super Ljava/lang/Object;
.source "UpdateDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mady/mmusic/util/UpdateDownloader;->startDownload(Landroid/app/Activity;Ljava/lang/String;JLandroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$bar:Landroid/widget/ProgressBar;

.field final synthetic val$btn:Landroid/widget/TextView;

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$expectedBytes:J

.field final synthetic val$statusTv:Landroid/widget/TextView;

.field final synthetic val$urlStr:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;JLandroid/app/Activity;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/app/Dialog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$urlStr:Ljava/lang/String;

    iput-wide p2, p0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$expectedBytes:J

    iput-object p4, p0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$activity:Landroid/app/Activity;

    iput-object p5, p0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$bar:Landroid/widget/ProgressBar;

    iput-object p6, p0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$statusTv:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$dialog:Landroid/app/Dialog;

    iput-object p8, p0, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$btn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 21

    .line 44
    move-object/from16 v1, p0

    .line 46
    const/4 v6, 0x0

    :try_start_0
    iget-object v0, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$urlStr:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 47
    const/4 v7, 0x0

    move-object v3, v6

    move v2, v7

    :goto_0
    const/4 v4, 0x5

    if-ge v2, v4, :cond_3

    .line 48
    :try_start_1
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/net/HttpURLConnection;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 49
    const/16 v0, 0x2710

    :try_start_2
    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 50
    const/16 v0, 0x3a98

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 51
    invoke-virtual {v4, v7}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 52
    const-string v0, "User-Agent"

    const-string v3, "M-Music"

    invoke-virtual {v4, v0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 54
    const/16 v3, 0x12d

    if-eq v0, v3, :cond_0

    const/16 v3, 0x12e

    if-eq v0, v3, :cond_0

    const/16 v3, 0x12f

    if-eq v0, v3, :cond_0

    const/16 v3, 0x133

    if-eq v0, v3, :cond_0

    const/16 v3, 0x134

    if-ne v0, v3, :cond_1

    .line 55
    :cond_0
    const-string v0, "Location"

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 56
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 57
    if-nez v0, :cond_2

    .line 63
    :cond_1
    move-object v8, v4

    goto :goto_1

    .line 58
    :cond_2
    nop

    .line 47
    add-int/lit8 v2, v2, 0x1

    move-object v3, v4

    goto :goto_0

    .line 117
    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object v6, v4

    goto/16 :goto_5

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object v6, v3

    goto/16 :goto_5

    .line 47
    :cond_3
    move-object v8, v3

    .line 63
    :goto_1
    :try_start_3
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 64
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_4

    :try_start_4
    iget-wide v2, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$expectedBytes:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    .line 117
    :catchall_2
    move-exception v0

    move-object v2, v0

    move-object v6, v8

    goto/16 :goto_5

    .line 65
    :cond_4
    :goto_2
    nop

    .line 67
    :try_start_5
    new-instance v9, Ljava/io/File;

    iget-object v0, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v10, "M_Music_Update.apk"

    invoke-direct {v9, v0, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 68
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    .line 69
    new-instance v11, Ljava/io/FileOutputStream;

    invoke-direct {v11, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 70
    const/16 v0, 0x4000

    new-array v12, v0, [B

    .line 71
    nop

    .line 72
    move-wide v13, v4

    .line 74
    :goto_3
    invoke-virtual {v10, v12}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v15, -0x1

    if-eq v0, v15, :cond_6

    .line 75
    invoke-virtual {v11, v12, v7, v0}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 76
    move/from16 v16, v7

    move-object v15, v8

    int-to-long v7, v0

    add-long/2addr v4, v7

    .line 77
    :try_start_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 78
    sub-long v17, v7, v13

    const-wide/16 v19, 0x78

    cmp-long v0, v17, v19

    if-lez v0, :cond_5

    .line 79
    nop

    .line 80
    nop

    .line 81
    iget-object v13, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$activity:Landroid/app/Activity;

    new-instance v0, Lcom/mady/mmusic/util/UpdateDownloader$1$1;

    invoke-direct/range {v0 .. v5}, Lcom/mady/mmusic/util/UpdateDownloader$1$1;-><init>(Lcom/mady/mmusic/util/UpdateDownloader$1;JJ)V

    invoke-virtual {v13, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    move-wide v13, v7

    .line 95
    :cond_5
    move-object v8, v15

    move/from16 v7, v16

    goto :goto_3

    .line 96
    :cond_6
    move/from16 v16, v7

    move-object v15, v8

    invoke-virtual {v11}, Ljava/io/FileOutputStream;->flush()V

    .line 97
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V

    .line 98
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 99
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 101
    const-string v0, "androidx.core.content.FileProvider"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 102
    const-string v2, "getUriForFile"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    aput-object v4, v3, v16

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const-class v4, Ljava/io/File;

    const/4 v5, 0x2

    aput-object v4, v3, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 103
    iget-object v2, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$activity:Landroid/app/Activity;

    const-string v3, "com.mady.mmusic.fileprovider"

    filled-new-array {v2, v3, v9}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v6, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 105
    iget-object v2, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$activity:Landroid/app/Activity;

    new-instance v3, Lcom/mady/mmusic/util/UpdateDownloader$1$2;

    invoke-direct {v3, v1, v0}, Lcom/mady/mmusic/util/UpdateDownloader$1$2;-><init>(Lcom/mady/mmusic/util/UpdateDownloader$1;Landroid/net/Uri;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 130
    goto :goto_7

    .line 117
    :catchall_3
    move-exception v0

    goto :goto_4

    :catchall_4
    move-exception v0

    move-object v15, v8

    :goto_4
    move-object v2, v0

    move-object v6, v15

    goto :goto_5

    :catchall_5
    move-exception v0

    move-object v2, v0

    .line 118
    :goto_5
    if-eqz v6, :cond_7

    .line 119
    :try_start_7
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    goto :goto_6

    :catchall_6
    move-exception v0

    .line 121
    :cond_7
    :goto_6
    iget-object v0, v1, Lcom/mady/mmusic/util/UpdateDownloader$1;->val$activity:Landroid/app/Activity;

    new-instance v3, Lcom/mady/mmusic/util/UpdateDownloader$1$3;

    invoke-direct {v3, v1, v2}, Lcom/mady/mmusic/util/UpdateDownloader$1$3;-><init>(Lcom/mady/mmusic/util/UpdateDownloader$1;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 131
    :goto_7
    return-void
.end method
