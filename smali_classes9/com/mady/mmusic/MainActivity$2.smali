.class Lcom/mady/mmusic/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mady/mmusic/MainActivity;->initViews()V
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

    .line 182
    iput-object p1, p0, Lcom/mady/mmusic/MainActivity$2;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "s"    # Landroid/text/Editable;

    .line 188
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .line 183
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 3
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .line 185
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$2;->this$0:Lcom/mady/mmusic/MainActivity;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-static {v0, v1}, Lcom/mady/mmusic/MainActivity;->-$$Nest$fputsearchQuery(Lcom/mady/mmusic/MainActivity;Ljava/lang/String;)V

    .line 186
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$2;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$mrenderCurrentTab(Lcom/mady/mmusic/MainActivity;)V

    .line 187
    return-void
.end method
