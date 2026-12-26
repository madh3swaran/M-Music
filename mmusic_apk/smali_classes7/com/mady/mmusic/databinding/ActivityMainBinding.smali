.class public final Lcom/mady/mmusic/databinding/ActivityMainBinding;
.super Ljava/lang/Object;
.source "ActivityMainBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final bgDimOverlay:Landroid/view/View;

.field public final bottomDock:Landroid/widget/LinearLayout;

.field public final btnGrantPermission:Lcom/google/android/material/button/MaterialButton;

.field public final btnMiniNext:Landroid/widget/ImageButton;

.field public final btnMiniPlayPause:Landroid/widget/ImageButton;

.field public final btnMiniPrev:Landroid/widget/ImageButton;

.field public final btnSearchToggle:Landroid/widget/ImageButton;

.field public final btnSettings:Landroid/widget/ImageButton;

.field public final btnThemeQuick:Landroid/widget/ImageButton;

.field public final cardPermission:Lcom/google/android/material/card/MaterialCardView;

.field public final cardSearch:Lcom/google/android/material/card/MaterialCardView;

.field public final cardTabHeading:Lcom/google/android/material/card/MaterialCardView;

.field public final etSearch:Landroid/widget/EditText;

.field public final headerLayout:Landroid/widget/LinearLayout;

.field public final ivCustomBg:Landroid/widget/ImageView;

.field public final ivHeaderLogo:Lcom/google/android/material/imageview/ShapeableImageView;

.field public final ivMiniArt:Lcom/google/android/material/imageview/ShapeableImageView;

.field public final ivTabHeadingIcon:Landroid/widget/ImageView;

.field public final miniPlayerCard:Lcom/google/android/material/card/MaterialCardView;

.field public final miniProgressBar:Landroid/widget/ProgressBar;

.field public final recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field public final rootContainer:Landroid/widget/FrameLayout;

.field private final rootView:Landroid/widget/FrameLayout;

.field public final swipeRefresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

.field public final tabLayout:Lcom/google/android/material/tabs/TabLayout;

.field public final tvAppTitle:Landroid/widget/TextView;

.field public final tvEmptyState:Landroid/widget/TextView;

.field public final tvMiniArtist:Landroid/widget/TextView;

.field public final tvMiniTitle:Landroid/widget/TextView;

.field public final tvTabHeadingCount:Landroid/widget/TextView;

.field public final tvTabHeadingTitle:Landroid/widget/TextView;

.field public final tvTrackCount:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/LinearLayout;Lcom/google/android/material/button/MaterialButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Lcom/google/android/material/imageview/ShapeableImageView;Lcom/google/android/material/imageview/ShapeableImageView;Landroid/widget/ImageView;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/FrameLayout;Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;Lcom/google/android/material/tabs/TabLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 16
    .param p1, "rootView"    # Landroid/widget/FrameLayout;
    .param p2, "bgDimOverlay"    # Landroid/view/View;
    .param p3, "bottomDock"    # Landroid/widget/LinearLayout;
    .param p4, "btnGrantPermission"    # Lcom/google/android/material/button/MaterialButton;
    .param p5, "btnMiniNext"    # Landroid/widget/ImageButton;
    .param p6, "btnMiniPlayPause"    # Landroid/widget/ImageButton;
    .param p7, "btnMiniPrev"    # Landroid/widget/ImageButton;
    .param p8, "btnSearchToggle"    # Landroid/widget/ImageButton;
    .param p9, "btnSettings"    # Landroid/widget/ImageButton;
    .param p10, "btnThemeQuick"    # Landroid/widget/ImageButton;
    .param p11, "cardPermission"    # Lcom/google/android/material/card/MaterialCardView;
    .param p12, "cardSearch"    # Lcom/google/android/material/card/MaterialCardView;
    .param p13, "cardTabHeading"    # Lcom/google/android/material/card/MaterialCardView;
    .param p14, "etSearch"    # Landroid/widget/EditText;
    .param p15, "headerLayout"    # Landroid/widget/LinearLayout;
    .param p16, "ivCustomBg"    # Landroid/widget/ImageView;
    .param p17, "ivHeaderLogo"    # Lcom/google/android/material/imageview/ShapeableImageView;
    .param p18, "ivMiniArt"    # Lcom/google/android/material/imageview/ShapeableImageView;
    .param p19, "ivTabHeadingIcon"    # Landroid/widget/ImageView;
    .param p20, "miniPlayerCard"    # Lcom/google/android/material/card/MaterialCardView;
    .param p21, "miniProgressBar"    # Landroid/widget/ProgressBar;
    .param p22, "recyclerView"    # Landroidx/recyclerview/widget/RecyclerView;
    .param p23, "rootContainer"    # Landroid/widget/FrameLayout;
    .param p24, "swipeRefresh"    # Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    .param p25, "tabLayout"    # Lcom/google/android/material/tabs/TabLayout;
    .param p26, "tvAppTitle"    # Landroid/widget/TextView;
    .param p27, "tvEmptyState"    # Landroid/widget/TextView;
    .param p28, "tvMiniArtist"    # Landroid/widget/TextView;
    .param p29, "tvMiniTitle"    # Landroid/widget/TextView;
    .param p30, "tvTabHeadingCount"    # Landroid/widget/TextView;
    .param p31, "tvTabHeadingTitle"    # Landroid/widget/TextView;
    .param p32, "tvTrackCount"    # Landroid/widget/TextView;

    .line 141
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 142
    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->rootView:Landroid/widget/FrameLayout;

    .line 143
    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->bgDimOverlay:Landroid/view/View;

    .line 144
    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->bottomDock:Landroid/widget/LinearLayout;

    .line 145
    move-object/from16 v4, p4

    iput-object v4, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->btnGrantPermission:Lcom/google/android/material/button/MaterialButton;

    .line 146
    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->btnMiniNext:Landroid/widget/ImageButton;

    .line 147
    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->btnMiniPlayPause:Landroid/widget/ImageButton;

    .line 148
    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->btnMiniPrev:Landroid/widget/ImageButton;

    .line 149
    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->btnSearchToggle:Landroid/widget/ImageButton;

    .line 150
    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->btnSettings:Landroid/widget/ImageButton;

    .line 151
    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->btnThemeQuick:Landroid/widget/ImageButton;

    .line 152
    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->cardPermission:Lcom/google/android/material/card/MaterialCardView;

    .line 153
    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->cardSearch:Lcom/google/android/material/card/MaterialCardView;

    .line 154
    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->cardTabHeading:Lcom/google/android/material/card/MaterialCardView;

    .line 155
    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->etSearch:Landroid/widget/EditText;

    .line 156
    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->headerLayout:Landroid/widget/LinearLayout;

    .line 157
    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->ivCustomBg:Landroid/widget/ImageView;

    .line 158
    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->ivHeaderLogo:Lcom/google/android/material/imageview/ShapeableImageView;

    .line 159
    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->ivMiniArt:Lcom/google/android/material/imageview/ShapeableImageView;

    .line 160
    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->ivTabHeadingIcon:Landroid/widget/ImageView;

    .line 161
    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->miniPlayerCard:Lcom/google/android/material/card/MaterialCardView;

    .line 162
    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->miniProgressBar:Landroid/widget/ProgressBar;

    .line 163
    move-object/from16 v1, p22

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 164
    move-object/from16 v1, p23

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->rootContainer:Landroid/widget/FrameLayout;

    .line 165
    move-object/from16 v1, p24

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->swipeRefresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 166
    move-object/from16 v1, p25

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    .line 167
    move-object/from16 v1, p26

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->tvAppTitle:Landroid/widget/TextView;

    .line 168
    move-object/from16 v1, p27

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->tvEmptyState:Landroid/widget/TextView;

    .line 169
    move-object/from16 v1, p28

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->tvMiniArtist:Landroid/widget/TextView;

    .line 170
    move-object/from16 v1, p29

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->tvMiniTitle:Landroid/widget/TextView;

    .line 171
    move-object/from16 v1, p30

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->tvTabHeadingCount:Landroid/widget/TextView;

    .line 172
    move-object/from16 v1, p31

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->tvTabHeadingTitle:Landroid/widget/TextView;

    .line 173
    move-object/from16 v1, p32

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->tvTrackCount:Landroid/widget/TextView;

    .line 174
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/mady/mmusic/databinding/ActivityMainBinding;
    .locals 67
    .param p0, "rootView"    # Landroid/view/View;

    .line 203
    move-object/from16 v0, p0

    sget v1, Lcom/mady/mmusic/R$id;->bgDimOverlay:I

    .line 204
    .local v1, "id":I
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v35

    .line 205
    .local v35, "bgDimOverlay":Landroid/view/View;
    if-eqz v35, :cond_1d

    .line 209
    sget v1, Lcom/mady/mmusic/R$id;->bottomDock:I

    .line 210
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v36, v2

    check-cast v36, Landroid/widget/LinearLayout;

    .line 211
    .local v36, "bottomDock":Landroid/widget/LinearLayout;
    if-eqz v36, :cond_1c

    .line 215
    sget v1, Lcom/mady/mmusic/R$id;->btnGrantPermission:I

    .line 216
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v37, v2

    check-cast v37, Lcom/google/android/material/button/MaterialButton;

    .line 217
    .local v37, "btnGrantPermission":Lcom/google/android/material/button/MaterialButton;
    if-eqz v37, :cond_1b

    .line 221
    sget v1, Lcom/mady/mmusic/R$id;->btnMiniNext:I

    .line 222
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v38, v2

    check-cast v38, Landroid/widget/ImageButton;

    .line 223
    .local v38, "btnMiniNext":Landroid/widget/ImageButton;
    if-eqz v38, :cond_1a

    .line 227
    sget v1, Lcom/mady/mmusic/R$id;->btnMiniPlayPause:I

    .line 228
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v39, v2

    check-cast v39, Landroid/widget/ImageButton;

    .line 229
    .local v39, "btnMiniPlayPause":Landroid/widget/ImageButton;
    if-eqz v39, :cond_19

    .line 233
    sget v1, Lcom/mady/mmusic/R$id;->btnMiniPrev:I

    .line 234
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v40, v2

    check-cast v40, Landroid/widget/ImageButton;

    .line 235
    .local v40, "btnMiniPrev":Landroid/widget/ImageButton;
    if-eqz v40, :cond_18

    .line 239
    sget v1, Lcom/mady/mmusic/R$id;->btnSearchToggle:I

    .line 240
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v41, v2

    check-cast v41, Landroid/widget/ImageButton;

    .line 241
    .local v41, "btnSearchToggle":Landroid/widget/ImageButton;
    if-eqz v41, :cond_17

    .line 245
    sget v1, Lcom/mady/mmusic/R$id;->btnSettings:I

    .line 246
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v42, v2

    check-cast v42, Landroid/widget/ImageButton;

    .line 247
    .local v42, "btnSettings":Landroid/widget/ImageButton;
    if-eqz v42, :cond_16

    .line 251
    sget v1, Lcom/mady/mmusic/R$id;->btnThemeQuick:I

    .line 252
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v43, v2

    check-cast v43, Landroid/widget/ImageButton;

    .line 253
    .local v43, "btnThemeQuick":Landroid/widget/ImageButton;
    if-eqz v43, :cond_15

    .line 257
    sget v1, Lcom/mady/mmusic/R$id;->cardPermission:I

    .line 258
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v44, v2

    check-cast v44, Lcom/google/android/material/card/MaterialCardView;

    .line 259
    .local v44, "cardPermission":Lcom/google/android/material/card/MaterialCardView;
    if-eqz v44, :cond_14

    .line 263
    sget v1, Lcom/mady/mmusic/R$id;->cardSearch:I

    .line 264
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v45, v2

    check-cast v45, Lcom/google/android/material/card/MaterialCardView;

    .line 265
    .local v45, "cardSearch":Lcom/google/android/material/card/MaterialCardView;
    if-eqz v45, :cond_13

    .line 269
    sget v1, Lcom/mady/mmusic/R$id;->cardTabHeading:I

    .line 270
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v46, v2

    check-cast v46, Lcom/google/android/material/card/MaterialCardView;

    .line 271
    .local v46, "cardTabHeading":Lcom/google/android/material/card/MaterialCardView;
    if-eqz v46, :cond_12

    .line 275
    sget v1, Lcom/mady/mmusic/R$id;->etSearch:I

    .line 276
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v47, v2

    check-cast v47, Landroid/widget/EditText;

    .line 277
    .local v47, "etSearch":Landroid/widget/EditText;
    if-eqz v47, :cond_11

    .line 281
    sget v1, Lcom/mady/mmusic/R$id;->headerLayout:I

    .line 282
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v48, v2

    check-cast v48, Landroid/widget/LinearLayout;

    .line 283
    .local v48, "headerLayout":Landroid/widget/LinearLayout;
    if-eqz v48, :cond_10

    .line 287
    sget v1, Lcom/mady/mmusic/R$id;->ivCustomBg:I

    .line 288
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v49, v2

    check-cast v49, Landroid/widget/ImageView;

    .line 289
    .local v49, "ivCustomBg":Landroid/widget/ImageView;
    if-eqz v49, :cond_f

    .line 293
    sget v1, Lcom/mady/mmusic/R$id;->ivHeaderLogo:I

    .line 294
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v50, v2

    check-cast v50, Lcom/google/android/material/imageview/ShapeableImageView;

    .line 295
    .local v50, "ivHeaderLogo":Lcom/google/android/material/imageview/ShapeableImageView;
    if-eqz v50, :cond_e

    .line 299
    sget v1, Lcom/mady/mmusic/R$id;->ivMiniArt:I

    .line 300
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v51, v2

    check-cast v51, Lcom/google/android/material/imageview/ShapeableImageView;

    .line 301
    .local v51, "ivMiniArt":Lcom/google/android/material/imageview/ShapeableImageView;
    if-eqz v51, :cond_d

    .line 305
    sget v1, Lcom/mady/mmusic/R$id;->ivTabHeadingIcon:I

    .line 306
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v52, v2

    check-cast v52, Landroid/widget/ImageView;

    .line 307
    .local v52, "ivTabHeadingIcon":Landroid/widget/ImageView;
    if-eqz v52, :cond_c

    .line 311
    sget v1, Lcom/mady/mmusic/R$id;->miniPlayerCard:I

    .line 312
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v53, v2

    check-cast v53, Lcom/google/android/material/card/MaterialCardView;

    .line 313
    .local v53, "miniPlayerCard":Lcom/google/android/material/card/MaterialCardView;
    if-eqz v53, :cond_b

    .line 317
    sget v1, Lcom/mady/mmusic/R$id;->miniProgressBar:I

    .line 318
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v54, v2

    check-cast v54, Landroid/widget/ProgressBar;

    .line 319
    .local v54, "miniProgressBar":Landroid/widget/ProgressBar;
    if-eqz v54, :cond_a

    .line 323
    sget v1, Lcom/mady/mmusic/R$id;->recyclerView:I

    .line 324
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v55, v2

    check-cast v55, Landroidx/recyclerview/widget/RecyclerView;

    .line 325
    .local v55, "recyclerView":Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v55, :cond_9

    .line 329
    move-object/from16 v56, v0

    check-cast v56, Landroid/widget/FrameLayout;

    .line 331
    .local v56, "rootContainer":Landroid/widget/FrameLayout;
    sget v1, Lcom/mady/mmusic/R$id;->swipeRefresh:I

    .line 332
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v57, v2

    check-cast v57, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 333
    .local v57, "swipeRefresh":Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    if-eqz v57, :cond_8

    .line 337
    sget v1, Lcom/mady/mmusic/R$id;->tabLayout:I

    .line 338
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v58, v2

    check-cast v58, Lcom/google/android/material/tabs/TabLayout;

    .line 339
    .local v58, "tabLayout":Lcom/google/android/material/tabs/TabLayout;
    if-eqz v58, :cond_7

    .line 343
    sget v1, Lcom/mady/mmusic/R$id;->tvAppTitle:I

    .line 344
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v59, v2

    check-cast v59, Landroid/widget/TextView;

    .line 345
    .local v59, "tvAppTitle":Landroid/widget/TextView;
    if-eqz v59, :cond_6

    .line 349
    sget v1, Lcom/mady/mmusic/R$id;->tvEmptyState:I

    .line 350
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v60, v2

    check-cast v60, Landroid/widget/TextView;

    .line 351
    .local v60, "tvEmptyState":Landroid/widget/TextView;
    if-eqz v60, :cond_5

    .line 355
    sget v1, Lcom/mady/mmusic/R$id;->tvMiniArtist:I

    .line 356
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v61, v2

    check-cast v61, Landroid/widget/TextView;

    .line 357
    .local v61, "tvMiniArtist":Landroid/widget/TextView;
    if-eqz v61, :cond_4

    .line 361
    sget v1, Lcom/mady/mmusic/R$id;->tvMiniTitle:I

    .line 362
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v62, v2

    check-cast v62, Landroid/widget/TextView;

    .line 363
    .local v62, "tvMiniTitle":Landroid/widget/TextView;
    if-eqz v62, :cond_3

    .line 367
    sget v1, Lcom/mady/mmusic/R$id;->tvTabHeadingCount:I

    .line 368
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v63, v2

    check-cast v63, Landroid/widget/TextView;

    .line 369
    .local v63, "tvTabHeadingCount":Landroid/widget/TextView;
    if-eqz v63, :cond_2

    .line 373
    sget v1, Lcom/mady/mmusic/R$id;->tvTabHeadingTitle:I

    .line 374
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v64, v2

    check-cast v64, Landroid/widget/TextView;

    .line 375
    .local v64, "tvTabHeadingTitle":Landroid/widget/TextView;
    if-eqz v64, :cond_1

    .line 379
    sget v1, Lcom/mady/mmusic/R$id;->tvTrackCount:I

    .line 380
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v65, v2

    check-cast v65, Landroid/widget/TextView;

    .line 381
    .local v65, "tvTrackCount":Landroid/widget/TextView;
    if-eqz v65, :cond_0

    .line 385
    new-instance v66, Lcom/mady/mmusic/databinding/ActivityMainBinding;

    move-object/from16 v2, v66

    move-object v3, v0

    check-cast v3, Landroid/widget/FrameLayout;

    move-object/from16 v4, v35

    move-object/from16 v5, v36

    move-object/from16 v6, v37

    move-object/from16 v7, v38

    move-object/from16 v8, v39

    move-object/from16 v9, v40

    move-object/from16 v10, v41

    move-object/from16 v11, v42

    move-object/from16 v12, v43

    move-object/from16 v13, v44

    move-object/from16 v14, v45

    move-object/from16 v15, v46

    move-object/from16 v16, v47

    move-object/from16 v17, v48

    move-object/from16 v18, v49

    move-object/from16 v19, v50

    move-object/from16 v20, v51

    move-object/from16 v21, v52

    move-object/from16 v22, v53

    move-object/from16 v23, v54

    move-object/from16 v24, v55

    move-object/from16 v25, v56

    move-object/from16 v26, v57

    move-object/from16 v27, v58

    move-object/from16 v28, v59

    move-object/from16 v29, v60

    move-object/from16 v30, v61

    move-object/from16 v31, v62

    move-object/from16 v32, v63

    move-object/from16 v33, v64

    move-object/from16 v34, v65

    invoke-direct/range {v2 .. v34}, Lcom/mady/mmusic/databinding/ActivityMainBinding;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/LinearLayout;Lcom/google/android/material/button/MaterialButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Lcom/google/android/material/imageview/ShapeableImageView;Lcom/google/android/material/imageview/ShapeableImageView;Landroid/widget/ImageView;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/FrameLayout;Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;Lcom/google/android/material/tabs/TabLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v66

    .line 382
    :cond_0
    goto :goto_0

    .line 376
    .end local v65    # "tvTrackCount":Landroid/widget/TextView;
    :cond_1
    goto :goto_0

    .line 370
    .end local v64    # "tvTabHeadingTitle":Landroid/widget/TextView;
    :cond_2
    goto :goto_0

    .line 364
    .end local v63    # "tvTabHeadingCount":Landroid/widget/TextView;
    :cond_3
    goto :goto_0

    .line 358
    .end local v62    # "tvMiniTitle":Landroid/widget/TextView;
    :cond_4
    goto :goto_0

    .line 352
    .end local v61    # "tvMiniArtist":Landroid/widget/TextView;
    :cond_5
    goto :goto_0

    .line 346
    .end local v60    # "tvEmptyState":Landroid/widget/TextView;
    :cond_6
    goto :goto_0

    .line 340
    .end local v59    # "tvAppTitle":Landroid/widget/TextView;
    :cond_7
    goto :goto_0

    .line 334
    .end local v58    # "tabLayout":Lcom/google/android/material/tabs/TabLayout;
    :cond_8
    goto :goto_0

    .line 326
    .end local v56    # "rootContainer":Landroid/widget/FrameLayout;
    .end local v57    # "swipeRefresh":Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    :cond_9
    goto :goto_0

    .line 320
    .end local v55    # "recyclerView":Landroidx/recyclerview/widget/RecyclerView;
    :cond_a
    goto :goto_0

    .line 314
    .end local v54    # "miniProgressBar":Landroid/widget/ProgressBar;
    :cond_b
    goto :goto_0

    .line 308
    .end local v53    # "miniPlayerCard":Lcom/google/android/material/card/MaterialCardView;
    :cond_c
    goto :goto_0

    .line 302
    .end local v52    # "ivTabHeadingIcon":Landroid/widget/ImageView;
    :cond_d
    goto :goto_0

    .line 296
    .end local v51    # "ivMiniArt":Lcom/google/android/material/imageview/ShapeableImageView;
    :cond_e
    goto :goto_0

    .line 290
    .end local v50    # "ivHeaderLogo":Lcom/google/android/material/imageview/ShapeableImageView;
    :cond_f
    goto :goto_0

    .line 284
    .end local v49    # "ivCustomBg":Landroid/widget/ImageView;
    :cond_10
    goto :goto_0

    .line 278
    .end local v48    # "headerLayout":Landroid/widget/LinearLayout;
    :cond_11
    goto :goto_0

    .line 272
    .end local v47    # "etSearch":Landroid/widget/EditText;
    :cond_12
    goto :goto_0

    .line 266
    .end local v46    # "cardTabHeading":Lcom/google/android/material/card/MaterialCardView;
    :cond_13
    goto :goto_0

    .line 260
    .end local v45    # "cardSearch":Lcom/google/android/material/card/MaterialCardView;
    :cond_14
    goto :goto_0

    .line 254
    .end local v44    # "cardPermission":Lcom/google/android/material/card/MaterialCardView;
    :cond_15
    goto :goto_0

    .line 248
    .end local v43    # "btnThemeQuick":Landroid/widget/ImageButton;
    :cond_16
    goto :goto_0

    .line 242
    .end local v42    # "btnSettings":Landroid/widget/ImageButton;
    :cond_17
    goto :goto_0

    .line 236
    .end local v41    # "btnSearchToggle":Landroid/widget/ImageButton;
    :cond_18
    goto :goto_0

    .line 230
    .end local v40    # "btnMiniPrev":Landroid/widget/ImageButton;
    :cond_19
    goto :goto_0

    .line 224
    .end local v39    # "btnMiniPlayPause":Landroid/widget/ImageButton;
    :cond_1a
    goto :goto_0

    .line 218
    .end local v38    # "btnMiniNext":Landroid/widget/ImageButton;
    :cond_1b
    goto :goto_0

    .line 212
    .end local v37    # "btnGrantPermission":Lcom/google/android/material/button/MaterialButton;
    :cond_1c
    goto :goto_0

    .line 206
    .end local v36    # "bottomDock":Landroid/widget/LinearLayout;
    :cond_1d
    nop

    .line 393
    .end local v35    # "bgDimOverlay":Landroid/view/View;
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v2

    .line 394
    .local v2, "missingId":Ljava/lang/String;
    new-instance v3, Ljava/lang/NullPointerException;

    const-string v4, "Missing required view with ID: "

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/mady/mmusic/databinding/ActivityMainBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;

    .line 184
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/mady/mmusic/databinding/ActivityMainBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/mady/mmusic/databinding/ActivityMainBinding;

    move-result-object v0

    return-object v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/mady/mmusic/databinding/ActivityMainBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "attachToParent"    # Z

    .line 190
    sget v0, Lcom/mady/mmusic/R$layout;->activity_main:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 191
    .local v0, "root":Landroid/view/View;
    if-eqz p2, :cond_0

    .line 192
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 194
    :cond_0
    invoke-static {v0}, Lcom/mady/mmusic/databinding/ActivityMainBinding;->bind(Landroid/view/View;)Lcom/mady/mmusic/databinding/ActivityMainBinding;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/mady/mmusic/databinding/ActivityMainBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/FrameLayout;
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/mady/mmusic/databinding/ActivityMainBinding;->rootView:Landroid/widget/FrameLayout;

    return-object v0
.end method
