.class public Lcom/mady/mmusic/SettingsActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SettingsActivity.java"


# instance fields
.field private final galleryBgPicker:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private prefs:Lcom/mady/mmusic/data/PrefsManager;

.field private tvActiveBgSummary:Landroid/widget/TextView;

.field private tvActiveThemeSummary:Landroid/widget/TextView;

.field private tvMinDurationValue:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$-oi844Vdfl0klaSqKd4wHw0GEco(Lcom/mady/mmusic/SettingsActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupPlaybackSwitches$9(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$0pFcupIvuuwuH86heWijxB5aWek(Lcom/mady/mmusic/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupAppearanceRows$4(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6tC95IOEV8sXd8IHRrjq9ZVgufQ(Lcom/mady/mmusic/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupSourceAndLicense$19(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7nJvdxs_6uRUebF8YaTJDO_iHAI(Lcom/mady/mmusic/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupLibraryOptions$13(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$A5HAQseMLfoeaSIMWZPAZMD_tYo(Lcom/mady/mmusic/SettingsActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupPlaybackSwitches$8(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$DiRhDL7O-FZGJZJqp0kNcKVqxhI(Lcom/mady/mmusic/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupDeveloperBridge$14(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ET0STFzul3AL3mFWT4UaFJ_8XCE(Lcom/mady/mmusic/SettingsActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupPlaybackSwitches$5(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$F4-gAL9uKPGM56dA9cOyOMPqO8I(Lcom/mady/mmusic/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupSourceAndLicense$18(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FK6PfRj-A8D30j15eh-hbG3QuZM(Lcom/mady/mmusic/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupLibraryOptions$12(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$U121QT8sLxf_nHpKfZG2ULPUKvU(Lcom/mady/mmusic/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupSourceAndLicense$17(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZeXvD1ia2vcwsY_INhxLoxSX020(Lcom/mady/mmusic/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupAppearanceRows$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$aFcpeBf59UWfVY-n76wJz6trxqY(Lcom/mady/mmusic/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupDeveloperBridge$15(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$amS08NOJGoql_RWU0iqFSwU-aRY(Lcom/mady/mmusic/SettingsActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupSourceAndLicense$16(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$av6ijhOyu6G4MvFao9_Ua_BfTy8(Lcom/mady/mmusic/SettingsActivity;)V
    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    return-void
.end method

.method public static synthetic $r8$lambda$bpV4LoW4BlDJ9lwZEDpDESjF3Dc(Lcom/mady/mmusic/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupPlaybackSwitches$10(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cD9-lxBDb0PGhW4RrcrDsLYFFC0(Lcom/mady/mmusic/SettingsActivity;[ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupLibraryOptions$11([ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ekiEjnXmbtoNRQep4NqlvZ6iw8k(Lcom/mady/mmusic/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$onCreate$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jWJT2SyqxX2zmVuHC_UPQObpovs(Lcom/mady/mmusic/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->refreshBackground()V

    return-void
.end method

.method public static synthetic $r8$lambda$rWNf-GBI4UyVUWdH5xRIbL-6X7c(Lcom/mady/mmusic/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupAppearanceRows$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$rp-6H2sI5AqwKYldEAZw1mlZE6E(Lcom/mady/mmusic/SettingsActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupPlaybackSwitches$6(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$uQ1d2djy_rElodGKpLS7VGOWDos(Lcom/mady/mmusic/SettingsActivity;Landroid/net/Uri;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mady/mmusic/SettingsActivity;->lambda$new$0(Landroid/net/Uri;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wNsvs_Yj-kHQ4Vdxc846_U-YIEY(Lcom/mady/mmusic/SettingsActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mady/mmusic/SettingsActivity;->lambda$setupPlaybackSwitches$7(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 25
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 30
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$GetContent;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$GetContent;-><init>()V

    new-instance v1, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    .line 31
    invoke-virtual {p0, v0, v1}, Lcom/mady/mmusic/SettingsActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->galleryBgPicker:Landroidx/activity/result/ActivityResultLauncher;

    .line 30
    return-void
.end method

.method private synthetic lambda$new$0(Landroid/net/Uri;)V
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;

    .line 32
    if-eqz p1, :cond_0

    .line 34
    :try_start_0
    invoke-virtual {p0}, Lcom/mady/mmusic/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 36
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 37
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    const-string v1, "custom_image"

    invoke-virtual {v0, v1}, Lcom/mady/mmusic/data/PrefsManager;->setBackgroundMode(Ljava/lang/String;)V

    .line 38
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mady/mmusic/data/PrefsManager;->setBackgroundImageUri(Ljava/lang/String;)V

    .line 39
    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->refreshBackground()V

    .line 40
    const-string v0, "Custom background applied!"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 42
    :cond_0
    return-void
.end method

.method private synthetic lambda$onCreate$1(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 61
    invoke-virtual {p0}, Lcom/mady/mmusic/SettingsActivity;->finish()V

    return-void
.end method

.method private synthetic lambda$setupAppearanceRows$2(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .line 138
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Themes & Theme Studio"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Background & Wallpaper"

    aput-object v2, v0, v1

    new-instance v1, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v2, Lcom/mady/mmusic/R$style;->ThemeOverlay_MMusic_RoundedDialog:I

    invoke-direct {v1, p0, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    const-string v2, "Themes & Background"

    invoke-virtual {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    new-instance v2, Lcom/mady/mmusic/SettingsActivity$ThemeBgChoiceListener;

    invoke-direct {v2, p0}, Lcom/mady/mmusic/SettingsActivity$ThemeBgChoiceListener;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v1, v0, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$setupAppearanceRows$3()V
    .locals 2

    .line 143
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->galleryBgPicker:Landroidx/activity/result/ActivityResultLauncher;

    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$setupAppearanceRows$4(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 141
    new-instance v0, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    new-instance v1, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-static {p0, v0, v1}, Lcom/mady/mmusic/ui/ThemeStudioDialog;->showBackgroundPicker(Landroid/content/Context;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$setupDeveloperBridge$14(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 220
    sget v0, Lcom/mady/mmusic/R$string;->dev_github_url:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->openExternalUrl(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$setupDeveloperBridge$15(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .line 224
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tg://resolve?domain="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/mady/mmusic/R$string;->dev_telegram_id:I

    .line 225
    invoke-virtual {p0, v3}, Lcom/mady/mmusic/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 226
    .local v0, "tg":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 229
    .end local v0    # "tg":Landroid/content/Intent;
    goto :goto_0

    .line 227
    :catch_0
    move-exception v0

    .line 228
    .local v0, "e":Ljava/lang/Exception;
    sget v1, Lcom/mady/mmusic/R$string;->dev_telegram_url:I

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mady/mmusic/SettingsActivity;->openExternalUrl(Ljava/lang/String;)V

    .line 230
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private synthetic lambda$setupLibraryOptions$11([ILandroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "values"    # [I
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "which"    # I

    .line 187
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    aget v1, p1, p3

    invoke-virtual {v0, v1}, Lcom/mady/mmusic/data/PrefsManager;->setMinDurationSec(I)V

    .line 188
    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->updateMinDurationLabel()V

    .line 189
    const-string v0, "Pull down on main screen to rescan"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 190
    return-void
.end method

.method private synthetic lambda$setupLibraryOptions$12(Landroid/view/View;)V
    .locals 5
    .param p1, "v"    # Landroid/view/View;

    .line 182
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Show All (0s)"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v3, "15 seconds"

    aput-object v3, v0, v1

    const/4 v1, 0x2

    const-string v3, "30 seconds"

    aput-object v3, v0, v1

    const/4 v1, 0x3

    const-string v3, "60 seconds"

    aput-object v3, v0, v1

    .line 183
    .local v0, "labels":[Ljava/lang/String;
    const/16 v1, 0x1e

    const/16 v3, 0x3c

    const/16 v4, 0xf

    filled-new-array {v2, v4, v1, v3}, [I

    move-result-object v1

    .line 184
    .local v1, "values":[I
    new-instance v2, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v3, Lcom/mady/mmusic/R$style;->ThemeOverlay_MMusic_RoundedDialog:I

    invoke-direct {v2, p0, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    .line 185
    const-string v3, "Minimum Track Duration"

    invoke-virtual {v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    new-instance v3, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda16;

    invoke-direct {v3, p0, v1}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda16;-><init>(Lcom/mady/mmusic/SettingsActivity;[I)V

    .line 186
    invoke-virtual {v2, v0, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    .line 191
    invoke-virtual {v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 192
    return-void
.end method

.method private synthetic lambda$setupLibraryOptions$13(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 195
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v1, Lcom/mady/mmusic/R$style;->ThemeOverlay_MMusic_RoundedDialog:I

    invoke-direct {v0, p0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    .line 196
    const-string v1, "Supported Offline Formats"

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Powered by AndroidX Media3 + FFmpeg Decoder:\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/mady/mmusic/R$string;->supported_formats_list:I

    .line 198
    invoke-virtual {p0, v2}, Lcom/mady/mmusic/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n100% offline playback with zero internet required."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 197
    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 200
    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 201
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 195
    return-void
.end method

.method private synthetic lambda$setupPlaybackSwitches$10(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 169
    invoke-static {p0}, Lcom/mady/mmusic/ui/EqualizerBottomSheet;->show(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic lambda$setupPlaybackSwitches$5(Landroid/widget/CompoundButton;Z)V
    .locals 1
    .param p1, "b"    # Landroid/widget/CompoundButton;
    .param p2, "c"    # Z

    .line 161
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0, p2}, Lcom/mady/mmusic/data/PrefsManager;->setGaplessEnabled(Z)V

    return-void
.end method

.method private synthetic lambda$setupPlaybackSwitches$6(Landroid/widget/CompoundButton;Z)V
    .locals 1
    .param p1, "b"    # Landroid/widget/CompoundButton;
    .param p2, "c"    # Z

    .line 162
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0, p2}, Lcom/mady/mmusic/data/PrefsManager;->setPauseOnUnplug(Z)V

    return-void
.end method

.method private synthetic lambda$setupPlaybackSwitches$7(Landroid/widget/CompoundButton;Z)V
    .locals 1
    .param p1, "b"    # Landroid/widget/CompoundButton;
    .param p2, "c"    # Z

    .line 163
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0, p2}, Lcom/mady/mmusic/data/PrefsManager;->setSkipSilence(Z)V

    return-void
.end method

.method private synthetic lambda$setupPlaybackSwitches$8(Landroid/widget/CompoundButton;Z)V
    .locals 1
    .param p1, "b"    # Landroid/widget/CompoundButton;
    .param p2, "c"    # Z

    .line 164
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0, p2}, Lcom/mady/mmusic/data/PrefsManager;->setShowFormatBadge(Z)V

    return-void
.end method

.method private synthetic lambda$setupPlaybackSwitches$9(Landroid/widget/CompoundButton;Z)V
    .locals 1
    .param p1, "b"    # Landroid/widget/CompoundButton;
    .param p2, "c"    # Z

    .line 165
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0, p2}, Lcom/mady/mmusic/data/PrefsManager;->setVinylArtMode(Z)V

    return-void
.end method

.method private synthetic lambda$setupSourceAndLicense$16(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 250
    sget v0, Lcom/mady/mmusic/R$string;->source_code_url:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->openExternalUrl(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$setupSourceAndLicense$17(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 242
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v1, Lcom/mady/mmusic/R$style;->ThemeOverlay_MMusic_RoundedDialog:I

    invoke-direct {v0, p0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    .line 243
    const-string v1, "Source Code & License"

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "M Music • Open Source Audio Player\nArchitect: Mady (@madh3swaran)\nGitHub: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/mady/mmusic/R$string;->dev_github_id:I

    .line 246
    invoke-virtual {p0, v2}, Lcom/mady/mmusic/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nTelegram: @"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/mady/mmusic/R$string;->dev_telegram_id:I

    .line 247
    invoke-virtual {p0, v2}, Lcom/mady/mmusic/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\nPowered by AndroidX Media3, Jellyfin FFmpeg Decoder, ARM64 Rust JNI Core, and Material 3.\n\nLicense: GNU General Public License v3.0 (GPL-3.0-or-later)\n• AndroidX Media3 (Apache-2.0)\n• Jellyfin Media3 FFmpeg Decoder (GPL-3.0)\n• Material Components for Android (Apache-2.0)\n• Glide Image Loader (BSD / Apache-2.0)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 244
    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    new-instance v1, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda15;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    .line 249
    const-string v2, "Open GitHub"

    invoke-virtual {v0, v2, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 251
    const-string v1, "Close"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 252
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 242
    return-void
.end method

.method private synthetic lambda$setupSourceAndLicense$18(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 255
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v1, Lcom/mady/mmusic/R$style;->ThemeOverlay_MMusic_RoundedDialog:I

    invoke-direct {v0, p0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    .line 256
    const-string v1, "License & Open Source Notices"

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 257
    const-string v1, "GNU General Public License v3.0 (GPL-3.0-or-later)\n\nThis program is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version.\n\nThird-Party Components:\n\u2022 AndroidX Media3 (Apache-2.0)\n\u2022 Jellyfin Media3 FFmpeg Decoder (GPL-3.0)\n\u2022 Material Components for Android (Apache-2.0)\n\u2022 Glide Image Loader (BSD / Apache-2.0)"

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 267
    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 268
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 255
    return-void
.end method

.method private synthetic lambda$setupSourceAndLicense$19(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 271
    invoke-virtual {p0}, Lcom/mady/mmusic/SettingsActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mady/mmusic/ui/ChangelogBottomSheet;->show(Landroidx/fragment/app/FragmentManager;Z)V

    return-void
.end method

.method private openExternalUrl(Ljava/lang/String;)V
    .locals 3
    .param p1, "url"    # Ljava/lang/String;

    .line 276
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 279
    goto :goto_0

    .line 277
    :catch_0
    move-exception v0

    .line 278
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No browser app found to open "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 280
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private refreshBackground()V
    .locals 3

    .line 83
    sget v0, Lcom/mady/mmusic/R$id;->settingsRootContainer:I

    .line 85
    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mady/mmusic/R$id;->ivCustomBg:I

    .line 86
    invoke-virtual {p0, v1}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    sget v2, Lcom/mady/mmusic/R$id;->bgDimOverlay:I

    .line 87
    invoke-virtual {p0, v2}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 83
    invoke-static {p0, v0, v1, v2}, Lcom/mady/mmusic/util/ThemeManager;->applyBackground(Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Landroid/view/View;)V

    .line 89
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveBgSummary:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 90
    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->updateAppearanceSummaries()V

    .line 92
    :cond_0
    return-void
.end method

.method private setupAppearanceRows()V
    .locals 4

    .line 132
    sget v0, Lcom/mady/mmusic/R$id;->rowThemeSettings:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 133
    .local v0, "rowTheme":Landroid/view/View;
    sget v1, Lcom/mady/mmusic/R$id;->rowBackgroundSettings:I

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 134
    .local v1, "rowBg":Landroid/view/View;
    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 135
    invoke-static {v1}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 137
    new-instance v2, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    new-instance v2, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/mady/mmusic/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "rowVisibleTabs"

    const-string v2, "id"

    invoke-virtual {p0}, Lcom/mady/mmusic/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    new-instance v1, Lcom/mady/mmusic/SettingsActivity$TabConfigClickListener;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/SettingsActivity$TabConfigClickListener;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    :cond_0
    invoke-virtual {p0}, Lcom/mady/mmusic/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "rowAlbumArtShape"

    const-string v2, "id"

    invoke-virtual {p0}, Lcom/mady/mmusic/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_art_shape_done

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_art_shape_done

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    new-instance v1, Lcom/mady/mmusic/SettingsActivity$ArtShapeClickListener;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/SettingsActivity$ArtShapeClickListener;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_art_shape_done
    invoke-virtual {p0}, Lcom/mady/mmusic/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "rowCheckUpdate"

    const-string v2, "id"

    invoke-virtual {p0}, Lcom/mady/mmusic/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_check_upd_done

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_check_upd_done

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    new-instance v1, Lcom/mady/mmusic/SettingsActivity$CheckUpdateClickListener;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/SettingsActivity$CheckUpdateClickListener;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_check_upd_done
    return-void
.end method

.method private setupDeveloperBridge()V
    .locals 4

    .line 212
    sget v0, Lcom/mady/mmusic/R$id;->cardDeveloper:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 213
    .local v0, "cardDev":Landroid/view/View;
    sget v1, Lcom/mady/mmusic/R$id;->btnBridgeGithub:I

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 214
    .local v1, "btnGithub":Landroid/view/View;
    sget v2, Lcom/mady/mmusic/R$id;->btnBridgeTelegram:I

    invoke-virtual {p0, v2}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 215
    .local v2, "btnTelegram":Landroid/view/View;
    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 216
    invoke-static {v1}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 217
    invoke-static {v2}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 219
    new-instance v3, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 222
    new-instance v3, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda13;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 231
    return-void
.end method

.method private setupLibraryOptions()V
    .locals 3

    .line 173
    sget v0, Lcom/mady/mmusic/R$id;->tvMinDurationValue:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->tvMinDurationValue:Landroid/widget/TextView;

    .line 174
    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->updateMinDurationLabel()V

    .line 176
    sget v0, Lcom/mady/mmusic/R$id;->rowMinDuration:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 177
    .local v0, "rowMin":Landroid/view/View;
    sget v1, Lcom/mady/mmusic/R$id;->rowSupportedFormats:I

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 178
    .local v1, "rowFormats":Landroid/view/View;
    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 179
    invoke-static {v1}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 181
    new-instance v2, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    new-instance v2, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 202
    return-void
.end method

.method private setupPlaybackSwitches()V
    .locals 7

    .line 149
    sget v0, Lcom/mady/mmusic/R$id;->swGapless:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 150
    .local v0, "swGapless":Lcom/google/android/material/materialswitch/MaterialSwitch;
    sget v1, Lcom/mady/mmusic/R$id;->swPauseUnplug:I

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 151
    .local v1, "swPauseUnplug":Lcom/google/android/material/materialswitch/MaterialSwitch;
    sget v2, Lcom/mady/mmusic/R$id;->swSkipSilence:I

    invoke-virtual {p0, v2}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 152
    .local v2, "swSkipSilence":Lcom/google/android/material/materialswitch/MaterialSwitch;
    sget v3, Lcom/mady/mmusic/R$id;->swFormatBadge:I

    invoke-virtual {p0, v3}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 153
    .local v3, "swFormatBadge":Lcom/google/android/material/materialswitch/MaterialSwitch;
    sget v4, Lcom/mady/mmusic/R$id;->swVinylArt:I

    invoke-virtual {p0, v4}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/materialswitch/MaterialSwitch;

    .line 155
    .local v4, "swVinylArt":Lcom/google/android/material/materialswitch/MaterialSwitch;
    iget-object v5, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v5}, Lcom/mady/mmusic/data/PrefsManager;->isGaplessEnabled()Z

    move-result v5

    invoke-virtual {v0, v5}, Lcom/google/android/material/materialswitch/MaterialSwitch;->setChecked(Z)V

    .line 156
    iget-object v5, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v5}, Lcom/mady/mmusic/data/PrefsManager;->isPauseOnUnplug()Z

    move-result v5

    invoke-virtual {v1, v5}, Lcom/google/android/material/materialswitch/MaterialSwitch;->setChecked(Z)V

    .line 157
    iget-object v5, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v5}, Lcom/mady/mmusic/data/PrefsManager;->isSkipSilence()Z

    move-result v5

    invoke-virtual {v2, v5}, Lcom/google/android/material/materialswitch/MaterialSwitch;->setChecked(Z)V

    .line 158
    iget-object v5, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v5}, Lcom/mady/mmusic/data/PrefsManager;->isShowFormatBadge()Z

    move-result v5

    invoke-virtual {v3, v5}, Lcom/google/android/material/materialswitch/MaterialSwitch;->setChecked(Z)V

    .line 159
    iget-object v5, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v5}, Lcom/mady/mmusic/data/PrefsManager;->isVinylArtMode()Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/google/android/material/materialswitch/MaterialSwitch;->setChecked(Z)V

    .line 161
    new-instance v5, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda17;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v0, v5}, Lcom/google/android/material/materialswitch/MaterialSwitch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 162
    new-instance v5, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda18;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda18;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v1, v5}, Lcom/google/android/material/materialswitch/MaterialSwitch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 163
    new-instance v5, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda19;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda19;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v2, v5}, Lcom/google/android/material/materialswitch/MaterialSwitch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 164
    new-instance v5, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda20;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda20;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v3, v5}, Lcom/google/android/material/materialswitch/MaterialSwitch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 165
    new-instance v5, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda21;

    invoke-direct {v5, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda21;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v4, v5}, Lcom/google/android/material/materialswitch/MaterialSwitch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 167
    sget v5, Lcom/mady/mmusic/R$id;->rowEqualizer:I

    invoke-virtual {p0, v5}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 168
    .local v5, "rowEq":Landroid/view/View;
    invoke-static {v5}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 169
    new-instance v6, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v6, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    return-void
.end method

.method private setupSourceAndLicense()V
    .locals 4

    .line 234
    sget v0, Lcom/mady/mmusic/R$id;->rowSourceCode:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 235
    .local v0, "rowSource":Landroid/view/View;
    sget v1, Lcom/mady/mmusic/R$id;->rowLicense:I

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 236
    .local v1, "rowLicense":Landroid/view/View;
    sget v2, Lcom/mady/mmusic/R$id;->rowChangelog:I

    invoke-virtual {p0, v2}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 237
    .local v2, "rowChangelog":Landroid/view/View;
    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 238
    invoke-static {v1}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 239
    invoke-static {v2}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 241
    new-instance v3, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 254
    new-instance v3, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    new-instance v3, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda14;

    invoke-direct {v3, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda14;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 272
    return-void
.end method

.method private updateAppearanceSummaries()V
    .locals 5

    .line 95
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getThemeId()Ljava/lang/String;

    move-result-object v0

    .line 96
    .local v0, "tId":Ljava/lang/String;
    iget-object v1, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-static {v1, v0}, Lcom/mady/mmusic/util/ThemeManager;->findCustomTheme(Lcom/mady/mmusic/data/PrefsManager;Ljava/lang/String;)Lcom/mady/mmusic/model/CustomTheme;

    move-result-object v1

    .line 97
    .local v1, "ct":Lcom/mady/mmusic/model/CustomTheme;
    if-eqz v1, :cond_0

    .line 98
    iget-object v2, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveThemeSummary:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Active: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/mady/mmusic/model/CustomTheme;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " (Custom)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 99
    :cond_0
    const-string v2, "cartoon"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 100
    iget-object v2, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveThemeSummary:Landroid/widget/TextView;

    const-string v3, "Active: Anime / Cartoon \u2022 Cartoon Icon"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 101
    :cond_1
    const-string v2, "light"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 102
    iget-object v2, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveThemeSummary:Landroid/widget/TextView;

    const-string v3, "Active: M Light"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 104
    :cond_2
    iget-object v2, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveThemeSummary:Landroid/widget/TextView;

    const-string v3, "Active: M Dark"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    :goto_0
    iget-object v2, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v2}, Lcom/mady/mmusic/data/PrefsManager;->getBackgroundMode()Ljava/lang/String;

    move-result-object v2

    .line 108
    .local v2, "bg":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    :cond_3
    goto :goto_1

    :sswitch_0
    const-string v3, "match_theme"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x5

    goto :goto_2

    :sswitch_1
    const-string v3, "custom_image"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x4

    goto :goto_2

    :sswitch_2
    const-string v3, "anime_cyber"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x3

    goto :goto_2

    :sswitch_3
    const-string v3, "aurora"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x0

    goto :goto_2

    :sswitch_4
    const-string v3, "sky_blue"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x2

    goto :goto_2

    :sswitch_5
    const-string v3, "soft_grey"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x1

    goto :goto_2

    :goto_1
    const/4 v3, -0x1

    :goto_2
    packed-switch v3, :pswitch_data_0

    .line 126
    iget-object v3, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveBgSummary:Landroid/widget/TextView;

    const-string v4, "Matching Active Theme"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 122
    :pswitch_0
    iget-object v3, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveBgSummary:Landroid/widget/TextView;

    const-string v4, "Separate: Custom Gallery Image"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    goto :goto_3

    .line 119
    :pswitch_1
    iget-object v3, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveBgSummary:Landroid/widget/TextView;

    const-string v4, "Separate: Anime Cyber Dark"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    goto :goto_3

    .line 116
    :pswitch_2
    iget-object v3, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveBgSummary:Landroid/widget/TextView;

    const-string v4, "Separate: Sky Blue Mist"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    goto :goto_3

    .line 113
    :pswitch_3
    iget-object v3, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveBgSummary:Landroid/widget/TextView;

    const-string v4, "Separate: Soft Grey Slate"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    goto :goto_3

    .line 110
    :pswitch_4
    iget-object v3, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveBgSummary:Landroid/widget/TextView;

    const-string v4, "Separate: Midnight Aurora"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    nop

    .line 129
    :goto_3
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7b86a62c -> :sswitch_5
        -0x65bac748 -> :sswitch_4
        -0x53d3aca0 -> :sswitch_3
        -0xc3aaf32 -> :sswitch_2
        0x2af97f0d -> :sswitch_1
        0x76828acf -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private updateMinDurationLabel()V
    .locals 4

    .line 205
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getMinDurationSec()I

    move-result v0

    .line 206
    .local v0, "sec":I
    iget-object v1, p0, Lcom/mady/mmusic/SettingsActivity;->tvMinDurationValue:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 207
    const-string v2, "Showing all audio files"

    goto :goto_0

    .line 208
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Hide tracks shorter than "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "s"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 206
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 46
    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->applyTheme(Landroid/app/Activity;)V

    .line 47
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    sget v0, Lcom/mady/mmusic/R$layout;->activity_settings:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->setContentView(I)V

    .line 50
    sget v0, Lcom/mady/mmusic/R$id;->settingsRootContainer:I

    .line 51
    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mady/mmusic/R$id;->settingsHeader:I

    .line 52
    invoke-virtual {p0, v1}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    sget v2, Lcom/mady/mmusic/R$id;->settingsScroll:I

    .line 53
    invoke-virtual {p0, v2}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 50
    invoke-static {v0, v1, v2}, Lcom/mady/mmusic/util/ThemeManager;->applySystemBarInsets(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 55
    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->refreshBackground()V

    .line 57
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mady/mmusic/SettingsActivity;->prefs:Lcom/mady/mmusic/data/PrefsManager;

    sget v0, Lcom/mady/mmusic/R$id;->tvAppVersion:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_ver_done

    sget-object v1, Lcom/mady/mmusic/BuildConfig;->VERSION_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_ver_done
    .line 59
    sget v0, Lcom/mady/mmusic/R$id;->btnSettingsBack:I

    invoke-virtual {p0, v0}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 60
    .local v0, "btnBack":Landroid/view/View;
    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 61
    new-instance v1, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mady/mmusic/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    sget v1, Lcom/mady/mmusic/R$id;->ivDevAppIcon:I

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 64
    .local v1, "ivDevIcon":Landroid/widget/ImageView;
    invoke-static {p0}, Lcom/mady/mmusic/util/ThemeManager;->isCartoonTheme(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 65
    sget v2, Lcom/mady/mmusic/R$drawable;->ic_launcher_cartoon_foreground:I

    goto :goto_0

    .line 66
    :cond_0
    sget v2, Lcom/mady/mmusic/R$drawable;->ic_launcher_foreground:I

    .line 64
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 68
    sget v2, Lcom/mady/mmusic/R$id;->tvAppVersion:I

    invoke-virtual {p0, v2}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 69
    .local v2, "tvAppVersion":Landroid/widget/TextView;
    const-string v3, "v1.0.0"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    sget v3, Lcom/mady/mmusic/R$id;->tvActiveThemeSummary:I

    invoke-virtual {p0, v3}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveThemeSummary:Landroid/widget/TextView;

    .line 72
    sget v3, Lcom/mady/mmusic/R$id;->tvActiveBgSummary:I

    invoke-virtual {p0, v3}, Lcom/mady/mmusic/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lcom/mady/mmusic/SettingsActivity;->tvActiveBgSummary:Landroid/widget/TextView;

    .line 73
    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->updateAppearanceSummaries()V

    .line 75
    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->setupAppearanceRows()V

    .line 76
    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->setupPlaybackSwitches()V

    .line 77
    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->setupLibraryOptions()V

    .line 78
    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->setupDeveloperBridge()V

    .line 79
    invoke-direct {p0}, Lcom/mady/mmusic/SettingsActivity;->setupSourceAndLicense()V

    invoke-static {p0}, Lcom/mady/mmusic/util/UpdateChecker;->checkForUpdates(Landroid/app/Activity;)V

    .line 80
    return-void
.end method
