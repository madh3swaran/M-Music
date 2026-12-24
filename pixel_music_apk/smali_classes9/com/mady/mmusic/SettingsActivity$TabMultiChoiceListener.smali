.class Lcom/mady/mmusic/SettingsActivity$TabMultiChoiceListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;

# instance fields
.field final checked:[Z

# direct methods
.method constructor <init>([Z)V
    .locals 0
    .param p1, "checked"    # [Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/SettingsActivity$TabMultiChoiceListener;->checked:[Z

    return-void
.end method

# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I
    .param p3, "isChecked"    # Z

    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity$TabMultiChoiceListener;->checked:[Z

    aput-boolean p3, v0, p2

    return-void
.end method
