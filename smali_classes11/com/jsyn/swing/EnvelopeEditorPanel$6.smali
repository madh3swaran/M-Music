.class Lcom/jsyn/swing/EnvelopeEditorPanel$6;
.super Ljava/lang/Object;
.source "EnvelopeEditorPanel.java"

# interfaces
.implements Ljavax/swing/event/ChangeListener;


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

.field final synthetic val$model:Lcom/jsyn/swing/DoubleBoundedRangeModel;


# direct methods
.method constructor <init>(Lcom/jsyn/swing/EnvelopeEditorPanel;Lcom/jsyn/swing/DoubleBoundedRangeModel;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/swing/EnvelopeEditorPanel;

    .line 121
    iput-object p1, p0, Lcom/jsyn/swing/EnvelopeEditorPanel$6;->this$0:Lcom/jsyn/swing/EnvelopeEditorPanel;

    iput-object p2, p0, Lcom/jsyn/swing/EnvelopeEditorPanel$6;->val$model:Lcom/jsyn/swing/DoubleBoundedRangeModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public stateChanged(Ljavax/swing/event/ChangeEvent;)V
    .locals 3
    .param p1, "e"    # Ljavax/swing/event/ChangeEvent;

    .line 125
    :try_start_0
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorPanel$6;->val$model:Lcom/jsyn/swing/DoubleBoundedRangeModel;

    invoke-virtual {v0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getDoubleValue()D

    move-result-wide v0

    .line 126
    .local v0, "val":D
    iget-object v2, p0, Lcom/jsyn/swing/EnvelopeEditorPanel$6;->this$0:Lcom/jsyn/swing/EnvelopeEditorPanel;

    iget-object v2, v2, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    invoke-virtual {v2, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->setMaxWorldY(D)V

    .line 127
    iget-object v2, p0, Lcom/jsyn/swing/EnvelopeEditorPanel$6;->this$0:Lcom/jsyn/swing/EnvelopeEditorPanel;

    iget-object v2, v2, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    invoke-virtual {v2}, Lcom/jsyn/swing/EnvelopeEditorBox;->repaint()V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 131
    .end local v0    # "val":D
    goto :goto_0

    .line 128
    :catch_0
    move-exception v0

    .line 129
    .local v0, "exp":Ljava/lang/NumberFormatException;
    iget-object v1, p0, Lcom/jsyn/swing/EnvelopeEditorPanel$6;->this$0:Lcom/jsyn/swing/EnvelopeEditorPanel;

    iget-object v1, v1, Lcom/jsyn/swing/EnvelopeEditorPanel;->zoomField:Lcom/jsyn/swing/DoubleBoundedTextField;

    const-string v2, "ERROR"

    invoke-virtual {v1, v2}, Lcom/jsyn/swing/DoubleBoundedTextField;->setText(Ljava/lang/String;)V

    .line 130
    iget-object v1, p0, Lcom/jsyn/swing/EnvelopeEditorPanel$6;->this$0:Lcom/jsyn/swing/EnvelopeEditorPanel;

    iget-object v1, v1, Lcom/jsyn/swing/EnvelopeEditorPanel;->zoomField:Lcom/jsyn/swing/DoubleBoundedTextField;

    invoke-virtual {v1}, Lcom/jsyn/swing/DoubleBoundedTextField;->selectAll()V

    .line 132
    .end local v0    # "exp":Ljava/lang/NumberFormatException;
    :goto_0
    return-void
.end method
