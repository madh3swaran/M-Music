.class public Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;
.super Ljava/lang/Object;
.source "GroupAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mady/mmusic/ui/GroupAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GroupItem"
.end annotation


# instance fields
.field public final iconRes:I

.field public final songs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;"
        }
    .end annotation
.end field

.field public final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;I)V
    .locals 0
    .param p1, "title"    # Ljava/lang/String;
    .param p3, "iconRes"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/Song;",
            ">;I)V"
        }
    .end annotation

    .line 25
    .local p2, "songs":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/Song;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;->title:Ljava/lang/String;

    .line 27
    iput-object p2, p0, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;->songs:Ljava/util/List;

    .line 28
    iput p3, p0, Lcom/mady/mmusic/ui/GroupAdapter$GroupItem;->iconRes:I

    .line 29
    return-void
.end method
