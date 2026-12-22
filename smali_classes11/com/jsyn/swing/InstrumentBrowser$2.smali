.class Lcom/jsyn/swing/InstrumentBrowser$2;
.super Ljava/lang/Object;
.source "InstrumentBrowser.java"

# interfaces
.implements Ljavax/swing/event/ListSelectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/InstrumentBrowser;->showPresetList(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/swing/InstrumentBrowser;

.field final synthetic val$presetList:Ljavax/swing/JList;


# direct methods
.method constructor <init>(Lcom/jsyn/swing/InstrumentBrowser;Ljavax/swing/JList;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/swing/InstrumentBrowser;

    .line 93
    iput-object p1, p0, Lcom/jsyn/swing/InstrumentBrowser$2;->this$0:Lcom/jsyn/swing/InstrumentBrowser;

    iput-object p2, p0, Lcom/jsyn/swing/InstrumentBrowser$2;->val$presetList:Ljavax/swing/JList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public valueChanged(Ljavax/swing/event/ListSelectionEvent;)V
    .locals 3
    .param p1, "e"    # Ljavax/swing/event/ListSelectionEvent;

    .line 96
    invoke-virtual {p1}, Ljavax/swing/event/ListSelectionEvent;->getValueIsAdjusting()Z

    move-result v0

    if-nez v0, :cond_0

    .line 97
    iget-object v0, p0, Lcom/jsyn/swing/InstrumentBrowser$2;->val$presetList:Ljavax/swing/JList;

    invoke-virtual {v0}, Ljavax/swing/JList;->getSelectedIndex()I

    move-result v0

    .line 98
    .local v0, "n":I
    if-ltz v0, :cond_0

    .line 99
    iget-object v1, p0, Lcom/jsyn/swing/InstrumentBrowser$2;->this$0:Lcom/jsyn/swing/InstrumentBrowser;

    iget-object v2, p0, Lcom/jsyn/swing/InstrumentBrowser$2;->this$0:Lcom/jsyn/swing/InstrumentBrowser;

    invoke-static {v2}, Lcom/jsyn/swing/InstrumentBrowser;->access$100(Lcom/jsyn/swing/InstrumentBrowser;)Lcom/jsyn/util/VoiceDescription;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/jsyn/swing/InstrumentBrowser;->access$200(Lcom/jsyn/swing/InstrumentBrowser;Lcom/jsyn/util/VoiceDescription;I)V

    .line 102
    .end local v0    # "n":I
    :cond_0
    return-void
.end method
