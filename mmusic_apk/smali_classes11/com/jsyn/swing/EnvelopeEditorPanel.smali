.class public Lcom/jsyn/swing/EnvelopeEditorPanel;
.super Ljavax/swing/JPanel;
.source "EnvelopeEditorPanel.java"


# instance fields
.field autoBox:Ljava/awt/Checkbox;

.field clearButton:Ljava/awt/Button;

.field editor:Lcom/jsyn/swing/EnvelopeEditorBox;

.field offButton:Ljava/awt/Button;

.field onButton:Ljava/awt/Button;

.field pointsBox:Ljava/awt/Checkbox;

.field releaseBox:Ljava/awt/Checkbox;

.field sustainBox:Ljava/awt/Checkbox;

.field yDownButton:Ljava/awt/Button;

.field yUpButton:Ljava/awt/Button;

.field zoomField:Lcom/jsyn/swing/DoubleBoundedTextField;


# direct methods
.method public constructor <init>(Lcom/jsyn/swing/EnvelopePoints;I)V
    .locals 18
    .param p1, "points"    # Lcom/jsyn/swing/EnvelopePoints;
    .param p2, "maxFrames"    # I

    .line 48
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljavax/swing/JPanel;-><init>()V

    .line 49
    const/16 v1, 0x258

    const/16 v2, 0x12c

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/swing/EnvelopeEditorPanel;->setSize(II)V

    .line 51
    new-instance v1, Ljava/awt/BorderLayout;

    invoke-direct {v1}, Ljava/awt/BorderLayout;-><init>()V

    invoke-virtual {v0, v1}, Lcom/jsyn/swing/EnvelopeEditorPanel;->setLayout(Ljava/awt/LayoutManager;)V

    .line 52
    new-instance v1, Lcom/jsyn/swing/EnvelopeEditorBox;

    invoke-direct {v1}, Lcom/jsyn/swing/EnvelopeEditorBox;-><init>()V

    iput-object v1, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    .line 53
    iget-object v1, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    move/from16 v3, p2

    invoke-virtual {v1, v3}, Lcom/jsyn/swing/EnvelopeEditorBox;->setMaxPoints(I)V

    .line 54
    iget-object v1, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    sget-object v4, Ljava/awt/Color;->cyan:Ljava/awt/Color;

    invoke-virtual {v1, v4}, Lcom/jsyn/swing/EnvelopeEditorBox;->setBackground(Ljava/awt/Color;)V

    .line 55
    iget-object v1, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    move-object/from16 v4, p1

    invoke-virtual {v1, v4}, Lcom/jsyn/swing/EnvelopeEditorBox;->setPoints(Lcom/jsyn/swing/EnvelopePoints;)V

    .line 56
    iget-object v1, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    new-instance v5, Ljava/awt/Dimension;

    const/16 v6, 0x1f4

    invoke-direct {v5, v6, v2}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v1, v5}, Lcom/jsyn/swing/EnvelopeEditorBox;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 58
    iget-object v1, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    const-string v2, "Center"

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/swing/EnvelopeEditorPanel;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 60
    new-instance v1, Ljavax/swing/JPanel;

    invoke-direct {v1}, Ljavax/swing/JPanel;-><init>()V

    .line 61
    .local v1, "buttonPanel":Ljavax/swing/JPanel;
    const-string v2, "South"

    invoke-virtual {v0, v1, v2}, Lcom/jsyn/swing/EnvelopeEditorPanel;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 63
    new-instance v2, Ljava/awt/CheckboxGroup;

    invoke-direct {v2}, Ljava/awt/CheckboxGroup;-><init>()V

    .line 64
    .local v2, "cbg":Ljava/awt/CheckboxGroup;
    new-instance v5, Ljava/awt/Checkbox;

    const-string v6, "points"

    const/4 v7, 0x1

    invoke-direct {v5, v6, v2, v7}, Ljava/awt/Checkbox;-><init>(Ljava/lang/String;Ljava/awt/CheckboxGroup;Z)V

    iput-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->pointsBox:Ljava/awt/Checkbox;

    .line 65
    iget-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->pointsBox:Ljava/awt/Checkbox;

    new-instance v6, Lcom/jsyn/swing/EnvelopeEditorPanel$1;

    invoke-direct {v6, v0}, Lcom/jsyn/swing/EnvelopeEditorPanel$1;-><init>(Lcom/jsyn/swing/EnvelopeEditorPanel;)V

    invoke-virtual {v5, v6}, Ljava/awt/Checkbox;->addItemListener(Ljava/awt/event/ItemListener;)V

    .line 71
    iget-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->pointsBox:Ljava/awt/Checkbox;

    invoke-virtual {v1, v5}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 73
    new-instance v5, Ljava/awt/Checkbox;

    const-string v6, "onLoop"

    const/4 v7, 0x0

    invoke-direct {v5, v6, v2, v7}, Ljava/awt/Checkbox;-><init>(Ljava/lang/String;Ljava/awt/CheckboxGroup;Z)V

    iput-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->sustainBox:Ljava/awt/Checkbox;

    .line 74
    iget-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->sustainBox:Ljava/awt/Checkbox;

    new-instance v6, Lcom/jsyn/swing/EnvelopeEditorPanel$2;

    invoke-direct {v6, v0}, Lcom/jsyn/swing/EnvelopeEditorPanel$2;-><init>(Lcom/jsyn/swing/EnvelopeEditorPanel;)V

    invoke-virtual {v5, v6}, Ljava/awt/Checkbox;->addItemListener(Ljava/awt/event/ItemListener;)V

    .line 80
    iget-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->sustainBox:Ljava/awt/Checkbox;

    invoke-virtual {v1, v5}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 82
    new-instance v5, Ljava/awt/Checkbox;

    const-string v6, "offLoop"

    invoke-direct {v5, v6, v2, v7}, Ljava/awt/Checkbox;-><init>(Ljava/lang/String;Ljava/awt/CheckboxGroup;Z)V

    iput-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->releaseBox:Ljava/awt/Checkbox;

    .line 83
    iget-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->releaseBox:Ljava/awt/Checkbox;

    new-instance v6, Lcom/jsyn/swing/EnvelopeEditorPanel$3;

    invoke-direct {v6, v0}, Lcom/jsyn/swing/EnvelopeEditorPanel$3;-><init>(Lcom/jsyn/swing/EnvelopeEditorPanel;)V

    invoke-virtual {v5, v6}, Ljava/awt/Checkbox;->addItemListener(Ljava/awt/event/ItemListener;)V

    .line 89
    iget-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->releaseBox:Ljava/awt/Checkbox;

    invoke-virtual {v1, v5}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 91
    new-instance v5, Ljava/awt/Checkbox;

    const-string v6, "AutoStop"

    invoke-direct {v5, v6, v7}, Ljava/awt/Checkbox;-><init>(Ljava/lang/String;Z)V

    iput-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->autoBox:Ljava/awt/Checkbox;

    .line 98
    new-instance v5, Ljava/awt/Button;

    const-string v6, "Y*2"

    invoke-direct {v5, v6}, Ljava/awt/Button;-><init>(Ljava/lang/String;)V

    iput-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->yUpButton:Ljava/awt/Button;

    invoke-virtual {v1, v5}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 99
    iget-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->yUpButton:Ljava/awt/Button;

    new-instance v6, Lcom/jsyn/swing/EnvelopeEditorPanel$4;

    invoke-direct {v6, v0}, Lcom/jsyn/swing/EnvelopeEditorPanel$4;-><init>(Lcom/jsyn/swing/EnvelopeEditorPanel;)V

    invoke-virtual {v5, v6}, Ljava/awt/Button;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 106
    new-instance v5, Ljava/awt/Button;

    const-string v6, "Y/2"

    invoke-direct {v5, v6}, Ljava/awt/Button;-><init>(Ljava/lang/String;)V

    iput-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->yDownButton:Ljava/awt/Button;

    invoke-virtual {v1, v5}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 107
    iget-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->yDownButton:Ljava/awt/Button;

    new-instance v6, Lcom/jsyn/swing/EnvelopeEditorPanel$5;

    invoke-direct {v6, v0}, Lcom/jsyn/swing/EnvelopeEditorPanel$5;-><init>(Lcom/jsyn/swing/EnvelopeEditorPanel;)V

    invoke-virtual {v5, v6}, Ljava/awt/Button;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 115
    iget-object v5, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    invoke-virtual {v5}, Lcom/jsyn/swing/EnvelopeEditorBox;->getPoints()Lcom/jsyn/swing/EnvelopePoints;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/jsyn/swing/EnvelopeEditorPanel;->getMaxEnvelopeValue(Lcom/jsyn/swing/EnvelopePoints;)D

    move-result-wide v5

    .line 116
    .local v5, "max":D
    iget-object v7, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    invoke-virtual {v7, v5, v6}, Lcom/jsyn/swing/EnvelopeEditorBox;->setMaxWorldY(D)V

    .line 117
    new-instance v7, Ljava/awt/Label;

    const-string v8, "YMax ="

    invoke-direct {v7, v8}, Ljava/awt/Label;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 118
    new-instance v7, Lcom/jsyn/swing/DoubleBoundedRangeModel;

    const-wide v14, 0x40f86a1000000000L    # 100001.0

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const-string v10, "YMax"

    const v11, 0x186a0

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    move-object v9, v7

    invoke-direct/range {v9 .. v17}, Lcom/jsyn/swing/DoubleBoundedRangeModel;-><init>(Ljava/lang/String;IDDD)V

    .line 120
    .local v7, "model":Lcom/jsyn/swing/DoubleBoundedRangeModel;
    new-instance v8, Lcom/jsyn/swing/DoubleBoundedTextField;

    const/16 v9, 0x8

    invoke-direct {v8, v7, v9}, Lcom/jsyn/swing/DoubleBoundedTextField;-><init>(Lcom/jsyn/swing/DoubleBoundedRangeModel;I)V

    iput-object v8, v0, Lcom/jsyn/swing/EnvelopeEditorPanel;->zoomField:Lcom/jsyn/swing/DoubleBoundedTextField;

    invoke-virtual {v1, v8}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 121
    new-instance v8, Lcom/jsyn/swing/EnvelopeEditorPanel$6;

    invoke-direct {v8, v0, v7}, Lcom/jsyn/swing/EnvelopeEditorPanel$6;-><init>(Lcom/jsyn/swing/EnvelopeEditorPanel;Lcom/jsyn/swing/DoubleBoundedRangeModel;)V

    invoke-virtual {v7, v8}, Lcom/jsyn/swing/DoubleBoundedRangeModel;->addChangeListener(Ljavax/swing/event/ChangeListener;)V

    .line 135
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorPanel;->validate()V

    .line 136
    return-void
.end method


# virtual methods
.method getMaxEnvelopeValue(Lcom/jsyn/swing/EnvelopePoints;)D
    .locals 6
    .param p1, "points"    # Lcom/jsyn/swing/EnvelopePoints;

    .line 142
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 143
    .local v0, "max":D
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {p1}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 144
    invoke-virtual {p1, v2}, Lcom/jsyn/swing/EnvelopePoints;->getValue(I)D

    move-result-wide v3

    .line 145
    .local v3, "value":D
    cmpl-double v5, v3, v0

    if-lez v5, :cond_0

    .line 146
    move-wide v0, v3

    .line 143
    .end local v3    # "value":D
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 149
    .end local v2    # "i":I
    :cond_1
    return-wide v0
.end method

.method scaleEnvelopeValues(D)V
    .locals 6
    .param p1, "scalar"    # D

    .line 156
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    invoke-virtual {v0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getPoints()Lcom/jsyn/swing/EnvelopePoints;

    move-result-object v0

    .line 157
    .local v0, "points":Lcom/jsyn/swing/EnvelopePoints;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_0

    .line 158
    invoke-virtual {v0, v1}, Lcom/jsyn/swing/EnvelopePoints;->getPoint(I)[D

    move-result-object v2

    .line 159
    .local v2, "dar":[D
    aget-wide v4, v2, v3

    mul-double/2addr v4, p1

    aput-wide v4, v2, v3

    .line 157
    .end local v2    # "dar":[D
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 161
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {v0, v3}, Lcom/jsyn/swing/EnvelopePoints;->setDirty(Z)V

    .line 162
    iget-object v1, p0, Lcom/jsyn/swing/EnvelopeEditorPanel;->editor:Lcom/jsyn/swing/EnvelopeEditorBox;

    invoke-virtual {v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->repaint()V

    .line 163
    return-void
.end method
