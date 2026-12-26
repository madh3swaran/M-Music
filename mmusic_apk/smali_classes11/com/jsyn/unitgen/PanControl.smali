.class public Lcom/jsyn/unitgen/PanControl;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "PanControl.java"


# instance fields
.field public output:Lcom/jsyn/ports/UnitOutputPort;

.field public pan:Lcom/jsyn/ports/UnitInputPort;


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 42
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 43
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Pan"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PanControl;->pan:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PanControl;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 44
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    const-string v1, "Output"

    const-wide/16 v2, 0x0

    const/4 v4, 0x2

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/jsyn/ports/UnitOutputPort;-><init>(ILjava/lang/String;D)V

    iput-object v0, p0, Lcom/jsyn/unitgen/PanControl;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/PanControl;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 45
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 8
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 49
    iget-object v0, p0, Lcom/jsyn/unitgen/PanControl;->pan:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v0}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v0

    .line 50
    .local v0, "panPtr":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/PanControl;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v1

    .line 51
    .local v1, "output0s":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/PanControl;->output:Lcom/jsyn/ports/UnitOutputPort;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v2

    .line 53
    .local v2, "output1s":[D
    move v3, p1

    .local v3, "i":I
    :goto_0
    if-ge v3, p2, :cond_0

    .line 54
    aget-wide v4, v0, v3

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v4, v6

    add-double/2addr v4, v6

    .line 57
    .local v4, "gainB":D
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v4

    aput-wide v6, v1, v3

    .line 58
    aput-wide v4, v2, v3

    .line 53
    .end local v4    # "gainB":D
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 60
    .end local v3    # "i":I
    :cond_0
    return-void
.end method
