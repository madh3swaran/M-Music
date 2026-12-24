.class public final Lcom/mady/mmusic/databinding/ItemSongBinding;
.super Ljava/lang/Object;
.source "ItemSongBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnFavorite:Landroid/widget/ImageButton;

.field public final ivAlbumArt:Lcom/google/android/material/imageview/ShapeableImageView;

.field private final rootView:Lcom/google/android/material/card/MaterialCardView;

.field public final tvDuration:Landroid/widget/TextView;

.field public final tvFormatBadge:Landroid/widget/TextView;

.field public final tvSongArtist:Landroid/widget/TextView;

.field public final tvSongTitle:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Lcom/google/android/material/card/MaterialCardView;Landroid/widget/ImageButton;Lcom/google/android/material/imageview/ShapeableImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .param p1, "rootView"    # Lcom/google/android/material/card/MaterialCardView;
    .param p2, "btnFavorite"    # Landroid/widget/ImageButton;
    .param p3, "ivAlbumArt"    # Lcom/google/android/material/imageview/ShapeableImageView;
    .param p4, "tvDuration"    # Landroid/widget/TextView;
    .param p5, "tvFormatBadge"    # Landroid/widget/TextView;
    .param p6, "tvSongArtist"    # Landroid/widget/TextView;
    .param p7, "tvSongTitle"    # Landroid/widget/TextView;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/mady/mmusic/databinding/ItemSongBinding;->rootView:Lcom/google/android/material/card/MaterialCardView;

    .line 47
    iput-object p2, p0, Lcom/mady/mmusic/databinding/ItemSongBinding;->btnFavorite:Landroid/widget/ImageButton;

    .line 48
    iput-object p3, p0, Lcom/mady/mmusic/databinding/ItemSongBinding;->ivAlbumArt:Lcom/google/android/material/imageview/ShapeableImageView;

    .line 49
    iput-object p4, p0, Lcom/mady/mmusic/databinding/ItemSongBinding;->tvDuration:Landroid/widget/TextView;

    .line 50
    iput-object p5, p0, Lcom/mady/mmusic/databinding/ItemSongBinding;->tvFormatBadge:Landroid/widget/TextView;

    .line 51
    iput-object p6, p0, Lcom/mady/mmusic/databinding/ItemSongBinding;->tvSongArtist:Landroid/widget/TextView;

    .line 52
    iput-object p7, p0, Lcom/mady/mmusic/databinding/ItemSongBinding;->tvSongTitle:Landroid/widget/TextView;

    .line 53
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/mady/mmusic/databinding/ItemSongBinding;
    .locals 17
    .param p0, "rootView"    # Landroid/view/View;

    .line 82
    move-object/from16 v0, p0

    sget v1, Lcom/mady/mmusic/R$id;->btnFavorite:I

    .line 83
    .local v1, "id":I
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageButton;

    .line 84
    .local v2, "btnFavorite":Landroid/widget/ImageButton;
    if-eqz v2, :cond_5

    .line 88
    sget v1, Lcom/mady/mmusic/R$id;->ivAlbumArt:I

    .line 89
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/google/android/material/imageview/ShapeableImageView;

    .line 90
    .local v11, "ivAlbumArt":Lcom/google/android/material/imageview/ShapeableImageView;
    if-eqz v11, :cond_4

    .line 94
    sget v1, Lcom/mady/mmusic/R$id;->tvDuration:I

    .line 95
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Landroid/widget/TextView;

    .line 96
    .local v12, "tvDuration":Landroid/widget/TextView;
    if-eqz v12, :cond_3

    .line 100
    sget v1, Lcom/mady/mmusic/R$id;->tvFormatBadge:I

    .line 101
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Landroid/widget/TextView;

    .line 102
    .local v13, "tvFormatBadge":Landroid/widget/TextView;
    if-eqz v13, :cond_2

    .line 106
    sget v1, Lcom/mady/mmusic/R$id;->tvSongArtist:I

    .line 107
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Landroid/widget/TextView;

    .line 108
    .local v14, "tvSongArtist":Landroid/widget/TextView;
    if-eqz v14, :cond_1

    .line 112
    sget v1, Lcom/mady/mmusic/R$id;->tvSongTitle:I

    .line 113
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Landroid/widget/TextView;

    .line 114
    .local v15, "tvSongTitle":Landroid/widget/TextView;
    if-eqz v15, :cond_0

    .line 118
    new-instance v16, Lcom/mady/mmusic/databinding/ItemSongBinding;

    move-object v4, v0

    check-cast v4, Lcom/google/android/material/card/MaterialCardView;

    move-object/from16 v3, v16

    move-object v5, v2

    move-object v6, v11

    move-object v7, v12

    move-object v8, v13

    move-object v9, v14

    move-object v10, v15

    invoke-direct/range {v3 .. v10}, Lcom/mady/mmusic/databinding/ItemSongBinding;-><init>(Lcom/google/android/material/card/MaterialCardView;Landroid/widget/ImageButton;Lcom/google/android/material/imageview/ShapeableImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v16

    .line 115
    :cond_0
    goto :goto_0

    .line 109
    .end local v15    # "tvSongTitle":Landroid/widget/TextView;
    :cond_1
    goto :goto_0

    .line 103
    .end local v14    # "tvSongArtist":Landroid/widget/TextView;
    :cond_2
    goto :goto_0

    .line 97
    .end local v13    # "tvFormatBadge":Landroid/widget/TextView;
    :cond_3
    goto :goto_0

    .line 91
    .end local v12    # "tvDuration":Landroid/widget/TextView;
    :cond_4
    goto :goto_0

    .line 85
    .end local v11    # "ivAlbumArt":Lcom/google/android/material/imageview/ShapeableImageView;
    :cond_5
    nop

    .line 121
    .end local v2    # "btnFavorite":Landroid/widget/ImageButton;
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v2

    .line 122
    .local v2, "missingId":Ljava/lang/String;
    new-instance v3, Ljava/lang/NullPointerException;

    const-string v4, "Missing required view with ID: "

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/mady/mmusic/databinding/ItemSongBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;

    .line 63
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/mady/mmusic/databinding/ItemSongBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/mady/mmusic/databinding/ItemSongBinding;

    move-result-object v0

    return-object v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/mady/mmusic/databinding/ItemSongBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "attachToParent"    # Z

    .line 69
    sget v0, Lcom/mady/mmusic/R$layout;->item_song:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 70
    .local v0, "root":Landroid/view/View;
    if-eqz p2, :cond_0

    .line 71
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 73
    :cond_0
    invoke-static {v0}, Lcom/mady/mmusic/databinding/ItemSongBinding;->bind(Landroid/view/View;)Lcom/mady/mmusic/databinding/ItemSongBinding;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/mady/mmusic/databinding/ItemSongBinding;->getRoot()Lcom/google/android/material/card/MaterialCardView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Lcom/google/android/material/card/MaterialCardView;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/mady/mmusic/databinding/ItemSongBinding;->rootView:Lcom/google/android/material/card/MaterialCardView;

    return-object v0
.end method
