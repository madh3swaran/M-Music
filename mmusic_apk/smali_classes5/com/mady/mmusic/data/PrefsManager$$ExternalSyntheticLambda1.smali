.class public final synthetic Lcom/mady/mmusic/data/PrefsManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/mady/mmusic/model/CustomTheme;


# direct methods
.method public synthetic constructor <init>(Lcom/mady/mmusic/model/CustomTheme;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/data/PrefsManager$$ExternalSyntheticLambda1;->f$0:Lcom/mady/mmusic/model/CustomTheme;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager$$ExternalSyntheticLambda1;->f$0:Lcom/mady/mmusic/model/CustomTheme;

    check-cast p1, Lcom/mady/mmusic/model/CustomTheme;

    invoke-static {v0, p1}, Lcom/mady/mmusic/data/PrefsManager;->lambda$saveCustomTheme$0(Lcom/mady/mmusic/model/CustomTheme;Lcom/mady/mmusic/model/CustomTheme;)Z

    move-result p1

    return p1
.end method
