.class Lcom/mady/mmusic/MainActivity$FolderBackClick;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final activity:Lcom/mady/mmusic/MainActivity;


# direct methods
.method constructor <init>(Lcom/mady/mmusic/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/MainActivity$FolderBackClick;->activity:Lcom/mady/mmusic/MainActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$FolderBackClick;->activity:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$mrenderCurrentTab(Lcom/mady/mmusic/MainActivity;)V

    return-void
.end method
