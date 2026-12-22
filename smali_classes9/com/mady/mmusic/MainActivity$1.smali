.class Lcom/mady/mmusic/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mady/mmusic/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mady/mmusic/MainActivity;


# direct methods
.method constructor <init>(Lcom/mady/mmusic/MainActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mady/mmusic/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcom/mady/mmusic/MainActivity$1;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 82
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$1;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$mupdateMiniPlayerProgress(Lcom/mady/mmusic/MainActivity;)V

    .line 83
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$1;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$fgetprogressHandler(Lcom/mady/mmusic/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 84
    return-void
.end method
