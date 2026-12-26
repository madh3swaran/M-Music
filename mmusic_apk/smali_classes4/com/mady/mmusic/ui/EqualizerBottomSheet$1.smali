.class Lcom/mady/mmusic/ui/EqualizerBottomSheet$1;
.super Ljava/lang/Object;
.source "EqualizerBottomSheet.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mady/mmusic/ui/EqualizerBottomSheet;->show(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$prefs:Lcom/mady/mmusic/data/PrefsManager;

.field final synthetic val$tvBass:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Lcom/mady/mmusic/data/PrefsManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 38
    iput-object p1, p0, Lcom/mady/mmusic/ui/EqualizerBottomSheet$1;->val$tvBass:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mady/mmusic/ui/EqualizerBottomSheet$1;->val$prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 3
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .line 41
    if-eqz p3, :cond_0

    .line 42
    iget-object v0, p0, Lcom/mady/mmusic/ui/EqualizerBottomSheet$1;->val$tvBass:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bass Boost: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    div-int/lit8 v2, p2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    iget-object v0, p0, Lcom/mady/mmusic/ui/EqualizerBottomSheet$1;->val$prefs:Lcom/mady/mmusic/data/PrefsManager;

    invoke-virtual {v0, p2}, Lcom/mady/mmusic/data/PrefsManager;->setBassBoostStrength(I)V

    .line 44
    invoke-static {p2}, Lcom/mady/mmusic/player/AudioEffectsHelper;->setBassBoost(I)V

    .line 46
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .line 47
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .line 48
    return-void
.end method
