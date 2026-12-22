.class public Lcom/mady/mmusic/ui/ThemeStudioDialog;
.super Ljava/lang/Object;
.source "ThemeStudioDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$showBackgroundPicker$5([Ljava/lang/String;Ljava/lang/Runnable;Lcom/mady/mmusic/data/PrefsManager;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p0, "modes"    # [Ljava/lang/String;
    .param p1, "onPickGalleryImage"    # Ljava/lang/Runnable;
    .param p2, "prefs"    # Lcom/mady/mmusic/data/PrefsManager;
    .param p3, "onBgChanged"    # Ljava/lang/Runnable;
    .param p4, "dialog"    # Landroid/content/DialogInterface;
    .param p5, "which"    # I

    .line 192
    aget-object v0, p0, p5

    .line 193
    .local v0, "mode":Ljava/lang/String;
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    .line 194
    const-string v1, "custom_image"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 195
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 197
    :cond_0
    invoke-virtual {p2, v0}, Lcom/mady/mmusic/data/PrefsManager;->setBackgroundMode(Ljava/lang/String;)V

    .line 198
    if-eqz p3, :cond_1

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 200
    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$showCreateThemeDialog$3(Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/RadioGroup;[ILandroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;Landroid/content/DialogInterface;I)V
    .locals 16
    .param p0, "etName"    # Landroid/widget/EditText;
    .param p1, "rgBase"    # Landroid/widget/RadioGroup;
    .param p2, "rgAccent"    # Landroid/widget/RadioGroup;
    .param p3, "accentColors"    # [I
    .param p4, "activity"    # Landroid/app/Activity;
    .param p5, "callback"    # Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;
    .param p6, "d"    # Landroid/content/DialogInterface;
    .param p7, "w"    # I

    .line 124
    move-object/from16 v0, p3

    move-object/from16 v1, p4

    invoke-virtual/range {p0 .. p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 125
    .local v2, "name":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v2, "My Theme"

    .line 127
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v10

    .line 128
    .local v10, "baseId":I
    const/4 v3, 0x2

    const/4 v4, 0x3

    if-ne v10, v4, :cond_1

    const v5, -0x90706

    :goto_0
    move v6, v5

    goto :goto_1

    :cond_1
    if-ne v10, v3, :cond_2

    const v5, -0xe1ddd5

    goto :goto_0

    :cond_2
    const v5, -0xf2eee9

    goto :goto_0

    .line 129
    .local v6, "bgColor":I
    :goto_1
    if-ne v10, v4, :cond_3

    const/4 v3, -0x1

    :goto_2
    move v7, v3

    goto :goto_3

    :cond_3
    if-ne v10, v3, :cond_4

    const v3, -0xd7d1c6

    goto :goto_2

    :cond_4
    const v3, -0xe9e4de

    goto :goto_2

    .line 130
    .local v7, "surfaceColor":I
    :goto_3
    const/4 v3, 0x1

    const/4 v11, 0x0

    if-ne v10, v4, :cond_5

    move v9, v3

    goto :goto_4

    :cond_5
    move v9, v11

    .line 132
    .local v9, "isLight":Z
    :goto_4
    invoke-virtual/range {p2 .. p2}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v4

    add-int/lit8 v4, v4, -0x64

    invoke-static {v11, v4}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 133
    .local v12, "accIdx":I
    array-length v4, v0

    sub-int/2addr v4, v3

    invoke-static {v12, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    aget v13, v0, v3

    .line 135
    .local v13, "accentColor":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "custom_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 136
    .local v14, "id":Ljava/lang/String;
    new-instance v15, Lcom/mady/mmusic/model/CustomTheme;

    move-object v3, v15

    move-object v4, v14

    move-object v5, v2

    move v8, v13

    invoke-direct/range {v3 .. v9}, Lcom/mady/mmusic/model/CustomTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIZ)V

    .line 137
    .local v3, "ct":Lcom/mady/mmusic/model/CustomTheme;
    new-instance v4, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v4, v1}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    .line 138
    .local v4, "prefs":Lcom/mady/mmusic/data/PrefsManager;
    invoke-virtual {v4, v3}, Lcom/mady/mmusic/data/PrefsManager;->saveCustomTheme(Lcom/mady/mmusic/model/CustomTheme;)V

    .line 139
    invoke-virtual {v4, v14}, Lcom/mady/mmusic/data/PrefsManager;->setThemeId(Ljava/lang/String;)V

    .line 140
    invoke-static {v1, v14}, Lcom/mady/mmusic/util/ThemeManager;->applyLauncherIconForTheme(Landroid/content/Context;Ljava/lang/String;)V

    .line 141
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Custom theme \""

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "\" applied!"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    .line 142
    if-eqz p5, :cond_6

    invoke-interface/range {p5 .. p5}, Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;->onApplied()V

    .line 143
    :cond_6
    return-void
.end method

.method static synthetic lambda$showDeleteCustomDialog$4(Landroid/app/Activity;Ljava/util/List;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "customThemes"    # Ljava/util/List;
    .param p2, "callback"    # Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;
    .param p3, "d"    # Landroid/content/DialogInterface;
    .param p4, "which"    # I

    .line 156
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mady/mmusic/model/CustomTheme;

    iget-object v1, v1, Lcom/mady/mmusic/model/CustomTheme;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mady/mmusic/data/PrefsManager;->deleteCustomTheme(Ljava/lang/String;)V

    .line 157
    const-string v0, "Theme deleted"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 158
    if-eqz p2, :cond_0

    invoke-interface {p2}, Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;->onApplied()V

    .line 159
    :cond_0
    return-void
.end method

.method static synthetic lambda$showThemeSelector$0(Ljava/util/List;Lcom/mady/mmusic/data/PrefsManager;Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p0, "ids"    # Ljava/util/List;
    .param p1, "prefs"    # Lcom/mady/mmusic/data/PrefsManager;
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "callback"    # Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;
    .param p4, "dialog"    # Landroid/content/DialogInterface;
    .param p5, "which"    # I

    .line 60
    invoke-interface {p0, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 61
    .local v0, "selected":Ljava/lang/String;
    invoke-virtual {p1, v0}, Lcom/mady/mmusic/data/PrefsManager;->setThemeId(Ljava/lang/String;)V

    .line 62
    invoke-static {p2, v0}, Lcom/mady/mmusic/util/ThemeManager;->applyLauncherIconForTheme(Landroid/content/Context;Ljava/lang/String;)V

    .line 63
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    .line 64
    if-eqz p3, :cond_0

    invoke-interface {p3}, Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;->onApplied()V

    .line 65
    :cond_0
    return-void
.end method

.method static synthetic lambda$showThemeSelector$1(Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "callback"    # Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 66
    invoke-static {p0, p1}, Lcom/mady/mmusic/ui/ThemeStudioDialog;->showCreateThemeDialog(Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V

    return-void
.end method

.method static synthetic lambda$showThemeSelector$2(Landroid/app/Activity;Ljava/util/List;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "customThemes"    # Ljava/util/List;
    .param p2, "callback"    # Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;
    .param p3, "d"    # Landroid/content/DialogInterface;
    .param p4, "w"    # I

    .line 68
    invoke-static {p0, p1, p2}, Lcom/mady/mmusic/ui/ThemeStudioDialog;->showDeleteCustomDialog(Landroid/app/Activity;Ljava/util/List;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V

    return-void
.end method

.method public static showBackgroundPicker(Landroid/content/Context;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "onPickGalleryImage"    # Ljava/lang/Runnable;
    .param p2, "onBgChanged"    # Ljava/lang/Runnable;

    .line 165
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    .line 166
    .local v0, "prefs":Lcom/mady/mmusic/data/PrefsManager;
    const/4 v1, 0x6

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "Match Active Theme (Default)"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "Midnight Aurora Gradient"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "Soft Grey Slate Gradient"

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const-string v3, "Sky Blue Mist Gradient"

    const/4 v7, 0x3

    aput-object v3, v2, v7

    const-string v3, "Anime Cyber Dark Gradient"

    const/4 v8, 0x4

    aput-object v3, v2, v8

    const-string v3, "Pick Custom Image from Gallery..."

    const/4 v9, 0x5

    aput-object v3, v2, v9

    .line 174
    .local v2, "labels":[Ljava/lang/String;
    new-array v1, v1, [Ljava/lang/String;

    const-string v3, "match_theme"

    aput-object v3, v1, v4

    const-string v3, "aurora"

    aput-object v3, v1, v5

    const-string v3, "soft_grey"

    aput-object v3, v1, v6

    const-string v3, "sky_blue"

    aput-object v3, v1, v7

    const-string v3, "anime_cyber"

    aput-object v3, v1, v8

    const-string v3, "custom_image"

    aput-object v3, v1, v9

    .line 183
    .local v1, "modes":[Ljava/lang/String;
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getBackgroundMode()Ljava/lang/String;

    move-result-object v3

    .line 184
    .local v3, "cur":Ljava/lang/String;
    const/4 v4, 0x0

    .line 185
    .local v4, "checked":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    array-length v6, v1

    if-ge v5, v6, :cond_1

    .line 186
    aget-object v6, v1, v5

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v4, v5

    .line 185
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 189
    .end local v5    # "i":I
    :cond_1
    new-instance v5, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v6, Lcom/mady/mmusic/R$style;->ThemeOverlay_PixelMusic_RoundedDialog:I

    invoke-direct {v5, p0, v6}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    .line 190
    const-string v6, "App Background"

    invoke-virtual {v5, v6}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v5

    new-instance v6, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda0;

    invoke-direct {v6, v1, p1, v0, p2}, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda0;-><init>([Ljava/lang/String;Ljava/lang/Runnable;Lcom/mady/mmusic/data/PrefsManager;Ljava/lang/Runnable;)V

    .line 191
    invoke-virtual {v5, v2, v4, v6}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v5

    .line 201
    const-string v6, "Cancel"

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v5

    .line 202
    invoke-virtual {v5}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 203
    return-void
.end method

.method private static showCreateThemeDialog(Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V
    .locals 19
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "callback"    # Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;

    .line 74
    move-object/from16 v7, p0

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v8, v0

    .line 75
    .local v8, "layout":Landroid/widget/LinearLayout;
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 76
    const/16 v1, 0x1c

    const/16 v2, 0xc

    const/16 v3, 0x3c

    invoke-virtual {v8, v3, v1, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 78
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    move-object v9, v1

    .line 79
    .local v9, "etName":Landroid/widget/EditText;
    const-string v1, "Theme name (e.g. Cyber Blue)"

    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 80
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v10, v1

    .line 83
    .local v10, "tvBase":Landroid/widget/TextView;
    const-string v1, "Base Surface:"

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    const/4 v1, 0x0

    const/16 v2, 0x18

    const/4 v3, 0x6

    invoke-virtual {v10, v1, v2, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 85
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 87
    new-instance v2, Landroid/widget/RadioGroup;

    invoke-direct {v2, v7}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    move-object v11, v2

    .line 88
    .local v11, "rgBase":Landroid/widget/RadioGroup;
    new-instance v2, Landroid/widget/RadioButton;

    invoke-direct {v2, v7}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    move-object v12, v2

    .line 89
    .local v12, "rbDark":Landroid/widget/RadioButton;
    const-string v2, "Dark (#0D1117)"

    invoke-virtual {v12, v2}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 90
    invoke-virtual {v12, v0}, Landroid/widget/RadioButton;->setId(I)V

    .line 91
    new-instance v2, Landroid/widget/RadioButton;

    invoke-direct {v2, v7}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    move-object v13, v2

    .line 92
    .local v13, "rbSoftGrey":Landroid/widget/RadioButton;
    const-string v2, "Soft Grey Dark (#1E222B)"

    invoke-virtual {v13, v2}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 93
    const/4 v2, 0x2

    invoke-virtual {v13, v2}, Landroid/widget/RadioButton;->setId(I)V

    .line 94
    new-instance v4, Landroid/widget/RadioButton;

    invoke-direct {v4, v7}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    move-object v14, v4

    .line 95
    .local v14, "rbLight":Landroid/widget/RadioButton;
    const-string v4, "Light (#F6F8FA)"

    invoke-virtual {v14, v4}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 96
    const/4 v4, 0x3

    invoke-virtual {v14, v4}, Landroid/widget/RadioButton;->setId(I)V

    .line 97
    invoke-virtual {v11, v12}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 98
    invoke-virtual {v11, v13}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 99
    invoke-virtual {v11, v14}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 100
    invoke-virtual {v11, v2}, Landroid/widget/RadioGroup;->check(I)V

    .line 101
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v15, v5

    .line 104
    .local v15, "tvAccent":Landroid/widget/TextView;
    const-string v5, "Accent Color:"

    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    const/16 v5, 0x14

    invoke-virtual {v15, v1, v5, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 106
    invoke-virtual {v8, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    new-instance v3, Landroid/widget/RadioGroup;

    invoke-direct {v3, v7}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    move-object v6, v3

    .line 109
    .local v6, "rgAccent":Landroid/widget/RadioGroup;
    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/String;

    const-string v5, "Light Blue (#7DD3FC)"

    aput-object v5, v3, v1

    const-string v1, "Mint Green (#3DDC84)"

    aput-object v1, v3, v0

    const-string v0, "Violet (#A78BFA)"

    aput-object v0, v3, v2

    const-string v0, "Amber Gold (#FBBF24)"

    aput-object v0, v3, v4

    move-object v5, v3

    .line 110
    .local v5, "accentNames":[Ljava/lang/String;
    const v0, -0x587406

    const v1, -0x440dc

    const v2, -0x822c04

    const v3, -0xc2237c

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v4

    .line 111
    .local v4, "accentColors":[I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, v5

    if-ge v0, v1, :cond_0

    .line 112
    new-instance v1, Landroid/widget/RadioButton;

    invoke-direct {v1, v7}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 113
    .local v1, "rb":Landroid/widget/RadioButton;
    aget-object v2, v5, v0

    invoke-virtual {v1, v2}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 114
    add-int/lit8 v2, v0, 0x64

    invoke-virtual {v1, v2}, Landroid/widget/RadioButton;->setId(I)V

    .line 115
    invoke-virtual {v6, v1}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 111
    .end local v1    # "rb":Landroid/widget/RadioButton;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 117
    .end local v0    # "i":I
    :cond_0
    const/16 v0, 0x64

    invoke-virtual {v6, v0}, Landroid/widget/RadioGroup;->check(I)V

    .line 118
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v1, Lcom/mady/mmusic/R$style;->ThemeOverlay_PixelMusic_RoundedDialog:I

    invoke-direct {v0, v7, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    .line 121
    const-string v1, "Create Custom Theme"

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 122
    invoke-virtual {v0, v8}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setView(Landroid/view/View;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v3

    new-instance v2, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;

    move-object v0, v2

    move-object v1, v9

    move-object v7, v2

    move-object v2, v11

    move-object/from16 v16, v8

    move-object v8, v3

    .end local v8    # "layout":Landroid/widget/LinearLayout;
    .local v16, "layout":Landroid/widget/LinearLayout;
    move-object v3, v6

    move-object/from16 v17, v5

    .end local v5    # "accentNames":[Ljava/lang/String;
    .local v17, "accentNames":[Ljava/lang/String;
    move-object/from16 v5, p0

    move-object/from16 v18, v6

    .end local v6    # "rgAccent":Landroid/widget/RadioGroup;
    .local v18, "rgAccent":Landroid/widget/RadioGroup;
    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;-><init>(Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/RadioGroup;[ILandroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V

    .line 123
    const-string v0, "Save & Apply"

    invoke-virtual {v8, v0, v7}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 144
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 145
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 146
    return-void
.end method

.method private static showDeleteCustomDialog(Landroid/app/Activity;Ljava/util/List;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V
    .locals 4
    .param p0, "activity"    # Landroid/app/Activity;
    .param p2, "callback"    # Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/CustomTheme;",
            ">;",
            "Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;",
            ")V"
        }
    .end annotation

    .line 149
    .local p1, "customThemes":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/CustomTheme;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 150
    .local v0, "names":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 151
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Delete \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mady/mmusic/model/CustomTheme;

    iget-object v3, v3, Lcom/mady/mmusic/model/CustomTheme;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 150
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 153
    .end local v1    # "i":I
    :cond_0
    new-instance v1, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v2, Lcom/mady/mmusic/R$style;->ThemeOverlay_PixelMusic_RoundedDialog:I

    invoke-direct {v1, p0, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    .line 154
    const-string v2, "Delete Custom Theme"

    invoke-virtual {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    new-instance v2, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1, p2}, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;Ljava/util/List;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V

    .line 155
    invoke-virtual {v1, v0, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    .line 160
    const-string v2, "Close"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    .line 161
    invoke-virtual {v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 162
    return-void
.end method

.method public static showThemeSelector(Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V
    .locals 10
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "callback"    # Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;

    .line 28
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    .line 29
    .local v0, "prefs":Lcom/mady/mmusic/data/PrefsManager;
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getCustomThemes()Ljava/util/List;

    move-result-object v1

    .line 31
    .local v1, "customThemes":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/CustomTheme;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 32
    .local v2, "labels":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 34
    .local v3, "ids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget v5, Lcom/mady/mmusic/R$string;->theme_pixel_dark:I

    invoke-virtual {p0, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " (Default)"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 35
    const-string v4, "dark"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget v6, Lcom/mady/mmusic/R$string;->theme_pixel_light:I

    invoke-virtual {p0, v6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    const-string v4, "light"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget v5, Lcom/mady/mmusic/R$string;->theme_anime_cartoon:I

    invoke-virtual {p0, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u2022 Light Blue/Grey/Dark + Cartoon Icon"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 41
    const-string v4, "cartoon"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mady/mmusic/model/CustomTheme;

    .line 44
    .local v5, "ct":Lcom/mady/mmusic/model/CustomTheme;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u2605 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Lcom/mady/mmusic/model/CustomTheme;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " (Custom)"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 45
    iget-object v6, v5, Lcom/mady/mmusic/model/CustomTheme;->id:Ljava/lang/String;

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 46
    .end local v5    # "ct":Lcom/mady/mmusic/model/CustomTheme;
    goto :goto_0

    .line 48
    :cond_0
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getThemeId()Ljava/lang/String;

    move-result-object v4

    .line 49
    .local v4, "activeId":Ljava/lang/String;
    const/4 v5, 0x0

    .line 50
    .local v5, "checked":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_2

    .line 51
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 52
    move v5, v6

    .line 53
    goto :goto_2

    .line 50
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 57
    .end local v6    # "i":I
    :cond_2
    :goto_2
    new-instance v6, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v7, Lcom/mady/mmusic/R$style;->ThemeOverlay_PixelMusic_RoundedDialog:I

    invoke-direct {v6, p0, v7}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    .line 58
    const-string v7, "Themes & Theme Studio"

    invoke-virtual {v6, v7}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v6

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/String;

    .line 59
    invoke-interface {v2, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/CharSequence;

    new-instance v8, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda1;

    invoke-direct {v8, v3, v0, p0, p1}, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;Lcom/mady/mmusic/data/PrefsManager;Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V

    invoke-virtual {v6, v7, v5, v8}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v6

    new-instance v7, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0, p1}, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V

    .line 66
    const-string v8, "+ Create Theme"

    invoke-virtual {v6, v8, v7}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v6

    .line 67
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_3

    move-object v7, v8

    goto :goto_3

    :cond_3
    new-instance v7, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda3;

    invoke-direct {v7, p0, v1, p1}, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Ljava/util/List;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V

    :goto_3
    const-string v9, "Manage Custom"

    invoke-virtual {v6, v9, v7}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v6

    .line 69
    const-string v7, "Close"

    invoke-virtual {v6, v7, v8}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v6

    .line 70
    invoke-virtual {v6}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 71
    return-void
.end method
