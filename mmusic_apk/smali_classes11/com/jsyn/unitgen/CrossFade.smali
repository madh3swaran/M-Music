.class public Lcom/jsyn/unitgen/CrossFade;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "CrossFade.java"


# instance fields
.field public fade:Lcom/jsyn/ports/UnitInputPort;

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 40
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 41
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x2

    const-string v2, "Input"

    invoke-direct {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/CrossFade;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/CrossFade;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 42
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const-string v1, "Fade"

    invoke-direct {v0, v1}, Lcom/jsyn/ports/UnitInputPort;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/CrossFade;->fade:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/CrossFade;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 43
    iget-object v2, p0, Lcom/jsyn/unitgen/CrossFade;->fade:Lcom/jsyn/ports/UnitInputPort;

    const-wide/16 v5, 0x0

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/ports/UnitInputPort;->setup(DDD)V

    .line 44
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    invoke-direct {v0}, Lcom/jsyn/ports/UnitOutputPort;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/CrossFade;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/CrossFade;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 45
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 11
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 49
    iget-object v0, p0, Lcom/jsyn/unitgen/CrossFade;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v0

    .line 50
    .local v0, "input0s":[D
    iget-object v1, p0, Lcom/jsyn/unitgen/CrossFade;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v1

    .line 51
    .local v1, "input1s":[D
    iget-object v2, p0, Lcom/jsyn/unitgen/CrossFade;->fade:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitInputPort;->getValues()[D

    move-result-object v2

    .line 52
    .local v2, "fades":[D
    iget-object v3, p0, Lcom/jsyn/unitgen/CrossFade;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v3}, Lcom/jsyn/ports/UnitOutputPort;->getValues()[D

    move-result-object v3

    .line 53
    .local v3, "outputs":[D
    move v4, p1

    .local v4, "i":I
    :goto_0
    if-ge v4, p2, :cond_0

    .line 55
    aget-wide v5, v2, v4

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v5, v7

    add-double/2addr v5, v7

    .line 56
    .local v5, "gain":D
    aget-wide v7, v0, v4

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v9, v5

    mul-double/2addr v7, v9

    aget-wide v9, v1, v4

    mul-double/2addr v9, v5

    add-double/2addr v7, v9

    aput-wide v7, v3, v4

    .line 53
    .end local v5    # "gain":D
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 58
    .end local v4    # "i":I
    :cond_0
    return-void
.end method
