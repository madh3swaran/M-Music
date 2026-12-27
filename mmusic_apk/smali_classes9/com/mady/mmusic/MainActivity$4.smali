.class Lcom/mady/mmusic/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mady/mmusic/MainActivity;->setupTabs()V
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

    .line 264
    iput-object p1, p0, Lcom/mady/mmusic/MainActivity$4;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTabReselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 1
    .param p1, "tab"    # Lcom/google/android/material/tabs/TabLayout$Tab;

    .line 274
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$4;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$fgetcardTabHeading(Lcom/mady/mmusic/MainActivity;)Lcom/google/android/material/card/MaterialCardView;

    move-result-object v0

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->pulseView(Landroid/view/View;)V

    .line 275
    return-void
.end method

.method public onTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 3
    .param p1, "tab"    # Lcom/google/android/material/tabs/TabLayout$Tab;

    .line 267
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$4;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout$Tab;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v1, v2, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I

    move-result v1

    :goto_0
    invoke-static {v0, v1}, Lcom/mady/mmusic/MainActivity;->-$$Nest$fputcurrentTab(Lcom/mady/mmusic/MainActivity;I)V

    .line 268
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$4;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$mrenderCurrentTab(Lcom/mady/mmusic/MainActivity;)V

    .line 269
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$4;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$fgetrecyclerView(Lcom/mady/mmusic/MainActivity;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->animateFadeSlideIn(Landroid/view/View;)V

    .line 270
    iget-object v0, p0, Lcom/mady/mmusic/MainActivity$4;->this$0:Lcom/mady/mmusic/MainActivity;

    invoke-static {v0}, Lcom/mady/mmusic/MainActivity;->-$$Nest$fgetcardTabHeading(Lcom/mady/mmusic/MainActivity;)Lcom/google/android/material/card/MaterialCardView;

    move-result-object v0

    invoke-static {v0}, Lcom/mady/mmusic/util/AnimUtils;->pulseView(Landroid/view/View;)V

    .line 271
    return-void
.end method

.method public onTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 0
    .param p1, "tab"    # Lcom/google/android/material/tabs/TabLayout$Tab;

    .line 272
    return-void
.end method
