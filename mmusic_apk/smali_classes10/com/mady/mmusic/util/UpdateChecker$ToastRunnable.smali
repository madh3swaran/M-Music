.class Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field final activity:Landroid/app/Activity;
.field final msg:Ljava/lang/String;

# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;->msg:Ljava/lang/String;

    return-void
.end method

# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mady/mmusic/util/UpdateChecker$ToastRunnable;->msg:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
