.class public final synthetic Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mady/mmusic/ui/SongAdapter;

.field public final synthetic f$1:Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;

.field public final synthetic f$2:Lcom/mady/mmusic/model/Song;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/mady/mmusic/ui/SongAdapter;Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;Lcom/mady/mmusic/model/Song;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/mady/mmusic/ui/SongAdapter;

    iput-object p2, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;

    iput-object p3, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda1;->f$2:Lcom/mady/mmusic/model/Song;

    iput p4, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda1;->f$3:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/mady/mmusic/ui/SongAdapter;

    iget-object v1, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;

    iget-object v2, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda1;->f$2:Lcom/mady/mmusic/model/Song;

    iget v3, p0, Lcom/mady/mmusic/ui/SongAdapter$$ExternalSyntheticLambda1;->f$3:I

    invoke-static {v0, v1, v2, v3, p1}, Lcom/mady/mmusic/ui/SongAdapter;->$r8$lambda$Hocx6J5lnvO94_aH-8AnBXaGs8I(Lcom/mady/mmusic/ui/SongAdapter;Lcom/mady/mmusic/ui/SongAdapter$SongViewHolder;Lcom/mady/mmusic/model/Song;ILandroid/view/View;)V

    return-void
.end method
