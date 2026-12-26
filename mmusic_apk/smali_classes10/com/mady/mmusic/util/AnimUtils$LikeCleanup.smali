.class Lcom/mady/mmusic/util/AnimUtils$LikeCleanup;
.super Ljava/lang/Object;
.source "AnimUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mady/mmusic/util/AnimUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LikeCleanup"
.end annotation


# instance fields
.field private final parent:Landroid/view/ViewGroup;

.field private final ring:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 0
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "ring"    # Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/util/AnimUtils$LikeCleanup;->parent:Landroid/view/ViewGroup;

    iput-object p2, p0, Lcom/mady/mmusic/util/AnimUtils$LikeCleanup;->ring:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/mady/mmusic/util/AnimUtils$LikeCleanup;->parent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/mady/mmusic/util/AnimUtils$LikeCleanup;->ring:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method
