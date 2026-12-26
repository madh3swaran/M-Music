.class public final Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;
.super Ljava/lang/Object;
.source "BottomSheetChangelogBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnChangelogGotIt:Lcom/google/android/material/button/MaterialButton;

.field public final changelogRoot:Landroid/widget/LinearLayout;

.field public final ivChangelogIcon:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tvChangelogBody:Landroid/widget/TextView;

.field public final tvChangelogHeading:Landroid/widget/TextView;

.field public final tvChangelogVersion:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Lcom/google/android/material/button/MaterialButton;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .param p1, "rootView"    # Landroid/widget/LinearLayout;
    .param p2, "btnChangelogGotIt"    # Lcom/google/android/material/button/MaterialButton;
    .param p3, "changelogRoot"    # Landroid/widget/LinearLayout;
    .param p4, "ivChangelogIcon"    # Landroid/widget/ImageView;
    .param p5, "tvChangelogBody"    # Landroid/widget/TextView;
    .param p6, "tvChangelogHeading"    # Landroid/widget/TextView;
    .param p7, "tvChangelogVersion"    # Landroid/widget/TextView;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;->rootView:Landroid/widget/LinearLayout;

    .line 47
    iput-object p2, p0, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;->btnChangelogGotIt:Lcom/google/android/material/button/MaterialButton;

    .line 48
    iput-object p3, p0, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;->changelogRoot:Landroid/widget/LinearLayout;

    .line 49
    iput-object p4, p0, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;->ivChangelogIcon:Landroid/widget/ImageView;

    .line 50
    iput-object p5, p0, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;->tvChangelogBody:Landroid/widget/TextView;

    .line 51
    iput-object p6, p0, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;->tvChangelogHeading:Landroid/widget/TextView;

    .line 52
    iput-object p7, p0, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;->tvChangelogVersion:Landroid/widget/TextView;

    .line 53
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;
    .locals 17
    .param p0, "rootView"    # Landroid/view/View;

    .line 82
    move-object/from16 v0, p0

    sget v1, Lcom/mady/mmusic/R$id;->btnChangelogGotIt:I

    .line 83
    .local v1, "id":I
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/button/MaterialButton;

    .line 84
    .local v2, "btnChangelogGotIt":Lcom/google/android/material/button/MaterialButton;
    if-eqz v2, :cond_4

    .line 88
    move-object v11, v0

    check-cast v11, Landroid/widget/LinearLayout;

    .line 90
    .local v11, "changelogRoot":Landroid/widget/LinearLayout;
    sget v1, Lcom/mady/mmusic/R$id;->ivChangelogIcon:I

    .line 91
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Landroid/widget/ImageView;

    .line 92
    .local v12, "ivChangelogIcon":Landroid/widget/ImageView;
    if-eqz v12, :cond_3

    .line 96
    sget v1, Lcom/mady/mmusic/R$id;->tvChangelogBody:I

    .line 97
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Landroid/widget/TextView;

    .line 98
    .local v13, "tvChangelogBody":Landroid/widget/TextView;
    if-eqz v13, :cond_2

    .line 102
    sget v1, Lcom/mady/mmusic/R$id;->tvChangelogHeading:I

    .line 103
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Landroid/widget/TextView;

    .line 104
    .local v14, "tvChangelogHeading":Landroid/widget/TextView;
    if-eqz v14, :cond_1

    .line 108
    sget v1, Lcom/mady/mmusic/R$id;->tvChangelogVersion:I

    .line 109
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Landroid/widget/TextView;

    .line 110
    .local v15, "tvChangelogVersion":Landroid/widget/TextView;
    if-eqz v15, :cond_0

    .line 114
    new-instance v16, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;

    move-object v4, v0

    check-cast v4, Landroid/widget/LinearLayout;

    move-object/from16 v3, v16

    move-object v5, v2

    move-object v6, v11

    move-object v7, v12

    move-object v8, v13

    move-object v9, v14

    move-object v10, v15

    invoke-direct/range {v3 .. v10}, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;-><init>(Landroid/widget/LinearLayout;Lcom/google/android/material/button/MaterialButton;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v16

    .line 111
    :cond_0
    goto :goto_0

    .line 105
    .end local v15    # "tvChangelogVersion":Landroid/widget/TextView;
    :cond_1
    goto :goto_0

    .line 99
    .end local v14    # "tvChangelogHeading":Landroid/widget/TextView;
    :cond_2
    goto :goto_0

    .line 93
    .end local v13    # "tvChangelogBody":Landroid/widget/TextView;
    :cond_3
    goto :goto_0

    .line 85
    .end local v11    # "changelogRoot":Landroid/widget/LinearLayout;
    .end local v12    # "ivChangelogIcon":Landroid/widget/ImageView;
    :cond_4
    nop

    .line 117
    .end local v2    # "btnChangelogGotIt":Lcom/google/android/material/button/MaterialButton;
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v2

    .line 118
    .local v2, "missingId":Ljava/lang/String;
    new-instance v3, Ljava/lang/NullPointerException;

    const-string v4, "Missing required view with ID: "

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;

    .line 63
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;

    move-result-object v0

    return-object v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "attachToParent"    # Z

    .line 69
    sget v0, Lcom/mady/mmusic/R$layout;->bottom_sheet_changelog:I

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
    invoke-static {v0}, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;->bind(Landroid/view/View;)Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/mady/mmusic/databinding/BottomSheetChangelogBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
