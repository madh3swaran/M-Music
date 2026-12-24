.class Lcom/jsyn/swing/EnvelopeEditorPanel$5;
.super Ljava/lang/Object;
.source "EnvelopeEditorPanel.java"

# interfaces
.implements Ljava/awt/event/ActionListener;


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

    .line 107
    iput-object p1, p0, Lcom/jsyn/swing/EnvelopeEditorPanel$5;->this$0:Lcom/jsyn/swing/EnvelopeEditorPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public actionPerformed(Ljava/awt/event/ActionEvent;)V
    .locals 3
    .param p1, "e"    # Ljava/awt/event/ActionEvent;

    .line 110
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorPanel$5;->this$0:Lcom/jsyn/swing/EnvelopeEditorPanel;

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/swing/EnvelopeEditorPanel;->scaleEnvelopeValues(D)V

    .line 111
    return-void
.end method
