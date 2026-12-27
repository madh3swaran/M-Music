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

.method private showLatestToast()V
    .locals 3

    iget-boolean v0, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->manual:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "You are on the latest version ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mady/mmusic/BuildConfig;->VERSION_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;

    invoke-direct {v2, v1, v0}, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

# virtual methods
.method public run()V
    .locals 8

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

    if-eq v1, v2, :cond_0

    invoke-direct {p0}, Lcom/mady/mmusic/util/UpdateChecker$1;->showLatestToast()V

    return-void

    :cond_0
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

    if-eqz v2, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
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

    move-result-object v2

    const-string v3, "html_url"

    const-string v4, "https://github.com/madh3swaran/M-Music/releases"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "assets"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_3

    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_3

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_2

    const-string v6, "browser_download_url"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    const-string v7, ".apk"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    const-string v7, "size"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    sput-wide v4, Lcom/mady/mmusic/util/UpdateChecker;->sPendingSize:J

    move-object v3, v6

    goto :goto_2

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    const-string v4, "[^0-9]"

    const-string v5, ""

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-direct {p0}, Lcom/mady/mmusic/util/UpdateChecker$1;->showLatestToast()V

    return-void

    :cond_4
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    sget v5, Lcom/mady/mmusic/BuildConfig;->VERSION_CODE:I

    if-le v4, v5, :cond_6

    sput-object v0, Lcom/mady/mmusic/util/UpdateChecker;->sPendingTag:Ljava/lang/String;

    sput-object v2, Lcom/mady/mmusic/util/UpdateChecker;->sPendingBody:Ljava/lang/String;

    sput-object v3, Lcom/mady/mmusic/util/UpdateChecker;->sPendingUrl:Ljava/lang/String;

    iget-boolean v4, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->manual:Z

    if-nez v4, :cond_5

    sget-boolean v4, Lcom/mady/mmusic/util/UpdateChecker;->sDialogShownThisSession:Z

    if-nez v4, :cond_7

    :cond_5
    const/4 v4, 0x1

    sput-boolean v4, Lcom/mady/mmusic/util/UpdateChecker;->sDialogShownThisSession:Z

    iget-object v4, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->activity:Landroid/app/Activity;

    invoke-static {v4, p0, v0, v2, v3}, Lcom/mady/mmusic/util/UpdateChecker;->showUpdateDialog(Landroid/app/Activity;Lcom/mady/mmusic/util/UpdateChecker$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    const/4 v0, 0x0

    sput-object v0, Lcom/mady/mmusic/util/UpdateChecker;->sPendingTag:Ljava/lang/String;

    invoke-direct {p0}, Lcom/mady/mmusic/util/UpdateChecker$1;->showLatestToast()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    iget-boolean v0, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->manual:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateChecker$1;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;

    const-string v2, "Could not reach GitHub. Check your connection."

    invoke-direct {v1, v0, v2}, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_7
    :goto_3
    return-void
.end method
