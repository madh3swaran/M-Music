.class public Lcom/jsyn/scope/swing/MultipleWaveDisplay;
.super Ljavax/swing/JPanel;
.source "MultipleWaveDisplay.java"


# static fields
.field private static final serialVersionUID:J = -0x4792c1463309f175L


# instance fields
.field private defaultColors:[Ljava/awt/Color;

.field private waveTraceViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/scope/swing/WaveTraceView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 38
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->waveTraceViews:Ljava/util/ArrayList;

    .line 34
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/awt/Color;

    const/4 v1, 0x0

    sget-object v2, Ljava/awt/Color;->BLUE:Ljava/awt/Color;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Ljava/awt/Color;->RED:Ljava/awt/Color;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Ljava/awt/Color;->BLACK:Ljava/awt/Color;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Ljava/awt/Color;->MAGENTA:Ljava/awt/Color;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Ljava/awt/Color;->GREEN:Ljava/awt/Color;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Ljava/awt/Color;->ORANGE:Ljava/awt/Color;

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->defaultColors:[Ljava/awt/Color;

    .line 39
    sget-object v0, Ljava/awt/Color;->WHITE:Ljava/awt/Color;

    invoke-virtual {p0, v0}, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->setBackground(Ljava/awt/Color;)V

    .line 40
    return-void
.end method


# virtual methods
.method public addWaveTrace(Lcom/jsyn/scope/swing/WaveTraceView;)V
    .locals 3
    .param p1, "waveTraceView"    # Lcom/jsyn/scope/swing/WaveTraceView;

    .line 43
    invoke-virtual {p1}, Lcom/jsyn/scope/swing/WaveTraceView;->getColor()Ljava/awt/Color;

    move-result-object v0

    if-nez v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->defaultColors:[Ljava/awt/Color;

    iget-object v1, p0, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->waveTraceViews:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, p0, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->defaultColors:[Ljava/awt/Color;

    array-length v2, v2

    rem-int/2addr v1, v2

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Lcom/jsyn/scope/swing/WaveTraceView;->setColor(Ljava/awt/Color;)V

    .line 46
    :cond_0
    iget-object v0, p0, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->waveTraceViews:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 47
    return-void
.end method

.method public paintComponent(Ljava/awt/Graphics;)V
    .locals 6
    .param p1, "g"    # Ljava/awt/Graphics;

    .line 51
    invoke-super {p0, p1}, Ljavax/swing/JPanel;->paintComponent(Ljava/awt/Graphics;)V

    .line 52
    invoke-virtual {p0}, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->getWidth()I

    move-result v0

    .line 53
    .local v0, "width":I
    invoke-virtual {p0}, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->getHeight()I

    move-result v1

    .line 54
    .local v1, "height":I
    iget-object v2, p0, Lcom/jsyn/scope/swing/MultipleWaveDisplay;->waveTraceViews:Ljava/util/ArrayList;

    const/4 v3, 0x0

    new-array v4, v3, [Lcom/jsyn/scope/swing/WaveTraceView;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/jsyn/scope/swing/WaveTraceView;

    array-length v4, v2

    :goto_0
    if-ge v3, v4, :cond_0

    aget-object v5, v2, v3

    .line 55
    .local v5, "waveTraceView":Lcom/jsyn/scope/swing/WaveTraceView;
    invoke-virtual {v5, p1, v0, v1}, Lcom/jsyn/scope/swing/WaveTraceView;->drawWave(Ljava/awt/Graphics;II)V

    .line 54
    .end local v5    # "waveTraceView":Lcom/jsyn/scope/swing/WaveTraceView;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 57
    :cond_0
    return-void
.end method
