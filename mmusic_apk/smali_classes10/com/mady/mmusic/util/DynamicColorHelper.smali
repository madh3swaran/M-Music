.class public Lcom/mady/mmusic/util/DynamicColorHelper;
.super Ljava/lang/Object;

# direct methods
.method public static applyFromSong(Landroid/app/Activity;Lcom/mady/mmusic/model/Song;Landroid/view/View;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/widget/SeekBar;Landroid/widget/TextView;)V
    .locals 9
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "song"    # Lcom/mady/mmusic/model/Song;
    .param p2, "root"    # Landroid/view/View;
    .param p3, "fab"    # Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    .param p4, "seekBar"    # Landroid/widget/SeekBar;
    .param p5, "tvFormat"    # Landroid/widget/TextView;

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mady/mmusic/util/DynamicColorHelper$1;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/mady/mmusic/util/DynamicColorHelper$1;-><init>(Landroid/app/Activity;Lcom/mady/mmusic/model/Song;Landroid/view/View;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/widget/SeekBar;Landroid/widget/TextView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method
