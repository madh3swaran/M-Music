.class Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "SongAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mady/mmusic/ui/SongAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SongViewHolder"
.end annotation


# instance fields
.field final btnFavorite:Landroid/widget/ImageButton;

.field final ivAlbumArt:Landroid/widget/ImageView;

.field final tvArtist:Landroid/widget/TextView;

.field final tvDuration:Landroid/widget/TextView;

.field final tvFormatBadge:Landroid/widget/TextView;

.field final tvTitle:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 1
    .param p1, "itemView"    # Landroid/view/View;

    .line 119
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 120
    sget v0, Lcom/mady/mmusic/R$id;->ivAlbumArt:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->ivAlbumArt:Landroid/widget/ImageView;

    .line 121
    sget v0, Lcom/mady/mmusic/R$id;->tvSongTitle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->tvTitle:Landroid/widget/TextView;

    .line 122
    sget v0, Lcom/mady/mmusic/R$id;->tvSongArtist:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->tvArtist:Landroid/widget/TextView;

    .line 123
    sget v0, Lcom/mady/mmusic/R$id;->tvFormatBadge:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->tvFormatBadge:Landroid/widget/TextView;

    .line 124
    sget v0, Lcom/mady/mmusic/R$id;->tvDuration:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->tvDuration:Landroid/widget/TextView;

    .line 125
    sget v0, Lcom/mady/mmusic/R$id;->btnFavorite:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;->btnFavorite:Landroid/widget/ImageButton;

    .line 126
    return-void
.end method
