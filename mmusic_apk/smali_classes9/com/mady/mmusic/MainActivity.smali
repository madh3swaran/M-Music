.class public Lcom/mady/mmusic/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MainActivity.java"

# interfaces
.implements Lcom/mady/mmusic/player/PlayerController$Listener;


# instance fields
.field private final allSongs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;"
        }
    .end annotation
.end field

.field private appliedBgMode:Ljava/lang/String;

.field private appliedBgUri:Ljava/lang/String;

.field private appliedThemeId:Ljava/lang/String;

.field private btnMiniPlayPause:Landroid/widget/ImageButton;

.field private cardPermission:Lcom/google/android/material/card/MaterialCardView;

.field private cardSearch:Lcom/google/android/material/card/MaterialCardView;

.field private cardTabHeading:Lcom/google/android/material/card/MaterialCardView;

.field private currentTab:I

.field private lastTabsMask:I

.field private etSearch:Landroid/widget/EditText;

.field private final executor:Ljava/util/concurrent/ExecutorService;

.field private groupAdapter:Lcom/mady/mmusic/ui/GroupAdapter;

.field private ivHeaderLogo:Landroid/widget/ImageView;

.field private ivMiniArt:Landroid/widget/ImageView;

.field private ivTabHeadingIcon:Landroid/widget/ImageView;

.field private miniPlayerCard:Lcom/google/android/material/card/MaterialCardView;

.field private miniProgressBar:Landroid/widget/ProgressBar;

.field private final permissionLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private prefs:Lcom/mady/mmusic/data/PrefsManager;

.field private final progressHandler:Landroid/os/Handler;

.field private final progressRunnable:Ljava/lang/Runnable;

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private searchQuery:Ljava/lang/String;

.field private songAdapter:Lcom/mady/mmusic/ui/SongAdapter;

.field private swipeRefresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

.field private tabLayout:Lcom/google/android/material/tabs/TabLayout;

.field private tvEmptyState:Landroid/widget/TextView;

.field private tvMiniArtist:Landroid/widget/TextView;

.field private tvMiniTitle:Landroid/widget/TextView;

.field private tvTabHeadingCount:Landroid/widget/TextView;

.field private tvTabHeadingTitle:Landroid/widget/TextView;

.field private tvTrackCount:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$2440OR0ZaIpSTeTKIZPoMRITW1o(Lcom/mady/mmusic/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/MainActivity;->lambda$initViews$4(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9-F8ozSiNCfodIfwUHsACgJhwU0(Lcom/mady/mmusic/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/MainActivity;->lambda$initViews$8(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Bp8E1_eKOSTadmy-PjKarClq530(Lcom/mady/mmusic/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/MainActivity;->lambda$initViews$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BqQlT-VoSZm-kiGpv8UYpdhO1cg(Lcom/mady/mmusic/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/MainActivity;->lambda$initViews$6(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$DgVyl4O7feIKJKlvRUR3FGznbDw(Lcom/mady/mmusic/MainActivity;Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/MainActivity;->showGroupSongsDialog(Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;)V

    return-void
.end method

.method public static synthetic $r8$lambda$F9-HotA-58WE9BXn_GDIKgkE6po(Lcom/mady/mmusic/MainActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/MainActivity;->lambda$loadLibrary$11(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$JMIQFB-cC6XPGME_d2kNM68d3S4(Lcom/mady/mmusic/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->lambda$initViews$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$JoMS-bKu4qsYHlVlH6wu17c0Br0(Lcom/mady/mmusic/MainActivity;Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mady/mmusic/MainActivity;->lambda$showGroupSongsDialog$13(Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$RGFMSokWE_5r-eSXF4iNVMGwGoQ(Lcom/mady/mmusic/MainActivity;)V
    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    return-void
.end method

.method public static synthetic $r8$lambda$_HGVC6RQ4hXfdSmwqGUy5XojgY4(Lcom/mady/mmusic/MainActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/MainActivity;->lambda$loadLibrary$10(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$b3xVgZEWYDhwQbnGyBzJvT9EsA4(Lcom/mady/mmusic/MainActivity;Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mady/mmusic/MainActivity;->lambda$showGroupSongsDialog$12(Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$i7pUaN1P5p8TngYQ8wRuOSg9cbE(Lcom/mady/mmusic/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/MainActivity;->lambda$initViews$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$l4v9-JCudH-lV_0ly6-pf9ZLSBA(Lcom/mady/mmusic/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/MainActivity;->lambda$initViews$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zn9-tynWgZ-41xWgU0YisO4q-is(Lcom/mady/mmusic/MainActivity;Ljava/util/Map;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/MainActivity;->lambda$new$0(Ljava/util/Map;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetcardTabHeading(Lcom/mady/mmusic/MainActivity;)Lcom/google/android/material/card/MaterialCardView;
    .locals 0

    iget-object p0, p0, Lcom/mady/mmusic/MainActivity;->cardTabHeading:Lcom/google/android/material/card/MaterialCardView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcurrentTab(Lcom/mady/mmusic/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetprefs(Lcom/mady/mmusic/MainActivity;)Lcom/mady/mmusic/data/PrefsManager;
    .locals 0

    iget-object p0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetprogressHandler(Lcom/mady/mmusic/MainActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/mady/mmusic/MainActivity;->progressHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrecyclerView(Lcom/mady/mmusic/MainActivity;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    iget-object p0, p0, Lcom/mady/mmusic/MainActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsongAdapter(Lcom/mady/mmusic/MainActivity;)Lcom/mady/mmusic/ui/SongAdapter;
    .locals 0

    iget-object p0, p0, Lcom/mady/mmusic/MainActivity;->songAdapter:Lcom/mady/mmusic/ui/SongAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcurrentTab(Lcom/mady/mmusic/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsearchQuery(Lcom/mady/mmusic/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/mady/mmusic/MainActivity;->searchQuery:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderCurrentTab(Lcom/mady/mmusic/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->renderCurrentTab()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateMiniPlayerProgress(Lcom/mady/mmusic/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->updateMiniPlayerProgress()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 52
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    .line 74
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->executor:Ljava/util/concurrent/ExecutorService;

    .line 75
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->progressHandler:Landroid/os/Handler;

    .line 76
    const/4 v0, 0x0

    iput v0, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    .line 77
    const-string v0, ""

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->searchQuery:Ljava/lang/String;

    .line 79
    new-instance v0, Lcom/mady/mmusic/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/MainActivity$1;-><init>(Lcom/mady/mmusic/MainActivity;)V

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->progressRunnable:Ljava/lang/Runnable;

    .line 87
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestMultiplePermissions;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$RequestMultiplePermissions;-><init>()V

    new-instance v1, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mady/mmusic/MainActivity;)V

    .line 88
    invoke-virtual {p0, v0, v1}, Lcom/mady/mmusic/MainActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->permissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 87
    return-void
.end method

.method private hasAudioPermission()Z
    .locals 4

    .line 280
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_1

    .line 281
    const-string v0, "android.permission.READ_MEDIA_AUDIO"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    return v2

    .line 284
    :cond_1
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    return v2
.end method

.method private initViews()V
    .locals 8

    .line 138
    sget v0, Lcom/mady/mmusic/R$id;->ivHeaderLogo:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->ivHeaderLogo:Landroid/widget/ImageView;

    .line 139
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->ivHeaderLogo:Landroid/widget/ImageView;

    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->isCartoonTheme(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 140
    sget v1, Lcom/mady/mmusic/R$drawable;->ic_launcher_cartoon_foreground:I

    goto :goto_0

    .line 141
    :cond_0
    sget v1, Lcom/mady/mmusic/R$drawable;->ic_launcher_foreground:I

    .line 139
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 142
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->ivHeaderLogo:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 144
    sget v0, Lcom/mady/mmusic/R$id;->tvTrackCount:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->tvTrackCount:Landroid/widget/TextView;

    .line 145
    sget v0, Lcom/mady/mmusic/R$id;->cardPermission:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/card/MaterialCardView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardPermission:Lcom/google/android/material/card/MaterialCardView;

    .line 146
    sget v0, Lcom/mady/mmusic/R$id;->cardSearch:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/card/MaterialCardView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardSearch:Lcom/google/android/material/card/MaterialCardView;

    .line 147
    sget v0, Lcom/mady/mmusic/R$id;->cardTabHeading:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/card/MaterialCardView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardTabHeading:Lcom/google/android/material/card/MaterialCardView;

    .line 148
    sget v0, Lcom/mady/mmusic/R$id;->ivTabHeadingIcon:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->ivTabHeadingIcon:Landroid/widget/ImageView;

    .line 149
    sget v0, Lcom/mady/mmusic/R$id;->tvTabHeadingTitle:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->tvTabHeadingTitle:Landroid/widget/TextView;

    .line 150
    sget v0, Lcom/mady/mmusic/R$id;->tvTabHeadingCount:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->tvTabHeadingCount:Landroid/widget/TextView;

    .line 152
    sget v0, Lcom/mady/mmusic/R$id;->etSearch:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->etSearch:Landroid/widget/EditText;

    .line 153
    sget v0, Lcom/mady/mmusic/R$id;->tvEmptyState:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->tvEmptyState:Landroid/widget/TextView;

    .line 154
    sget v0, Lcom/mady/mmusic/R$id;->swipeRefresh:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->swipeRefresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 155
    sget v0, Lcom/mady/mmusic/R$id;->recyclerView:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 156
    sget v0, Lcom/mady/mmusic/R$id;->tabLayout:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/tabs/TabLayout;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    .line 158
    sget v0, Lcom/mady/mmusic/R$id;->miniPlayerCard:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/card/MaterialCardView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->miniPlayerCard:Lcom/google/android/material/card/MaterialCardView;

    .line 159
    sget v0, Lcom/mady/mmusic/R$id;->ivMiniArt:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->ivMiniArt:Landroid/widget/ImageView;

    .line 160
    sget v0, Lcom/mady/mmusic/R$id;->tvMiniTitle:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->tvMiniTitle:Landroid/widget/TextView;

    .line 161
    sget v0, Lcom/mady/mmusic/R$id;->tvMiniArtist:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->tvMiniArtist:Landroid/widget/TextView;

    .line 162
    sget v0, Lcom/mady/mmusic/R$id;->btnMiniPlayPause:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->btnMiniPlayPause:Landroid/widget/ImageButton;

    .line 163
    sget v0, Lcom/mady/mmusic/R$id;->miniProgressBar:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->miniProgressBar:Landroid/widget/ProgressBar;

    .line 165
    sget v0, Lcom/mady/mmusic/R$id;->btnGrantPermission:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/button/MaterialButton;

    .line 166
    .local v0, "btnGrant":Lcom/google/android/material/button/MaterialButton;
    new-instance v1, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 169
    sget v1, Lcom/mady/mmusic/R$id;->btnSearchToggle:I

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 170
    .local v1, "btnSearchToggle":Landroid/view/View;
    invoke-static {v1}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 171
    new-instance v2, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    iget-object v2, p0, Lcom/mady/mmusic/MainActivity;->etSearch:Landroid/widget/EditText;

    new-instance v3, Lcom/mady/mmusic/MainActivity$2;

    invoke-direct {v3, p0}, Lcom/mady/mmusic/MainActivity$2;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 191
    sget v2, Lcom/mady/mmusic/R$id;->btnThemeQuick:I

    invoke-virtual {p0, v2}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 192
    .local v2, "btnThemeQuick":Landroid/view/View;
    invoke-static {v2}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 193
    new-instance v3, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 196
    sget v3, Lcom/mady/mmusic/R$id;->btnSettings:I

    invoke-virtual {p0, v3}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 197
    .local v3, "btnSettings":Landroid/view/View;
    invoke-static {v3}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 198
    new-instance v4, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v4, p0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->isCartoonTheme(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_cartoon_main_done

    move-object v4, v3

    check-cast v4, Landroid/widget/ImageView;

    const-string v5, "ic_cartoon_settings"

    sget v6, Lcom/mady/mmusic/R$drawable;->ic_settings:I

    invoke-static {p0, v5, v6}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    sget v4, Lcom/mady/mmusic/R$id;->btnSearchToggle:I

    invoke-virtual {p0, v4}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    if-eqz v4, :cond_c1

    const-string v5, "ic_cartoon_search"

    sget v6, Lcom/mady/mmusic/R$drawable;->ic_search:I

    invoke-static {p0, v5, v6}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    :cond_c1
    sget v4, Lcom/mady/mmusic/R$id;->btnMiniPrev:I

    invoke-virtual {p0, v4}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    if-eqz v4, :cond_c2

    const-string v5, "ic_cartoon_prev"

    sget v6, Lcom/mady/mmusic/R$drawable;->ic_prev:I

    invoke-static {p0, v5, v6}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    :cond_c2
    sget v4, Lcom/mady/mmusic/R$id;->btnMiniNext:I

    invoke-virtual {p0, v4}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    if-eqz v4, :cond_cartoon_main_done

    const-string v5, "ic_cartoon_next"

    sget v6, Lcom/mady/mmusic/R$drawable;->ic_next:I

    invoke-static {p0, v5, v6}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    :cond_cartoon_main_done

    .line 203
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v5, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v5, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v5}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 205
    new-instance v4, Lcom/mady/mmusic/ui/SongAdapter;

    new-instance v5, Lcom/mady/mmusic/MainActivity$3;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/MainActivity$3;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-direct {v4, p0, v5}, Lcom/mady/mmusic/ui/SongAdapter;-><init>(Landroid/content/Context;Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;)V

    iput-object v4, p0, Lcom/mady/mmusic/MainActivity;->songAdapter:Lcom/mady/mmusic/ui/SongAdapter;

    .line 222
    new-instance v4, Lcom/mady/mmusic/ui/GroupAdapter;

    new-instance v5, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-direct {v4, v5}, Lcom/mady/mmusic/ui/GroupAdapter;-><init>(Lcom/mady/mmusic/ui/GroupAdapter$OnGroupClickListener;)V

    iput-object v4, p0, Lcom/mady/mmusic/MainActivity;->groupAdapter:Lcom/mady/mmusic/ui/GroupAdapter;

    .line 224
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->swipeRefresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    new-instance v5, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-virtual {v4, v5}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 232
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->miniPlayerCard:Lcom/google/android/material/card/MaterialCardView;

    invoke-static {v4}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 233
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->miniPlayerCard:Lcom/google/android/material/card/MaterialCardView;

    new-instance v5, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-virtual {v4, v5}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    sget v4, Lcom/mady/mmusic/R$id;->btnMiniPrev:I

    invoke-virtual {p0, v4}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 239
    .local v4, "btnMiniPrev":Landroid/view/View;
    sget v5, Lcom/mady/mmusic/R$id;->btnMiniNext:I

    invoke-virtual {p0, v5}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 240
    .local v5, "btnMiniNext":Landroid/view/View;
    invoke-static {v4}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 241
    iget-object v6, p0, Lcom/mady/mmusic/MainActivity;->btnMiniPlayPause:Landroid/widget/ImageButton;

    invoke-static {v6}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 242
    invoke-static {v5}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 244
    new-instance v6, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 245
    iget-object v6, p0, Lcom/mady/mmusic/MainActivity;->btnMiniPlayPause:Landroid/widget/ImageButton;

    new-instance v7, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 249
    new-instance v6, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v6}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    return-void
.end method

.method private synthetic lambda$initViews$1(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 166
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->requestAudioPermission()V

    return-void
.end method

.method private synthetic lambda$initViews$2(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 172
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardSearch:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v0}, Lcom/google/android/material/card/MaterialCardView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 173
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardSearch:Lcom/google/android/material/card/MaterialCardView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 174
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->etSearch:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 176
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardSearch:Lcom/google/android/material/card/MaterialCardView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 177
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardSearch:Lcom/google/android/material/card/MaterialCardView;

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->animateFadeSlideIn(Landroid/view/View;)V

    .line 178
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->etSearch:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 180
    :goto_0
    return-void
.end method

.method private synthetic lambda$initViews$3(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 194
    new-instance v0, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-static {p0, v0}, Lcom/mady/mmusic/ui/ThemeStudioDialog;->showThemeSelector(Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V

    return-void
.end method

.method private synthetic lambda$initViews$4(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 199
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mady/mmusic/SettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 200
    const/high16 v0, 0x10a0000

    const v1, 0x10a0001

    invoke-virtual {p0, v0, v1}, Lcom/mady/mmusic/MainActivity;->overridePendingTransition(II)V

    .line 201
    return-void
.end method

.method private synthetic lambda$initViews$5()V
    .locals 2

    .line 225
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->hasAudioPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 226
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->loadLibrary()V

    goto :goto_0

    .line 228
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->swipeRefresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 230
    :goto_0
    return-void
.end method

.method private synthetic lambda$initViews$6(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 234
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mady/mmusic/NowPlayingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 235
    const/high16 v0, 0x10a0000

    const v1, 0x10a0001

    invoke-virtual {p0, v0, v1}, Lcom/mady/mmusic/MainActivity;->overridePendingTransition(II)V

    .line 236
    return-void
.end method

.method static synthetic lambda$initViews$7(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 244
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->previous()V

    return-void
.end method

.method private synthetic lambda$initViews$8(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 246
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->btnMiniPlayPause:Landroid/widget/ImageButton;

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->pulseView(Landroid/view/View;)V

    .line 247
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->togglePlayPause()V

    .line 248
    return-void
.end method

.method static synthetic lambda$initViews$9(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 249
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->next()V

    return-void
.end method

.method private synthetic lambda$loadLibrary$10(Ljava/util/List;)V
    .locals 3
    .param p1, "scanned"    # Ljava/util/List;

    .line 307
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 308
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 309
    invoke-static {}, Lcom/mady/mmusic/MMusicApp;->getInstance()Lcom/mady/mmusic/MMusicApp;

    move-result-object v0

    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/mady/mmusic/MMusicApp;->setCachedSongs(Ljava/util/List;)V

    .line 310
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->tvTrackCount:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " offline tracks \u2022 All formats"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->swipeRefresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 312
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->renderCurrentTab()V

    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->restoreLastPlayedIfNeeded()V

    .line 313
    return-void
.end method

.method private restoreLastPlayedIfNeeded()V
    .locals 7

    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->getCurrentSong()Lcom/mady/mmusic/model/Song;

    move-result-object v1

    if-nez v1, :cond_ret

    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_ret

    const-string v1, "mmusic_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/mady/mmusic/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "last_song_id"

    const-wide/16 v3, -0x1

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    cmp-long v3, v1, v3

    if-eqz v3, :cond_ret

    const/4 v3, 0x0

    :goto_0
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_ret

    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mady/mmusic/model/Song;

    invoke-virtual {v4}, Lcom/mady/mmusic/model/Song;->getId()J

    move-result-wide v5

    cmp-long v4, v5, v1

    if-nez v4, :cond_next

    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-virtual {v0, p0, v1, v3}, Lcom/mady/mmusic/player/PlayerController;->restoreLastSong(Landroid/content/Context;Ljava/util/List;I)V

    invoke-virtual {p0}, Lcom/mady/mmusic/MainActivity;->onPlaybackStateChanged()V

    return-void

    :cond_next
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_ret
    return-void
.end method

.method private synthetic lambda$loadLibrary$11(I)V
    .locals 2
    .param p1, "minDur"    # I

    .line 305
    invoke-static {p0, p1}, Lcom/mady/mmusic/data/MusicScanner;->scanLocalMusic(Landroid/content/Context;I)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mady/mmusic/data/SongCacheHelper;->saveCache(Landroid/content/Context;Ljava/util/List;)V

    .line 306
    .local v0, "scanned":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    new-instance v1, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, v0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mady/mmusic/MainActivity;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 314
    return-void
.end method

.method private synthetic lambda$new$0(Ljava/util/Map;)V
    .locals 2
    .param p1, "result"    # Ljava/util/Map;

    .line 89
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->hasAudioPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardPermission:Lcom/google/android/material/card/MaterialCardView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 91
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->loadLibrary()V

    goto :goto_0

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardPermission:Lcom/google/android/material/card/MaterialCardView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 94
    const-string v0, "Audio permission is required for offline playback."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 96
    :goto_0
    return-void
.end method

.method private synthetic lambda$showGroupSongsDialog$12(Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "group"    # Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "which"    # I

    .line 389
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    iget-object v1, p1, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;->songs:Ljava/util/List;

    invoke-virtual {v0, p0, v1, p3}, Lcom/mady/mmusic/player/PlayerController;->playSongs(Landroid/content/Context;Ljava/util/List;I)V

    return-void
.end method

.method private synthetic lambda$showGroupSongsDialog$13(Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "group"    # Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 391
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    iget-object v1, p1, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;->songs:Ljava/util/List;

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/mady/mmusic/player/PlayerController;->playSongs(Landroid/content/Context;Ljava/util/List;I)V

    return-void
.end method

.method private loadLibrary()V
    .locals 3

    .line 302
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_has_songs

    invoke-static {p0}, Lcom/mady/mmusic/data/SongCacheHelper;->loadCache(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_no_cache

    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-static {}, Lcom/mady/mmusic/MMusicApp;->getInstance()Lcom/mady/mmusic/MMusicApp;

    move-result-object v1

    iget-object v2, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-virtual {v1, v2}, Lcom/mady/mmusic/MMusicApp;->setCachedSongs(Ljava/util/List;)V

    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->renderCurrentTab()V

    goto :goto_scan

    :cond_no_cache
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->swipeRefresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    :cond_has_songs
    :goto_scan
    .line 303
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getMinDurationSec()I

    move-result v0

    .line 304
    .local v0, "minDur":I
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/mady/mmusic/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mady/mmusic/MainActivity;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 315
    return-void
.end method

.method private renderCurrentTab()V
    .locals 14

    .line 318
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 319
    .local v0, "filtered":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->allSongs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mady/mmusic/model/Song;

    .line 320
    .local v2, "s":Lcom/mady/mmusic/model/Song;
    iget-object v3, p0, Lcom/mady/mmusic/MainActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 321
    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getTitle()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 322
    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getArtist()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 323
    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getAlbum()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 324
    invoke-virtual {v2}, Lcom/mady/mmusic/model/Song;->getFormatExt()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 325
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 327
    .end local v2    # "s":Lcom/mady/mmusic/model/Song;
    :cond_1
    goto :goto_0

    .line 329
    :cond_2
    iget v1, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-nez v1, :cond_4

    .line 330
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->ivTabHeadingIcon:Landroid/widget/ImageView;

    sget v4, Lcom/mady/mmusic/R$drawable;->ic_music_note:I

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 331
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->tvTabHeadingTitle:Landroid/widget/TextView;

    const-string v4, "All Songs"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 332
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->tvTabHeadingCount:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " tracks"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 333
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->songAdapter:Lcom/mady/mmusic/ui/SongAdapter;

    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 334
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->songAdapter:Lcom/mady/mmusic/ui/SongAdapter;

    invoke-virtual {v1, v0}, Lcom/mady/mmusic/ui/SongAdapter;->setSongs(Ljava/util/List;)V

    .line 335
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->tvEmptyState:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->hasAudioPermission()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    move v2, v3

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_b

    .line 336
    :cond_4
    iget v1, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    const/4 v4, 0x4

    if-ne v1, v4, :cond_8

    .line 337
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 338
    .local v1, "favs":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mady/mmusic/model/Song;

    .line 339
    .local v5, "s":Lcom/mady/mmusic/model/Song;
    iget-object v6, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v5}, Lcom/mady/mmusic/model/Song;->getId()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Lcom/mady/mmusic/data/PrefsManager;->isFavorite(J)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 340
    .end local v5    # "s":Lcom/mady/mmusic/model/Song;
    :cond_5
    goto :goto_2

    .line 341
    :cond_6
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->ivTabHeadingIcon:Landroid/widget/ImageView;

    sget v5, Lcom/mady/mmusic/R$drawable;->ic_heart:I

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 342
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->tvTabHeadingTitle:Landroid/widget/TextView;

    const-string v5, "Favorites"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 343
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->tvTabHeadingCount:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " liked"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v5, p0, Lcom/mady/mmusic/MainActivity;->songAdapter:Lcom/mady/mmusic/ui/SongAdapter;

    invoke-virtual {v4, v5}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 345
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->songAdapter:Lcom/mady/mmusic/ui/SongAdapter;

    invoke-virtual {v4, v1}, Lcom/mady/mmusic/ui/SongAdapter;->setSongs(Ljava/util/List;)V

    .line 346
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->tvEmptyState:Landroid/widget/TextView;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->hasAudioPermission()Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_3

    :cond_7
    move v2, v3

    :goto_3
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 347
    .end local v1    # "favs":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    goto/16 :goto_b

    .line 348
    :cond_8
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 349
    .local v1, "grouped":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Lcom/mady/mmusic/model/Song;>;>;"
    iget v4, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ne v4, v6, :cond_9

    sget v4, Lcom/mady/mmusic/R$drawable;->ic_album:I

    goto :goto_4

    .line 350
    :cond_9
    iget v4, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    if-ne v4, v5, :cond_a

    sget v4, Lcom/mady/mmusic/R$drawable;->ic_artist:I

    goto :goto_4

    :cond_a
    sget v4, Lcom/mady/mmusic/R$drawable;->ic_folder:I

    :goto_4
    nop

    .line 351
    .local v4, "iconRes":I
    iget v7, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    if-ne v7, v6, :cond_b

    const-string v7, "Albums"

    goto :goto_5

    .line 352
    :cond_b
    iget v7, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    if-ne v7, v5, :cond_c

    const-string v7, "Artists"

    goto :goto_5

    :cond_c
    const-string v7, "Folders"

    :goto_5
    nop

    .line 353
    .local v7, "heading":Ljava/lang/String;
    iget v8, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    if-ne v8, v6, :cond_d

    const-string v8, " albums"

    goto :goto_6

    .line 354
    :cond_d
    iget v8, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    if-ne v8, v5, :cond_e

    const-string v8, " artists"

    goto :goto_6

    :cond_e
    const-string v8, " folders"

    :goto_6
    nop

    .line 356
    .local v8, "unit":Ljava/lang/String;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_12

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/mady/mmusic/model/Song;

    .line 357
    .local v10, "s":Lcom/mady/mmusic/model/Song;
    iget v11, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    if-ne v11, v6, :cond_f

    invoke-virtual {v10}, Lcom/mady/mmusic/model/Song;->getAlbum()Ljava/lang/String;

    move-result-object v11

    goto :goto_8

    .line 358
    :cond_f
    iget v11, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    if-ne v11, v5, :cond_10

    invoke-virtual {v10}, Lcom/mady/mmusic/model/Song;->getArtist()Ljava/lang/String;

    move-result-object v11

    goto :goto_8

    :cond_10
    invoke-virtual {v10}, Lcom/mady/mmusic/model/Song;->getFolderName()Ljava/lang/String;

    move-result-object v11

    :goto_8
    nop

    .line 359
    .local v11, "key":Ljava/lang/String;
    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 360
    .local v12, "list":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    if-nez v12, :cond_11

    .line 361
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    move-object v12, v13

    .line 362
    invoke-interface {v1, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    :cond_11
    invoke-interface {v12, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 365
    .end local v10    # "s":Lcom/mady/mmusic/model/Song;
    .end local v11    # "key":Ljava/lang/String;
    .end local v12    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    goto :goto_7

    .line 367
    :cond_12
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 368
    .local v5, "items":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;>;"
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_13

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 369
    .local v9, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Lcom/mady/mmusic/model/Song;>;>;"
    new-instance v10, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    invoke-direct {v10, v11, v12, v4}, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 370
    .end local v9    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Lcom/mady/mmusic/model/Song;>;>;"
    goto :goto_9

    .line 371
    :cond_13
    iget-object v6, p0, Lcom/mady/mmusic/MainActivity;->ivTabHeadingIcon:Landroid/widget/ImageView;

    invoke-virtual {v6, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 372
    iget-object v6, p0, Lcom/mady/mmusic/MainActivity;->tvTabHeadingTitle:Landroid/widget/TextView;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 373
    iget-object v6, p0, Lcom/mady/mmusic/MainActivity;->tvTabHeadingCount:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 374
    iget-object v6, p0, Lcom/mady/mmusic/MainActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v9, p0, Lcom/mady/mmusic/MainActivity;->groupAdapter:Lcom/mady/mmusic/ui/GroupAdapter;

    invoke-virtual {v6, v9}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 375
    iget-object v6, p0, Lcom/mady/mmusic/MainActivity;->groupAdapter:Lcom/mady/mmusic/ui/GroupAdapter;

    invoke-virtual {v6, v5}, Lcom/mady/mmusic/ui/GroupAdapter;->setGroups(Ljava/util/List;)V

    .line 376
    iget-object v6, p0, Lcom/mady/mmusic/MainActivity;->tvEmptyState:Landroid/widget/TextView;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_14

    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->hasAudioPermission()Z

    move-result v9

    if-eqz v9, :cond_14

    goto :goto_a

    :cond_14
    move v2, v3

    :goto_a
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 378
    .end local v1    # "grouped":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Lcom/mady/mmusic/model/Song;>;>;"
    .end local v4    # "iconRes":I
    .end local v5    # "items":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;>;"
    .end local v7    # "heading":Ljava/lang/String;
    .end local v8    # "unit":Ljava/lang/String;
    :goto_b
    return-void
.end method

.method private requestAudioPermission()V
    .locals 5

    .line 289
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lt v0, v1, :cond_0

    .line 290
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->permissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const-string v4, "android.permission.READ_MEDIA_AUDIO"

    aput-object v4, v1, v2

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    goto :goto_0

    .line 295
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->permissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    new-array v1, v3, [Ljava/lang/String;

    const-string v3, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    .line 299
    :goto_0
    return-void
.end method

.method private setupTabs()V
    .locals 9

    .line 253
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->clearOnTabSelectedListeners()V

    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->removeAllTabs()V

    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->isCartoonTheme(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_not_cartoon_tint

    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout;->setTabIconTint(Landroid/content/res/ColorStateList;)V

    :cond_not_cartoon_tint

    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getEnabledTabsMask()I

    move-result v6

    iput v6, p0, Lcom/mady/mmusic/MainActivity;->lastTabsMask:I

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Songs"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Albums"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Artists"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Folders"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Favorites"

    aput-object v2, v0, v1

    .line 254
    .local v0, "titles":[Ljava/lang/String;
    const-string v2, "ic_cartoon_music_note"

    sget v1, Lcom/mady/mmusic/R$drawable;->ic_music_note:I

    invoke-static {p0, v2, v1}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    const-string v3, "ic_cartoon_album"

    sget v2, Lcom/mady/mmusic/R$drawable;->ic_album:I

    invoke-static {p0, v3, v2}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    const-string v4, "ic_cartoon_artist"

    sget v3, Lcom/mady/mmusic/R$drawable;->ic_artist:I

    invoke-static {p0, v4, v3}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    const-string v5, "ic_cartoon_folder"

    sget v4, Lcom/mady/mmusic/R$drawable;->ic_folder:I

    invoke-static {p0, v5, v4}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    const-string v7, "ic_cartoon_heart"

    sget v5, Lcom/mady/mmusic/R$drawable;->ic_heart:I

    invoke-static {p0, v7, v5}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    filled-new-array {v1, v2, v3, v4, v5}, [I

    move-result-object v1

    .line 261
    .local v1, "icons":[I
    const/4 v7, -0x1

    .local v7, "firstEnabled":I
    const/4 v8, 0x0

    .local v8, "matchedCurrent":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_2

    const/4 v3, 0x1

    shl-int/2addr v3, v2

    and-int/2addr v3, v6

    if-eqz v3, :cond_1

    if-gez v7, :cond_0

    move v7, v2

    :cond_0
    .line 262
    iget-object v3, p0, Lcom/mady/mmusic/MainActivity;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v3}, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v4

    aget v5, v1, v2

    invoke-virtual {v4, v5}, Lcom/google/android/material/tabs/TabLayout$Tab;->setIcon(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/google/android/material/tabs/TabLayout$Tab;->setTag(Ljava/lang/Object;)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V

    iget v5, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    if-ne v2, v5, :cond_1

    invoke-virtual {v4}, Lcom/google/android/material/tabs/TabLayout$Tab;->select()V

    const/4 v8, 0x1

    .line 261
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 264
    .end local v2    # "i":I
    :cond_2
    if-nez v8, :cond_3

    if-ltz v7, :cond_3

    iput v7, p0, Lcom/mady/mmusic/MainActivity;->currentTab:I

    :cond_3
    iget-object v2, p0, Lcom/mady/mmusic/MainActivity;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    new-instance v3, Lcom/mady/mmusic/MainActivity$4;

    invoke-direct {v3, p0}, Lcom/mady/mmusic/MainActivity$4;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->addOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;)V

    .line 277
    return-void
.end method

.method private showGroupSongsDialog(Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;)V
    .locals 3
    .param p1, "group"    # Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;

    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->songAdapter:Lcom/mady/mmusic/ui/SongAdapter;

    iget-object v1, p1, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;->songs:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/mady/mmusic/ui/SongAdapter;->setSongs(Ljava/util/List;)V

    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->songAdapter:Lcom/mady/mmusic/ui/SongAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->tvTabHeadingTitle:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->tvTabHeadingCount:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2190 Back \u2022 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;->songs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " tracks"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardTabHeading:Lcom/google/android/material/card/MaterialCardView;

    new-instance v1, Lcom/mady/mmusic/MainActivity$FolderBackClick;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/MainActivity$FolderBackClick;-><init>(Lcom/mady/mmusic/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private updateMiniPlayerProgress()V
    .locals 7

    .line 451
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->getDuration()J

    move-result-wide v0

    .line 452
    .local v0, "dur":J
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mady/mmusic/player/PlayerController;->getCurrentPosition()J

    move-result-wide v2

    .line 453
    .local v2, "pos":J
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-lez v4, :cond_0

    .line 454
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->miniProgressBar:Landroid/widget/ProgressBar;

    const-wide/16 v5, 0x3e8

    mul-long/2addr v5, v2

    div-long/2addr v5, v0

    long-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    goto :goto_0

    .line 456
    :cond_0
    iget-object v4, p0, Lcom/mady/mmusic/MainActivity;->miniProgressBar:Landroid/widget/ProgressBar;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 458
    :goto_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 100
    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->applyTheme(Landroid/app/Activity;)V

    .line 101
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 102
    sget v0, Lcom/mady/mmusic/R$layout;->activity_main:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->setContentView(I)V

    .line 104
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    .line 105
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getThemeId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->appliedThemeId:Ljava/lang/String;

    .line 106
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getBackgroundMode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->appliedBgMode:Ljava/lang/String;

    .line 107
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getBackgroundImageUri()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->appliedBgUri:Ljava/lang/String;

    .line 109
    sget v0, Lcom/mady/mmusic/R$id;->rootContainer:I

    .line 110
    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mady/mmusic/R$id;->headerLayout:I

    .line 111
    invoke-virtual {p0, v1}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    sget v2, Lcom/mady/mmusic/R$id;->bottomDock:I

    .line 112
    invoke-virtual {p0, v2}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 109
    invoke-static {v0, v1, v2}, Lcom/mady/mmusic/util/ThemeManager;->applySystemBarInsets(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 114
    sget v0, Lcom/mady/mmusic/R$id;->rootContainer:I

    .line 116
    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mady/mmusic/R$id;->ivCustomBg:I

    .line 117
    invoke-virtual {p0, v1}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    sget v2, Lcom/mady/mmusic/R$id;->bgDimOverlay:I

    .line 118
    invoke-virtual {p0, v2}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 114
    invoke-static {p0, v0, v1, v2}, Lcom/mady/mmusic/util/ThemeManager;->applyBackground(Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Landroid/view/View;)V

    .line 121
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mady/mmusic/player/PlayerController;->init(Landroid/content/Context;)V

    .line 122
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->initViews()V

    .line 123
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->setupTabs()V

    .line 125
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->hasAudioPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardPermission:Lcom/google/android/material/card/MaterialCardView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 127
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->loadLibrary()V

    goto :goto_0

    .line 129
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->cardPermission:Lcom/google/android/material/card/MaterialCardView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 130
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->requestAudioPermission()V

    .line 134
    :goto_0
    invoke-virtual {p0}, Lcom/mady/mmusic/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->showIfNeeded(Landroid/content/Context;Landroidx/fragment/app/FragmentManager;)V

    invoke-static {p0}, Lcom/mady/mmusic/util/UpdateChecker;->checkForUpdates(Landroid/app/Activity;)V

    invoke-virtual {p0}, Lcom/mady/mmusic/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mady/mmusic/MainActivity;->handleIncomingIntent(Landroid/content/Intent;)V

    .line 135
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;

    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/mady/mmusic/MainActivity;->setIntent(Landroid/content/Intent;)V

    invoke-direct {p0, p1}, Lcom/mady/mmusic/MainActivity;->handleIncomingIntent(Landroid/content/Intent;)V

    return-void
.end method

.method private handleIncomingIntent(Landroid/content/Intent;)V
    .locals 20
    .param p1, "intent"    # Landroid/content/Intent;

    move-object/from16 v0, p1

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    const/16 v3, 0x2f

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    if-ltz v3, :cond_4

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_3
    const-string v2, "Audio Track"

    :cond_4
    :goto_0
    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    :try_start_mmr
    new-instance v3, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v3}, Landroid/media/MediaMetadataRetriever;-><init>()V

    move-object/from16 v4, p0

    invoke-virtual {v3, v4, v1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    const/4 v5, 0x7

    invoke-virtual {v3, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_mmr_title_ok

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_mmr_title_ok

    move-object v2, v5

    :cond_mmr_title_ok
    const/4 v5, 0x2

    invoke-virtual {v3, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v8

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v9

    const/16 v5, 0x9

    invoke-virtual {v3, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_mmr_rel

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v15

    :cond_mmr_rel
    invoke-virtual {v3}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_mmr
    .catch Ljava/lang/Throwable; {:try_start_mmr .. :try_end_mmr} :catch_mmr

    :catch_mmr
    new-instance v4, Lcom/mady/mmusic/model/Song;

    const-wide/16 v5, 0x0

    move-object v7, v2

    const-wide/16 v10, 0x0

    const-string v12, ""

    const-string v13, ""

    move-object v14, v1

    const-wide/16 v18, 0x0

    invoke-direct/range {v4 .. v19}, Lcom/mady/mmusic/model/Song;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Landroid/net/Uri;JLjava/lang/String;J)V

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v3

    const/4 v5, 0x0

    move-object/from16 v6, p0

    invoke-virtual {v3, v6, v2, v5}, Lcom/mady/mmusic/player/PlayerController;->playSongs(Landroid/content/Context;Ljava/util/List;I)V

    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/mady/mmusic/NowPlayingActivity;

    invoke-direct {v2, v6, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v6, v2}, Lcom/mady/mmusic/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 462
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 463
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 464
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 421
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 422
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mady/mmusic/player/PlayerController;->removeListener(Lcom/mady/mmusic/player/PlayerController$Listener;)V

    .line 423
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->progressHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->progressRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 424
    return-void
.end method

.method public onPlaybackStateChanged()V
    .locals 4

    .line 428
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mady/mmusic/player/PlayerController;->getCurrentSong()Lcom/mady/mmusic/model/Song;

    move-result-object v0

    .line 429
    .local v0, "current":Lcom/mady/mmusic/model/Song;
    if-nez v0, :cond_0

    .line 430
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->miniPlayerCard:Lcom/google/android/material/card/MaterialCardView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 431
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->songAdapter:Lcom/mady/mmusic/ui/SongAdapter;

    const-wide/16 v2, -0x1

    invoke-virtual {v1, v2, v3}, Lcom/mady/mmusic/ui/SongAdapter;->setActiveSongId(J)V

    .line 432
    return-void

    .line 434
    :cond_0
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->miniPlayerCard:Lcom/google/android/material/card/MaterialCardView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 435
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->songAdapter:Lcom/mady/mmusic/ui/SongAdapter;

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/mady/mmusic/ui/SongAdapter;->setActiveSongId(J)V

    .line 436
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->tvMiniTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 437
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->tvMiniArtist:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getArtist()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getFormatExt()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 438
    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->btnMiniPlayPause:Landroid/widget/ImageButton;

    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mady/mmusic/player/PlayerController;->isPlaying()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 439
    const-string v3, "ic_cartoon_pause"

    sget v2, Lcom/mady/mmusic/R$drawable;->ic_pause:I

    invoke-static {p0, v3, v2}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    goto :goto_0

    :cond_1
    const-string v3, "ic_cartoon_play"

    sget v2, Lcom/mady/mmusic/R$drawable;->ic_play:I

    invoke-static {p0, v3, v2}, Lcom/mady/mmusic/util/ThemeManager;->resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 438
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 441
    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;

    move-result-object v1

    .line 442
    invoke-virtual {v0}, Lcom/mady/mmusic/model/Song;->getAlbumArtUri()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    sget v2, Lcom/mady/mmusic/R$drawable;->ic_music_note:I

    .line 443
    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestBuilder;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v1

    check-cast v1, Lcom/bumptech/glide/RequestBuilder;

    sget v2, Lcom/mady/mmusic/R$drawable;->ic_music_note:I

    .line 444
    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v1

    check-cast v1, Lcom/bumptech/glide/RequestBuilder;

    .line 445
    invoke-virtual {v1}, Lcom/bumptech/glide/RequestBuilder;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v1

    check-cast v1, Lcom/bumptech/glide/RequestBuilder;

    iget-object v2, p0, Lcom/mady/mmusic/MainActivity;->ivMiniArt:Landroid/widget/ImageView;

    .line 446
    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 447
    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->updateMiniPlayerProgress()V

    .line 448
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 398
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 399
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getThemeId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->appliedThemeId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 400
    invoke-virtual {p0}, Lcom/mady/mmusic/MainActivity;->recreate()V

    const/high16 v0, 0x10a0000

    const v1, 0x10a0001

    invoke-virtual {p0, v0, v1}, Lcom/mady/mmusic/MainActivity;->overridePendingTransition(II)V

    .line 401
    return-void

    .line 403
    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getEnabledTabsMask()I

    move-result v0

    iget v1, p0, Lcom/mady/mmusic/MainActivity;->lastTabsMask:I

    if-eq v0, v1, :cond_tabs_ok

    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->setupTabs()V

    invoke-direct {p0}, Lcom/mady/mmusic/MainActivity;->renderCurrentTab()V

    :cond_tabs_ok
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getBackgroundMode()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->appliedBgMode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    .line 404
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getBackgroundImageUri()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->appliedBgUri:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 405
    :cond_1
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getBackgroundMode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->appliedBgMode:Ljava/lang/String;

    .line 406
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getBackgroundImageUri()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mady/mmusic/MainActivity;->appliedBgUri:Ljava/lang/String;

    .line 407
    sget v0, Lcom/mady/mmusic/R$id;->rootContainer:I

    .line 409
    invoke-virtual {p0, v0}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mady/mmusic/R$id;->ivCustomBg:I

    .line 410
    invoke-virtual {p0, v1}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    sget v2, Lcom/mady/mmusic/R$id;->bgDimOverlay:I

    .line 411
    invoke-virtual {p0, v2}, Lcom/mady/mmusic/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 407
    invoke-static {p0, v0, v1, v2}, Lcom/mady/mmusic/util/ThemeManager;->applyBackground(Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Landroid/view/View;)V

    .line 414
    :cond_2
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mady/mmusic/player/PlayerController;->addListener(Lcom/mady/mmusic/player/PlayerController$Listener;)V

    .line 415
    invoke-virtual {p0}, Lcom/mady/mmusic/MainActivity;->onPlaybackStateChanged()V

    .line 416
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity;->progressHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mady/mmusic/MainActivity;->progressRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 417
    return-void
.end method
