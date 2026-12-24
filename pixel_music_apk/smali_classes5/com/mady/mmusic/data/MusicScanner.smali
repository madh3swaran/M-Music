.class public Lcom/mady/mmusic/data/MusicScanner;
.super Ljava/lang/Object;
.source "MusicScanner.java"


# static fields
.field public static final SUPPORTED_EXTENSIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 23
    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x1c

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "mp3"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "flac"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "alac"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "wav"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "aiff"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "aif"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "ogg"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "opus"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "aac"

    aput-object v3, v1, v2

    const/16 v2, 0x9

    const-string v3, "m4a"

    aput-object v3, v1, v2

    const/16 v2, 0xa

    const-string v3, "wma"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string v3, "ape"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string v3, "wv"

    aput-object v3, v1, v2

    const/16 v2, 0xd

    const-string v3, "dsf"

    aput-object v3, v1, v2

    const/16 v2, 0xe

    const-string v3, "dff"

    aput-object v3, v1, v2

    const/16 v2, 0xf

    const-string v3, "tta"

    aput-object v3, v1, v2

    const/16 v2, 0x10

    const-string v3, "mpc"

    aput-object v3, v1, v2

    const/16 v2, 0x11

    const-string v3, "mka"

    aput-object v3, v1, v2

    const/16 v2, 0x12

    const-string v3, "ac3"

    aput-object v3, v1, v2

    const/16 v2, 0x13

    const-string v3, "dts"

    aput-object v3, v1, v2

    const/16 v2, 0x14

    const-string v3, "amr"

    aput-object v3, v1, v2

    const/16 v2, 0x15

    const-string v3, "3gp"

    aput-object v3, v1, v2

    const/16 v2, 0x16

    const-string v3, "mid"

    aput-object v3, v1, v2

    const/16 v2, 0x17

    const-string v3, "midi"

    aput-object v3, v1, v2

    const/16 v2, 0x18

    const-string v3, "caf"

    aput-object v3, v1, v2

    const/16 v2, 0x19

    const-string v3, "webm"

    aput-object v3, v1, v2

    const/16 v2, 0x1a

    const-string v3, "oga"

    aput-object v3, v1, v2

    const/16 v2, 0x1b

    const-string v3, "spx"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/mady/mmusic/data/MusicScanner;->SUPPORTED_EXTENSIONS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "path"    # Ljava/lang/String;

    .line 128
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 129
    .local v0, "dot":I
    if-ltz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    .line 130
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 132
    :cond_0
    const-string v1, ""

    return-object v1
.end method

.method private static scanDirectoryRecursive(Ljava/io/File;Ljava/util/Set;Ljava/util/List;I)V
    .locals 28
    .param p0, "dir"    # Ljava/io/File;
    .param p3, "depth"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;I)V"
        }
    .end annotation

    .line 103
    .local p1, "seenPaths":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local p2, "songs":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    if-eqz p0, :cond_8

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_8

    const/4 v3, 0x4

    if-le v2, v3, :cond_0

    goto/16 :goto_3

    .line 104
    :cond_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 105
    .local v3, "files":[Ljava/io/File;
    if-nez v3, :cond_1

    return-void

    .line 107
    :cond_1
    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_7

    aget-object v6, v3, v5

    .line 108
    .local v6, "f":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 109
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_6

    const-string v8, "Android"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6

    .line 110
    add-int/lit8 v7, v2, 0x1

    invoke-static {v6, v0, v1, v7}, Lcom/mady/mmusic/data/MusicScanner;->scanDirectoryRecursive(Ljava/io/File;Ljava/util/Set;Ljava/util/List;I)V

    goto/16 :goto_2

    .line 113
    :cond_2
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    .line 114
    .local v7, "path":Ljava/lang/String;
    invoke-interface {v0, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    goto :goto_2

    .line 115
    :cond_3
    invoke-static {v7}, Lcom/mady/mmusic/data/MusicScanner;->getExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 116
    .local v14, "ext":Ljava/lang/String;
    sget-object v8, Lcom/mady/mmusic/data/MusicScanner;->SUPPORTED_EXTENSIONS:Ljava/util/Set;

    invoke-interface {v8, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/16 v10, 0x400

    cmp-long v8, v8, v10

    if-lez v8, :cond_5

    .line 117
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/mady/mmusic/data/MusicScanner;->stripExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    .line 118
    .local v24, "title":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_4

    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_4
    const-string v8, "Music"

    :goto_1
    move-object v13, v8

    .line 119
    .local v13, "folder":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v8

    int-to-long v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(J)J

    move-result-wide v25

    .line 120
    .local v25, "fakeId":J
    new-instance v15, Lcom/mady/mmusic/model/Song;

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v18

    const-wide/16 v19, 0x0

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v22

    const-string v12, "Local File"

    const-wide/16 v16, 0x0

    move-object v8, v15

    move-wide/from16 v9, v25

    move-object/from16 v11, v24

    move-object/from16 v27, v14

    move-object v2, v15

    .end local v14    # "ext":Ljava/lang/String;
    .local v27, "ext":Ljava/lang/String;
    move-wide/from16 v14, v16

    move-object/from16 v16, v13

    move-object/from16 v17, v7

    move-object/from16 v21, v27

    invoke-direct/range {v8 .. v23}, Lcom/mady/mmusic/model/Song;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Landroid/net/Uri;JLjava/lang/String;J)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 116
    .end local v13    # "folder":Ljava/lang/String;
    .end local v24    # "title":Ljava/lang/String;
    .end local v25    # "fakeId":J
    .end local v27    # "ext":Ljava/lang/String;
    .restart local v14    # "ext":Ljava/lang/String;
    :cond_5
    move-object/from16 v27, v14

    .line 107
    .end local v6    # "f":Ljava/io/File;
    .end local v7    # "path":Ljava/lang/String;
    .end local v14    # "ext":Ljava/lang/String;
    :cond_6
    :goto_2
    add-int/lit8 v5, v5, 0x1

    move/from16 v2, p3

    goto/16 :goto_0

    .line 125
    :cond_7
    return-void

    .line 103
    .end local v3    # "files":[Ljava/io/File;
    :cond_8
    :goto_3
    return-void
.end method

.method public static scanLocalMusic(Landroid/content/Context;I)Ljava/util/List;
    .locals 43
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "minDurationSec"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I)",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;"
        }
    .end annotation

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v0

    .line 32
    .local v1, "songs":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object v2, v0

    .line 33
    .local v2, "seenPaths":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move/from16 v3, p1

    int-to-long v4, v3

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    .line 35
    .local v4, "minDurationMs":J
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v12

    .line 36
    .local v12, "resolver":Landroid/content/ContentResolver;
    sget-object v13, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 38
    .local v13, "collection":Landroid/net/Uri;
    const/16 v0, 0x8

    new-array v8, v0, [Ljava/lang/String;

    const/4 v14, 0x0

    const-string v0, "_id"

    aput-object v0, v8, v14

    const/4 v6, 0x1

    const-string v15, "title"

    aput-object v15, v8, v6

    const/4 v6, 0x2

    const-string v11, "artist"

    aput-object v11, v8, v6

    const/4 v6, 0x3

    const-string v10, "album"

    aput-object v10, v8, v6

    const/4 v6, 0x4

    const-string v9, "album_id"

    aput-object v9, v8, v6

    const/4 v6, 0x5

    const-string v7, "_data"

    aput-object v7, v8, v6

    const/4 v6, 0x6

    const-string v14, "duration"

    aput-object v14, v8, v6

    const/4 v6, 0x7

    move-object/from16 v16, v10

    const-string v10, "_size"

    aput-object v10, v8, v6

    .line 49
    .local v8, "projection":[Ljava/lang/String;
    const-string v17, "title ASC"

    .line 51
    .local v17, "sortOrder":Ljava/lang/String;
    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v6, v12

    move-object/from16 v20, v7

    move-object v7, v13

    move-object v3, v9

    move-object/from16 v9, v18

    move-object/from16 v22, v10

    move-object/from16 v21, v16

    move-object/from16 v10, v19

    move-object/from16 v16, v12

    move-object v12, v11

    .end local v12    # "resolver":Landroid/content/ContentResolver;
    .local v16, "resolver":Landroid/content/ContentResolver;
    move-object/from16 v11, v17

    :try_start_0
    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 52
    .local v6, "cursor":Landroid/database/Cursor;
    if-eqz v6, :cond_9

    .line 53
    :try_start_1
    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 54
    .local v0, "idCol":I
    invoke-interface {v6, v15}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 55
    .local v7, "titleCol":I
    invoke-interface {v6, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    .line 56
    .local v9, "artistCol":I
    move-object/from16 v10, v21

    invoke-interface {v6, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    .line 57
    .local v10, "albumCol":I
    invoke-interface {v6, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 58
    .local v3, "albumIdCol":I
    move-object/from16 v11, v20

    invoke-interface {v6, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    .line 59
    .local v11, "dataCol":I
    invoke-interface {v6, v14}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    .line 60
    .local v12, "durCol":I
    move-object/from16 v14, v22

    invoke-interface {v6, v14}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v14

    .line 62
    .local v14, "sizeCol":I
    :goto_0
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_7

    .line 63
    invoke-interface {v6, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v18

    .line 64
    .local v18, "duration":J
    invoke-interface {v6, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 65
    .local v15, "path":Ljava/lang/String;
    if-eqz v15, :cond_6

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v20

    if-eqz v20, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    invoke-static {v15}, Lcom/mady/mmusic/data/MusicScanner;->getExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    move-object/from16 v36, v20

    .line 68
    .local v36, "ext":Ljava/lang/String;
    move-object/from16 v37, v8

    .end local v8    # "projection":[Ljava/lang/String;
    .local v37, "projection":[Ljava/lang/String;
    :try_start_2
    sget-object v8, Lcom/mady/mmusic/data/MusicScanner;->SUPPORTED_EXTENSIONS:Ljava/util/Set;

    move/from16 v38, v11

    move-object/from16 v11, v36

    .end local v36    # "ext":Ljava/lang/String;
    .local v11, "ext":Ljava/lang/String;
    .local v38, "dataCol":I
    invoke-interface {v8, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    const-wide/16 v20, 0x0

    if-nez v8, :cond_1

    cmp-long v8, v18, v20

    if-gtz v8, :cond_1

    move-object/from16 v8, v37

    move/from16 v11, v38

    goto :goto_0

    .line 69
    :cond_1
    cmp-long v8, v4, v20

    if-lez v8, :cond_2

    cmp-long v8, v18, v20

    if-lez v8, :cond_2

    cmp-long v8, v18, v4

    if-gez v8, :cond_2

    move-object/from16 v8, v37

    move/from16 v11, v38

    goto :goto_0

    .line 71
    :cond_2
    invoke-interface {v6, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v20

    move-wide/from16 v39, v20

    .line 72
    .local v39, "id":J
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 73
    .local v8, "title":Ljava/lang/String;
    invoke-interface {v6, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v24

    .line 74
    .local v24, "artist":Ljava/lang/String;
    invoke-interface {v6, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v25

    .line 75
    .local v25, "album":Ljava/lang/String;
    invoke-interface {v6, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v26

    .line 76
    .local v26, "albumId":J
    invoke-interface {v6, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v34

    .line 78
    .local v34, "size":J
    move/from16 v36, v0

    .end local v0    # "idCol":I
    .local v36, "idCol":I
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v15}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 79
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v20
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v20, :cond_3

    :try_start_3
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v20
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 51
    .end local v0    # "file":Ljava/io/File;
    .end local v3    # "albumIdCol":I
    .end local v7    # "titleCol":I
    .end local v8    # "title":Ljava/lang/String;
    .end local v9    # "artistCol":I
    .end local v10    # "albumCol":I
    .end local v11    # "ext":Ljava/lang/String;
    .end local v12    # "durCol":I
    .end local v14    # "sizeCol":I
    .end local v15    # "path":Ljava/lang/String;
    .end local v18    # "duration":J
    .end local v24    # "artist":Ljava/lang/String;
    .end local v25    # "album":Ljava/lang/String;
    .end local v26    # "albumId":J
    .end local v34    # "size":J
    .end local v36    # "idCol":I
    .end local v38    # "dataCol":I
    .end local v39    # "id":J
    :catchall_0
    move-exception v0

    move-object v3, v0

    move-wide/from16 v41, v4

    goto/16 :goto_2

    .line 79
    .restart local v0    # "file":Ljava/io/File;
    .restart local v3    # "albumIdCol":I
    .restart local v7    # "titleCol":I
    .restart local v8    # "title":Ljava/lang/String;
    .restart local v9    # "artistCol":I
    .restart local v10    # "albumCol":I
    .restart local v11    # "ext":Ljava/lang/String;
    .restart local v12    # "durCol":I
    .restart local v14    # "sizeCol":I
    .restart local v15    # "path":Ljava/lang/String;
    .restart local v18    # "duration":J
    .restart local v24    # "artist":Ljava/lang/String;
    .restart local v25    # "album":Ljava/lang/String;
    .restart local v26    # "albumId":J
    .restart local v34    # "size":J
    .restart local v36    # "idCol":I
    .restart local v38    # "dataCol":I
    .restart local v39    # "id":J
    :cond_3
    :try_start_4
    const-string v20, "Music"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :goto_1
    move-object/from16 v28, v20

    .line 80
    .local v28, "folderName":Ljava/lang/String;
    if-eqz v8, :cond_4

    :try_start_5
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->isEmpty()Z

    move-result v20
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v20, :cond_5

    .line 81
    :cond_4
    :try_start_6
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v20

    invoke-static/range {v20 .. v20}, Lcom/mady/mmusic/data/MusicScanner;->stripExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move-object/from16 v8, v20

    .line 84
    :cond_5
    move-wide/from16 v41, v4

    move v5, v3

    move-wide/from16 v3, v39

    .end local v4    # "minDurationMs":J
    .end local v39    # "id":J
    .local v3, "id":J
    .local v5, "albumIdCol":I
    .local v41, "minDurationMs":J
    :try_start_7
    invoke-static {v13, v3, v4}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v30

    .line 85
    .local v30, "contentUri":Landroid/net/Uri;
    move-object/from16 v39, v0

    .end local v0    # "file":Ljava/io/File;
    .local v39, "file":Ljava/io/File;
    new-instance v0, Lcom/mady/mmusic/model/Song;

    move-object/from16 v20, v0

    move-wide/from16 v21, v3

    move-object/from16 v23, v8

    move-object/from16 v29, v15

    move-wide/from16 v31, v18

    move-object/from16 v33, v11

    invoke-direct/range {v20 .. v35}, Lcom/mady/mmusic/model/Song;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Landroid/net/Uri;JLjava/lang/String;J)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    invoke-interface {v2, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 87
    move v3, v5

    move/from16 v0, v36

    move-object/from16 v8, v37

    move/from16 v11, v38

    move-wide/from16 v4, v41

    .end local v3    # "id":J
    .end local v8    # "title":Ljava/lang/String;
    .end local v11    # "ext":Ljava/lang/String;
    .end local v15    # "path":Ljava/lang/String;
    .end local v18    # "duration":J
    .end local v24    # "artist":Ljava/lang/String;
    .end local v25    # "album":Ljava/lang/String;
    .end local v26    # "albumId":J
    .end local v28    # "folderName":Ljava/lang/String;
    .end local v30    # "contentUri":Landroid/net/Uri;
    .end local v34    # "size":J
    .end local v39    # "file":Ljava/io/File;
    goto/16 :goto_0

    .line 51
    .end local v5    # "albumIdCol":I
    .end local v7    # "titleCol":I
    .end local v9    # "artistCol":I
    .end local v10    # "albumCol":I
    .end local v12    # "durCol":I
    .end local v14    # "sizeCol":I
    .end local v36    # "idCol":I
    .end local v38    # "dataCol":I
    :catchall_1
    move-exception v0

    move-object v3, v0

    goto :goto_2

    .end local v41    # "minDurationMs":J
    .restart local v4    # "minDurationMs":J
    :catchall_2
    move-exception v0

    move-wide/from16 v41, v4

    move-object v3, v0

    .end local v4    # "minDurationMs":J
    .restart local v41    # "minDurationMs":J
    goto :goto_2

    .line 65
    .end local v37    # "projection":[Ljava/lang/String;
    .end local v41    # "minDurationMs":J
    .local v0, "idCol":I
    .local v3, "albumIdCol":I
    .restart local v4    # "minDurationMs":J
    .restart local v7    # "titleCol":I
    .local v8, "projection":[Ljava/lang/String;
    .restart local v9    # "artistCol":I
    .restart local v10    # "albumCol":I
    .local v11, "dataCol":I
    .restart local v12    # "durCol":I
    .restart local v14    # "sizeCol":I
    .restart local v15    # "path":Ljava/lang/String;
    .restart local v18    # "duration":J
    :cond_6
    move/from16 v36, v0

    move-wide/from16 v41, v4

    move-object/from16 v37, v8

    move/from16 v38, v11

    move v5, v3

    .end local v0    # "idCol":I
    .end local v3    # "albumIdCol":I
    .end local v4    # "minDurationMs":J
    .end local v8    # "projection":[Ljava/lang/String;
    .end local v11    # "dataCol":I
    .restart local v5    # "albumIdCol":I
    .restart local v36    # "idCol":I
    .restart local v37    # "projection":[Ljava/lang/String;
    .restart local v38    # "dataCol":I
    .restart local v41    # "minDurationMs":J
    move-wide/from16 v4, v41

    goto/16 :goto_0

    .line 62
    .end local v5    # "albumIdCol":I
    .end local v15    # "path":Ljava/lang/String;
    .end local v18    # "duration":J
    .end local v36    # "idCol":I
    .end local v37    # "projection":[Ljava/lang/String;
    .end local v38    # "dataCol":I
    .end local v41    # "minDurationMs":J
    .restart local v0    # "idCol":I
    .restart local v3    # "albumIdCol":I
    .restart local v4    # "minDurationMs":J
    .restart local v8    # "projection":[Ljava/lang/String;
    .restart local v11    # "dataCol":I
    :cond_7
    move/from16 v36, v0

    move-wide/from16 v41, v4

    move-object/from16 v37, v8

    move/from16 v38, v11

    move v5, v3

    .end local v0    # "idCol":I
    .end local v3    # "albumIdCol":I
    .end local v4    # "minDurationMs":J
    .end local v8    # "projection":[Ljava/lang/String;
    .end local v11    # "dataCol":I
    .restart local v5    # "albumIdCol":I
    .restart local v36    # "idCol":I
    .restart local v37    # "projection":[Ljava/lang/String;
    .restart local v38    # "dataCol":I
    .restart local v41    # "minDurationMs":J
    goto :goto_4

    .line 51
    .end local v5    # "albumIdCol":I
    .end local v7    # "titleCol":I
    .end local v9    # "artistCol":I
    .end local v10    # "albumCol":I
    .end local v12    # "durCol":I
    .end local v14    # "sizeCol":I
    .end local v36    # "idCol":I
    .end local v37    # "projection":[Ljava/lang/String;
    .end local v38    # "dataCol":I
    .end local v41    # "minDurationMs":J
    .restart local v4    # "minDurationMs":J
    .restart local v8    # "projection":[Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-wide/from16 v41, v4

    move-object/from16 v37, v8

    move-object v3, v0

    .end local v4    # "minDurationMs":J
    .end local v8    # "projection":[Ljava/lang/String;
    .restart local v37    # "projection":[Ljava/lang/String;
    .restart local v41    # "minDurationMs":J
    :goto_2
    if-eqz v6, :cond_8

    :try_start_8
    invoke-interface {v6}, Landroid/database/Cursor;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception v0

    move-object v4, v0

    :try_start_9
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "songs":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    .end local v2    # "seenPaths":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v13    # "collection":Landroid/net/Uri;
    .end local v16    # "resolver":Landroid/content/ContentResolver;
    .end local v17    # "sortOrder":Ljava/lang/String;
    .end local v37    # "projection":[Ljava/lang/String;
    .end local v41    # "minDurationMs":J
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "minDurationSec":I
    :cond_8
    :goto_3
    throw v3

    .line 52
    .restart local v1    # "songs":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    .restart local v2    # "seenPaths":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v4    # "minDurationMs":J
    .restart local v8    # "projection":[Ljava/lang/String;
    .restart local v13    # "collection":Landroid/net/Uri;
    .restart local v16    # "resolver":Landroid/content/ContentResolver;
    .restart local v17    # "sortOrder":Ljava/lang/String;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "minDurationSec":I
    :cond_9
    move-wide/from16 v41, v4

    move-object/from16 v37, v8

    .line 89
    .end local v4    # "minDurationMs":J
    .end local v8    # "projection":[Ljava/lang/String;
    .restart local v37    # "projection":[Ljava/lang/String;
    .restart local v41    # "minDurationMs":J
    :goto_4
    if-eqz v6, :cond_a

    invoke-interface {v6}, Landroid/database/Cursor;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    goto :goto_5

    .end local v6    # "cursor":Landroid/database/Cursor;
    :catch_0
    move-exception v0

    goto :goto_5

    .end local v37    # "projection":[Ljava/lang/String;
    .end local v41    # "minDurationMs":J
    .restart local v4    # "minDurationMs":J
    .restart local v8    # "projection":[Ljava/lang/String;
    :catch_1
    move-exception v0

    move-wide/from16 v41, v4

    move-object/from16 v37, v8

    .line 93
    .end local v4    # "minDurationMs":J
    .end local v8    # "projection":[Ljava/lang/String;
    .restart local v37    # "projection":[Ljava/lang/String;
    .restart local v41    # "minDurationMs":J
    :cond_a
    :goto_5
    :try_start_a
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 94
    .local v0, "musicDir":Ljava/io/File;
    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v3}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 95
    .local v3, "downloadDir":Ljava/io/File;
    const/4 v4, 0x0

    invoke-static {v0, v2, v1, v4}, Lcom/mady/mmusic/data/MusicScanner;->scanDirectoryRecursive(Ljava/io/File;Ljava/util/Set;Ljava/util/List;I)V

    .line 96
    invoke-static {v3, v2, v1, v4}, Lcom/mady/mmusic/data/MusicScanner;->scanDirectoryRecursive(Ljava/io/File;Ljava/util/Set;Ljava/util/List;I)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2

    .end local v0    # "musicDir":Ljava/io/File;
    .end local v3    # "downloadDir":Ljava/io/File;
    goto :goto_6

    .line 97
    :catch_2
    move-exception v0

    :goto_6
    nop

    .line 99
    return-object v1
.end method

.method private static stripExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 136
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 137
    .local v0, "dot":I
    if-lez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, p0

    :goto_0
    return-object v1
.end method
