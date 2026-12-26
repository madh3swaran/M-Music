.class public Lcom/mady/mmusic/ui/SongAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SongAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;,
        Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private activeSongId:J

.field private final listener:Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;

.field private final prefs:Lcom/mady/mmusic/data/PrefsManager;

.field private final songs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$Hocx6J5lnvO94_aH-8AnBXaGs8I(Lcom/mady/mmusic/ui/SongAdapter;Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;Lcom/mady/mmusic/model/Song;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mady/mmusic/ui/SongAdapter;->lambda$onBindViewHolder$1(Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;Lcom/mady/mmusic/model/Song;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jI3D5dy5rSrx-7A84O71Usolf1E(Lcom/mady/mmusic/ui/SongAdapter;Lcom/mady/mmusic/model/Song;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mady/mmusic/ui/SongAdapter;->lambda$onBindViewHolder$0(Lcom/mady/mmusic/model/Song;ILandroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "listener"    # Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;

    .line 35
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->songs:Ljava/util/List;

    .line 33
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->activeSongId:J

    .line 36
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p1}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    .line 37
    iput-object p2, p0, Lcom/mady/mmusic/ui/SongAdapter;->listener:Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;

    .line 38
    return-void
.end method

.method private synthetic lambda$onBindViewHolder$0(Lcom/mady/mmusic/model/Song;ILandroid/view/View;)V
    .locals 1
    .param p1, "song"    # Lcom/mady/mmusic/model/Song;
    .param p2, "position"    # I
    .param p3, "v"    # Landroid/view/View;

    .line 98
    iget-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->listener:Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->listener:Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;

    invoke-interface {v0, p1, p2}, Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;->onSongClick(Lcom/mady/mmusic/model/Song;I)V

    .line 99
    :cond_0
    return-void
.end method

.method private synthetic lambda$onBindViewHolder$1(Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;Lcom/mady/mmusic/model/Song;ILandroid/view/View;)V
    .locals 1
    .param p1, "holder"    # Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;
    .param p2, "song"    # Lcom/mady/mmusic/model/Song;
    .param p3, "position"    # I
    .param p4, "v"    # Landroid/view/View;

    .line 103
    iget-object v0, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->btnFavorite:Landroid/widget/ImageButton;

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->playLikeEffect(Landroid/view/View;)V

    .line 104
    iget-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->listener:Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->listener:Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;

    invoke-interface {v0, p2, p3}, Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;->onFavoriteToggle(Lcom/mady/mmusic/model/Song;I)V

    .line 105
    :cond_0
    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->songs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getSongs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->songs:Ljava/util/List;

    return-object v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 23
    check-cast p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/mady/mmusic/ui/SongAdapter;->onBindViewHolder(Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;I)V
    .locals 9
    .param p1, "holder"    # Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;
    .param p2, "position"    # I

    .line 66
    iget-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->songs:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mady/mmusic/model/Song;

    .line 67
    .local v0, "song":Lcom/mady/mmusic/model/Song;
    iget-object v1, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 69
    .local v1, "ctx":Landroid/content/Context;
    iget-object v2, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->tvTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    iget-object v2, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->tvArtist:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getArtist()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u2022 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getAlbum()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object v2, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->tvDuration:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getFormattedDuration()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getId()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/mady/mmusic/ui/SongAdapter;->activeSongId:J

    cmp-long v2, v2, v4

    const/4 v3, 0x0

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v3

    .line 74
    .local v2, "isActive":Z
    :goto_0
    sget v4, Lcom/mady/mmusic/R$attr;->pmPrimary:I

    invoke-static {v1, v4}, Lcom/mady/mmusic/util/ThemeManager;->resolveAttrColor(Landroid/content/Context;I)I

    move-result v4

    .line 75
    .local v4, "primaryColor":I
    sget v5, Lcom/mady/mmusic/R$attr;->pmTextPrimary:I

    invoke-static {v1, v5}, Lcom/mady/mmusic/util/ThemeManager;->resolveAttrColor(Landroid/content/Context;I)I

    move-result v5

    .line 76
    .local v5, "textPrimary":I
    iget-object v6, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->tvTitle:Landroid/widget/TextView;

    if-eqz v2, :cond_1

    move v7, v4

    goto :goto_1

    :cond_1
    move v7, v5

    :goto_1
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 78
    iget-object v6, p0, Lcom/mady/mmusic/ui/SongAdapter;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v6}, Lcom/mady/mmusic/data/PrefsManager;->isShowFormatBadge()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 79
    iget-object v6, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->tvFormatBadge:Landroid/widget/TextView;

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 80
    iget-object v3, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->tvFormatBadge:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getFormatExt()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 82
    :cond_2
    iget-object v3, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->tvFormatBadge:Landroid/widget/TextView;

    const/16 v6, 0x8

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 85
    :goto_2
    iget-object v3, p0, Lcom/mady/mmusic/ui/SongAdapter;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getId()J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Lcom/mady/mmusic/data/PrefsManager;->isFavorite(J)Z

    move-result v3

    .line 86
    .local v3, "isFav":Z
    iget-object v6, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->btnFavorite:Landroid/widget/ImageButton;

    if-eqz v3, :cond_3

    const-string v7, "ic_cartoon_heart"

    sget v8, Lcom/mady/mmusic/R$drawable;->ic_heart:I

    invoke-static {v1, v7, v8}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    goto :goto_3

    :cond_3
    const-string v7, "ic_cartoon_heart_outline"

    sget v8, Lcom/mady/mmusic/R$drawable;->ic_heart_outline:I

    invoke-static {v1, v7, v8}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    :goto_3
    invoke-virtual {v6, v7}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 87
    iget-object v6, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->itemView:Landroid/view/View;

    invoke-static {v6}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    iget-object v6, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->btnFavorite:Landroid/widget/ImageButton;

    invoke-static {v1}, Lcom/mady/mmusic/util/ThemeManager;->isCartoonTheme(Landroid/content/Context;)Z

    move-result v7

    if-eqz v7, :cond_not_cartoon_fav

    invoke-virtual {v6}, Landroid/widget/ImageButton;->clearColorFilter()V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_4_done

    :cond_not_cartoon_fav
    if-eqz v3, :cond_4

    move v7, v4

    goto :goto_4

    .line 88
    :cond_4
    sget v7, Lcom/mady/mmusic/R$attr;->pmTextSecondary:I

    invoke-static {v1, v7}, Lcom/mady/mmusic/util/ThemeManager;->resolveAttrColor(Landroid/content/Context;I)I

    move-result v7

    .line 87
    :goto_4
    invoke-virtual {v6, v7}, Landroid/widget/ImageButton;->setColorFilter(I)V

    :goto_4_done

    .line 90
    invoke-static {v1}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v6

    .line 91
    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getAlbumArtUri()Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v6

    const-string v7, "ic_cartoon_music_note"

    sget v8, Lcom/mady/mmusic/R$drawable;->ic_music_note:I

    invoke-static {v1, v7, v8}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    .line 92
    invoke-virtual {v6, v7}, Lcom/bumptech/glide/RequestBuilder;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v6

    check-cast v6, Lcom/bumptech/glide/RequestBuilder;

    .line 93
    invoke-virtual {v6, v7}, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v6

    check-cast v6, Lcom/bumptech/glide/RequestBuilder;

    .line 94
    invoke-virtual {v6}, Lcom/bumptech/glide/RequestBuilder;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v6

    check-cast v6, Lcom/bumptech/glide/RequestBuilder;

    iget-object v7, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->ivAlbumArt:Landroid/widget/ImageView;

    .line 95
    invoke-virtual {v6, v7}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 97
    iget-object v6, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->itemView:Landroid/view/View;

    new-instance v7, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0, v0, p2}, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/mady/mmusic/ui/SongAdapter;Lcom/mady/mmusic/model/Song;I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object v6, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->itemView:Landroid/view/View;

    invoke-static {v6}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 102
    iget-object v6, p1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->btnFavorite:Landroid/widget/ImageButton;

    new-instance v7, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0, p1, v0, p2}, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/mady/mmusic/ui/SongAdapter;Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;Lcom/mady/mmusic/model/Song;I)V

    invoke-virtual {v6, v7}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 23
    invoke-virtual {p0, p1, p2}, Lcom/mady/mmusic/ui/SongAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;
    .locals 3
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "viewType"    # I

    .line 60
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mady/mmusic/R$layout;->item_song:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 61
    .local v0, "v":Landroid/view/View;
    new-instance v1, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;

    invoke-direct {v1, v0}, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;-><init>(Landroid/view/View;)V

    return-object v1
.end method

.method public setActiveSongId(J)V
    .locals 0
    .param p1, "songId"    # J

    .line 53
    iput-wide p1, p0, Lcom/mady/mmusic/ui/SongAdapter;->activeSongId:J

    .line 54
    invoke-virtual {p0}, Lcom/mady/mmusic/ui/SongAdapter;->notifyDataSetChanged()V

    .line 55
    return-void
.end method

.method public setSongs(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;)V"
        }
    .end annotation

    .line 41
    .local p1, "newSongs":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    iget-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->songs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 42
    if-eqz p1, :cond_0

    .line 43
    iget-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter;->songs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 45
    :cond_0
    invoke-virtual {p0}, Lcom/mady/mmusic/ui/SongAdapter;->notifyDataSetChanged()V

    .line 46
    return-void
.end method
