.class Lcom/jsyn/swing/EnvelopeEditorPanel$1;
.super Ljava/lang/Object;
.source "EnvelopeEditorPanel.java"

# interfaces
.implements Ljava/awt/event/ItemListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/EnvelopeEditorPanel;-><init>(Lcom/jsyn/swing/EnvelopePoints;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/swing/EnvelopeEditorPanel;


# direct methods
.method constructor <init>(Lcom/jsyn/swing/EnvelopeEditorPanel;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/swing/EnvelopeEditorPanel;

    .line 65
    iput-object p1, p0, Lcom/jsyn/swing/EnvelopeEditorPanel$1;->this$0:Lcom/jsyn/swing/EnvelopeEditorPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public itemStateChanged(Ljava/awt/event/ItemEvent;)V
    .locals 2
    .param p1, "e"    # Ljava/awt/event/ItemEvent;

    .line 68
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorPanel$1;->this$0:Lcom/jsyn/swing/EnvelopeEditorPanel;

    iget-object v0, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->setMode(I)V

    .line 69
    return-void
.end method
