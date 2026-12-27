.class public final synthetic Lcom/mady/mmusic/ui/EqualizerBottomSheet$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mady/mmusic/data/PrefsManager;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/mady/mmusic/data/PrefsManager;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/ui/EqualizerBottomSheet$$ExternalSyntheticLambda0;->f$0:Lcom/mady/mmusic/data/PrefsManager;

    iput-object p2, p0, Lcom/mady/mmusic/ui/EqualizerBottomSheet$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mady/mmusic/ui/EqualizerBottomSheet$$ExternalSyntheticLambda0;->f$0:Lcom/mady/mmusic/data/PrefsManager;

    iget-object v1, p0, Lcom/mady/mmusic/ui/EqualizerBottomSheet$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    invoke-static {v0, v1, p1, p2}, Lcom/mady/mmusic/ui/EqualizerBottomSheet;->lambda$show$0(Lcom/mady/mmusic/data/PrefsManager;Landroid/widget/TextView;Landroid/content/DialogInterface;I)V

    return-void
.end method
