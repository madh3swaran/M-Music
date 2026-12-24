.class public Lcom/jsyn/swing/InstrumentBrowser;
.super Ljavax/swing/JPanel;
.source "InstrumentBrowser.java"


# instance fields
.field private library:Lcom/jsyn/util/InstrumentLibrary;

.field private listScroller2:Ljavax/swing/JScrollPane;

.field private listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/swing/PresetSelectionListener;",
            ">;"
        }
    .end annotation
.end field

.field private voiceDescription:Lcom/jsyn/util/VoiceDescription;


# direct methods
.method public constructor <init>(Lcom/jsyn/util/InstrumentLibrary;)V
    .locals 6
    .param p1, "library"    # Lcom/jsyn/util/InstrumentLibrary;

    .line 46
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/swing/InstrumentBrowser;->listeners:Ljava/util/ArrayList;

    .line 47
    iput-object p1, p0, Lcom/jsyn/swing/InstrumentBrowser;->library:Lcom/jsyn/util/InstrumentLibrary;

    .line 48
    new-instance v0, Ljavax/swing/JPanel;

    invoke-direct {v0}, Ljavax/swing/JPanel;-><init>()V

    .line 49
    .local v0, "horizontalPanel":Ljavax/swing/JPanel;
    new-instance v1, Ljava/awt/GridLayout;

    const/4 v2, 0x1

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Ljava/awt/GridLayout;-><init>(II)V

    invoke-virtual {v0, v1}, Ljavax/swing/JPanel;->setLayout(Ljava/awt/LayoutManager;)V

    .line 51
    new-instance v1, Ljavax/swing/JList;

    invoke-interface {p1}, Lcom/jsyn/util/InstrumentLibrary;->getVoiceDescriptions()[Lcom/jsyn/util/VoiceDescription;

    move-result-object v2

    invoke-direct {v1, v2}, Ljavax/swing/JList;-><init>([Ljava/lang/Object;)V

    .line 52
    .local v1, "instrumentList":Ljavax/swing/JList;, "Ljavax/swing/JList<Lcom/jsyn/util/VoiceDescription;>;"
    invoke-direct {p0, v1}, Lcom/jsyn/swing/InstrumentBrowser;->setupList(Ljavax/swing/JList;)V

    .line 53
    new-instance v2, Lcom/jsyn/swing/InstrumentBrowser$1;

    invoke-direct {v2, p0, v1}, Lcom/jsyn/swing/InstrumentBrowser$1;-><init>(Lcom/jsyn/swing/InstrumentBrowser;Ljavax/swing/JList;)V

    invoke-virtual {v1, v2}, Ljavax/swing/JList;->addListSelectionListener(Ljavax/swing/event/ListSelectionListener;)V

    .line 65
    new-instance v2, Ljavax/swing/JScrollPane;

    invoke-direct {v2, v1}, Ljavax/swing/JScrollPane;-><init>(Ljava/awt/Component;)V

    .line 66
    .local v2, "listScroller1":Ljavax/swing/JScrollPane;
    new-instance v3, Ljava/awt/Dimension;

    const/16 v4, 0xfa

    const/16 v5, 0x78

    invoke-direct {v3, v4, v5}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v2, v3}, Ljavax/swing/JScrollPane;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 67
    invoke-virtual {p0, v2}, Lcom/jsyn/swing/InstrumentBrowser;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 69
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljavax/swing/JList;->setSelectedIndex(I)V

    .line 70
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/swing/InstrumentBrowser;I)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/swing/InstrumentBrowser;
    .param p1, "x1"    # I

    .line 40
    invoke-direct {p0, p1}, Lcom/jsyn/swing/InstrumentBrowser;->showPresetList(I)V

    return-void
.end method

.method static synthetic access$100(Lcom/jsyn/swing/InstrumentBrowser;)Lcom/jsyn/util/VoiceDescription;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/swing/InstrumentBrowser;

    .line 40
    iget-object v0, p0, Lcom/jsyn/swing/InstrumentBrowser;->voiceDescription:Lcom/jsyn/util/VoiceDescription;

    return-object v0
.end method

.method static synthetic access$200(Lcom/jsyn/swing/InstrumentBrowser;Lcom/jsyn/util/VoiceDescription;I)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/swing/InstrumentBrowser;
    .param p1, "x1"    # Lcom/jsyn/util/VoiceDescription;
    .param p2, "x2"    # I

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/jsyn/swing/InstrumentBrowser;->firePresetSelectionListeners(Lcom/jsyn/util/VoiceDescription;I)V

    return-void
.end method

.method private firePresetSelectionListeners(Lcom/jsyn/util/VoiceDescription;I)V
    .locals 2
    .param p1, "voiceDescription"    # Lcom/jsyn/util/VoiceDescription;
    .param p2, "presetIndex"    # I

    .line 81
    iget-object v0, p0, Lcom/jsyn/swing/InstrumentBrowser;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/swing/PresetSelectionListener;

    .line 82
    .local v1, "listener":Lcom/jsyn/swing/PresetSelectionListener;
    invoke-interface {v1, p1, p2}, Lcom/jsyn/swing/PresetSelectionListener;->presetSelected(Lcom/jsyn/util/VoiceDescription;I)V

    .line 83
    .end local v1    # "listener":Lcom/jsyn/swing/PresetSelectionListener;
    goto :goto_0

    .line 84
    :cond_0
    return-void
.end method

.method private setupList(Ljavax/swing/JList;)V
    .locals 1
    .param p1, "list"    # Ljavax/swing/JList;

    .line 113
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljavax/swing/JList;->setSelectionMode(I)V

    .line 114
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljavax/swing/JList;->setLayoutOrientation(I)V

    .line 115
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Ljavax/swing/JList;->setVisibleRowCount(I)V

    .line 116
    return-void
.end method

.method private showPresetList(I)V
    .locals 5
    .param p1, "n"    # I

    .line 87
    iget-object v0, p0, Lcom/jsyn/swing/InstrumentBrowser;->listScroller2:Ljavax/swing/JScrollPane;

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/jsyn/swing/InstrumentBrowser;->listScroller2:Ljavax/swing/JScrollPane;

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/InstrumentBrowser;->remove(Ljava/awt/Component;)V

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/jsyn/swing/InstrumentBrowser;->library:Lcom/jsyn/util/InstrumentLibrary;

    invoke-interface {v0}, Lcom/jsyn/util/InstrumentLibrary;->getVoiceDescriptions()[Lcom/jsyn/util/VoiceDescription;

    move-result-object v0

    aget-object v0, v0, p1

    iput-object v0, p0, Lcom/jsyn/swing/InstrumentBrowser;->voiceDescription:Lcom/jsyn/util/VoiceDescription;

    .line 91
    new-instance v0, Ljavax/swing/JList;

    iget-object v1, p0, Lcom/jsyn/swing/InstrumentBrowser;->voiceDescription:Lcom/jsyn/util/VoiceDescription;

    invoke-virtual {v1}, Lcom/jsyn/util/VoiceDescription;->getPresetNames()[Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljavax/swing/JList;-><init>([Ljava/lang/Object;)V

    .line 92
    .local v0, "presetList":Ljavax/swing/JList;, "Ljavax/swing/JList<Ljava/lang/String;>;"
    invoke-direct {p0, v0}, Lcom/jsyn/swing/InstrumentBrowser;->setupList(Ljavax/swing/JList;)V

    .line 93
    new-instance v1, Lcom/jsyn/swing/InstrumentBrowser$2;

    invoke-direct {v1, p0, v0}, Lcom/jsyn/swing/InstrumentBrowser$2;-><init>(Lcom/jsyn/swing/InstrumentBrowser;Ljavax/swing/JList;)V

    invoke-virtual {v0, v1}, Ljavax/swing/JList;->addListSelectionListener(Ljavax/swing/event/ListSelectionListener;)V

    .line 105
    new-instance v1, Ljavax/swing/JScrollPane;

    invoke-direct {v1, v0}, Ljavax/swing/JScrollPane;-><init>(Ljava/awt/Component;)V

    iput-object v1, p0, Lcom/jsyn/swing/InstrumentBrowser;->listScroller2:Ljavax/swing/JScrollPane;

    .line 106
    iget-object v1, p0, Lcom/jsyn/swing/InstrumentBrowser;->listScroller2:Ljavax/swing/JScrollPane;

    new-instance v2, Ljava/awt/Dimension;

    const/16 v3, 0xfa

    const/16 v4, 0x78

    invoke-direct {v2, v3, v4}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v1, v2}, Ljavax/swing/JScrollPane;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 107
    iget-object v1, p0, Lcom/jsyn/swing/InstrumentBrowser;->listScroller2:Ljavax/swing/JScrollPane;

    invoke-virtual {p0, v1}, Lcom/jsyn/swing/InstrumentBrowser;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 108
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljavax/swing/JList;->setSelectedIndex(I)V

    .line 109
    invoke-virtual {p0}, Lcom/jsyn/swing/InstrumentBrowser;->validate()V

    .line 110
    return-void
.end method


# virtual methods
.method public addPresetSelectionListener(Lcom/jsyn/swing/PresetSelectionListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/jsyn/swing/PresetSelectionListener;

    .line 73
    iget-object v0, p0, Lcom/jsyn/swing/InstrumentBrowser;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 74
    return-void
.end method

.method public removePresetSelectionListener(Lcom/jsyn/swing/PresetSelectionListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/jsyn/swing/PresetSelectionListener;

    .line 77
    iget-object v0, p0, Lcom/jsyn/swing/InstrumentBrowser;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 78
    return-void
.end method
