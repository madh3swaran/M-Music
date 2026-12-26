.class Lcom/jsyn/swing/ASCIIMusicKeyboard$3;
.super Ljava/lang/Object;
.source "ASCIIMusicKeyboard.java"

# interfaces
.implements Ljava/awt/event/ActionListener;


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

    .line 102
    iput-object p1, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$3;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public actionPerformed(Ljava/awt/event/ActionEvent;)V
    .locals 4
    .param p1, "arg0"    # Ljava/awt/event/ActionEvent;

    .line 105
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$3;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v0}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$500(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljavax/swing/JCheckBox;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/swing/JCheckBox;->isSelected()Z

    move-result v0

    if-nez v0, :cond_1

    .line 106
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$3;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v0}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$300(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 107
    .local v1, "noteIndex":Ljava/lang/Integer;
    iget-object v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$3;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$600(Lcom/jsyn/swing/ASCIIMusicKeyboard;I)V

    .line 108
    .end local v1    # "noteIndex":Ljava/lang/Integer;
    goto :goto_0

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard$3;->this$0:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-static {v0}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->access$300(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 111
    :cond_1
    return-void
.end method
