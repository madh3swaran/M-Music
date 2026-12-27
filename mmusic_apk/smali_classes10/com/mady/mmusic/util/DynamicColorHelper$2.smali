.class Lcom/mady/mmusic/util/DynamicColorHelper$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field final accentColor:I
.field final bgColor:I
.field final parent:Lcom/mady/mmusic/util/DynamicColorHelper$1;

# direct methods
.method constructor <init>(Lcom/mady/mmusic/util/DynamicColorHelper$1;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/util/DynamicColorHelper$2;->parent:Lcom/mady/mmusic/util/DynamicColorHelper$1;

    iput p2, p0, Lcom/mady/mmusic/util/DynamicColorHelper$2;->bgColor:I

    iput p3, p0, Lcom/mady/mmusic/util/DynamicColorHelper$2;->accentColor:I

    return-void
.end method

# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/mady/mmusic/util/DynamicColorHelper$2;->parent:Lcom/mady/mmusic/util/DynamicColorHelper$1;

    iget-object v1, v0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/mady/mmusic/data/PrefsManager;

    invoke-direct {v2, v1}, Lcom/mady/mmusic/data/PrefsManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/mady/mmusic/data/PrefsManager;->getThemeId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "light"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_skip_bg

    iget-object v0, v0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->root:Landroid/view/View;

    iget v1, p0, Lcom/mady/mmusic/util/DynamicColorHelper$2;->bgColor:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_skip_bg

    iget-object v0, p0, Lcom/mady/mmusic/util/DynamicColorHelper$2;->parent:Lcom/mady/mmusic/util/DynamicColorHelper$1;

    iget-object v0, v0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/mady/mmusic/util/DynamicColorHelper$2;->accentColor:I

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/util/DynamicColorHelper$2;->parent:Lcom/mady/mmusic/util/DynamicColorHelper$1;

    iget-object v0, v0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->seekBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/mady/mmusic/util/DynamicColorHelper$2;->accentColor:I

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    :cond_1
    iget-object v0, p0, Lcom/mady/mmusic/util/DynamicColorHelper$2;->parent:Lcom/mady/mmusic/util/DynamicColorHelper$1;

    iget-object v0, v0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->tvFormat:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget v1, p0, Lcom/mady/mmusic/util/DynamicColorHelper$2;->accentColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2
    return-void
.end method
