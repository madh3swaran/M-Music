.class public Lcom/mady/mmusic/model/CustomTheme;
.super Ljava/lang/Object;
.source "CustomTheme.java"


# instance fields
.field public final accentColor:I

.field public final bgColor:I

.field public final id:Ljava/lang/String;

.field public final isLight:Z

.field public final name:Ljava/lang/String;

.field public final surfaceColor:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIZ)V
    .locals 0
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "bgColor"    # I
    .param p4, "surfaceColor"    # I
    .param p5, "accentColor"    # I
    .param p6, "isLight"    # Z

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/mady/mmusic/model/CustomTheme;->id:Ljava/lang/String;

    .line 13
    iput-object p2, p0, Lcom/mady/mmusic/model/CustomTheme;->name:Ljava/lang/String;

    .line 14
    iput p3, p0, Lcom/mady/mmusic/model/CustomTheme;->bgColor:I

    .line 15
    iput p4, p0, Lcom/mady/mmusic/model/CustomTheme;->surfaceColor:I

    .line 16
    iput p5, p0, Lcom/mady/mmusic/model/CustomTheme;->accentColor:I

    .line 17
    iput-boolean p6, p0, Lcom/mady/mmusic/model/CustomTheme;->isLight:Z

    .line 18
    return-void
.end method
