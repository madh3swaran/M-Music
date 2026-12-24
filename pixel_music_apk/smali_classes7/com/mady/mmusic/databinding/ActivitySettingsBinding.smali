.class public final Lcom/mady/mmusic/databinding/ActivitySettingsBinding;
.super Ljava/lang/Object;
.source "ActivitySettingsBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final bgDimOverlay:Landroid/view/View;

.field public final btnBridgeGithub:Lcom/google/android/material/button/MaterialButton;

.field public final btnBridgeTelegram:Lcom/google/android/material/button/MaterialButton;

.field public final btnSettingsBack:Landroid/widget/ImageButton;

.field public final cardDeveloper:Lcom/google/android/material/card/MaterialCardView;

.field public final ivCustomBg:Landroid/widget/ImageView;

.field public final ivDevAppIcon:Lcom/google/android/material/imageview/ShapeableImageView;

.field private final rootView:Landroid/widget/FrameLayout;

.field public final rowBackgroundSettings:Landroid/widget/LinearLayout;

.field public final rowChangelog:Landroid/widget/LinearLayout;

.field public final rowEqualizer:Landroid/widget/LinearLayout;

.field public final rowLicense:Landroid/widget/LinearLayout;

.field public final rowMinDuration:Landroid/widget/LinearLayout;

.field public final rowSourceCode:Landroid/widget/LinearLayout;

.field public final rowSupportedFormats:Landroid/widget/LinearLayout;

.field public final rowThemeSettings:Landroid/widget/LinearLayout;

.field public final settingsHeader:Landroid/widget/LinearLayout;

.field public final settingsRootContainer:Landroid/widget/FrameLayout;

.field public final settingsScroll:Landroid/widget/ScrollView;

.field public final swFormatBadge:Lcom/google/android/material/materialswitch/MaterialSwitch;

.field public final swGapless:Lcom/google/android/material/materialswitch/MaterialSwitch;

.field public final swPauseUnplug:Lcom/google/android/material/materialswitch/MaterialSwitch;

.field public final swSkipSilence:Lcom/google/android/material/materialswitch/MaterialSwitch;

.field public final swVinylArt:Lcom/google/android/material/materialswitch/MaterialSwitch;

.field public final tvActiveBgSummary:Landroid/widget/TextView;

.field public final tvActiveThemeSummary:Landroid/widget/TextView;

.field public final tvAppVersion:Landroid/widget/TextView;

.field public final tvMinDurationValue:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/FrameLayout;Landroid/view/View;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/ImageButton;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/ImageView;Lcom/google/android/material/imageview/ShapeableImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Landroid/widget/ScrollView;Lcom/google/android/material/materialswitch/MaterialSwitch;Lcom/google/android/material/materialswitch/MaterialSwitch;Lcom/google/android/material/materialswitch/MaterialSwitch;Lcom/google/android/material/materialswitch/MaterialSwitch;Lcom/google/android/material/materialswitch/MaterialSwitch;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 16
    .param p1, "rootView"    # Landroid/widget/FrameLayout;
    .param p2, "bgDimOverlay"    # Landroid/view/View;
    .param p3, "btnBridgeGithub"    # Lcom/google/android/material/button/MaterialButton;
    .param p4, "btnBridgeTelegram"    # Lcom/google/android/material/button/MaterialButton;
    .param p5, "btnSettingsBack"    # Landroid/widget/ImageButton;
    .param p6, "cardDeveloper"    # Lcom/google/android/material/card/MaterialCardView;
    .param p7, "ivCustomBg"    # Landroid/widget/ImageView;
    .param p8, "ivDevAppIcon"    # Lcom/google/android/material/imageview/ShapeableImageView;
    .param p9, "rowBackgroundSettings"    # Landroid/widget/LinearLayout;
    .param p10, "rowChangelog"    # Landroid/widget/LinearLayout;
    .param p11, "rowEqualizer"    # Landroid/widget/LinearLayout;
    .param p12, "rowLicense"    # Landroid/widget/LinearLayout;
    .param p13, "rowMinDuration"    # Landroid/widget/LinearLayout;
    .param p14, "rowSourceCode"    # Landroid/widget/LinearLayout;
    .param p15, "rowSupportedFormats"    # Landroid/widget/LinearLayout;
    .param p16, "rowThemeSettings"    # Landroid/widget/LinearLayout;
    .param p17, "settingsHeader"    # Landroid/widget/LinearLayout;
    .param p18, "settingsRootContainer"    # Landroid/widget/FrameLayout;
    .param p19, "settingsScroll"    # Landroid/widget/ScrollView;
    .param p20, "swFormatBadge"    # Lcom/google/android/material/materialswitch/MaterialSwitch;
    .param p21, "swGapless"    # Lcom/google/android/material/materialswitch/MaterialSwitch;
    .param p22, "swPauseUnplug"    # Lcom/google/android/material/materialswitch/MaterialSwitch;
    .param p23, "swSkipSilence"    # Lcom/google/android/material/materialswitch/MaterialSwitch;
    .param p24, "swVinylArt"    # Lcom/google/android/material/materialswitch/MaterialSwitch;
    .param p25, "tvActiveBgSummary"    # Landroid/widget/TextView;
    .param p26, "tvActiveThemeSummary"    # Landroid/widget/TextView;
    .param p27, "tvAppVersion"    # Landroid/widget/TextView;
    .param p28, "tvMinDurationValue"    # Landroid/widget/TextView;

    .line 124
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 125
    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->rootView:Landroid/widget/FrameLayout;

    .line 126
    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->bgDimOverlay:Landroid/view/View;

    .line 127
    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->btnBridgeGithub:Lcom/google/android/material/button/MaterialButton;

    .line 128
    move-object/from16 v4, p4

    iput-object v4, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->btnBridgeTelegram:Lcom/google/android/material/button/MaterialButton;

    .line 129
    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->btnSettingsBack:Landroid/widget/ImageButton;

    .line 130
    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->cardDeveloper:Lcom/google/android/material/card/MaterialCardView;

    .line 131
    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->ivCustomBg:Landroid/widget/ImageView;

    .line 132
    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->ivDevAppIcon:Lcom/google/android/material/imageview/ShapeableImageView;

    .line 133
    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->rowBackgroundSettings:Landroid/widget/LinearLayout;

    .line 134
    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->rowChangelog:Landroid/widget/LinearLayout;

    .line 135
    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->rowEqualizer:Landroid/widget/LinearLayout;

    .line 136
    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->rowLicense:Landroid/widget/LinearLayout;

    .line 137
    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->rowMinDuration:Landroid/widget/LinearLayout;

    .line 138
    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->rowSourceCode:Landroid/widget/LinearLayout;

    .line 139
    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->rowSupportedFormats:Landroid/widget/LinearLayout;

    .line 140
    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->rowThemeSettings:Landroid/widget/LinearLayout;

    .line 141
    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->settingsHeader:Landroid/widget/LinearLayout;

    .line 142
    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->settingsRootContainer:Landroid/widget/FrameLayout;

    .line 143
    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->settingsScroll:Landroid/widget/ScrollView;

    .line 144
    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->swFormatBadge:Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 145
    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->swGapless:Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 146
    move-object/from16 v1, p22

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->swPauseUnplug:Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 147
    move-object/from16 v1, p23

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->swSkipSilence:Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 148
    move-object/from16 v1, p24

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->swVinylArt:Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 149
    move-object/from16 v1, p25

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->tvActiveBgSummary:Landroid/widget/TextView;

    .line 150
    move-object/from16 v1, p26

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->tvActiveThemeSummary:Landroid/widget/TextView;

    .line 151
    move-object/from16 v1, p27

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->tvAppVersion:Landroid/widget/TextView;

    .line 152
    move-object/from16 v1, p28

    iput-object v1, v0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->tvMinDurationValue:Landroid/widget/TextView;

    .line 153
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/mady/mmusic/databinding/ActivitySettingsBinding;
    .locals 59
    .param p0, "rootView"    # Landroid/view/View;

    .line 182
    move-object/from16 v0, p0

    sget v1, Lcom/mady/mmusic/R$id;->bgDimOverlay:I

    .line 183
    .local v1, "id":I
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v31

    .line 184
    .local v31, "bgDimOverlay":Landroid/view/View;
    if-eqz v31, :cond_19

    .line 188
    sget v1, Lcom/mady/mmusic/R$id;->btnBridgeGithub:I

    .line 189
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v32, v2

    check-cast v32, Lcom/google/android/material/button/MaterialButton;

    .line 190
    .local v32, "btnBridgeGithub":Lcom/google/android/material/button/MaterialButton;
    if-eqz v32, :cond_18

    .line 194
    sget v1, Lcom/mady/mmusic/R$id;->btnBridgeTelegram:I

    .line 195
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v33, v2

    check-cast v33, Lcom/google/android/material/button/MaterialButton;

    .line 196
    .local v33, "btnBridgeTelegram":Lcom/google/android/material/button/MaterialButton;
    if-eqz v33, :cond_17

    .line 200
    sget v1, Lcom/mady/mmusic/R$id;->btnSettingsBack:I

    .line 201
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v34, v2

    check-cast v34, Landroid/widget/ImageButton;

    .line 202
    .local v34, "btnSettingsBack":Landroid/widget/ImageButton;
    if-eqz v34, :cond_16

    .line 206
    sget v1, Lcom/mady/mmusic/R$id;->cardDeveloper:I

    .line 207
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v35, v2

    check-cast v35, Lcom/google/android/material/card/MaterialCardView;

    .line 208
    .local v35, "cardDeveloper":Lcom/google/android/material/card/MaterialCardView;
    if-eqz v35, :cond_15

    .line 212
    sget v1, Lcom/mady/mmusic/R$id;->ivCustomBg:I

    .line 213
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v36, v2

    check-cast v36, Landroid/widget/ImageView;

    .line 214
    .local v36, "ivCustomBg":Landroid/widget/ImageView;
    if-eqz v36, :cond_14

    .line 218
    sget v1, Lcom/mady/mmusic/R$id;->ivDevAppIcon:I

    .line 219
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v37, v2

    check-cast v37, Lcom/google/android/material/imageview/ShapeableImageView;

    .line 220
    .local v37, "ivDevAppIcon":Lcom/google/android/material/imageview/ShapeableImageView;
    if-eqz v37, :cond_13

    .line 224
    sget v1, Lcom/mady/mmusic/R$id;->rowBackgroundSettings:I

    .line 225
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v38, v2

    check-cast v38, Landroid/widget/LinearLayout;

    .line 226
    .local v38, "rowBackgroundSettings":Landroid/widget/LinearLayout;
    if-eqz v38, :cond_12

    .line 230
    sget v1, Lcom/mady/mmusic/R$id;->rowChangelog:I

    .line 231
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v39, v2

    check-cast v39, Landroid/widget/LinearLayout;

    .line 232
    .local v39, "rowChangelog":Landroid/widget/LinearLayout;
    if-eqz v39, :cond_11

    .line 236
    sget v1, Lcom/mady/mmusic/R$id;->rowEqualizer:I

    .line 237
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v40, v2

    check-cast v40, Landroid/widget/LinearLayout;

    .line 238
    .local v40, "rowEqualizer":Landroid/widget/LinearLayout;
    if-eqz v40, :cond_10

    .line 242
    sget v1, Lcom/mady/mmusic/R$id;->rowLicense:I

    .line 243
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v41, v2

    check-cast v41, Landroid/widget/LinearLayout;

    .line 244
    .local v41, "rowLicense":Landroid/widget/LinearLayout;
    if-eqz v41, :cond_f

    .line 248
    sget v1, Lcom/mady/mmusic/R$id;->rowMinDuration:I

    .line 249
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v42, v2

    check-cast v42, Landroid/widget/LinearLayout;

    .line 250
    .local v42, "rowMinDuration":Landroid/widget/LinearLayout;
    if-eqz v42, :cond_e

    .line 254
    sget v1, Lcom/mady/mmusic/R$id;->rowSourceCode:I

    .line 255
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v43, v2

    check-cast v43, Landroid/widget/LinearLayout;

    .line 256
    .local v43, "rowSourceCode":Landroid/widget/LinearLayout;
    if-eqz v43, :cond_d

    .line 260
    sget v1, Lcom/mady/mmusic/R$id;->rowSupportedFormats:I

    .line 261
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v44, v2

    check-cast v44, Landroid/widget/LinearLayout;

    .line 262
    .local v44, "rowSupportedFormats":Landroid/widget/LinearLayout;
    if-eqz v44, :cond_c

    .line 266
    sget v1, Lcom/mady/mmusic/R$id;->rowThemeSettings:I

    .line 267
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v45, v2

    check-cast v45, Landroid/widget/LinearLayout;

    .line 268
    .local v45, "rowThemeSettings":Landroid/widget/LinearLayout;
    if-eqz v45, :cond_b

    .line 272
    sget v1, Lcom/mady/mmusic/R$id;->settingsHeader:I

    .line 273
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v46, v2

    check-cast v46, Landroid/widget/LinearLayout;

    .line 274
    .local v46, "settingsHeader":Landroid/widget/LinearLayout;
    if-eqz v46, :cond_a

    .line 278
    move-object/from16 v47, v0

    check-cast v47, Landroid/widget/FrameLayout;

    .line 280
    .local v47, "settingsRootContainer":Landroid/widget/FrameLayout;
    sget v1, Lcom/mady/mmusic/R$id;->settingsScroll:I

    .line 281
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v48, v2

    check-cast v48, Landroid/widget/ScrollView;

    .line 282
    .local v48, "settingsScroll":Landroid/widget/ScrollView;
    if-eqz v48, :cond_9

    .line 286
    sget v1, Lcom/mady/mmusic/R$id;->swFormatBadge:I

    .line 287
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v49, v2

    check-cast v49, Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 288
    .local v49, "swFormatBadge":Lcom/google/android/material/materialswitch/MaterialSwitch;
    if-eqz v49, :cond_8

    .line 292
    sget v1, Lcom/mady/mmusic/R$id;->swGapless:I

    .line 293
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v50, v2

    check-cast v50, Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 294
    .local v50, "swGapless":Lcom/google/android/material/materialswitch/MaterialSwitch;
    if-eqz v50, :cond_7

    .line 298
    sget v1, Lcom/mady/mmusic/R$id;->swPauseUnplug:I

    .line 299
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v51, v2

    check-cast v51, Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 300
    .local v51, "swPauseUnplug":Lcom/google/android/material/materialswitch/MaterialSwitch;
    if-eqz v51, :cond_6

    .line 304
    sget v1, Lcom/mady/mmusic/R$id;->swSkipSilence:I

    .line 305
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v52, v2

    check-cast v52, Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 306
    .local v52, "swSkipSilence":Lcom/google/android/material/materialswitch/MaterialSwitch;
    if-eqz v52, :cond_5

    .line 310
    sget v1, Lcom/mady/mmusic/R$id;->swVinylArt:I

    .line 311
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v53, v2

    check-cast v53, Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 312
    .local v53, "swVinylArt":Lcom/google/android/material/materialswitch/MaterialSwitch;
    if-eqz v53, :cond_4

    .line 316
    sget v1, Lcom/mady/mmusic/R$id;->tvActiveBgSummary:I

    .line 317
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v54, v2

    check-cast v54, Landroid/widget/TextView;

    .line 318
    .local v54, "tvActiveBgSummary":Landroid/widget/TextView;
    if-eqz v54, :cond_3

    .line 322
    sget v1, Lcom/mady/mmusic/R$id;->tvActiveThemeSummary:I

    .line 323
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v55, v2

    check-cast v55, Landroid/widget/TextView;

    .line 324
    .local v55, "tvActiveThemeSummary":Landroid/widget/TextView;
    if-eqz v55, :cond_2

    .line 328
    sget v1, Lcom/mady/mmusic/R$id;->tvAppVersion:I

    .line 329
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v56, v2

    check-cast v56, Landroid/widget/TextView;

    .line 330
    .local v56, "tvAppVersion":Landroid/widget/TextView;
    if-eqz v56, :cond_1

    .line 334
    sget v1, Lcom/mady/mmusic/R$id;->tvMinDurationValue:I

    .line 335
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v57, v2

    check-cast v57, Landroid/widget/TextView;

    .line 336
    .local v57, "tvMinDurationValue":Landroid/widget/TextView;
    if-eqz v57, :cond_0

    .line 340
    new-instance v58, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;

    move-object/from16 v2, v58

    move-object v3, v0

    check-cast v3, Landroid/widget/FrameLayout;

    move-object/from16 v4, v31

    move-object/from16 v5, v32

    move-object/from16 v6, v33

    move-object/from16 v7, v34

    move-object/from16 v8, v35

    move-object/from16 v9, v36

    move-object/from16 v10, v37

    move-object/from16 v11, v38

    move-object/from16 v12, v39

    move-object/from16 v13, v40

    move-object/from16 v14, v41

    move-object/from16 v15, v42

    move-object/from16 v16, v43

    move-object/from16 v17, v44

    move-object/from16 v18, v45

    move-object/from16 v19, v46

    move-object/from16 v20, v47

    move-object/from16 v21, v48

    move-object/from16 v22, v49

    move-object/from16 v23, v50

    move-object/from16 v24, v51

    move-object/from16 v25, v52

    move-object/from16 v26, v53

    move-object/from16 v27, v54

    move-object/from16 v28, v55

    move-object/from16 v29, v56

    move-object/from16 v30, v57

    invoke-direct/range {v2 .. v30}, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/ImageButton;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/ImageView;Lcom/google/android/material/imageview/ShapeableImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Landroid/widget/ScrollView;Lcom/google/android/material/materialswitch/MaterialSwitch;Lcom/google/android/material/materialswitch/MaterialSwitch;Lcom/google/android/material/materialswitch/MaterialSwitch;Lcom/google/android/material/materialswitch/MaterialSwitch;Lcom/google/android/material/materialswitch/MaterialSwitch;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v58

    .line 337
    :cond_0
    goto :goto_0

    .line 331
    .end local v57    # "tvMinDurationValue":Landroid/widget/TextView;
    :cond_1
    goto :goto_0

    .line 325
    .end local v56    # "tvAppVersion":Landroid/widget/TextView;
    :cond_2
    goto :goto_0

    .line 319
    .end local v55    # "tvActiveThemeSummary":Landroid/widget/TextView;
    :cond_3
    goto :goto_0

    .line 313
    .end local v54    # "tvActiveBgSummary":Landroid/widget/TextView;
    :cond_4
    goto :goto_0

    .line 307
    .end local v53    # "swVinylArt":Lcom/google/android/material/materialswitch/MaterialSwitch;
    :cond_5
    goto :goto_0

    .line 301
    .end local v52    # "swSkipSilence":Lcom/google/android/material/materialswitch/MaterialSwitch;
    :cond_6
    goto :goto_0

    .line 295
    .end local v51    # "swPauseUnplug":Lcom/google/android/material/materialswitch/MaterialSwitch;
    :cond_7
    goto :goto_0

    .line 289
    .end local v50    # "swGapless":Lcom/google/android/material/materialswitch/MaterialSwitch;
    :cond_8
    goto :goto_0

    .line 283
    .end local v49    # "swFormatBadge":Lcom/google/android/material/materialswitch/MaterialSwitch;
    :cond_9
    goto :goto_0

    .line 275
    .end local v47    # "settingsRootContainer":Landroid/widget/FrameLayout;
    .end local v48    # "settingsScroll":Landroid/widget/ScrollView;
    :cond_a
    goto :goto_0

    .line 269
    .end local v46    # "settingsHeader":Landroid/widget/LinearLayout;
    :cond_b
    goto :goto_0

    .line 263
    .end local v45    # "rowThemeSettings":Landroid/widget/LinearLayout;
    :cond_c
    goto :goto_0

    .line 257
    .end local v44    # "rowSupportedFormats":Landroid/widget/LinearLayout;
    :cond_d
    goto :goto_0

    .line 251
    .end local v43    # "rowSourceCode":Landroid/widget/LinearLayout;
    :cond_e
    goto :goto_0

    .line 245
    .end local v42    # "rowMinDuration":Landroid/widget/LinearLayout;
    :cond_f
    goto :goto_0

    .line 239
    .end local v41    # "rowLicense":Landroid/widget/LinearLayout;
    :cond_10
    goto :goto_0

    .line 233
    .end local v40    # "rowEqualizer":Landroid/widget/LinearLayout;
    :cond_11
    goto :goto_0

    .line 227
    .end local v39    # "rowChangelog":Landroid/widget/LinearLayout;
    :cond_12
    goto :goto_0

    .line 221
    .end local v38    # "rowBackgroundSettings":Landroid/widget/LinearLayout;
    :cond_13
    goto :goto_0

    .line 215
    .end local v37    # "ivDevAppIcon":Lcom/google/android/material/imageview/ShapeableImageView;
    :cond_14
    goto :goto_0

    .line 209
    .end local v36    # "ivCustomBg":Landroid/widget/ImageView;
    :cond_15
    goto :goto_0

    .line 203
    .end local v35    # "cardDeveloper":Lcom/google/android/material/card/MaterialCardView;
    :cond_16
    goto :goto_0

    .line 197
    .end local v34    # "btnSettingsBack":Landroid/widget/ImageButton;
    :cond_17
    goto :goto_0

    .line 191
    .end local v33    # "btnBridgeTelegram":Lcom/google/android/material/button/MaterialButton;
    :cond_18
    goto :goto_0

    .line 185
    .end local v32    # "btnBridgeGithub":Lcom/google/android/material/button/MaterialButton;
    :cond_19
    nop

    .line 348
    .end local v31    # "bgDimOverlay":Landroid/view/View;
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v2

    .line 349
    .local v2, "missingId":Ljava/lang/String;
    new-instance v3, Ljava/lang/NullPointerException;

    const-string v4, "Missing required view with ID: "

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/mady/mmusic/databinding/ActivitySettingsBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;

    .line 163
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/mady/mmusic/databinding/ActivitySettingsBinding;

    move-result-object v0

    return-object v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/mady/mmusic/databinding/ActivitySettingsBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "attachToParent"    # Z

    .line 169
    sget v0, Lcom/mady/mmusic/R$layout;->activity_settings:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 170
    .local v0, "root":Landroid/view/View;
    if-eqz p2, :cond_0

    .line 171
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 173
    :cond_0
    invoke-static {v0}, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->bind(Landroid/view/View;)Lcom/mady/mmusic/databinding/ActivitySettingsBinding;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 26
    invoke-virtual {p0}, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/FrameLayout;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/mady/mmusic/databinding/ActivitySettingsBinding;->rootView:Landroid/widget/FrameLayout;

    return-object v0
.end method
