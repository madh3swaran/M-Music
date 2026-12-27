.class public Lcom/mady/mmusic/util/ThemeManager;
.super Ljava/lang/Object;
.source "ThemeManager.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyBackground(Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Landroid/view/View;)V
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "rootBg"    # Landroid/view/View;
    .param p2, "bgImage"    # Landroid/widget/ImageView;
    .param p3, "bgDimOverlay"    # Landroid/view/View;

    .line 104
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    .line 105
    .local v0, "prefs":Lcom/mady/mmusic/data/PrefsManager;
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getBackgroundMode()Ljava/lang/String;

    move-result-object v1

    .line 107
    .local v1, "bgMode":Ljava/lang/String;
    const/16 v2, 0x8

    if-eqz p2, :cond_0

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 108
    :cond_0
    if-eqz p3, :cond_1

    invoke-virtual {p3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 110
    :cond_1
    const-string v2, "custom_image"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz p2, :cond_3

    .line 111
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getBackgroundImageUri()Ljava/lang/String;

    move-result-object v2

    .line 112
    .local v2, "uriStr":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 113
    const/4 v3, 0x0

    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 114
    if-eqz p3, :cond_2

    invoke-virtual {p3, v3}, Landroid/view/View;->setVisibility(I)V

    sget v4, Lcom/mady/mmusic/R$attr;->pmBackground:I

    invoke-static {p0, v4}, Lcom/mady/mmusic/util/ThemeManager;->resolveAttrColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {p3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const-string v4, "mmusic_prefs"

    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "bg_opacity"

    const/16 v5, 0x37

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    invoke-virtual {p3, v3}, Landroid/view/View;->setAlpha(F)V

    .line 115
    :cond_2
    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v3

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bumptech/glide/RequestBuilder;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v3

    check-cast v3, Lcom/bumptech/glide/RequestBuilder;

    invoke-virtual {v3, p2}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 116
    return-void

    .line 120
    .end local v2    # "uriStr":Ljava/lang/String;
    :cond_3
    const-string v2, "aurora"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const v3, -0xf3b592

    const v4, -0xf0e8d6

    if-eqz v2, :cond_4

    .line 121
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v6, -0xe1e4b5

    filled-new-array {v4, v6, v3}, [I

    move-result-object v3

    invoke-direct {v2, v5, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 125
    return-void

    .line 126
    :cond_4
    const-string v2, "soft_grey"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 127
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, -0xd2ccc0

    const v5, -0xe7e4de

    const v6, -0xe0dbd3

    filled-new-array {v6, v4, v5}, [I

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 131
    return-void

    .line 132
    :cond_5
    const-string v2, "sky_blue"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 133
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v6, -0xe1d6c5

    filled-new-array {v3, v6, v4}, [I

    move-result-object v3

    invoke-direct {v2, v5, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 137
    return-void

    .line 138
    :cond_6
    const-string v2, "anime_cyber"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 139
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, -0xd9cebe

    const v5, -0xf0cbb4

    const v6, -0xeae7e2

    filled-new-array {v6, v4, v5}, [I

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 143
    return-void

    .line 147
    :cond_7
    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->getActiveCustomTheme(Landroid/content/Context;)Lcom/mady/mmusic/model/CustomTheme;

    move-result-object v2

    .line 148
    .local v2, "custom":Lcom/mady/mmusic/model/CustomTheme;
    if-eqz v2, :cond_8

    .line 149
    iget v3, v2, Lcom/mady/mmusic/model/CustomTheme;->bgColor:I

    invoke-virtual {p1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_0

    .line 151
    :cond_8
    sget v3, Lcom/mady/mmusic/R$attr;->pmBackground:I

    invoke-static {p0, v3}, Lcom/mady/mmusic/util/ThemeManager;->resolveAttrColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 153
    :goto_0
    return-void
.end method

.method public static applyLauncherIconForTheme(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "themeId"    # Ljava/lang/String;

    return-void

    .line 156
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 157
    .local v0, "pm":Landroid/content/pm/PackageManager;
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.mady.mmusic.LauncherDefault"

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 158
    .local v1, "defaultAlias":Landroid/content/ComponentName;
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.mady.mmusic.LauncherCartoon"

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 160
    .local v2, "cartoonAlias":Landroid/content/ComponentName;
    const-string v3, "cartoon"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 162
    .local v3, "useCartoon":Z
    nop

    .line 164
    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    move v6, v4

    goto :goto_0

    .line 165
    :cond_0
    move v6, v5

    :goto_0
    nop

    .line 162
    invoke-virtual {v0, v1, v6, v5}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    .line 169
    nop

    .line 171
    if-eqz v3, :cond_1

    move v4, v5

    goto :goto_1

    .line 172
    :cond_1
    nop

    :goto_1
    nop

    .line 169
    invoke-virtual {v0, v2, v4, v5}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    .line 175
    return-void
.end method

.method public static applySystemBarInsets(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 3
    .param p0, "rootContainer"    # Landroid/view/View;
    .param p1, "topPaddingTarget"    # Landroid/view/View;
    .param p2, "bottomPaddingTarget"    # Landroid/view/View;

    .line 71
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    .line 72
    .local v0, "origTop":I
    invoke-virtual {p2}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    .line 73
    .local v1, "origBottom":I
    new-instance v2, Lcom/mady/mmusic/util/ThemeManager$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, p2, v0, v1}, Lcom/mady/mmusic/util/ThemeManager$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;Landroid/view/View;II)V

    invoke-static {p0, v2}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    invoke-static {p0}, Landroidx/core/view/ViewCompat;->requestApplyInsets(Landroid/view/View;)V

    .line 98
    return-void
.end method

.method public static applyTheme(Landroid/app/Activity;)V
    .locals 5
    .param p0, "activity"    # Landroid/app/Activity;

    .line 29
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/core/view/WindowCompat;->setDecorFitsSystemWindows(Landroid/view/Window;Z)V

    .line 30
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    .line 31
    .local v0, "prefs":Lcom/mady/mmusic/data/PrefsManager;
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getThemeId()Ljava/lang/String;

    move-result-object v2

    .line 33
    .local v2, "themeId":Ljava/lang/String;
    invoke-static {v0, v2}, Lcom/mady/mmusic/util/ThemeManager;->findCustomTheme(Lcom/mady/mmusic/data/PrefsManager;Ljava/lang/String;)Lcom/mady/mmusic/model/CustomTheme;

    move-result-object v3

    .line 34
    .local v3, "custom":Lcom/mady/mmusic/model/CustomTheme;
    if-eqz v3, :cond_1

    .line 35
    iget-boolean v1, v3, Lcom/mady/mmusic/model/CustomTheme;->isLight:Z

    if-eqz v1, :cond_0

    sget v1, Lcom/mady/mmusic/R$style;->Theme_MMusic_Light:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/mady/mmusic/R$style;->Theme_MMusic_Dark:I

    :goto_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->setTheme(I)V

    .line 36
    return-void

    .line 39
    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    :cond_2
    goto :goto_1

    :sswitch_0
    const-string v1, "cartoon"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :sswitch_1
    const-string v4, "light"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :sswitch_2
    const-string v1, "dark"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x2

    goto :goto_2

    :goto_1
    const/4 v1, -0x1

    :goto_2
    packed-switch v1, :pswitch_data_0

    .line 48
    sget v1, Lcom/mady/mmusic/R$style;->Theme_MMusic_Dark:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setTheme(I)V

    goto :goto_3

    .line 44
    :pswitch_0
    sget v1, Lcom/mady/mmusic/R$style;->Theme_MMusic_Cartoon:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setTheme(I)V

    .line 45
    goto :goto_3

    .line 41
    :pswitch_1
    sget v1, Lcom/mady/mmusic/R$style;->Theme_MMusic_Light:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setTheme(I)V

    .line 42
    nop

    .line 51
    :goto_3
    return-void

    :sswitch_data_0
    .sparse-switch
        0x2eef76 -> :sswitch_2
        0x6233516 -> :sswitch_1
        0x210bdf6e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static findCustomTheme(Lcom/mady/mmusic/data/PrefsManager;Ljava/lang/String;)Lcom/mady/mmusic/model/CustomTheme;
    .locals 4
    .param p0, "prefs"    # Lcom/mady/mmusic/data/PrefsManager;
    .param p1, "themeId"    # Ljava/lang/String;

    .line 54
    invoke-virtual {p0}, Lcom/mady/mmusic/data/PrefsManager;->getCustomThemes()Ljava/util/List;

    move-result-object v0

    .line 55
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/CustomTheme;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mady/mmusic/model/CustomTheme;

    .line 56
    .local v2, "t":Lcom/mady/mmusic/model/CustomTheme;
    iget-object v3, v2, Lcom/mady/mmusic/model/CustomTheme;->id:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    .line 57
    .end local v2    # "t":Lcom/mady/mmusic/model/CustomTheme;
    :cond_0
    goto :goto_0

    .line 58
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getAccentColor(Landroid/content/Context;)I
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 184
    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->getActiveCustomTheme(Landroid/content/Context;)Lcom/mady/mmusic/model/CustomTheme;

    move-result-object v0

    .line 185
    .local v0, "custom":Lcom/mady/mmusic/model/CustomTheme;
    if-eqz v0, :cond_0

    iget v1, v0, Lcom/mady/mmusic/model/CustomTheme;->accentColor:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/mady/mmusic/R$attr;->pmPrimary:I

    invoke-static {p0, v1}, Lcom/mady/mmusic/util/ThemeManager;->resolveAttrColor(Landroid/content/Context;I)I

    move-result v1

    :goto_0
    return v1
.end method

.method public static getActiveCustomTheme(Landroid/content/Context;)Lcom/mady/mmusic/model/CustomTheme;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 62
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    .line 63
    .local v0, "prefs":Lcom/mady/mmusic/data/PrefsManager;
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getThemeId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mady/mmusic/util/ThemeManager;->findCustomTheme(Lcom/mady/mmusic/data/PrefsManager;Ljava/lang/String;)Lcom/mady/mmusic/model/CustomTheme;

    move-result-object v1

    return-object v1
.end method

.method public static isCartoonTheme(Landroid/content/Context;)Z
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 189
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getThemeId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cartoon"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$applySystemBarInsets$0(Landroid/view/View;Landroid/view/View;IILandroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 5
    .param p0, "topPaddingTarget"    # Landroid/view/View;
    .param p1, "bottomPaddingTarget"    # Landroid/view/View;
    .param p2, "origTop"    # I
    .param p3, "origBottom"    # I
    .param p4, "v"    # Landroid/view/View;
    .param p5, "windowInsets"    # Landroidx/core/view/WindowInsetsCompat;

    .line 74
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p5, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v0

    .line 75
    .local v0, "bars":Landroidx/core/graphics/Insets;
    if-ne p0, p1, :cond_0

    .line 76
    nop

    .line 77
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    iget v2, v0, Landroidx/core/graphics/Insets;->top:I

    add-int/2addr v2, p2

    .line 79
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    iget v4, v0, Landroidx/core/graphics/Insets;->bottom:I

    add-int/2addr v4, p3

    .line 76
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_0

    .line 83
    :cond_0
    nop

    .line 84
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    iget v2, v0, Landroidx/core/graphics/Insets;->top:I

    add-int/2addr v2, p2

    .line 86
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    .line 87
    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    .line 83
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 89
    nop

    .line 90
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    .line 91
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    .line 92
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    iget v4, v0, Landroidx/core/graphics/Insets;->bottom:I

    add-int/2addr v4, p3

    .line 89
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 96
    :goto_0
    sget-object v1, Landroidx/core/view/WindowInsetsCompat;->CONSUMED:Landroidx/core/view/WindowInsetsCompat;

    return-object v1
.end method

.method public static resolveAttrColor(Landroid/content/Context;I)I
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "attrResId"    # I

    .line 178
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 179
    .local v0, "tv":Landroid/util/TypedValue;
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 180
    iget v1, v0, Landroid/util/TypedValue;->data:I

    return v1
.end method

.method public static resolveIcon(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "cartoonResName"    # Ljava/lang/String;
    .param p2, "defaultResId"    # I

    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->isCartoonTheme(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    :cond_0
    return p2
.end method

