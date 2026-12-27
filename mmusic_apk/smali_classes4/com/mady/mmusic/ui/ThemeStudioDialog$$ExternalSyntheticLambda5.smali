.class public final synthetic Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/widget/RadioGroup;

.field public final synthetic f$2:Landroid/widget/RadioGroup;

.field public final synthetic f$3:[I

.field public final synthetic f$4:Landroid/app/Activity;

.field public final synthetic f$5:Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/RadioGroup;[ILandroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$1:Landroid/widget/RadioGroup;

    iput-object p3, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$2:Landroid/widget/RadioGroup;

    iput-object p4, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$3:[I

    iput-object p5, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$4:Landroid/app/Activity;

    iput-object p6, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$5:Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$1:Landroid/widget/RadioGroup;

    iget-object v2, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$2:Landroid/widget/RadioGroup;

    iget-object v3, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$3:[I

    iget-object v4, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$4:Landroid/app/Activity;

    iget-object v5, p0, Lcom/mady/mmusic/ui/ThemeStudioDialog$$ExternalSyntheticLambda5;->f$5:Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;

    move-object v6, p1

    move v7, p2

    invoke-static/range {v0 .. v7}, Lcom/mady/mmusic/ui/ThemeStudioDialog;->lambda$showCreateThemeDialog$3(Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/RadioGroup;[ILandroid/app/Activity;Lcom/mady/mmusic/ui/ThemeStudioDialog$OnThemeApplied;Landroid/content/DialogInterface;I)V

    return-void
.end method
