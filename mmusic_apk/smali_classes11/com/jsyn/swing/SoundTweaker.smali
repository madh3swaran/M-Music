.class public Lcom/jsyn/swing/SoundTweaker;
.super Ljavax/swing/JPanel;
.source "SoundTweaker.java"


# static fields
.field static logger:Ljava/util/logging/Logger;


# instance fields
.field private keyboard:Lcom/jsyn/swing/ASCIIMusicKeyboard;

.field private source:Lcom/jsyn/unitgen/UnitSource;

.field private synth:Lcom/jsyn/Synthesizer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lcom/jsyn/swing/SoundTweaker;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/jsyn/swing/SoundTweaker;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Lcom/jsyn/Synthesizer;Ljava/lang/String;Lcom/jsyn/unitgen/UnitSource;)V
    .locals 9
    .param p1, "synth"    # Lcom/jsyn/Synthesizer;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "source"    # Lcom/jsyn/unitgen/UnitSource;

    .line 44
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/jsyn/swing/SoundTweaker;->synth:Lcom/jsyn/Synthesizer;

    .line 46
    iput-object p3, p0, Lcom/jsyn/swing/SoundTweaker;->source:Lcom/jsyn/unitgen/UnitSource;

    .line 48
    new-instance v0, Ljava/awt/GridLayout;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Ljava/awt/GridLayout;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/SoundTweaker;->setLayout(Ljava/awt/LayoutManager;)V

    .line 50
    invoke-interface {p3}, Lcom/jsyn/unitgen/UnitSource;->getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v0

    .line 51
    .local v0, "ugen":Lcom/jsyn/unitgen/UnitGenerator;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 53
    .local v1, "sliders":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/awt/Component;>;"
    new-instance v2, Ljavax/swing/JLabel;

    invoke-direct {v2, p2}, Ljavax/swing/JLabel;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/jsyn/swing/SoundTweaker;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 55
    instance-of v2, p3, Lcom/jsyn/util/Instrument;

    if-eqz v2, :cond_0

    .line 56
    invoke-direct {p0}, Lcom/jsyn/swing/SoundTweaker;->createPolyphonicKeyboard()Lcom/jsyn/swing/ASCIIMusicKeyboard;

    move-result-object v2

    iput-object v2, p0, Lcom/jsyn/swing/SoundTweaker;->keyboard:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-virtual {p0, v2}, Lcom/jsyn/swing/SoundTweaker;->add(Ljava/awt/Component;)Ljava/awt/Component;

    goto :goto_0

    .line 57
    :cond_0
    instance-of v2, p3, Lcom/jsyn/unitgen/UnitVoice;

    if-eqz v2, :cond_1

    .line 58
    invoke-direct {p0}, Lcom/jsyn/swing/SoundTweaker;->createMonophonicKeyboard()Lcom/jsyn/swing/ASCIIMusicKeyboard;

    move-result-object v2

    iput-object v2, p0, Lcom/jsyn/swing/SoundTweaker;->keyboard:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-virtual {p0, v2}, Lcom/jsyn/swing/SoundTweaker;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 63
    :cond_1
    :goto_0
    invoke-virtual {v0}, Lcom/jsyn/unitgen/UnitGenerator;->getPorts()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jsyn/ports/UnitPort;

    .line 64
    .local v3, "port":Lcom/jsyn/ports/UnitPort;
    instance-of v4, v3, Lcom/jsyn/ports/UnitInputPort;

    if-eqz v4, :cond_3

    .line 65
    move-object v4, v3

    check-cast v4, Lcom/jsyn/ports/UnitInputPort;

    .line 68
    .local v4, "inputPort":Lcom/jsyn/ports/UnitInputPort;
    invoke-virtual {v4}, Lcom/jsyn/ports/UnitInputPort;->getMinimum()D

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmpl-double v5, v5, v7

    if-lez v5, :cond_2

    .line 69
    invoke-virtual {v4}, Lcom/jsyn/ports/UnitInputPort;->getMaximum()D

    move-result-wide v5

    invoke-virtual {v4}, Lcom/jsyn/ports/UnitInputPort;->getMinimum()D

    move-result-wide v7

    div-double/2addr v5, v7

    const-wide/high16 v7, 0x4010000000000000L    # 4.0

    cmpl-double v5, v5, v7

    if-lez v5, :cond_2

    .line 70
    invoke-static {v4}, Lcom/jsyn/swing/PortControllerFactory;->createExponentialPortSlider(Lcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/DoubleBoundedRangeSlider;

    move-result-object v5

    .local v5, "slider":Ljava/awt/Component;
    goto :goto_2

    .line 72
    .end local v5    # "slider":Ljava/awt/Component;
    :cond_2
    invoke-static {v4}, Lcom/jsyn/swing/PortControllerFactory;->createPortSlider(Lcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/DoubleBoundedRangeSlider;

    move-result-object v5

    .line 75
    .restart local v5    # "slider":Ljava/awt/Component;
    :goto_2
    invoke-virtual {p0, v5}, Lcom/jsyn/swing/SoundTweaker;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 76
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    .end local v3    # "port":Lcom/jsyn/ports/UnitPort;
    .end local v4    # "inputPort":Lcom/jsyn/ports/UnitInputPort;
    .end local v5    # "slider":Ljava/awt/Component;
    :cond_3
    goto :goto_1

    .line 80
    :cond_4
    iget-object v2, p0, Lcom/jsyn/swing/SoundTweaker;->keyboard:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    if-eqz v2, :cond_5

    .line 81
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/awt/Component;

    .line 82
    .local v3, "slider":Ljava/awt/Component;
    iget-object v4, p0, Lcom/jsyn/swing/SoundTweaker;->keyboard:Lcom/jsyn/swing/ASCIIMusicKeyboard;

    invoke-virtual {v4}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->getKeyListener()Ljava/awt/event/KeyListener;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/awt/Component;->addKeyListener(Ljava/awt/event/KeyListener;)V

    .line 83
    .end local v3    # "slider":Ljava/awt/Component;
    goto :goto_3

    .line 85
    :cond_5
    invoke-virtual {p0}, Lcom/jsyn/swing/SoundTweaker;->validate()V

    .line 86
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/swing/SoundTweaker;)Lcom/jsyn/Synthesizer;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/swing/SoundTweaker;

    .line 37
    iget-object v0, p0, Lcom/jsyn/swing/SoundTweaker;->synth:Lcom/jsyn/Synthesizer;

    return-object v0
.end method

.method static synthetic access$100(Lcom/jsyn/swing/SoundTweaker;)Lcom/jsyn/unitgen/UnitSource;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/swing/SoundTweaker;

    .line 37
    iget-object v0, p0, Lcom/jsyn/swing/SoundTweaker;->source:Lcom/jsyn/unitgen/UnitSource;

    return-object v0
.end method

.method private createMonophonicKeyboard()Lcom/jsyn/swing/ASCIIMusicKeyboard;
    .locals 1

    .line 106
    new-instance v0, Lcom/jsyn/swing/SoundTweaker$2;

    invoke-direct {v0, p0}, Lcom/jsyn/swing/SoundTweaker$2;-><init>(Lcom/jsyn/swing/SoundTweaker;)V

    return-object v0
.end method

.method private createPolyphonicKeyboard()Lcom/jsyn/swing/ASCIIMusicKeyboard;
    .locals 1

    .line 90
    new-instance v0, Lcom/jsyn/swing/SoundTweaker$1;

    invoke-direct {v0, p0}, Lcom/jsyn/swing/SoundTweaker$1;-><init>(Lcom/jsyn/swing/SoundTweaker;)V

    return-object v0
.end method
