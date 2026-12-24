.class public final Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;
.super Ljava/lang/Object;
.source "ActivityNowPlayingBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final bgDimOverlay:Landroid/view/View;

.field public final btnBack:Landroid/widget/ImageButton;

.field public final btnEqualizer:Landroid/widget/ImageButton;

.field public final btnNext:Landroid/widget/ImageButton;

.field public final btnNowFavorite:Landroid/widget/ImageButton;

.field public final btnPrev:Landroid/widget/ImageButton;

.field public final btnRepeat:Landroid/widget/ImageButton;

.field public final btnShuffle:Landroid/widget/ImageButton;

.field public final btnSleepTimer:Landroid/widget/ImageButton;

.field public final btnSpeed:Lcom/google/android/material/button/MaterialButton;

.field public final cardAlbumArt:Lcom/google/android/material/card/MaterialCardView;

.field public final fabPlayPause:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field public final ivCustomBg:Landroid/widget/ImageView;

.field public final ivNowArt:Landroid/widget/ImageView;

.field public final nowContentLayout:Landroid/widget/LinearLayout;

.field public final nowRootContainer:Landroid/widget/FrameLayout;

.field private final rootView:Landroid/widget/FrameLayout;

.field public final seekBar:Landroid/widget/SeekBar;

.field public final tvCurrentTime:Landroid/widget/TextView;

.field public final tvNowArtist:Landroid/widget/TextView;

.field public final tvNowFormat:Landroid/widget/TextView;

.field public final tvNowTitle:Landroid/widget/TextView;

.field public final tvSleepBadge:Landroid/widget/TextView;

.field public final tvTotalTime:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 16
    .param p1, "rootView"    # Landroid/widget/FrameLayout;
    .param p2, "bgDimOverlay"    # Landroid/view/View;
    .param p3, "btnBack"    # Landroid/widget/ImageButton;
    .param p4, "btnEqualizer"    # Landroid/widget/ImageButton;
    .param p5, "btnNext"    # Landroid/widget/ImageButton;
    .param p6, "btnNowFavorite"    # Landroid/widget/ImageButton;
    .param p7, "btnPrev"    # Landroid/widget/ImageButton;
    .param p8, "btnRepeat"    # Landroid/widget/ImageButton;
    .param p9, "btnShuffle"    # Landroid/widget/ImageButton;
    .param p10, "btnSleepTimer"    # Landroid/widget/ImageButton;
    .param p11, "btnSpeed"    # Lcom/google/android/material/button/MaterialButton;
    .param p12, "cardAlbumArt"    # Lcom/google/android/material/card/MaterialCardView;
    .param p13, "fabPlayPause"    # Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    .param p14, "ivCustomBg"    # Landroid/widget/ImageView;
    .param p15, "ivNowArt"    # Landroid/widget/ImageView;
    .param p16, "nowContentLayout"    # Landroid/widget/LinearLayout;
    .param p17, "nowRootContainer"    # Landroid/widget/FrameLayout;
    .param p18, "seekBar"    # Landroid/widget/SeekBar;
    .param p19, "tvCurrentTime"    # Landroid/widget/TextView;
    .param p20, "tvNowArtist"    # Landroid/widget/TextView;
    .param p21, "tvNowFormat"    # Landroid/widget/TextView;
    .param p22, "tvNowTitle"    # Landroid/widget/TextView;
    .param p23, "tvSleepBadge"    # Landroid/widget/TextView;
    .param p24, "tvTotalTime"    # Landroid/widget/TextView;

    .line 108
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 109
    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->rootView:Landroid/widget/FrameLayout;

    .line 110
    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->bgDimOverlay:Landroid/view/View;

    .line 111
    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->btnBack:Landroid/widget/ImageButton;

    .line 112
    move-object/from16 v4, p4

    iput-object v4, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->btnEqualizer:Landroid/widget/ImageButton;

    .line 113
    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->btnNext:Landroid/widget/ImageButton;

    .line 114
    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->btnNowFavorite:Landroid/widget/ImageButton;

    .line 115
    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->btnPrev:Landroid/widget/ImageButton;

    .line 116
    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->btnRepeat:Landroid/widget/ImageButton;

    .line 117
    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->btnShuffle:Landroid/widget/ImageButton;

    .line 118
    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->btnSleepTimer:Landroid/widget/ImageButton;

    .line 119
    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->btnSpeed:Lcom/google/android/material/button/MaterialButton;

    .line 120
    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->cardAlbumArt:Lcom/google/android/material/card/MaterialCardView;

    .line 121
    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->fabPlayPause:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 122
    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->ivCustomBg:Landroid/widget/ImageView;

    .line 123
    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->ivNowArt:Landroid/widget/ImageView;

    .line 124
    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->nowContentLayout:Landroid/widget/LinearLayout;

    .line 125
    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->nowRootContainer:Landroid/widget/FrameLayout;

    .line 126
    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->seekBar:Landroid/widget/SeekBar;

    .line 127
    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->tvCurrentTime:Landroid/widget/TextView;

    .line 128
    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->tvNowArtist:Landroid/widget/TextView;

    .line 129
    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->tvNowFormat:Landroid/widget/TextView;

    .line 130
    move-object/from16 v1, p22

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->tvNowTitle:Landroid/widget/TextView;

    .line 131
    move-object/from16 v1, p23

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->tvSleepBadge:Landroid/widget/TextView;

    .line 132
    move-object/from16 v1, p24

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->tvTotalTime:Landroid/widget/TextView;

    .line 133
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;
    .locals 51
    .param p0, "rootView"    # Landroid/view/View;

    .line 162
    move-object/from16 v0, p0

    sget v1, Lcom/mady/mmusic/R$id;->bgDimOverlay:I

    .line 163
    .local v1, "id":I
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v27

    .line 164
    .local v27, "bgDimOverlay":Landroid/view/View;
    if-eqz v27, :cond_15

    .line 168
    sget v1, Lcom/mady/mmusic/R$id;->btnBack:I

    .line 169
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v28, v2

    check-cast v28, Landroid/widget/ImageButton;

    .line 170
    .local v28, "btnBack":Landroid/widget/ImageButton;
    if-eqz v28, :cond_14

    .line 174
    sget v1, Lcom/mady/mmusic/R$id;->btnEqualizer:I

    .line 175
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v29, v2

    check-cast v29, Landroid/widget/ImageButton;

    .line 176
    .local v29, "btnEqualizer":Landroid/widget/ImageButton;
    if-eqz v29, :cond_13

    .line 180
    sget v1, Lcom/mady/mmusic/R$id;->btnNext:I

    .line 181
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v30, v2

    check-cast v30, Landroid/widget/ImageButton;

    .line 182
    .local v30, "btnNext":Landroid/widget/ImageButton;
    if-eqz v30, :cond_12

    .line 186
    sget v1, Lcom/mady/mmusic/R$id;->btnNowFavorite:I

    .line 187
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v31, v2

    check-cast v31, Landroid/widget/ImageButton;

    .line 188
    .local v31, "btnNowFavorite":Landroid/widget/ImageButton;
    if-eqz v31, :cond_11

    .line 192
    sget v1, Lcom/mady/mmusic/R$id;->btnPrev:I

    .line 193
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v32, v2

    check-cast v32, Landroid/widget/ImageButton;

    .line 194
    .local v32, "btnPrev":Landroid/widget/ImageButton;
    if-eqz v32, :cond_10

    .line 198
    sget v1, Lcom/mady/mmusic/R$id;->btnRepeat:I

    .line 199
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v33, v2

    check-cast v33, Landroid/widget/ImageButton;

    .line 200
    .local v33, "btnRepeat":Landroid/widget/ImageButton;
    if-eqz v33, :cond_f

    .line 204
    sget v1, Lcom/mady/mmusic/R$id;->btnShuffle:I

    .line 205
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v34, v2

    check-cast v34, Landroid/widget/ImageButton;

    .line 206
    .local v34, "btnShuffle":Landroid/widget/ImageButton;
    if-eqz v34, :cond_e

    .line 210
    sget v1, Lcom/mady/mmusic/R$id;->btnSleepTimer:I

    .line 211
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v35, v2

    check-cast v35, Landroid/widget/ImageButton;

    .line 212
    .local v35, "btnSleepTimer":Landroid/widget/ImageButton;
    if-eqz v35, :cond_d

    .line 216
    sget v1, Lcom/mady/mmusic/R$id;->btnSpeed:I

    .line 217
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v36, v2

    check-cast v36, Lcom/google/android/material/button/MaterialButton;

    .line 218
    .local v36, "btnSpeed":Lcom/google/android/material/button/MaterialButton;
    if-eqz v36, :cond_c

    .line 222
    sget v1, Lcom/mady/mmusic/R$id;->cardAlbumArt:I

    .line 223
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v37, v2

    check-cast v37, Lcom/google/android/material/card/MaterialCardView;

    .line 224
    .local v37, "cardAlbumArt":Lcom/google/android/material/card/MaterialCardView;
    if-eqz v37, :cond_b

    .line 228
    sget v1, Lcom/mady/mmusic/R$id;->fabPlayPause:I

    .line 229
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v38, v2

    check-cast v38, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 230
    .local v38, "fabPlayPause":Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    if-eqz v38, :cond_a

    .line 234
    sget v1, Lcom/mady/mmusic/R$id;->ivCustomBg:I

    .line 235
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v39, v2

    check-cast v39, Landroid/widget/ImageView;

    .line 236
    .local v39, "ivCustomBg":Landroid/widget/ImageView;
    if-eqz v39, :cond_9

    .line 240
    sget v1, Lcom/mady/mmusic/R$id;->ivNowArt:I

    .line 241
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v40, v2

    check-cast v40, Landroid/widget/ImageView;

    .line 242
    .local v40, "ivNowArt":Landroid/widget/ImageView;
    if-eqz v40, :cond_8

    .line 246
    sget v1, Lcom/mady/mmusic/R$id;->nowContentLayout:I

    .line 247
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v41, v2

    check-cast v41, Landroid/widget/LinearLayout;

    .line 248
    .local v41, "nowContentLayout":Landroid/widget/LinearLayout;
    if-eqz v41, :cond_7

    .line 252
    move-object/from16 v42, v0

    check-cast v42, Landroid/widget/FrameLayout;

    .line 254
    .local v42, "nowRootContainer":Landroid/widget/FrameLayout;
    sget v1, Lcom/mady/mmusic/R$id;->seekBar:I

    .line 255
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v43, v2

    check-cast v43, Landroid/widget/SeekBar;

    .line 256
    .local v43, "seekBar":Landroid/widget/SeekBar;
    if-eqz v43, :cond_6

    .line 260
    sget v1, Lcom/mady/mmusic/R$id;->tvCurrentTime:I

    .line 261
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v44, v2

    check-cast v44, Landroid/widget/TextView;

    .line 262
    .local v44, "tvCurrentTime":Landroid/widget/TextView;
    if-eqz v44, :cond_5

    .line 266
    sget v1, Lcom/mady/mmusic/R$id;->tvNowArtist:I

    .line 267
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v45, v2

    check-cast v45, Landroid/widget/TextView;

    .line 268
    .local v45, "tvNowArtist":Landroid/widget/TextView;
    if-eqz v45, :cond_4

    .line 272
    sget v1, Lcom/mady/mmusic/R$id;->tvNowFormat:I

    .line 273
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v46, v2

    check-cast v46, Landroid/widget/TextView;

    .line 274
    .local v46, "tvNowFormat":Landroid/widget/TextView;
    if-eqz v46, :cond_3

    .line 278
    sget v1, Lcom/mady/mmusic/R$id;->tvNowTitle:I

    .line 279
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v47, v2

    check-cast v47, Landroid/widget/TextView;

    .line 280
    .local v47, "tvNowTitle":Landroid/widget/TextView;
    if-eqz v47, :cond_2

    .line 284
    sget v1, Lcom/mady/mmusic/R$id;->tvSleepBadge:I

    .line 285
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v48, v2

    check-cast v48, Landroid/widget/TextView;

    .line 286
    .local v48, "tvSleepBadge":Landroid/widget/TextView;
    if-eqz v48, :cond_1

    .line 290
    sget v1, Lcom/mady/mmusic/R$id;->tvTotalTime:I

    .line 291
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v49, v2

    check-cast v49, Landroid/widget/TextView;

    .line 292
    .local v49, "tvTotalTime":Landroid/widget/TextView;
    if-eqz v49, :cond_0

    .line 296
    new-instance v50, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;

    move-object/from16 v2, v50

    move-object v3, v0

    check-cast v3, Landroid/widget/FrameLayout;

    move-object/from16 v4, v27

    move-object/from16 v5, v28

    move-object/from16 v6, v29

    move-object/from16 v7, v30

    move-object/from16 v8, v31

    move-object/from16 v9, v32

    move-object/from16 v10, v33

    move-object/from16 v11, v34

    move-object/from16 v12, v35

    move-object/from16 v13, v36

    move-object/from16 v14, v37

    move-object/from16 v15, v38

    move-object/from16 v16, v39

    move-object/from16 v17, v40

    move-object/from16 v18, v41

    move-object/from16 v19, v42

    move-object/from16 v20, v43

    move-object/from16 v21, v44

    move-object/from16 v22, v45

    move-object/from16 v23, v46

    move-object/from16 v24, v47

    move-object/from16 v25, v48

    move-object/from16 v26, v49

    invoke-direct/range {v2 .. v26}, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v50

    .line 293
    :cond_0
    goto :goto_0

    .line 287
    .end local v49    # "tvTotalTime":Landroid/widget/TextView;
    :cond_1
    goto :goto_0

    .line 281
    .end local v48    # "tvSleepBadge":Landroid/widget/TextView;
    :cond_2
    goto :goto_0

    .line 275
    .end local v47    # "tvNowTitle":Landroid/widget/TextView;
    :cond_3
    goto :goto_0

    .line 269
    .end local v46    # "tvNowFormat":Landroid/widget/TextView;
    :cond_4
    goto :goto_0

    .line 263
    .end local v45    # "tvNowArtist":Landroid/widget/TextView;
    :cond_5
    goto :goto_0

    .line 257
    .end local v44    # "tvCurrentTime":Landroid/widget/TextView;
    :cond_6
    goto :goto_0

    .line 249
    .end local v42    # "nowRootContainer":Landroid/widget/FrameLayout;
    .end local v43    # "seekBar":Landroid/widget/SeekBar;
    :cond_7
    goto :goto_0

    .line 243
    .end local v41    # "nowContentLayout":Landroid/widget/LinearLayout;
    :cond_8
    goto :goto_0

    .line 237
    .end local v40    # "ivNowArt":Landroid/widget/ImageView;
    :cond_9
    goto :goto_0

    .line 231
    .end local v39    # "ivCustomBg":Landroid/widget/ImageView;
    :cond_a
    goto :goto_0

    .line 225
    .end local v38    # "fabPlayPause":Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    :cond_b
    goto :goto_0

    .line 219
    .end local v37    # "cardAlbumArt":Lcom/google/android/material/card/MaterialCardView;
    :cond_c
    goto :goto_0

    .line 213
    .end local v36    # "btnSpeed":Lcom/google/android/material/button/MaterialButton;
    :cond_d
    goto :goto_0

    .line 207
    .end local v35    # "btnSleepTimer":Landroid/widget/ImageButton;
    :cond_e
    goto :goto_0

    .line 201
    .end local v34    # "btnShuffle":Landroid/widget/ImageButton;
    :cond_f
    goto :goto_0

    .line 195
    .end local v33    # "btnRepeat":Landroid/widget/ImageButton;
    :cond_10
    goto :goto_0

    .line 189
    .end local v32    # "btnPrev":Landroid/widget/ImageButton;
    :cond_11
    goto :goto_0

    .line 183
    .end local v31    # "btnNowFavorite":Landroid/widget/ImageButton;
    :cond_12
    goto :goto_0

    .line 177
    .end local v30    # "btnNext":Landroid/widget/ImageButton;
    :cond_13
    goto :goto_0

    .line 171
    .end local v29    # "btnEqualizer":Landroid/widget/ImageButton;
    :cond_14
    goto :goto_0

    .line 165
    .end local v28    # "btnBack":Landroid/widget/ImageButton;
    :cond_15
    nop

    .line 302
    .end local v27    # "bgDimOverlay":Landroid/view/View;
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v2

    .line 303
    .local v2, "missingId":Ljava/lang/String;
    new-instance v3, Ljava/lang/NullPointerException;

    const-string v4, "Missing required view with ID: "

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;

    .line 143
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;

    move-result-object v0

    return-object v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "attachToParent"    # Z

    .line 149
    sget v0, Lcom/mady/mmusic/R$layout;->activity_now_playing:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 150
    .local v0, "root":Landroid/view/View;
    if-eqz p2, :cond_0

    .line 151
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 153
    :cond_0
    invoke-static {v0}, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->bind(Landroid/view/View;)Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 25
    invoke-virtual {p0}, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/FrameLayout;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/mady/mmusic/databinding/ActivityNowPlayingBinding;->rootView:Landroid/widget/FrameLayout;

    return-object v0
.end method
