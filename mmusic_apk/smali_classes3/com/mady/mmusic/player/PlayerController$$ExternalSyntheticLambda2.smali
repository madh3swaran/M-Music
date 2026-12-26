.class public final synthetic Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mady/mmusic/player/PlayerController;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/mady/mmusic/player/PlayerController;Ljava/util/List;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda2;->f$0:Lcom/mady/mmusic/player/PlayerController;

    iput-object p2, p0, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda2;->f$1:Ljava/util/List;

    iput p3, p0, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda2;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda2;->f$0:Lcom/mady/mmusic/player/PlayerController;

    iget-object v1, p0, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda2;->f$1:Ljava/util/List;

    iget v2, p0, Lcom/mady/mmusic/player/PlayerController$$ExternalSyntheticLambda2;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/mady/mmusic/player/PlayerController;->$r8$lambda$va46nOISdlqUWVG_IuLNIveeyJA(Lcom/mady/mmusic/player/PlayerController;Ljava/util/List;I)V

    return-void
.end method
