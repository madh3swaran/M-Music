.class public final synthetic Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:[I


# direct methods
.method public synthetic constructor <init>([I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda1;->f$0:[I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mady/mmusic/NowPlayingActivity$$ExternalSyntheticLambda1;->f$0:[I

    invoke-static {v0, p1, p2}, Lcom/mady/mmusic/NowPlayingActivity;->lambda$showSleepTimerDialog$10([ILandroid/content/DialogInterface;I)V

    return-void
.end method
