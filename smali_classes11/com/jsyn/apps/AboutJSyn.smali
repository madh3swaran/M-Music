.class public Lcom/jsyn/apps/AboutJSyn;
.super Ljavax/swing/JApplet;
.source "AboutJSyn.java"


# static fields
.field private static final serialVersionUID:J = -0x258753c853134439L


# instance fields
.field private lag:Lcom/jsyn/unitgen/LinearRamp;

.field private lineOut:Lcom/jsyn/unitgen/LineOut;

.field private osc1:Lcom/jsyn/unitgen/UnitOscillator;

.field private osc2:Lcom/jsyn/unitgen/UnitOscillator;

.field private synth:Lcom/jsyn/Synthesizer;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljavax/swing/JApplet;-><init>()V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 4
    .param p0, "args"    # [Ljava/lang/String;

    .line 107
    new-instance v0, Lcom/jsyn/apps/AboutJSyn;

    invoke-direct {v0}, Lcom/jsyn/apps/AboutJSyn;-><init>()V

    .line 108
    .local v0, "applet":Lcom/jsyn/apps/AboutJSyn;
    new-instance v1, Lcom/jsyn/swing/JAppletFrame;

    const-string v2, "About JSyn"

    invoke-direct {v1, v2, v0}, Lcom/jsyn/swing/JAppletFrame;-><init>(Ljava/lang/String;Ljavax/swing/JApplet;)V

    .line 109
    .local v1, "frame":Lcom/jsyn/swing/JAppletFrame;
    const/16 v2, 0x1b8

    const/16 v3, 0x12c

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/swing/JAppletFrame;->setSize(II)V

    .line 110
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/jsyn/swing/JAppletFrame;->setVisible(Z)V

    .line 111
    invoke-virtual {v1}, Lcom/jsyn/swing/JAppletFrame;->test()V

    .line 112
    return-void
.end method


# virtual methods
.method public init()V
    .locals 9

    .line 51
    invoke-static {}, Lcom/jsyn/JSyn;->createSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/apps/AboutJSyn;->synth:Lcom/jsyn/Synthesizer;

    .line 54
    iget-object v0, p0, Lcom/jsyn/apps/AboutJSyn;->synth:Lcom/jsyn/Synthesizer;

    new-instance v1, Lcom/jsyn/unitgen/SineOscillator;

    invoke-direct {v1}, Lcom/jsyn/unitgen/SineOscillator;-><init>()V

    iput-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->osc1:Lcom/jsyn/unitgen/UnitOscillator;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 55
    iget-object v0, p0, Lcom/jsyn/apps/AboutJSyn;->synth:Lcom/jsyn/Synthesizer;

    new-instance v1, Lcom/jsyn/unitgen/SineOscillator;

    invoke-direct {v1}, Lcom/jsyn/unitgen/SineOscillator;-><init>()V

    iput-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->osc2:Lcom/jsyn/unitgen/UnitOscillator;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 57
    iget-object v0, p0, Lcom/jsyn/apps/AboutJSyn;->synth:Lcom/jsyn/Synthesizer;

    new-instance v1, Lcom/jsyn/unitgen/LinearRamp;

    invoke-direct {v1}, Lcom/jsyn/unitgen/LinearRamp;-><init>()V

    iput-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->lag:Lcom/jsyn/unitgen/LinearRamp;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 59
    iget-object v0, p0, Lcom/jsyn/apps/AboutJSyn;->synth:Lcom/jsyn/Synthesizer;

    new-instance v1, Lcom/jsyn/unitgen/LineOut;

    invoke-direct {v1}, Lcom/jsyn/unitgen/LineOut;-><init>()V

    iput-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->lineOut:Lcom/jsyn/unitgen/LineOut;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 61
    iget-object v0, p0, Lcom/jsyn/apps/AboutJSyn;->osc1:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v0, v0, Lcom/jsyn/unitgen/UnitOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->lineOut:Lcom/jsyn/unitgen/LineOut;

    iget-object v1, v1, Lcom/jsyn/unitgen/LineOut;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 62
    iget-object v0, p0, Lcom/jsyn/apps/AboutJSyn;->osc2:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v0, v0, Lcom/jsyn/unitgen/UnitOscillator;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->lineOut:Lcom/jsyn/unitgen/LineOut;

    iget-object v1, v1, Lcom/jsyn/unitgen/LineOut;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1, v3}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 65
    new-instance v0, Ljava/awt/GridLayout;

    invoke-direct {v0, v2, v3}, Ljava/awt/GridLayout;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/jsyn/apps/AboutJSyn;->setLayout(Ljava/awt/LayoutManager;)V

    .line 67
    new-instance v0, Ljavax/swing/JPanel;

    invoke-direct {v0}, Ljavax/swing/JPanel;-><init>()V

    .line 68
    .local v0, "infoPanel":Ljavax/swing/JPanel;
    new-instance v1, Ljava/awt/GridLayout;

    invoke-direct {v1, v2, v3}, Ljava/awt/GridLayout;-><init>(II)V

    invoke-virtual {v0, v1}, Ljavax/swing/JPanel;->setLayout(Ljava/awt/LayoutManager;)V

    .line 69
    new-instance v1, Ljavax/swing/JLabel;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "About: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/jsyn/apps/AboutJSyn;->synth:Lcom/jsyn/Synthesizer;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v2}, Ljavax/swing/JLabel;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 70
    new-instance v1, Ljavax/swing/JLabel;

    const-string v3, "From: http://www.softsynth.com/"

    invoke-direct {v1, v3, v2}, Ljavax/swing/JLabel;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 71
    new-instance v1, Ljavax/swing/JLabel;

    const-string v3, "(C) 1997-2011 Mobileer Inc"

    invoke-direct {v1, v3, v2}, Ljavax/swing/JLabel;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 72
    invoke-virtual {p0, v0}, Lcom/jsyn/apps/AboutJSyn;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 75
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->lag:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v1, v1, Lcom/jsyn/unitgen/LinearRamp;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, p0, Lcom/jsyn/apps/AboutJSyn;->osc1:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v2, v2, Lcom/jsyn/unitgen/UnitOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 76
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->lag:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v1, v1, Lcom/jsyn/unitgen/LinearRamp;->output:Lcom/jsyn/ports/UnitOutputPort;

    iget-object v2, p0, Lcom/jsyn/apps/AboutJSyn;->osc2:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v2, v2, Lcom/jsyn/unitgen/UnitOscillator;->amplitude:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(Lcom/jsyn/ports/UnitInputPort;)V

    .line 77
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->lag:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v2, v1, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    const-wide v3, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 78
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->lag:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v1, v1, Lcom/jsyn/unitgen/LinearRamp;->time:Lcom/jsyn/ports/UnitInputPort;

    const-wide v2, 0x3fb999999999999aL    # 0.1

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/ports/UnitInputPort;->set(D)V

    .line 79
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->lag:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v1, v1, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    const-string v2, "Amplitude"

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitInputPort;->setName(Ljava/lang/String;)V

    .line 80
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->lag:Lcom/jsyn/unitgen/LinearRamp;

    iget-object v1, v1, Lcom/jsyn/unitgen/LinearRamp;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-static {v1}, Lcom/jsyn/swing/PortControllerFactory;->createExponentialPortSlider(Lcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/DoubleBoundedRangeSlider;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/jsyn/apps/AboutJSyn;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 82
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->osc1:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v2, v1, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-wide v5, 0x4072c00000000000L    # 300.0

    const-wide v7, 0x40a7700000000000L    # 3000.0

    const-wide/high16 v3, 0x4049000000000000L    # 50.0

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 83
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->osc1:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v1, v1, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-string v2, "Frequency (Left)"

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitInputPort;->setName(Ljava/lang/String;)V

    .line 84
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->osc1:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v1, v1, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-static {v1}, Lcom/jsyn/swing/PortControllerFactory;->createExponentialPortSlider(Lcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/DoubleBoundedRangeSlider;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/jsyn/apps/AboutJSyn;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 85
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->osc2:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v2, v1, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-wide v5, 0x4072e00000000000L    # 302.0

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 86
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->osc2:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v1, v1, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    const-string v2, "Frequency (Right)"

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitInputPort;->setName(Ljava/lang/String;)V

    .line 87
    iget-object v1, p0, Lcom/jsyn/apps/AboutJSyn;->osc2:Lcom/jsyn/unitgen/UnitOscillator;

    iget-object v1, v1, Lcom/jsyn/unitgen/UnitOscillator;->frequency:Lcom/jsyn/ports/UnitInputPort;

    invoke-static {v1}, Lcom/jsyn/swing/PortControllerFactory;->createExponentialPortSlider(Lcom/jsyn/ports/UnitInputPort;)Lcom/jsyn/swing/DoubleBoundedRangeSlider;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/jsyn/apps/AboutJSyn;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 88
    invoke-virtual {p0}, Lcom/jsyn/apps/AboutJSyn;->validate()V

    .line 89
    return-void
.end method

.method public start()V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/jsyn/apps/AboutJSyn;->synth:Lcom/jsyn/Synthesizer;

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->start()V

    .line 97
    iget-object v0, p0, Lcom/jsyn/apps/AboutJSyn;->lineOut:Lcom/jsyn/unitgen/LineOut;

    invoke-virtual {v0}, Lcom/jsyn/unitgen/LineOut;->start()V

    .line 98
    return-void
.end method

.method public stop()V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/jsyn/apps/AboutJSyn;->synth:Lcom/jsyn/Synthesizer;

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->stop()V

    .line 103
    return-void
.end method
