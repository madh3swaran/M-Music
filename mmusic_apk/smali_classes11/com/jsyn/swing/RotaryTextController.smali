.class public Lcom/jsyn/swing/RotaryTextController;
.super Ljavax/swing/JPanel;
.source "RotaryTextController.java"


# static fields
.field private static final serialVersionUID:J = -0x28aff25448ac1a4fL


# instance fields
.field private rotary:Lcom/jsyn/swing/RotaryController;

.field private textField:Lcom/jsyn/swing/DoubleBoundedTextField;


# direct methods
.method public constructor <init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V
    .locals 2
    .param p1, "pModel"    # Lcom/jsyn/swing/DoubleBoundedRangeModel;
    .param p2, "numDigits"    # I

    .line 34
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 35
    new-instance v0, Lcom/jsyn/swing/RotaryController;

    invoke-direct {v0, p1}, Lcom/jsyn/swing/RotaryController;-><init>(Ljavax/swing/BoundedRangeModel;)V

    iput-object v0, p0, Lcom/jsyn/swing/RotaryTextController;->rotary:Lcom/jsyn/swing/RotaryController;

    .line 36
    new-instance v0, Lcom/jsyn/swing/DoubleBoundedTextField;

    invoke-direct {v0, p1, p2}, Lcom/jsyn/swing/DoubleBoundedTextField;-><init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V

    iput-object v0, p0, Lcom/jsyn/swing/RotaryTextController;->textField:Lcom/jsyn/swing/DoubleBoundedTextField;

    .line 37
    new-instance v0, Ljava/awt/BorderLayout;

    invoke-direct {v0}, Ljava/awt/BorderLayout;-><init>()V

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/RotaryTextController;->setLayout(Ljava/awt/LayoutManager;)V

    .line 38
    iget-object v0, p0, Lcom/jsyn/swing/RotaryTextController;->rotary:Lcom/jsyn/swing/RotaryController;

    const-string v1, "Center"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/swing/RotaryTextController;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 39
    iget-object v0, p0, Lcom/jsyn/swing/RotaryTextController;->textField:Lcom/jsyn/swing/DoubleBoundedTextField;

    const-string v1, "South"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/swing/RotaryTextController;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 40
    return-void
.end method


# virtual methods
.method public setEnabled(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .line 49
    invoke-super {p0, p1}, Ljavax/swing/JPanel;->setEnabled(Z)V

    .line 50
    iget-object v0, p0, Lcom/jsyn/swing/RotaryTextController;->rotary:Lcom/jsyn/swing/RotaryController;

    invoke-virtual {v0, p1}, Lcom/jsyn/swing/RotaryController;->setEnabled(Z)V

    .line 51
    iget-object v0, p0, Lcom/jsyn/swing/RotaryTextController;->textField:Lcom/jsyn/swing/DoubleBoundedTextField;

    invoke-virtual {v0, p1}, Lcom/jsyn/swing/DoubleBoundedTextField;->setEnabled(Z)V

    .line 52
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1
    .param p1, "label"    # Ljava/lang/String;

    .line 44
    invoke-static {p1}, Ljavax/swing/BorderFactory;->createTitledBorder(Ljava/lang/String;)Ljavax/swing/border/TitledBorder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/RotaryTextController;->setBorder(Ljavax/swing/border/Border;)V

    .line 45
    return-void
.end method
