.class Lcom/mady/mmusic/util/DynamicColorHelper$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field final activity:Landroid/app/Activity;
.field final fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
.field final root:Landroid/view/View;
.field final seekBar:Landroid/widget/SeekBar;
.field final song:Lcom/mady/mmusic/model/Song;
.field final tvFormat:Landroid/widget/TextView;

# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/mady/mmusic/model/Song;Landroid/view/View;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/widget/SeekBar;Landroid/widget/TextView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->song:Lcom/mady/mmusic/model/Song;

    iput-object p3, p0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->root:Landroid/view/View;

    iput-object p4, p0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iput-object p5, p0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->seekBar:Landroid/widget/SeekBar;

    iput-object p6, p0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->tvFormat:Landroid/widget/TextView;

    return-void
.end method

# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->song:Lcom/mady/mmusic/model/Song;

    invoke-virtual {v1}, Lcom/mady/mmusic/model/Song;->getAlbumArtUri()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :cond_0
    :goto_0
    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {v0}, Landroidx/palette/graphics/Palette;->from(Landroid/graphics/Bitmap;)Landroidx/palette/graphics/Palette$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/palette/graphics/Palette$Builder;->generate()Landroidx/palette/graphics/Palette;

    move-result-object v1

    const v2, -0xefedf0

    invoke-virtual {v1, v2}, Landroidx/palette/graphics/Palette;->getDarkMutedColor(I)I

    move-result v3

    if-ne v3, v2, :cond_2

    invoke-virtual {v1, v2}, Landroidx/palette/graphics/Palette;->getDominantColor(I)I

    move-result v3

    :cond_2
    const v4, -0x3d2305

    invoke-virtual {v1, v4}, Landroidx/palette/graphics/Palette;->getLightVibrantColor(I)I

    move-result v2

    if-ne v2, v4, :cond_3

    invoke-virtual {v1, v4}, Landroidx/palette/graphics/Palette;->getVibrantColor(I)I

    move-result v2

    :cond_3
    iget-object v1, p0, Lcom/mady/mmusic/util/DynamicColorHelper$1;->activity:Landroid/app/Activity;

    new-instance v4, Lcom/mady/mmusic/util/DynamicColorHelper$2;

    invoke-direct {v4, p0, v3, v2}, Lcom/mady/mmusic/util/DynamicColorHelper$2;-><init>(Lcom/mady/mmusic/util/DynamicColorHelper$1;II)V

    invoke-virtual {v1, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
