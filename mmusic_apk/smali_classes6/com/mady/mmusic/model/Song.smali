.class public Lcom/mady/mmusic/model/Song;
.super Ljava/lang/Object;
.source "Song.java"


# instance fields
.field private final album:Ljava/lang/String;

.field private final albumId:J

.field private final artist:Ljava/lang/String;

.field private final contentUri:Landroid/net/Uri;

.field private final durationMs:J

.field private final filePath:Ljava/lang/String;

.field private final folderName:Ljava/lang/String;

.field private final formatExt:Ljava/lang/String;

.field private final id:J

.field private final sizeBytes:J

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Landroid/net/Uri;JLjava/lang/String;J)V
    .locals 11
    .param p1, "id"    # J
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "artist"    # Ljava/lang/String;
    .param p5, "album"    # Ljava/lang/String;
    .param p6, "albumId"    # J
    .param p8, "folderName"    # Ljava/lang/String;
    .param p9, "filePath"    # Ljava/lang/String;
    .param p10, "contentUri"    # Landroid/net/Uri;
    .param p11, "durationMs"    # J
    .param p13, "formatExt"    # Ljava/lang/String;
    .param p14, "sizeBytes"    # J

    .line 24
    move-object v0, p0

    move-object/from16 v1, p13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    move-wide v2, p1

    iput-wide v2, v0, Lcom/mady/mmusic/model/Song;->id:J

    .line 26
    if-eqz p3, :cond_0

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    move-object v4, p3

    goto :goto_0

    :cond_0
    const-string v4, "Unknown Track"

    :goto_0
    iput-object v4, v0, Lcom/mady/mmusic/model/Song;->title:Ljava/lang/String;

    .line 27
    if-eqz p4, :cond_1

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    move-object v4, p4

    goto :goto_1

    :cond_1
    const-string v4, "Unknown Artist"

    :goto_1
    iput-object v4, v0, Lcom/mady/mmusic/model/Song;->artist:Ljava/lang/String;

    .line 28
    if-eqz p5, :cond_2

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    move-object/from16 v4, p5

    goto :goto_2

    :cond_2
    const-string v4, "Unknown Album"

    :goto_2
    iput-object v4, v0, Lcom/mady/mmusic/model/Song;->album:Ljava/lang/String;

    .line 29
    move-wide/from16 v4, p6

    iput-wide v4, v0, Lcom/mady/mmusic/model/Song;->albumId:J

    .line 30
    if-eqz p8, :cond_3

    invoke-virtual/range {p8 .. p8}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    move-object/from16 v6, p8

    goto :goto_3

    :cond_3
    const-string v6, "Internal Storage"

    :goto_3
    iput-object v6, v0, Lcom/mady/mmusic/model/Song;->folderName:Ljava/lang/String;

    .line 31
    if-eqz p9, :cond_4

    move-object/from16 v6, p9

    goto :goto_4

    :cond_4
    const-string v6, ""

    :goto_4
    iput-object v6, v0, Lcom/mady/mmusic/model/Song;->filePath:Ljava/lang/String;

    .line 32
    move-object/from16 v6, p10

    iput-object v6, v0, Lcom/mady/mmusic/model/Song;->contentUri:Landroid/net/Uri;

    .line 33
    const-wide/16 v7, 0x0

    move-wide/from16 v9, p11

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    iput-wide v7, v0, Lcom/mady/mmusic/model/Song;->durationMs:J

    .line 34
    if-eqz v1, :cond_5

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_5
    const-string v7, "AUDIO"

    :goto_5
    iput-object v7, v0, Lcom/mady/mmusic/model/Song;->formatExt:Ljava/lang/String;

    .line 35
    move-wide/from16 v7, p14

    iput-wide v7, v0, Lcom/mady/mmusic/model/Song;->sizeBytes:J

    .line 36
    return-void
.end method


# virtual methods
.method public getAlbum()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/mady/mmusic/model/Song;->album:Ljava/lang/String;

    return-object v0
.end method

.method public getAlbumArtUri()Landroid/net/Uri;
    .locals 4

    .line 51
    iget-wide v0, p0, Lcom/mady/mmusic/model/Song;->albumId:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 52
    :cond_0
    nop

    .line 53
    const-string v0, "content://media/external/audio/albumart"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-wide v1, p0, Lcom/mady/mmusic/model/Song;->albumId:J

    .line 52
    invoke-static {v0, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public getAlbumId()J
    .locals 2

    .line 42
    iget-wide v0, p0, Lcom/mady/mmusic/model/Song;->albumId:J

    return-wide v0
.end method

.method public getArtist()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/mady/mmusic/model/Song;->artist:Ljava/lang/String;

    return-object v0
.end method

.method public getContentUri()Landroid/net/Uri;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/mady/mmusic/model/Song;->contentUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getDurationMs()J
    .locals 2

    .line 46
    iget-wide v0, p0, Lcom/mady/mmusic/model/Song;->durationMs:J

    return-wide v0
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/mady/mmusic/model/Song;->filePath:Ljava/lang/String;

    return-object v0
.end method

.method public getFolderName()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/mady/mmusic/model/Song;->folderName:Ljava/lang/String;

    return-object v0
.end method

.method public getFormatExt()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mady/mmusic/model/Song;->formatExt:Ljava/lang/String;

    return-object v0
.end method

.method public getFormattedDuration()Ljava/lang/String;
    .locals 9

    .line 57
    iget-wide v0, p0, Lcom/mady/mmusic/model/Song;->durationMs:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 58
    .local v0, "totalSec":J
    const-wide/16 v2, 0x3c

    div-long v4, v0, v2

    .line 59
    .local v4, "mins":J
    rem-long v2, v0, v2

    .line 60
    .local v2, "secs":J
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%d:%02d"

    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    return-object v6
.end method

.method public getId()J
    .locals 2

    .line 38
    iget-wide v0, p0, Lcom/mady/mmusic/model/Song;->id:J

    return-wide v0
.end method

.method public getSizeBytes()J
    .locals 2

    .line 48
    iget-wide v0, p0, Lcom/mady/mmusic/model/Song;->sizeBytes:J

    return-wide v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/mady/mmusic/model/Song;->title:Ljava/lang/String;

    return-object v0
.end method
