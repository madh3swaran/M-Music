.class Lcom/mady/mmusic/NowPlayingActivity$2;
.super Ljava/lang/Object;
.source "NowPlayingActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mady/mmusic/NowPlayingActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mady/mmusic/NowPlayingActivity;


# direct methods
.method constructor <init>(Lcom/mady/mmusic/NowPlayingActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mady/mmusic/NowPlayingActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lcom/mady/mmusic/NowPlayingActivity$2;->this$0:Lcom/mady/mmusic/NowPlayingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4
    .param p1, "sb"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .line 158
    if-eqz p3, :cond_0

    .line 159
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity$2;->this$0:Lcom/mady/mmusic/NowPlayingActivity;

    invoke-static {v0}, Lcom/mady/mmusic/NowPlayingActivity;->-$$Nest$fgettvCurrentTime(Lcom/mady/mmusic/NowPlayingActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mady/mmusic/NowPlayingActivity$2;->this$0:Lcom/mady/mmusic/NowPlayingActivity;

    int-to-long v2, p2

    invoke-static {v1, v2, v3}, Lcom/mady/mmusic/NowPlayingActivity;->-$$Nest$mformatMs(Lcom/mady/mmusic/NowPlayingActivity;J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3
    .param p1, "sb"    # Landroid/widget/SeekBar;

    .line 162
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity$2;->this$0:Lcom/mady/mmusic/NowPlayingActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mady/mmusic/NowPlayingActivity;->-$$Nest$fputuserSeeking(Lcom/mady/mmusic/NowPlayingActivity;Z)V

    invoke-virtual {p1}, Landroid/widget/SeekBar;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3faccccd    # 1.35f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x8c

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3
    .param p1, "sb"    # Landroid/widget/SeekBar;

    .line 164
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity$2;->this$0:Lcom/mady/mmusic/NowPlayingActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mady/mmusic/NowPlayingActivity;->-$$Nest$fputuserSeeking(Lcom/mady/mmusic/NowPlayingActivity;Z)V

    invoke-virtual {p1}, Landroid/widget/SeekBar;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 165
    invoke-static {}, Lcom/mady/mmusic/player/PlayerController;->getInstance()Lcom/mady/mmusic/player/PlayerController;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/mady/mmusic/player/PlayerController;->seekTo(J)V

    .line 166
    return-void
.end method
