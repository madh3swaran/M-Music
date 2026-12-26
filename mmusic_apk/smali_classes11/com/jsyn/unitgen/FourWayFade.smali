.class public Lcom/jsyn/unitgen/FourWayFade;
.super Lcom/jsyn/unitgen/UnitGenerator;
.source "FourWayFade.java"


# instance fields
.field public fade:Lcom/jsyn/ports/UnitInputPort;

.field public input:Lcom/jsyn/ports/UnitInputPort;

.field public output:Lcom/jsyn/ports/UnitOutputPort;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 67
    invoke-direct {p0}, Lcom/jsyn/unitgen/UnitGenerator;-><init>()V

    .line 68
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x4

    const-string v2, "Input"

    invoke-direct {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FourWayFade;->input:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FourWayFade;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 69
    new-instance v0, Lcom/jsyn/ports/UnitInputPort;

    const/4 v1, 0x2

    const-string v2, "Fade"

    invoke-direct {v0, v1, v2}, Lcom/jsyn/ports/UnitInputPort;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/jsyn/unitgen/FourWayFade;->fade:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FourWayFade;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 70
    new-instance v0, Lcom/jsyn/ports/UnitOutputPort;

    invoke-direct {v0}, Lcom/jsyn/ports/UnitOutputPort;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/FourWayFade;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/FourWayFade;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 71
    return-void
.end method


# virtual methods
.method public generate(II)V
    .locals 24
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 75
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jsyn/unitgen/FourWayFade;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v1

    .line 76
    .local v1, "inputAs":[D
    iget-object v3, v0, Lcom/jsyn/unitgen/FourWayFade;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v3

    .line 77
    .local v3, "inputBs":[D
    iget-object v5, v0, Lcom/jsyn/unitgen/FourWayFade;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v5

    .line 78
    .local v5, "inputCs":[D
    iget-object v6, v0, Lcom/jsyn/unitgen/FourWayFade;->input:Lcom/jsyn/ports/UnitInputPort;

    const/4 v7, 0x3

    invoke-virtual {v6, v7}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v6

    .line 79
    .local v6, "inputDs":[D
    iget-object v7, v0, Lcom/jsyn/unitgen/FourWayFade;->fade:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v7, v2}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v7

    .line 80
    .local v7, "fadeLRs":[D
    iget-object v8, v0, Lcom/jsyn/unitgen/FourWayFade;->fade:Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v8, v4}, Lcom/jsyn/ports/UnitInputPort;->getValues(I)[D

    move-result-object v4

    .line 81
    .local v4, "fadeFBs":[D
    iget-object v8, v0, Lcom/jsyn/unitgen/FourWayFade;->output:Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v8, v2}, Lcom/jsyn/ports/UnitOutputPort;->getValues(I)[D

    move-result-object v2

    .line 83
    .local v2, "outputs":[D
    move/from16 v8, p1

    .local v8, "i":I
    :goto_0
    move/from16 v9, p2

    if-ge v8, v9, :cond_0

    .line 85
    aget-wide v10, v7, v8

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v10, v12

    add-double/2addr v10, v12

    .line 86
    .local v10, "gainLR":D
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    sub-double v16, v14, v10

    .line 87
    .local v16, "temp":D
    aget-wide v18, v1, v8

    mul-double v18, v18, v16

    aget-wide v20, v3, v8

    mul-double v20, v20, v10

    add-double v18, v18, v20

    .line 88
    .local v18, "mixFront":D
    aget-wide v20, v6, v8

    mul-double v20, v20, v16

    aget-wide v22, v5, v8

    mul-double v22, v22, v10

    add-double v20, v20, v22

    .line 90
    .local v20, "mixBack":D
    aget-wide v22, v4, v8

    mul-double v22, v22, v12

    add-double v22, v22, v12

    .line 91
    .local v22, "gainFB":D
    sub-double v14, v14, v22

    mul-double v14, v14, v20

    mul-double v12, v18, v22

    add-double/2addr v14, v12

    aput-wide v14, v2, v8

    .line 83
    .end local v10    # "gainLR":D
    .end local v16    # "temp":D
    .end local v18    # "mixFront":D
    .end local v20    # "mixBack":D
    .end local v22    # "gainFB":D
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 93
    .end local v8    # "i":I
    :cond_0
    return-void
.end method
