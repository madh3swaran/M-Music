.class public Lcom/mady/mmusic/ui/ChangelogBottomSheet;
.super Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;
.source "ChangelogBottomSheet.java"


# static fields
.field private static final ARG_IS_UPDATE:Ljava/lang/String; = "is_update"


# direct methods
.method public static synthetic $r8$lambda$BsXsWbZBVcLnbJ7GC9h6AYrd7Mo(Lcom/mady/mmusic/ui/ChangelogBottomSheet;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->lambda$onViewCreated$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$m1SbtfFjqBT372GaRBsRXYJM76s(Lcom/mady/mmusic/ui/ChangelogBottomSheet;Lcom/google/android/material/bottomsheet/BottomSheetDialog;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->lambda$onCreateDialog$1(Lcom/google/android/material/bottomsheet/BottomSheetDialog;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;-><init>()V

    return-void
.end method

.method private synthetic lambda$onCreateDialog$1(Lcom/google/android/material/bottomsheet/BottomSheetDialog;Landroid/content/DialogInterface;)V
    .locals 6
    .param p1, "dialog"    # Lcom/google/android/material/bottomsheet/BottomSheetDialog;
    .param p2, "d"    # Landroid/content/DialogInterface;

    .line 86
    sget v0, Lcom/google/android/material/R$id;->design_bottom_sheet:I

    invoke-virtual {p1, v0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 87
    .local v0, "bottomSheet":Landroid/widget/FrameLayout;
    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {p0}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 89
    .local v1, "metrics":Landroid/util/DisplayMetrics;
    iget v2, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 v2, v2, 0x2

    .line 91
    .local v2, "halfScreenHeight":I
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 92
    .local v3, "lp":Landroid/view/ViewGroup$LayoutParams;
    iput v2, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 93
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    invoke-static {v0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->from(Landroid/view/View;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v4

    .line 96
    .local v4, "behavior":Lcom/google/android/material/bottomsheet/BottomSheetBehavior;, "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<Landroid/widget/FrameLayout;>;"
    invoke-virtual {v4, v2}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setPeekHeight(I)V

    .line 97
    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V

    .line 98
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setSkipCollapsed(Z)V

    .line 100
    .end local v1    # "metrics":Landroid/util/DisplayMetrics;
    .end local v2    # "halfScreenHeight":I
    .end local v3    # "lp":Landroid/view/ViewGroup$LayoutParams;
    .end local v4    # "behavior":Lcom/google/android/material/bottomsheet/BottomSheetBehavior;, "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<Landroid/widget/FrameLayout;>;"
    :cond_0
    return-void
.end method

.method private synthetic lambda$onViewCreated$0(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 78
    invoke-virtual {p0}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->dismiss()V

    return-void
.end method

.method public static show(Landroidx/fragment/app/FragmentManager;Z)V
    .locals 3
    .param p0, "fm"    # Landroidx/fragment/app/FragmentManager;
    .param p1, "isUpdate"    # Z

    .line 43
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->isStateSaved()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 44
    :cond_0
    new-instance v0, Lcom/mady/mmusic/ui/ChangelogBottomSheet;

    invoke-direct {v0}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;-><init>()V

    .line 45
    .local v0, "sheet":Lcom/mady/mmusic/ui/ChangelogBottomSheet;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 46
    .local v1, "args":Landroid/os/Bundle;
    const-string v2, "is_update"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 47
    invoke-virtual {v0, v1}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->setArguments(Landroid/os/Bundle;)V

    .line 48
    const-string v2, "changelog_sheet"

    invoke-virtual {v0, p0, v2}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 49
    return-void
.end method

.method public static showIfNeeded(Landroid/content/Context;Landroidx/fragment/app/FragmentManager;)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "fm"    # Landroidx/fragment/app/FragmentManager;

    .line 32
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    .line 33
    .local v0, "prefs":Lcom/mady/mmusic/data/PrefsManager;
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getLastSeenVersionCode()I

    move-result v1

    .line 34
    .local v1, "lastSeen":I
    sget v2, Lcom/mady/mmusic/BuildConfig;->VERSION_CODE:I

    .line 35
    .local v2, "current":I
    const/4 v3, -0x1

    if-eq v1, v3, :cond_0

    if-le v2, v1, :cond_2

    .line 36
    :cond_0
    if-eq v1, v3, :cond_1

    if-le v2, v1, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 37
    .local v3, "isUpdate":Z
    :goto_0
    invoke-virtual {v0, v2}, Lcom/mady/mmusic/data/PrefsManager;->setLastSeenVersionCode(I)V

    .line 38
    invoke-static {p1, v3}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->show(Landroidx/fragment/app/FragmentManager;Z)V

    .line 40
    .end local v3    # "isUpdate":Z
    :cond_2
    return-void
.end method


# virtual methods
.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 84
    invoke-super {p0, p1}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    .line 85
    .local v0, "dialog":Lcom/google/android/material/bottomsheet/BottomSheetDialog;
    new-instance v1, Lcom/mady/mmusic/ui/ChangelogBottomSheet$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lcom/mady/mmusic/ui/ChangelogBottomSheet$$ExternalSyntheticLambda1;-><init>(Lcom/mady/mmusic/ui/ChangelogBottomSheet;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 101
    return-object v0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .line 55
    sget v0, Lcom/mady/mmusic/R$layout;->bottom_sheet_changelog:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 7
    .param p1, "view"    # Landroid/view/View;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .line 60
    invoke-super {p0, p1, p2}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 61
    invoke-virtual {p0}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "is_update"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    move v0, v1

    .line 63
    .local v0, "isUpdate":Z
    sget v1, Lcom/mady/mmusic/R$id;->ivChangelogIcon:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 64
    .local v1, "ivIcon":Landroid/widget/ImageView;
    sget v2, Lcom/mady/mmusic/R$id;->tvChangelogHeading:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 65
    .local v2, "tvHeading":Landroid/widget/TextView;
    sget v3, Lcom/mady/mmusic/R$id;->tvChangelogVersion:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 66
    .local v3, "tvVersion":Landroid/widget/TextView;
    sget v4, Lcom/mady/mmusic/R$id;->btnChangelogGotIt:I

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/button/MaterialButton;

    .line 68
    .local v4, "btnGotIt":Lcom/google/android/material/button/MaterialButton;
    invoke-virtual {p0}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->requireContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/mady/mmusic/util/ThemeManager;->isCartoonTheme(Landroid/content/Context;)Z

    move-result v5

    .line 69
    .local v5, "cartoon":Z
    if-eqz v5, :cond_1

    .line 70
    sget v6, Lcom/mady/mmusic/R$drawable;->ic_launcher_cartoon_foreground:I

    goto :goto_0

    .line 71
    :cond_1
    sget v6, Lcom/mady/mmusic/R$drawable;->ic_launcher_foreground:I

    .line 69
    :goto_0
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 73
    if-eqz v0, :cond_2

    .line 74
    const-string v6, "What\u0027s New in M Music"

    goto :goto_1

    .line 75
    :cond_2
    const-string v6, "Welcome to M Music"

    .line 73
    :goto_1
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    sget-object v6, Lcom/mady/mmusic/BuildConfig;->VERSION_NAME:Ljava/lang/String;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    new-instance v6, Lcom/mady/mmusic/ui/ChangelogBottomSheet$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0}, Lcom/mady/mmusic/ui/ChangelogBottomSheet$$ExternalSyntheticLambda0;-><init>(Lcom/mady/mmusic/ui/ChangelogBottomSheet;)V

    invoke-virtual {v4, v6}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    return-void
.end method
