.class public Lcom/mady/mmusic/PixelMusicApp;
.super Landroid/app/Application;
.source "PixelMusicApp.java"


# static fields
.field private static instance:Lcom/mady/mmusic/PixelMusicApp;


# instance fields
.field private cachedSongs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mady/mmusic/PixelMusicApp;->cachedSongs:Ljava/util/List;

    return-void
.end method

.method public static getInstance()Lcom/mady/mmusic/PixelMusicApp;
    .locals 1

    .line 21
    sget-object v0, Lcom/mady/mmusic/PixelMusicApp;->instance:Lcom/mady/mmusic/PixelMusicApp;

    return-object v0
.end method


# virtual methods
.method public getCachedSongs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;"
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lcom/mady/mmusic/PixelMusicApp;->cachedSongs:Ljava/util/List;

    return-object v0
.end method

.method public onCreate()V
    .locals 0

    .line 16
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 17
    sput-object p0, Lcom/mady/mmusic/PixelMusicApp;->instance:Lcom/mady/mmusic/PixelMusicApp;

    .line 18
    return-void
.end method

.method public setCachedSongs(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;)V"
        }
    .end annotation

    .line 29
    .local p1, "songs":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    if-eqz p1, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    iput-object v0, p0, Lcom/mady/mmusic/PixelMusicApp;->cachedSongs:Ljava/util/List;

    .line 30
    return-void
.end method
