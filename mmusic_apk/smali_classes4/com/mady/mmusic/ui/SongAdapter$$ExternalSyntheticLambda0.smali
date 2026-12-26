.class public final synthetic Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mady/mmusic/ui/SongAdapter;

.field public final synthetic f$1:Lcom/mady/mmusic/model/Song;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/mady/mmusic/ui/SongAdapter;Lcom/mady/mmusic/model/Song;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/mady/mmusic/ui/SongAdapter;

    iput-object p2, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda0;->f$1:Lcom/mady/mmusic/model/Song;

    iput p3, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/mady/mmusic/ui/SongAdapter;

    iget-object v1, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda0;->f$1:Lcom/mady/mmusic/model/Song;

    iget v2, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda0;->f$2:I

    invoke-static {v0, v1, v2, p1}, Lcom/mady/mmusic/ui/SongAdapter;->$r8$lambda$jI3D5dy5rSrx-7A84O71Usolf1E(Lcom/mady/mmusic/ui/SongAdapter;Lcom/mady/mmusic/model/Song;ILandroid/view/View;)V

    return-void
.end method
