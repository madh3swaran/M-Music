.class public final synthetic Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# instance fields
.field public final synthetic f$0:Lcom/mady/mmusic/SettingsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mady/mmusic/SettingsActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda3;->f$0:Lcom/mady/mmusic/SettingsActivity;

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mady/mmusic/SettingsActivity$$ExternalSyntheticLambda3;->f$0:Lcom/mady/mmusic/SettingsActivity;

    check-cast p1, Landroid/net/Uri;

    invoke-static {v0, p1}, Lcom/mady/mmusic/SettingsActivity;->$r8$lambda$uQ1d2djy_rElodGKpLS7VGOWDos(Lcom/mady/mmusic/SettingsActivity;Landroid/net/Uri;)V

    return-void
.end method
