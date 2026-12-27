.class public Lcom/mady/mmusic/ui/GroupAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "GroupAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mady/mmusic/ui/GroupAdapter$OnGroupClickListener;,
        Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;,
        Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private final groups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;",
            ">;"
        }
    .end annotation
.end field

.field private final listener:Lcom/mady/mmusic/ui/GroupAdapter$OnGroupClickListener;


# direct methods
.method public static synthetic $r8$lambda$zZOhS_0bpRKXMJ-ia2rYvy1z74E(Lcom/mady/mmusic/ui/GroupAdapter;Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mady/mmusic/ui/GroupAdapter;->lambda$onBindViewHolder$0(Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/mady/mmusic/ui/GroupAdapter$OnGroupClickListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/mady/mmusic/ui/GroupAdapter$OnGroupClickListener;

    .line 39
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mady/mmusic/ui/GroupAdapter;->groups:Ljava/util/List;

    .line 40
    iput-object p1, p0, Lcom/mady/mmusic/ui/GroupAdapter;->listener:Lcom/mady/mmusic/ui/GroupAdapter$OnGroupClickListener;

    .line 41
    return-void
.end method

.method private synthetic lambda$onBindViewHolder$0(Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;Landroid/view/View;)V
    .locals 1
    .param p1, "item"    # Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;
    .param p2, "v"    # Landroid/view/View;

    .line 66
    iget-object v0, p0, Lcom/mady/mmusic/ui/GroupAdapter;->listener:Lcom/mady/mmusic/ui/GroupAdapter$OnGroupClickListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mady/mmusic/ui/GroupAdapter;->listener:Lcom/mady/mmusic/ui/GroupAdapter$OnGroupClickListener;

    invoke-interface {v0, p1}, Lcom/mady/mmusic/ui/GroupAdapter$OnGroupClickListener;->onGroupClick(Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;)V

    .line 67
    :cond_0
    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mady/mmusic/ui/GroupAdapter;->groups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 18
    check-cast p1, Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/mady/mmusic/ui/GroupAdapter;->onBindViewHolder(Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;I)V
    .locals 5
    .param p1, "holder"    # Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;
    .param p2, "position"    # I

    .line 60
    iget-object v0, p0, Lcom/mady/mmusic/ui/GroupAdapter;->groups:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;

    .line 61
    .local v0, "item":Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;
    iget-object v1, p1, Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;->tvTitle:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    iget-object v1, v0, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;->songs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 63
    .local v1, "count":I
    iget-object v2, p1, Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;->tvSubtitle:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    if-ne v1, v4, :cond_0

    const-string v4, " track"

    goto :goto_0

    :cond_0
    const-string v4, " tracks"

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    iget-object v2, p1, Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;->ivIcon:Landroid/widget/ImageView;

    iget v3, v0, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;->iconRes:I

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 65
    iget-object v2, p1, Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;->itemView:Landroid/view/View;

    new-instance v3, Lcom/mady/mmusic/ui/GroupAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0}, Lcom/mady/mmusic/ui/GroupAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/mady/mmusic/ui/GroupAdapter;Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    iget-object v2, p1, Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;->itemView:Landroid/view/View;

    invoke-static {v2}, Lcom/mady/mmusic/util/AnimUtils;->attachTouchBounce(Landroid/view/View;)V

    .line 69
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 18
    invoke-virtual {p0, p1, p2}, Lcom/mady/mmusic/ui/GroupAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;
    .locals 3
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "viewType"    # I

    .line 54
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mady/mmusic/R$layout;->item_group:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 55
    .local v0, "v":Landroid/view/View;
    new-instance v1, Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;

    invoke-direct {v1, v0}, Lcom/mady/mmusic/ui/GroupAdapter$GroupViewHolder;-><init>(Landroid/view/View;)V

    return-object v1
.end method

.method public setGroups(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;",
            ">;)V"
        }
    .end annotation

    .line 44
    .local p1, "newGroups":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;>;"
    iget-object v0, p0, Lcom/mady/mmusic/ui/GroupAdapter;->groups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 45
    if-eqz p1, :cond_0

    .line 46
    iget-object v0, p0, Lcom/mady/mmusic/ui/GroupAdapter;->groups:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 48
    :cond_0
    invoke-virtual {p0}, Lcom/mady/mmusic/ui/GroupAdapter;->notifyDataSetChanged()V

    .line 49
    return-void
.end method
