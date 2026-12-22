.class Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "GroupAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mady/mmusic/ui/GroupAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "GroupViewHolder"
.end annotation


# instance fields
.field final ivIcon:Landroid/widget/ImageView;

.field final tvSubtitle:Landroid/widget/TextView;

.field final tvTitle:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 1
    .param p1, "itemView"    # Landroid/view/View;

    .line 81
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 82
    sget v0, Lcom/mady/mmusic/R$id;->ivGroupIcon:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;->ivIcon:Landroid/widget/ImageView;

    .line 83
    sget v0, Lcom/mady/mmusic/R$id;->tvGroupTitle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;->tvTitle:Landroid/widget/TextView;

    .line 84
    sget v0, Lcom/mady/mmusic/R$id;->tvGroupSubtitle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;->tvSubtitle:Landroid/widget/TextView;

    .line 85
    return-void
.end method
