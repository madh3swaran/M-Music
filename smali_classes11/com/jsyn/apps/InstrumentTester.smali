.class public Lcom/jsyn/apps/InstrumentTester;
.super Ljavax/swing/JApplet;
.source "InstrumentTester.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/apps/InstrumentTester$CustomReceiver;,
        Lcom/jsyn/apps/InstrumentTester$MyParser;
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x258753c853134439L


# instance fields
.field protected instrument:Lcom/jsyn/util/PolyphonicInstrument;

.field private lineOut:Lcom/jsyn/unitgen/LineOut;

.field private messageParser:Lcom/jsyn/apps/InstrumentTester$MyParser;

.field private synth:Lcom/jsyn/Synthesizer;

.field private tweaker:Lcom/jsyn/swing/SoundTweaker;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljavax/swing/JApplet;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/apps/InstrumentTester;)Lcom/jsyn/Synthesizer;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/apps/InstrumentTester;

    .line 52
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->synth:Lcom/jsyn/Synthesizer;

    return-object v0
.end method

.method static synthetic access$100(Lcom/jsyn/apps/InstrumentTester;)Lcom/jsyn/apps/InstrumentTester$MyParser;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/apps/InstrumentTester;

    .line 52
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->messageParser:Lcom/jsyn/apps/InstrumentTester$MyParser;

    return-object v0
.end method

.method static synthetic access$200(Lcom/jsyn/apps/InstrumentTester;Lcom/jsyn/unitgen/UnitSource;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/apps/InstrumentTester;
    .param p1, "x1"    # Lcom/jsyn/unitgen/UnitSource;
    .param p2, "x2"    # Ljava/lang/String;

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/jsyn/apps/InstrumentTester;->useSource(Lcom/jsyn/unitgen/UnitSource;Ljava/lang/String;)V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 4
    .param p0, "args"    # [Ljava/lang/String;

    .line 199
    new-instance v0, Lcom/jsyn/apps/InstrumentTester;

    invoke-direct {v0}, Lcom/jsyn/apps/InstrumentTester;-><init>()V

    .line 200
    .local v0, "applet":Lcom/jsyn/apps/InstrumentTester;
    new-instance v1, Lcom/jsyn/swing/JAppletFrame;

    const-string v2, "InstrumentTester"

    invoke-direct {v1, v2, v0}, Lcom/jsyn/swing/JAppletFrame;-><init>(Ljava/lang/String;Ljavax/swing/JApplet;)V

    .line 201
    .local v1, "frame":Lcom/jsyn/swing/JAppletFrame;
    const/16 v2, 0x258

    const/16 v3, 0x320

    invoke-virtual {v1, v2, v3}, Lcom/jsyn/swing/JAppletFrame;->setSize(II)V

    .line 202
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/jsyn/swing/JAppletFrame;->setVisible(Z)V

    .line 203
    invoke-virtual {v1}, Lcom/jsyn/swing/JAppletFrame;->test()V

    .line 204
    return-void
.end method

.method private useSource(Lcom/jsyn/unitgen/UnitSource;Ljava/lang/String;)V
    .locals 4
    .param p1, "voice"    # Lcom/jsyn/unitgen/UnitSource;
    .param p2, "title"    # Ljava/lang/String;

    .line 161
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->lineOut:Lcom/jsyn/unitgen/LineOut;

    iget-object v0, v0, Lcom/jsyn/unitgen/LineOut;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->disconnectAll(I)V

    .line 162
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->lineOut:Lcom/jsyn/unitgen/LineOut;

    iget-object v0, v0, Lcom/jsyn/unitgen/LineOut;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/jsyn/ports/UnitInputPort;->disconnectAll(I)V

    .line 165
    invoke-interface {p1}, Lcom/jsyn/unitgen/UnitSource;->getOutput()Lcom/jsyn/ports/UnitOutputPort;

    move-result-object v0

    iget-object v3, p0, Lcom/jsyn/apps/InstrumentTester;->lineOut:Lcom/jsyn/unitgen/LineOut;

    iget-object v3, v3, Lcom/jsyn/unitgen/LineOut;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v3, v1}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 166
    invoke-interface {p1}, Lcom/jsyn/unitgen/UnitSource;->getOutput()Lcom/jsyn/ports/UnitOutputPort;

    move-result-object v0

    iget-object v3, p0, Lcom/jsyn/apps/InstrumentTester;->lineOut:Lcom/jsyn/unitgen/LineOut;

    iget-object v3, v3, Lcom/jsyn/unitgen/LineOut;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0, v1, v3, v2}, Lcom/jsyn/ports/UnitOutputPort;->connect(ILcom/jsyn/ports/UnitInputPort;I)V

    .line 168
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->tweaker:Lcom/jsyn/swing/SoundTweaker;

    if-eqz v0, :cond_0

    .line 169
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->tweaker:Lcom/jsyn/swing/SoundTweaker;

    invoke-virtual {p0, v0}, Lcom/jsyn/apps/InstrumentTester;->remove(Ljava/awt/Component;)V

    .line 172
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->synth:Lcom/jsyn/Synthesizer;

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 173
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->synth:Lcom/jsyn/Synthesizer;

    const-wide v1, 0x3fb999999999999aL    # 0.1

    invoke-interface {v0, v1, v2}, Lcom/jsyn/Synthesizer;->sleepFor(D)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    :cond_1
    goto :goto_0

    .line 175
    :catch_0
    move-exception v0

    .line 176
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 178
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_0
    new-instance v0, Lcom/jsyn/swing/SoundTweaker;

    iget-object v1, p0, Lcom/jsyn/apps/InstrumentTester;->synth:Lcom/jsyn/Synthesizer;

    invoke-direct {v0, v1, p2, p1}, Lcom/jsyn/swing/SoundTweaker;-><init>(Lcom/jsyn/Synthesizer;Ljava/lang/String;Lcom/jsyn/unitgen/UnitSource;)V

    iput-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->tweaker:Lcom/jsyn/swing/SoundTweaker;

    .line 179
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->tweaker:Lcom/jsyn/swing/SoundTweaker;

    const-string v1, "Center"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/apps/InstrumentTester;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 180
    invoke-virtual {p0}, Lcom/jsyn/apps/InstrumentTester;->validate()V

    .line 181
    return-void
.end method


# virtual methods
.method public init()V
    .locals 2

    .line 119
    new-instance v0, Ljava/awt/BorderLayout;

    invoke-direct {v0}, Ljava/awt/BorderLayout;-><init>()V

    invoke-virtual {p0, v0}, Lcom/jsyn/apps/InstrumentTester;->setLayout(Ljava/awt/LayoutManager;)V

    .line 121
    invoke-static {}, Lcom/jsyn/JSyn;->createSynthesizer()Lcom/jsyn/Synthesizer;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->synth:Lcom/jsyn/Synthesizer;

    .line 122
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->synth:Lcom/jsyn/Synthesizer;

    new-instance v1, Lcom/jsyn/unitgen/LineOut;

    invoke-direct {v1}, Lcom/jsyn/unitgen/LineOut;-><init>()V

    iput-object v1, p0, Lcom/jsyn/apps/InstrumentTester;->lineOut:Lcom/jsyn/unitgen/LineOut;

    invoke-interface {v0, v1}, Lcom/jsyn/Synthesizer;->add(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 124
    new-instance v0, Lcom/jsyn/swing/InstrumentBrowser;

    new-instance v1, Lcom/jsyn/instruments/JSynInstrumentLibrary;

    invoke-direct {v1}, Lcom/jsyn/instruments/JSynInstrumentLibrary;-><init>()V

    invoke-direct {v0, v1}, Lcom/jsyn/swing/InstrumentBrowser;-><init>(Lcom/jsyn/util/InstrumentLibrary;)V

    .line 125
    .local v0, "browser":Lcom/jsyn/swing/InstrumentBrowser;
    new-instance v1, Lcom/jsyn/apps/InstrumentTester$1;

    invoke-direct {v1, p0}, Lcom/jsyn/apps/InstrumentTester$1;-><init>(Lcom/jsyn/apps/InstrumentTester;)V

    invoke-virtual {v0, v1}, Lcom/jsyn/swing/InstrumentBrowser;->addPresetSelectionListener(Lcom/jsyn/swing/PresetSelectionListener;)V

    .line 141
    const-string v1, "North"

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/apps/InstrumentTester;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 144
    :try_start_0
    invoke-virtual {p0}, Lcom/jsyn/apps/InstrumentTester;->setupMidiKeyboard()I
    :try_end_0
    .catch Ljavax/sound/midi/MidiUnavailableException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 154
    :goto_0
    goto :goto_1

    .line 151
    :catch_0
    move-exception v1

    .line 153
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    .line 148
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :catch_1
    move-exception v1

    .line 150
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .end local v1    # "e":Ljava/io/IOException;
    goto :goto_0

    .line 145
    :catch_2
    move-exception v1

    .line 147
    .local v1, "e":Ljavax/sound/midi/MidiUnavailableException;
    invoke-virtual {v1}, Ljavax/sound/midi/MidiUnavailableException;->printStackTrace()V

    .end local v1    # "e":Ljavax/sound/midi/MidiUnavailableException;
    goto :goto_0

    .line 156
    :goto_1
    invoke-virtual {p0}, Lcom/jsyn/apps/InstrumentTester;->validate()V

    .line 157
    return-void
.end method

.method public setupMidiKeyboard()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/sound/midi/MidiUnavailableException;,
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 97
    new-instance v0, Lcom/jsyn/apps/InstrumentTester$MyParser;

    invoke-direct {v0, p0}, Lcom/jsyn/apps/InstrumentTester$MyParser;-><init>(Lcom/jsyn/apps/InstrumentTester;)V

    iput-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->messageParser:Lcom/jsyn/apps/InstrumentTester$MyParser;

    .line 99
    const/4 v0, 0x2

    .line 100
    .local v0, "result":I
    invoke-static {}, Lcom/jsyn/devices/javasound/MidiDeviceTools;->findKeyboard()Ljavax/sound/midi/MidiDevice;

    move-result-object v1

    .line 101
    .local v1, "keyboard":Ljavax/sound/midi/MidiDevice;
    new-instance v2, Lcom/jsyn/apps/InstrumentTester$CustomReceiver;

    invoke-direct {v2, p0}, Lcom/jsyn/apps/InstrumentTester$CustomReceiver;-><init>(Lcom/jsyn/apps/InstrumentTester;)V

    .line 103
    .local v2, "receiver":Ljavax/sound/midi/Receiver;
    if-eqz v1, :cond_0

    .line 105
    invoke-interface {v1}, Ljavax/sound/midi/MidiDevice;->open()V

    .line 108
    invoke-interface {v1}, Ljavax/sound/midi/MidiDevice;->getTransmitter()Ljavax/sound/midi/Transmitter;

    move-result-object v3

    invoke-interface {v3, v2}, Ljavax/sound/midi/Transmitter;->setReceiver(Ljavax/sound/midi/Receiver;)V

    .line 109
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Play MIDI keyboard: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v1}, Ljavax/sound/midi/MidiDevice;->getDeviceInfo()Ljavax/sound/midi/MidiDevice$Info;

    move-result-object v5

    invoke-virtual {v5}, Ljavax/sound/midi/MidiDevice$Info;->getDescription()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 110
    const/4 v0, 0x0

    goto :goto_0

    .line 112
    :cond_0
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "Could not find a keyboard."

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 114
    :goto_0
    return v0
.end method

.method public start()V
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->synth:Lcom/jsyn/Synthesizer;

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->start()V

    .line 189
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->lineOut:Lcom/jsyn/unitgen/LineOut;

    invoke-virtual {v0}, Lcom/jsyn/unitgen/LineOut;->start()V

    .line 190
    return-void
.end method

.method public stop()V
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/jsyn/apps/InstrumentTester;->synth:Lcom/jsyn/Synthesizer;

    invoke-interface {v0}, Lcom/jsyn/Synthesizer;->stop()V

    .line 195
    return-void
.end method
