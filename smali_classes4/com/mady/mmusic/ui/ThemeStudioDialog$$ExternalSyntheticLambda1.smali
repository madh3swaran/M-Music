.class public final synthetic Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Lcom/mady/mmusic/data/PrefsManager;

.field public final synthetic f$2:Landroid/app/Activity;

.field public final synthetic f$3:Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Lcom/mady/mmusic/data/PrefsManager;Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda1;->f$0:Ljava/util/List;

    iput-object p2, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda1;->f$1:Lcom/mady/mmusic/data/PrefsManager;

    iput-object p3, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda1;->f$2:Landroid/app/Activity;

    iput-object p4, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda1;->f$3:Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda1;->f$0:Ljava/util/List;

    iget-object v1, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda1;->f$1:Lcom/mady/mmusic/data/PrefsManager;

    iget-object v2, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda1;->f$2:Landroid/app/Activity;

    iget-object v3, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda1;->f$3:Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/mady/mmusic/ui/ThemeStudioDialog;->lambda$showThemeSelector$0(Ljava/util/List;Lcom/mady/mmusic/data/PrefsManager;Landroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;Landroid/content/DialogInterface;I)V

    return-void
.end method
