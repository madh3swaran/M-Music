.class Lcom/jsyn/swing/InstrumentBrowser$1;
.super Ljava/lang/Object;
.source "InstrumentBrowser.java"

# interfaces
.implements Ljavax/swing/event/ListSelectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/InstrumentBrowser;-><init>(Lcom/jsyn/util/InstrumentLibrary;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/swing/InstrumentBrowser;

.field final synthetic val$instrumentList:Ljavax/swing/JList;


# direct methods
.method constructor <init>(Lcom/jsyn/swing/InstrumentBrowser;Ljavax/swing/JList;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/swing/InstrumentBrowser;

    .line 53
    iput-object p1, p0, Lcom/jsyn/swing/InstrumentBrowser$1;->this$0:Lcom/jsyn/swing/InstrumentBrowser;

    iput-object p2, p0, Lcom/jsyn/swing/InstrumentBrowser$1;->val$instrumentList:Ljavax/swing/JList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public valueChanged(Ljavax/swing/event/ListSelectionEvent;)V
    .locals 2
    .param p1, "e"    # Ljavax/swing/event/ListSelectionEvent;

    .line 56
    invoke-virtual {p1}, Ljavax/swing/event/ListSelectionEvent;->getValueIsAdjusting()Z

    move-result v0

    if-nez v0, :cond_0

    .line 57
    iget-object v0, p0, Lcom/jsyn/swing/InstrumentBrowser$1;->val$instrumentList:Ljavax/swing/JList;

    invoke-virtual {v0}, Ljavax/swing/JList;->getSelectedIndex()I

    move-result v0

    .line 58
    .local v0, "n":I
    if-ltz v0, :cond_0

    .line 59
    iget-object v1, p0, Lcom/jsyn/swing/InstrumentBrowser$1;->this$0:Lcom/jsyn/swing/InstrumentBrowser;

    invoke-static {v1, v0}, Lcom/jsyn/swing/InstrumentBrowser;->access$000(Lcom/jsyn/swing/InstrumentBrowser;I)V

    .line 62
    .end local v0    # "n":I
    :cond_0
    return-void
.end method
