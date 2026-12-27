.class public abstract Lcom/jsyn/swing/ASCIIMusicKeyboard;
.super Ljavax/swing/JPanel;
.source "ASCIIMusicKeyboard.java"


# static fields
.field public static final PENTATONIC_KEYS:Ljava/lang/String; = "zxcvbasdfgqwert12345"

.field public static final SEPTATONIC_KEYS:Ljava/lang/String; = "zxcvbnmasdfghjqwertyu1234567890"


# instance fields
.field private basePitch:I

.field private final countLabel:Ljavax/swing/JLabel;

.field private final focusButton:Ljavax/swing/JButton;

.field private final keyListener:Ljava/awt/event/KeyListener;

.field private keyboardLayout:Ljava/lang/String;

.field private offCount:I

.field private onCount:I

.field private final onKeys:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private pressedCount:I

.field private final pressedKeys:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private releasedCount:I

.field private final sustainBox:Ljavax/swing/JCheckBox;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 43
    const-string v0, "zxcvbnmasdfghjqwertyu1234567890"

    iput-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->keyboardLayout:Ljava/lang/String;

    .line 44
    const/16 v0, 0x30

    iput v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->basePitch:I

    .line 51
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->pressedKeys:Ljava/util/HashSet;

    .line 52
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->onKeys:Ljava/util/HashSet;

    .line 55
    new-instance v0, Ljavax/swing/JButton;

    const-string v1, "Click here to play ASCII keys."

    invoke-direct {v0, v1}, Ljavax/swing/JButton;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->focusButton:Ljavax/swing/JButton;

    .line 56
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->focusButton:Ljavax/swing/JButton;

    new-instance v1, Lcom/jsyn/swing/ASCIIMusicKeyboard$1;

    invoke-direct {v1, p0}, Lcom/jsyn/swing/ASCIIMusicKeyboard$1;-><init>(Lcom/jsyn/swing/ASCIIMusicKeyboard;)V

    invoke-virtual {v0, v1}, Ljavax/swing/JButton;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 61
    new-instance v0, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;

    invoke-direct {v0, p0}, Lcom/jsyn/swing/ASCIIMusicKeyboard$2;-><init>(Lcom/jsyn/swing/ASCIIMusicKeyboard;)V

    iput-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->keyListener:Ljava/awt/event/KeyListener;

    .line 98
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->focusButton:Ljavax/swing/JButton;

    iget-object v1, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->keyListener:Ljava/awt/event/KeyListener;

    invoke-virtual {v0, v1}, Ljavax/swing/JButton;->addKeyListener(Ljava/awt/event/KeyListener;)V

    .line 99
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->focusButton:Ljavax/swing/JButton;

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 101
    new-instance v0, Ljavax/swing/JCheckBox;

    const-string v1, "sustain"

    invoke-direct {v0, v1}, Ljavax/swing/JCheckBox;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->sustainBox:Ljavax/swing/JCheckBox;

    .line 102
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->sustainBox:Ljavax/swing/JCheckBox;

    new-instance v1, Lcom/jsyn/swing/ASCIIMusicKeyboard$3;

    invoke-direct {v1, p0}, Lcom/jsyn/swing/ASCIIMusicKeyboard$3;-><init>(Lcom/jsyn/swing/ASCIIMusicKeyboard;)V

    invoke-virtual {v0, v1}, Ljavax/swing/JCheckBox;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 113
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->sustainBox:Ljavax/swing/JCheckBox;

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 114
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->sustainBox:Ljavax/swing/JCheckBox;

    iget-object v1, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->keyListener:Ljava/awt/event/KeyListener;

    invoke-virtual {v0, v1}, Ljavax/swing/JCheckBox;->addKeyListener(Ljava/awt/event/KeyListener;)V

    .line 116
    new-instance v0, Ljavax/swing/JLabel;

    const-string v1, "0"

    invoke-direct {v0, v1}, Ljavax/swing/JLabel;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->countLabel:Ljavax/swing/JLabel;

    .line 117
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->countLabel:Ljavax/swing/JLabel;

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 118
    return-void
.end method

.method static synthetic access$000(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/swing/ASCIIMusicKeyboard;

    .line 37
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->keyboardLayout:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/util/HashSet;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/swing/ASCIIMusicKeyboard;

    .line 37
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->pressedKeys:Ljava/util/HashSet;

    return-object v0
.end method

.method static synthetic access$208(Lcom/jsyn/swing/ASCIIMusicKeyboard;)I
    .locals 2
    .param p0, "x0"    # Lcom/jsyn/swing/ASCIIMusicKeyboard;

    .line 37
    iget v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->onCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->onCount:I

    return v0
.end method

.method static synthetic access$300(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljava/util/HashSet;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/swing/ASCIIMusicKeyboard;

    .line 37
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->onKeys:Ljava/util/HashSet;

    return-object v0
.end method

.method static synthetic access$408(Lcom/jsyn/swing/ASCIIMusicKeyboard;)I
    .locals 2
    .param p0, "x0"    # Lcom/jsyn/swing/ASCIIMusicKeyboard;

    .line 37
    iget v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->pressedCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->pressedCount:I

    return v0
.end method

.method static synthetic access$500(Lcom/jsyn/swing/ASCIIMusicKeyboard;)Ljavax/swing/JCheckBox;
    .locals 1
    .param p0, "x0"    # Lcom/jsyn/swing/ASCIIMusicKeyboard;

    .line 37
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->sustainBox:Ljavax/swing/JCheckBox;

    return-object v0
.end method

.method static synthetic access$600(Lcom/jsyn/swing/ASCIIMusicKeyboard;I)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/swing/ASCIIMusicKeyboard;
    .param p1, "x1"    # I

    .line 37
    invoke-direct {p0, p1}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->noteOffInternal(I)V

    return-void
.end method

.method static synthetic access$708(Lcom/jsyn/swing/ASCIIMusicKeyboard;)I
    .locals 2
    .param p0, "x0"    # Lcom/jsyn/swing/ASCIIMusicKeyboard;

    .line 37
    iget v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->releasedCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->releasedCount:I

    return v0
.end method

.method private noteOffInternal(I)V
    .locals 1
    .param p1, "idx"    # I

    .line 121
    invoke-virtual {p0, p1}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->convertIndexToPitch(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/ASCIIMusicKeyboard;->keyOff(I)V

    .line 122
    iget v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->offCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->offCount:I

    .line 123
    return-void
.end method


# virtual methods
.method public convertIndexToPitch(I)I
    .locals 5
    .param p1, "keyIndex"    # I

    .line 133
    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    .line 136
    .local v0, "scale":[I
    array-length v1, v0

    div-int v1, p1, v1

    .line 137
    .local v1, "octave":I
    array-length v2, v0

    rem-int v2, p1, v2

    .line 138
    .local v2, "idx":I
    mul-int/lit8 v3, v1, 0xc

    aget v4, v0, v2

    add-int/2addr v3, v4

    .line 139
    .local v3, "pitch":I
    iget v4, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->basePitch:I

    add-int/2addr v4, v3

    return v4

    nop

    :array_0
    .array-data 4
        0x0
        0x2
        0x4
        0x5
        0x7
        0x9
        0xb
    .end array-data
.end method

.method public getBasePitch()I
    .locals 1

    .line 174
    iget v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->basePitch:I

    return v0
.end method

.method public getKeyListener()Ljava/awt/event/KeyListener;
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->keyListener:Ljava/awt/event/KeyListener;

    return-object v0
.end method

.method public getKeyboardLayout()Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->keyboardLayout:Ljava/lang/String;

    return-object v0
.end method

.method public abstract keyOff(I)V
.end method

.method public abstract keyOn(I)V
.end method

.method public setBasePitch(I)V
    .locals 0
    .param p1, "basePitch"    # I

    .line 183
    iput p1, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->basePitch:I

    .line 184
    return-void
.end method

.method public setKeyboardLayout(Ljava/lang/String;)V
    .locals 0
    .param p1, "keyboardLayout"    # Ljava/lang/String;

    .line 170
    iput-object p1, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->keyboardLayout:Ljava/lang/String;

    .line 171
    return-void
.end method

.method protected updateCountLabel()V
    .locals 4

    .line 126
    iget-object v0, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->countLabel:Ljavax/swing/JLabel;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->onCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->offCount:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->pressedCount:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/jsyn/swing/ASCIIMusicKeyboard;->releasedCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljavax/swing/JLabel;->setText(Ljava/lang/String;)V

    .line 127
    return-void
.end method
