.class public Lcom/jsyn/swing/DoubleBoundedTextField;
.super Ljavax/swing/JTextField;
.source "DoubleBoundedTextField.java"


# static fields
.field private static final serialVersionUID:J = 0x5f848ba445020f4cL


# instance fields
.field private model:Lcom/jsyn/swing/DoubleBoundedRangeModel;

.field modified:Z

.field numCharacters:I


# direct methods
.method public constructor <init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V
    .locals 2
    .param p1, "pModel"    # Lcom/jsyn/swing/DoubleBoundedRangeModel;
    .param p2, "numCharacters"    # I

    .line 42
    invoke-direct {p0, p2}, Ljavax/swing/JTextField;-><init>(I)V

    .line 37
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/swing/DoubleBoundedTextField;->modified:Z

    .line 43
    iput-object p1, p0, Lcom/jsyn/swing/DoubleBoundedTextField;->model:Lcom/jsyn/swing/DoubleBoundedRangeModel;

    .line 44
    iput p2, p0, Lcom/jsyn/swing/DoubleBoundedTextField;->numCharacters:I

    .line 45
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedTextField;->setHorizontalAlignment(I)V

    .line 46
    iget-object v0, p0, Lcom/jsyn/swing/DoubleBoundedTextField;->model:Lcom/jsyn/swing/DoubleBoundedRangeModel;

    invoke-virtual {v0}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->getDoubleValue()D

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/jsyn/swing/DoubleBoundedTextField;->setValue(D)V

    .line 47
    new-instance v0, Lcom/jsyn/swing/DoubleBoundedTextField$1;

    invoke-direct {v0, p0}, Lcom/jsyn/swing/DoubleBoundedTextField$1;-><init>(Lcom/jsyn/swing/DoubleBoundedTextField;)V

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedTextField;->addKeyListener(Ljava/awt/event/KeyListener;)V

    .line 57
    iget-object v0, p0, Lcom/jsyn/swing/DoubleBoundedTextField;->model:Lcom/jsyn/swing/DoubleBoundedRangeModel;

    new-instance v1, Lcom/jsyn/swing/DoubleBoundedTextField$2;

    invoke-direct {v1, p0}, Lcom/jsyn/swing/DoubleBoundedTextField$2;-><init>(Lcom/jsyn/swing/DoubleBoundedTextField;)V

    invoke-virtual {v0, v1}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->addChangeListener(Ljavax/swing/event/ChangeListener;)V

    .line 63
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/swing/DoubleBoundedTextField;)D
    .locals 2
    .param p0, "x0"    # Lcom/jsyn/swing/DoubleBoundedTextField;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Lcom/jsyn/swing/DoubleBoundedTextField;->getValue()D

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$100(Lcom/jsyn/swing/DoubleBoundedTextField;)Lcom/jsyn/swing/DoubleBoundedRangeModel;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/swing/DoubleBoundedTextField;

    .line 35
    iget-object v0, p0, Lcom/jsyn/swing/DoubleBoundedTextField;->model:Lcom/jsyn/swing/DoubleBoundedRangeModel;

    return-object v0
.end method

.method static synthetic access$200(Lcom/jsyn/swing/DoubleBoundedTextField;)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/swing/DoubleBoundedTextField;

    .line 35
    invoke-direct {p0}, Lcom/jsyn/swing/DoubleBoundedTextField;->markDirty()V

    return-void
.end method

.method static synthetic access$300(Lcom/jsyn/swing/DoubleBoundedTextField;D)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/swing/DoubleBoundedTextField;
    .param p1, "x1"    # D

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/jsyn/swing/DoubleBoundedTextField;->setValue(D)V

    return-void
.end method

.method private getValue()D
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    .line 85
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedTextField;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    .line 86
    .local v0, "val":D
    invoke-direct {p0}, Lcom/jsyn/swing/DoubleBoundedTextField;->markClean()V

    .line 87
    return-wide v0
.end method

.method private markClean()V
    .locals 2

    .line 72
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/swing/DoubleBoundedTextField;->modified:Z

    .line 73
    sget-object v1, Ljava/awt/Color;->white:Ljava/awt/Color;

    invoke-virtual {p0, v1}, Lcom/jsyn/swing/DoubleBoundedTextField;->setBackground(Ljava/awt/Color;)V

    .line 74
    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedTextField;->setCaretPosition(I)V

    .line 75
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedTextField;->repaint()V

    .line 76
    return-void
.end method

.method private markDirty()V
    .locals 1

    .line 66
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/swing/DoubleBoundedTextField;->modified:Z

    .line 67
    sget-object v0, Ljava/awt/Color;->pink:Ljava/awt/Color;

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/DoubleBoundedTextField;->setBackground(Ljava/awt/Color;)V

    .line 68
    invoke-virtual {p0}, Lcom/jsyn/swing/DoubleBoundedTextField;->repaint()V

    .line 69
    return-void
.end method

.method private setValue(D)V
    .locals 2
    .param p1, "value"    # D

    .line 91
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%6.4f"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-super {p0, v0}, Ljavax/swing/JTextField;->setText(Ljava/lang/String;)V

    .line 92
    invoke-direct {p0}, Lcom/jsyn/swing/DoubleBoundedTextField;->markClean()V

    .line 93
    return-void
.end method


# virtual methods
.method public setText(Ljava/lang/String;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/String;

    .line 80
    invoke-direct {p0}, Lcom/jsyn/swing/DoubleBoundedTextField;->markDirty()V

    .line 81
    invoke-super {p0, p1}, Ljavax/swing/JTextField;->setText(Ljava/lang/String;)V

    .line 82
    return-void
.end method
