.class public Lcom/mady/mmusic/ui/EqualizerBottomSheet;
.super Ljava/lang/Object;
.source "EqualizerBottomSheet.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$show$0(Lcom/mady/mmusic/data/PrefsManager;Landroid/widget/TextView;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p0, "prefs"    # Lcom/mady/mmusic/data/PrefsManager;
    .param p1, "tvPreset"    # Landroid/widget/TextView;
    .param p2, "dialog"    # Landroid/content/DialogInterface;
    .param p3, "which"    # I

    .line 55
    invoke-virtual {p0, p3}, Lcom/mady/mmusic/data/PrefsManager;->setEqPresetIndex(I)V

    .line 56
    invoke-static {p3}, Lcom/mady/mmusic/player/AudioEffectsHelper;->applyPreset(I)V

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Active Preset: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/mady/mmusic/player/AudioEffectsHelper;->PRESETS:[Ljava/lang/String;

    aget-object v1, v1, p3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .locals 10
    .param p0, "context"    # Landroid/content/Context;

    .line 16
    new-instance v0, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v0, p0}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    .line 17
    .local v0, "prefs":Lcom/mady/mmusic/data/PrefsManager;
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getEqPresetIndex()I

    move-result v1

    .line 19
    .local v1, "currentPreset":I
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 20
    .local v2, "layout":Landroid/widget/LinearLayout;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 21
    const/16 v4, 0x20

    const/16 v5, 0x14

    const/16 v6, 0x38

    invoke-virtual {v2, v6, v4, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 23
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 24
    .local v4, "tvPreset":Landroid/widget/TextView;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Active Preset: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/mady/mmusic/player/AudioEffectsHelper;->PRESETS:[Ljava/lang/String;

    sget-object v7, Lcom/mady/mmusic/player/AudioEffectsHelper;->PRESETS:[Ljava/lang/String;

    array-length v7, v7

    sub-int/2addr v7, v3

    .line 25
    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v7, 0x0

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget-object v3, v6, v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 24
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 26
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 27
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 29
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 30
    .local v3, "tvBass":Landroid/widget/TextView;
    invoke-virtual {v0}, Lcom/mady/mmusic/data/PrefsManager;->getBassBoostStrength()I

    move-result v5

    .line 31
    .local v5, "bass":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Bass Boost: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    div-int/lit8 v8, v5, 0xa

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "%"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 32
    const/16 v6, 0x1c

    const/16 v8, 0x8

    invoke-virtual {v3, v7, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 33
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 35
    new-instance v6, Landroid/widget/SeekBar;

    invoke-direct {v6, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 36
    .local v6, "bassSeek":Landroid/widget/SeekBar;
    const/16 v7, 0x3e8

    invoke-virtual {v6, v7}, Landroid/widget/SeekBar;->setMax(I)V

    .line 37
    invoke-virtual {v6, v5}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 38
    new-instance v7, Lcom/mady/mmusic/ui/EqualizerBottomSheet$1;

    invoke-direct {v7, v3, v0}, Lcom/mady/mmusic/ui/EqualizerBottomSheet$1;-><init>(Landroid/widget/TextView;Lcom/mady/mmusic/data/PrefsManager;)V

    invoke-virtual {v6, v7}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 50
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 52
    new-instance v7, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    sget v8, Lcom/mady/mmusic/R$style;->ThemeOverlay_PixelMusic_RoundedDialog:I

    invoke-direct {v7, p0, v8}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;I)V

    .line 53
    const-string v8, "Equalizer & Bass Boost"

    invoke-virtual {v7, v8}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v7

    sget-object v8, Lcom/mady/mmusic/player/AudioEffectsHelper;->PRESETS:[Ljava/lang/String;

    new-instance v9, Lcom/mady/mmusic/ui/EqualizerBottomSheet$$ExternalSyntheticLambda0;

    invoke-direct {v9, v0, v4}, Lcom/mady/mmusic/ui/EqualizerBottomSheet$$ExternalSyntheticLambda0;-><init>(Lcom/mady/mmusic/data/PrefsManager;Landroid/widget/TextView;)V

    .line 54
    invoke-virtual {v7, v8, v1, v9}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v7

    .line 59
    invoke-virtual {v7, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setView(Landroid/view/View;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v7

    .line 60
    const-string v8, "Done"

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v9}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v7

    .line 61
    invoke-virtual {v7}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 62
    return-void
.end method
