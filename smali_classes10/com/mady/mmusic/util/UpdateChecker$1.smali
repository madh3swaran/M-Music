.class Lcom/mady/mmusic/util/UpdateChecker$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field final activity:Landroid/app/Activity;
.field final manual:Z

# direct methods
.method constructor <init>(Landroid/app/Activity;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->manual:Z

    return-void
.end method

# virtual methods
.method public run()V
    .locals 6

    :try_start_0
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://api.github.com/repos/madh3swaran/M-Music/releases/latest"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/16 v1, 0x1770

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v1, "Accept"

    const-string v2, "application/vnd.github.v3+json"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "User-Agent"

    const-string v2, "M-Music"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_1

    iget-boolean v0, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->manual:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;

    const-string v2, "You are on the latest version (Build 2)"

    invoke-direct {v1, v0, v2}, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void

    :cond_1
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "tag_name"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "body"

    const-string v3, "A new update of M Music is available!"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[^0-9]"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    iget-boolean v0, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->manual:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;

    const-string v2, "You are on the latest version (Build 2)"

    invoke-direct {v1, v0, v2}, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_3
    return-void

    :cond_4
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sget v3, Lcom/mady/mmusic/BuildConfig;->VERSION_CODE:I

    if-le v2, v3, :cond_5

    iget-object v2, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->activity:Landroid/app/Activity;

    new-instance v3, Lcom/mady/mmusic/util/UpdateChecker$2;

    invoke-direct {v3, p0, v0, v1}, Lcom/mady/mmusic/util/UpdateChecker$2;-><init>(Lcom/mady/mmusic/util/UpdateChecker$1;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_5
    iget-boolean v0, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->manual:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;

    const-string v2, "You are on the latest version (Build 2)"

    invoke-direct {v1, v0, v2}, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    iget-boolean v0, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->manual:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;

    const-string v2, "Could not reach GitHub. Check your connection."

    invoke-direct {v1, v0, v2}, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_6
    :goto_1
    return-void
.end method
