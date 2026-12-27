.class Lcom/jsyn/swing/ASCIIMusicKeyboard$2;
.super Ljava/lang/Object;
.source "ASCIIMusicKeyboard.java"

# interfaces
.implements Ljava/awt/event/KeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/ASCIIMusicKeyboard;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;


# direct methods
.method constructor <init>(Lcom/jsyn/swing/ASCIIMusicKeyboard;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/swing/ASCIIMusicKeyboard;

    .line 61
    iput-object p1, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public keyPressed(Ljava/awt/event/KeyEvent;)V
    .locals 4
    .param p1, "e"    # Ljava/awt/event/KeyEvent;

    .line 65
    invoke-virtual {p1}, Ljava/awt/event/KeyEvent;->getKeyChar()C

    move-result v0

    .line 66
    .local v0, "key":I
    iget-object v1, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v1}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$000(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 67
    .local v1, "idx":I
    if-ltz v1, :cond_0

    .line 68
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v2}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$100(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/util/HashSet;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 69
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    iget-object v3, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-virtual {v3, v1}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->convertIndexToPitch(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->keyOn(I)V

    .line 70
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v2}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$208(Lcom/jsyn/swing/ASCIIMusicKeyboard;)I

    .line 71
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v2}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$100(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/util/HashSet;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 72
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v2}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$300(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/util/HashSet;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 75
    :cond_0
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v2}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$408(Lcom/jsyn/swing/ASCIIMusicKeyboard;)I

    .line 76
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-virtual {v2}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->updateCountLabel()V

    .line 77
    return-void
.end method

.method public keyReleased(Ljava/awt/event/KeyEvent;)V
    .locals 4
    .param p1, "e"    # Ljava/awt/event/KeyEvent;

    .line 81
    invoke-virtual {p1}, Ljava/awt/event/KeyEvent;->getKeyChar()C

    move-result v0

    .line 82
    .local v0, "key":I
    iget-object v1, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v1}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$000(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 83
    .local v1, "idx":I
    if-ltz v1, :cond_1

    .line 84
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v2}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$500(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljavax/swing/JCheckBox;

    move-result-object v2

    invoke-virtual {v2}, Ljavax/swing/JCheckBox;->isSelected()Z

    move-result v2

    if-nez v2, :cond_0

    .line 85
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v2, v1}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$600(Lcom/jsyn/swing/ASCIIMusicKeyboard;I)V

    .line 86
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v2}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$300(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/util/HashSet;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 88
    :cond_0
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v2}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$100(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/util/HashSet;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 90
    :cond_1
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v2}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$708(Lcom/jsyn/swing/ASCIIMusicKeyboard;)I

    .line 91
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-virtual {v2}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->updateCountLabel()V

    .line 92
    return-void
.end method

.method public keyTyped(Ljava/awt/event/KeyEvent;)V
    .locals 0
    .param p1, "arg0"    # Ljava/awt/event/KeyEvent;

    .line 96
    return-void
.end method
