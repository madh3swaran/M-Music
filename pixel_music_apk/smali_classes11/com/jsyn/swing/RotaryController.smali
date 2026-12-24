.class public Lcom/jsyn/swing/RotaryController;
.super Ljavax/swing/JPanel;
.source "RotaryController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/swing/RotaryController$MouseMotionHandler;,
        Lcom/jsyn/swing/RotaryController$MouseHandler;,
        Lcom/jsyn/swing/RotaryController$Style;
    }
.end annotation


# static fields
.field private static final SENSITIVITY:D = 0.01

.field private static final serialVersionUID:J = 0x5cb992bf143af95aL


# instance fields
.field private baseValue:D

.field private knobColor:Ljava/awt/Color;

.field private lastY:I

.field private lineColor:Ljava/awt/Color;

.field private final maxAngle:D

.field private final minAngle:D

.field private final model:Ljavax/swing/BoundedRangeModel;

.field private startX:I

.field private style:Lcom/jsyn/swing/RotaryController$Style;

.field private final unitIncrement:D


# direct methods
.method public constructor <init>(Ljavax/swing/BoundedRangeModel;)V
    .locals 2
    .param p1, "model"    # Ljavax/swing/BoundedRangeModel;

    .line 63
    invoke-direct {p0}, Ljavax/swing/JPanel;-><init>()V

    .line 48
    const-wide v0, 0x401197c987c952c4L    # 4.39822971502571

    iput-wide v0, p0, Lcom/jsyn/swing/RotaryController;->minAngle:D

    .line 49
    const-wide v0, -0x400be4d089630f20L    # -1.2566370614359172

    iput-wide v0, p0, Lcom/jsyn/swing/RotaryController;->maxAngle:D

    .line 50
    const-wide v0, 0x3f847ae147ae147bL    # 0.01

    iput-wide v0, p0, Lcom/jsyn/swing/RotaryController;->unitIncrement:D

    .line 53
    sget-object v0, Ljava/awt/Color;->LIGHT_GRAY:Ljava/awt/Color;

    iput-object v0, p0, Lcom/jsyn/swing/RotaryController;->knobColor:Ljava/awt/Color;

    .line 54
    sget-object v0, Ljava/awt/Color;->RED:Ljava/awt/Color;

    iput-object v0, p0, Lcom/jsyn/swing/RotaryController;->lineColor:Ljava/awt/Color;

    .line 61
    sget-object v0, Lcom/jsyn/swing/RotaryController$Style;->ARC:Lcom/jsyn/swing/RotaryController$Style;

    iput-object v0, p0, Lcom/jsyn/swing/RotaryController;->style:Lcom/jsyn/swing/RotaryController$Style;

    .line 64
    iput-object p1, p0, Lcom/jsyn/swing/RotaryController;->model:Ljavax/swing/BoundedRangeModel;

    .line 65
    new-instance v0, Ljava/awt/Dimension;

    const/16 v1, 0x32

    invoke-direct {v0, v1, v1}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/RotaryController;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 66
    new-instance v0, Ljava/awt/Dimension;

    invoke-direct {v0, v1, v1}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/RotaryController;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 67
    new-instance v0, Lcom/jsyn/swing/RotaryController$MouseHandler;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/jsyn/swing/RotaryController$MouseHandler;-><init>(Lcom/jsyn/swing/RotaryController;Lcom/jsyn/swing/RotaryController$1;)V

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/RotaryController;->addMouseListener(Ljava/awt/event/MouseListener;)V

    .line 68
    new-instance v0, Lcom/jsyn/swing/RotaryController$MouseMotionHandler;

    invoke-direct {v0, p0, v1}, Lcom/jsyn/swing/RotaryController$MouseMotionHandler;-><init>(Lcom/jsyn/swing/RotaryController;Lcom/jsyn/swing/RotaryController$1;)V

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/RotaryController;->addMouseMotionListener(Ljava/awt/event/MouseMotionListener;)V

    .line 69
    new-instance v0, Lcom/jsyn/swing/RotaryController$1;

    invoke-direct {v0, p0}, Lcom/jsyn/swing/RotaryController$1;-><init>(Lcom/jsyn/swing/RotaryController;)V

    invoke-interface {p1, v0}, Ljavax/swing/BoundedRangeModel;->addChangeListener(Ljavax/swing/event/ChangeListener;)V

    .line 76
    return-void
.end method

.method static synthetic access$202(Lcom/jsyn/swing/RotaryController;I)I
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/swing/RotaryController;
    .param p1, "x1"    # I

    .line 43
    iput p1, p0, Lcom/jsyn/swing/RotaryController;->lastY:I

    return p1
.end method

.method static synthetic access$302(Lcom/jsyn/swing/RotaryController;I)I
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/swing/RotaryController;
    .param p1, "x1"    # I

    .line 43
    iput p1, p0, Lcom/jsyn/swing/RotaryController;->startX:I

    return p1
.end method

.method static synthetic access$400(Lcom/jsyn/swing/RotaryController;II)V
    .locals 0
    .param p0, "x0"    # Lcom/jsyn/swing/RotaryController;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/jsyn/swing/RotaryController;->setKnobByXY(II)V

    return-void
.end method

.method private convertValueToFraction(D)D
    .locals 4
    .param p1, "value"    # D

    .line 127
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController;->model:Ljavax/swing/BoundedRangeModel;

    invoke-interface {v0}, Ljavax/swing/BoundedRangeModel;->getMinimum()I

    move-result v0

    int-to-double v0, v0

    sub-double v0, p1, v0

    invoke-direct {p0}, Lcom/jsyn/swing/RotaryController;->getModelRange()I

    move-result v2

    int-to-double v2, v2

    div-double/2addr v0, v2

    return-wide v0
.end method

.method private drawArcIndicator(Ljava/awt/Graphics;IIID)V
    .locals 25
    .param p1, "g"    # Ljava/awt/Graphics;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "radius"    # I
    .param p5, "angle"    # D

    .line 191
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    move/from16 v10, p3

    move/from16 v11, p4

    const-wide v12, 0x404ca5dc1a63c1f8L    # 57.29577951308232

    .line 192
    .local v12, "DEGREES_PER_RADIAN":D
    const/16 v14, 0xfc

    .line 193
    .local v14, "minAngleDegrees":I
    const/16 v15, -0x48

    .line 195
    .local v15, "maxAngleDegrees":I
    iget-wide v1, v0, Lcom/jsyn/swing/RotaryController;->baseValue:D

    invoke-direct {v0, v1, v2}, Lcom/jsyn/swing/RotaryController;->fractionToAngle(D)D

    move-result-wide v1

    const-wide v3, 0x404ca5dc1a63c1f8L    # 57.29577951308232

    mul-double/2addr v1, v3

    double-to-int v7, v1

    .line 197
    .local v7, "zeroAngleDegrees":I
    int-to-double v1, v11

    const-wide v5, 0x3fee666666666666L    # 0.95

    mul-double v16, v1, v5

    .line 198
    .local v16, "arrowSize":D
    sub-int v18, v9, v11

    .line 199
    .local v18, "arcX":I
    sub-int v19, v10, v11

    .line 200
    .local v19, "arcY":I
    mul-double v1, p5, v3

    double-to-int v6, v1

    .line 201
    .local v6, "arcAngle":I
    invoke-static/range {p5 .. p6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    mul-double v1, v1, v16

    double-to-int v5, v1

    .line 202
    .local v5, "arrowX":I
    invoke-static/range {p5 .. p6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    mul-double v1, v1, v16

    double-to-int v4, v1

    .line 204
    .local v4, "arrowY":I
    iget-object v1, v0, Lcom/jsyn/swing/RotaryController;->knobColor:Ljava/awt/Color;

    invoke-virtual {v1}, Ljava/awt/Color;->darker()Ljava/awt/Color;

    move-result-object v1

    invoke-virtual {v1}, Ljava/awt/Color;->darker()Ljava/awt/Color;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 205
    mul-int/lit8 v20, v11, 0x2

    mul-int/lit8 v21, v11, 0x2

    const/16 v22, 0xfc

    const/16 v23, -0x144

    move-object/from16 v1, p1

    move/from16 v2, v18

    move/from16 v3, v19

    move/from16 v24, v4

    .end local v4    # "arrowY":I
    .local v24, "arrowY":I
    move/from16 v4, v20

    move/from16 v20, v5

    .end local v5    # "arrowX":I
    .local v20, "arrowX":I
    move/from16 v5, v21

    move/from16 v21, v6

    .end local v6    # "arcAngle":I
    .local v21, "arcAngle":I
    move/from16 v6, v22

    move/from16 v22, v7

    .end local v7    # "zeroAngleDegrees":I
    .local v22, "zeroAngleDegrees":I
    move/from16 v7, v23

    invoke-virtual/range {v1 .. v7}, Ljava/awt/Graphics;->fillArc(IIIIII)V

    .line 207
    sget-object v1, Ljava/awt/Color;->ORANGE:Ljava/awt/Color;

    invoke-virtual {v8, v1}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 208
    mul-int/lit8 v4, v11, 0x2

    mul-int/lit8 v5, v11, 0x2

    sub-int v7, v21, v22

    move-object/from16 v1, p1

    move/from16 v6, v22

    invoke-virtual/range {v1 .. v7}, Ljava/awt/Graphics;->fillArc(IIIIII)V

    .line 211
    div-int/lit8 v1, v11, 0x4

    .line 212
    .local v1, "arcWidth":I
    sub-int v2, v11, v1

    mul-int/lit8 v2, v2, 0x2

    .line 213
    .local v2, "diameter":I
    iget-object v3, v0, Lcom/jsyn/swing/RotaryController;->knobColor:Ljava/awt/Color;

    invoke-virtual {v8, v3}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 214
    add-int v3, v1, v9

    sub-int/2addr v3, v11

    add-int v4, v1, v10

    sub-int/2addr v4, v11

    invoke-virtual {v8, v3, v4, v2, v2}, Ljava/awt/Graphics;->fillOval(IIII)V

    .line 216
    iget-object v3, v0, Lcom/jsyn/swing/RotaryController;->lineColor:Ljava/awt/Color;

    invoke-virtual {v8, v3}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 217
    add-int v3, v9, v20

    sub-int v4, v10, v24

    invoke-virtual {v8, v9, v10, v3, v4}, Ljava/awt/Graphics;->drawLine(IIII)V

    .line 219
    return-void
.end method

.method private drawArrowIndicator(Ljava/awt/Graphics;IIID)V
    .locals 16
    .param p1, "g"    # Ljava/awt/Graphics;
    .param p2, "x0"    # I
    .param p3, "y0"    # I
    .param p4, "radius"    # I
    .param p5, "angle"    # D

    .line 171
    move/from16 v0, p4

    int-to-double v1, v0

    const-wide v3, 0x3fee666666666666L    # 0.95

    mul-double/2addr v1, v3

    double-to-int v1, v1

    .line 172
    .local v1, "arrowSize":I
    int-to-double v2, v0

    const-wide v4, 0x3fc999999999999aL    # 0.2

    mul-double/2addr v2, v4

    double-to-int v2, v2

    .line 173
    .local v2, "arrowWidth":I
    neg-int v3, v2

    const/4 v4, 0x0

    filled-new-array {v4, v2, v4, v3}, [I

    move-result-object v3

    .line 176
    .local v3, "xp":[I
    neg-int v5, v1

    div-int/lit8 v5, v5, 0x2

    neg-int v6, v1

    div-int/lit8 v6, v6, 0x2

    filled-new-array {v1, v5, v4, v6}, [I

    move-result-object v4

    .line 179
    .local v4, "yp":[I
    invoke-static/range {p5 .. p6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    .line 180
    .local v5, "sa":D
    invoke-static/range {p5 .. p6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    .line 181
    .local v7, "ca":D
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    array-length v10, v3

    if-ge v9, v10, :cond_0

    .line 182
    aget v10, v3, v9

    .line 183
    .local v10, "x":I
    aget v11, v4, v9

    .line 184
    .local v11, "y":I
    int-to-double v12, v10

    mul-double/2addr v12, v7

    int-to-double v14, v11

    mul-double/2addr v14, v5

    sub-double/2addr v12, v14

    double-to-int v12, v12

    sub-int v12, p2, v12

    aput v12, v3, v9

    .line 185
    int-to-double v12, v10

    mul-double/2addr v12, v5

    int-to-double v14, v11

    mul-double/2addr v14, v7

    add-double/2addr v12, v14

    double-to-int v12, v12

    sub-int v12, p3, v12

    aput v12, v4, v9

    .line 181
    .end local v10    # "x":I
    .end local v11    # "y":I
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 187
    .end local v9    # "i":I
    :cond_0
    array-length v9, v3

    move-object/from16 v10, p1

    invoke-virtual {v10, v3, v4, v9}, Ljava/awt/Graphics;->fillPolygon([I[II)V

    .line 188
    return-void
.end method

.method private drawLineIndicator(Ljava/awt/Graphics;IIIDZ)V
    .locals 17
    .param p1, "g"    # Ljava/awt/Graphics;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "radius"    # I
    .param p5, "angle"    # D
    .param p7, "drawDot"    # Z

    .line 153
    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    int-to-double v4, v3

    const-wide v6, 0x3fee666666666666L    # 0.95

    mul-double/2addr v4, v6

    .line 154
    .local v4, "arrowSize":D
    invoke-static/range {p5 .. p6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double/2addr v6, v4

    double-to-int v6, v6

    .line 155
    .local v6, "arrowX":I
    invoke-static/range {p5 .. p6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    mul-double/2addr v7, v4

    double-to-int v7, v7

    .line 156
    .local v7, "arrowY":I
    move-object/from16 v8, p0

    iget-object v9, v8, Lcom/jsyn/swing/RotaryController;->lineColor:Ljava/awt/Color;

    invoke-virtual {v0, v9}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 157
    add-int v9, v1, v6

    sub-int v10, v2, v7

    invoke-virtual {v0, v1, v2, v9, v10}, Ljava/awt/Graphics;->drawLine(IIII)V

    .line 158
    if-eqz p7, :cond_1

    .line 160
    const-wide v9, 0x3fb999999999999aL    # 0.1

    .line 161
    .local v9, "dotScale":D
    mul-double v11, v9, v4

    double-to-int v11, v11

    .line 162
    .local v11, "dotRadius":I
    const/4 v12, 0x1

    if-le v11, v12, :cond_0

    .line 163
    const-wide v12, 0x3fefae147ae147aeL    # 0.99

    sub-double v14, v12, v9

    int-to-double v12, v6

    mul-double/2addr v14, v12

    double-to-int v12, v14

    add-int/2addr v12, v1

    sub-int/2addr v12, v11

    .line 164
    .local v12, "dotX":I
    const-wide v13, 0x3fefae147ae147aeL    # 0.99

    sub-double/2addr v13, v9

    move-wide v15, v4

    .end local v4    # "arrowSize":D
    .local v15, "arrowSize":D
    int-to-double v3, v7

    mul-double/2addr v13, v3

    double-to-int v3, v13

    sub-int v3, v2, v3

    sub-int/2addr v3, v11

    .line 165
    .local v3, "dotY":I
    mul-int/lit8 v4, v11, 0x2

    mul-int/lit8 v5, v11, 0x2

    invoke-virtual {v0, v12, v3, v4, v5}, Ljava/awt/Graphics;->fillOval(IIII)V

    goto :goto_0

    .line 162
    .end local v3    # "dotY":I
    .end local v12    # "dotX":I
    .end local v15    # "arrowSize":D
    .restart local v4    # "arrowSize":D
    :cond_0
    move-wide v15, v4

    .end local v4    # "arrowSize":D
    .restart local v15    # "arrowSize":D
    goto :goto_0

    .line 158
    .end local v9    # "dotScale":D
    .end local v11    # "dotRadius":I
    .end local v15    # "arrowSize":D
    .restart local v4    # "arrowSize":D
    :cond_1
    move-wide v15, v4

    .line 168
    .end local v4    # "arrowSize":D
    .restart local v15    # "arrowSize":D
    :goto_0
    return-void
.end method

.method private fractionToAngle(D)D
    .locals 4
    .param p1, "fraction"    # D

    .line 148
    const-wide v0, -0x3fe9616a9a8f7104L    # -5.654866776461628

    mul-double/2addr v0, p1

    const-wide v2, 0x401197c987c952c4L    # 4.39822971502571

    add-double/2addr v0, v2

    return-wide v0
.end method

.method private getModelRange()I
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController;->model:Ljavax/swing/BoundedRangeModel;

    invoke-interface {v0}, Ljavax/swing/BoundedRangeModel;->getMaximum()I

    move-result v0

    iget-object v1, p0, Lcom/jsyn/swing/RotaryController;->model:Ljavax/swing/BoundedRangeModel;

    invoke-interface {v1}, Ljavax/swing/BoundedRangeModel;->getExtent()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/jsyn/swing/RotaryController;->model:Ljavax/swing/BoundedRangeModel;

    invoke-interface {v1}, Ljavax/swing/BoundedRangeModel;->getMinimum()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method private setKnobByXY(II)V
    .locals 11
    .param p1, "x"    # I
    .param p2, "y"    # I

    .line 132
    iget v0, p0, Lcom/jsyn/swing/RotaryController;->startX:I

    sub-int/2addr v0, p1

    .line 133
    .local v0, "xdiff":I
    int-to-double v1, v0

    const-wide v3, 0x3f847ae147ae147bL    # 0.01

    mul-double/2addr v1, v3

    .line 134
    .local v1, "power":D
    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    mul-double/2addr v5, v3

    .line 136
    .local v5, "perPixel":D
    iget v3, p0, Lcom/jsyn/swing/RotaryController;->lastY:I

    sub-int/2addr v3, p2

    .line 137
    .local v3, "ydiff":I
    int-to-double v7, v3

    mul-double/2addr v7, v5

    .line 140
    .local v7, "fractionalDelta":D
    invoke-direct {p0}, Lcom/jsyn/swing/RotaryController;->getModelRange()I

    move-result v4

    int-to-double v9, v4

    mul-double/2addr v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    long-to-int v4, v9

    .line 141
    .local v4, "valueDelta":I
    if-eqz v4, :cond_0

    .line 142
    iget-object v9, p0, Lcom/jsyn/swing/RotaryController;->model:Ljavax/swing/BoundedRangeModel;

    iget-object v10, p0, Lcom/jsyn/swing/RotaryController;->model:Ljavax/swing/BoundedRangeModel;

    invoke-interface {v10}, Ljavax/swing/BoundedRangeModel;->getValue()I

    move-result v10

    add-int/2addr v10, v4

    invoke-interface {v9, v10}, Ljavax/swing/BoundedRangeModel;->setValue(I)V

    .line 143
    iput p2, p0, Lcom/jsyn/swing/RotaryController;->lastY:I

    .line 145
    :cond_0
    return-void
.end method


# virtual methods
.method public drawIndicator(Ljava/awt/Graphics;IIID)V
    .locals 9
    .param p1, "g"    # Ljava/awt/Graphics;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "radius"    # I
    .param p5, "angle"    # D

    .line 225
    invoke-virtual {p0}, Lcom/jsyn/swing/RotaryController;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jsyn/swing/RotaryController;->lineColor:Ljava/awt/Color;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController;->lineColor:Ljava/awt/Color;

    invoke-virtual {v0}, Ljava/awt/Color;->darker()Ljava/awt/Color;

    move-result-object v0

    :goto_0
    invoke-virtual {p1, v0}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 226
    sget-object v0, Lcom/jsyn/swing/RotaryController$2;->$SwitchMap$com$jsyn$swing$RotaryController$Style:[I

    iget-object v1, p0, Lcom/jsyn/swing/RotaryController;->style:Lcom/jsyn/swing/RotaryController$Style;

    invoke-virtual {v1}, Lcom/jsyn/swing/RotaryController$Style;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 237
    :pswitch_0
    invoke-direct/range {p0 .. p6}, Lcom/jsyn/swing/RotaryController;->drawArcIndicator(Ljava/awt/Graphics;IIID)V

    goto :goto_1

    .line 234
    :pswitch_1
    invoke-direct/range {p0 .. p6}, Lcom/jsyn/swing/RotaryController;->drawArrowIndicator(Ljava/awt/Graphics;IIID)V

    .line 235
    goto :goto_1

    .line 231
    :pswitch_2
    const/4 v8, 0x1

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-wide v6, p5

    invoke-direct/range {v1 .. v8}, Lcom/jsyn/swing/RotaryController;->drawLineIndicator(Ljava/awt/Graphics;IIIDZ)V

    .line 232
    goto :goto_1

    .line 228
    :pswitch_3
    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-wide v5, p5

    invoke-direct/range {v0 .. v7}, Lcom/jsyn/swing/RotaryController;->drawLineIndicator(Ljava/awt/Graphics;IIIDZ)V

    .line 229
    nop

    .line 240
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public drawKnob(Ljava/awt/Graphics;IIID)V
    .locals 4
    .param p1, "g"    # Ljava/awt/Graphics;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "radius"    # I
    .param p5, "angle"    # D

    .line 252
    move-object v0, p1

    check-cast v0, Ljava/awt/Graphics2D;

    .line 253
    .local v0, "g2":Ljava/awt/Graphics2D;
    sget-object v1, Ljava/awt/RenderingHints;->KEY_ANTIALIASING:Ljava/awt/RenderingHints$Key;

    sget-object v2, Ljava/awt/RenderingHints;->VALUE_ANTIALIAS_ON:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/awt/Graphics2D;->setRenderingHint(Ljava/awt/RenderingHints$Key;Ljava/lang/Object;)V

    .line 255
    mul-int/lit8 v1, p4, 0x2

    .line 257
    .local v1, "diameter":I
    iget-object v2, p0, Lcom/jsyn/swing/RotaryController;->knobColor:Ljava/awt/Color;

    invoke-virtual {v2}, Ljava/awt/Color;->darker()Ljava/awt/Color;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 258
    sub-int v2, p2, p4

    add-int/lit8 v2, v2, 0x2

    sub-int v3, p3, p4

    add-int/lit8 v3, v3, 0x2

    invoke-virtual {p1, v2, v3, v1, v1}, Ljava/awt/Graphics;->fillOval(IIII)V

    .line 259
    iget-object v2, p0, Lcom/jsyn/swing/RotaryController;->knobColor:Ljava/awt/Color;

    invoke-virtual {p1, v2}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 260
    sub-int v2, p2, p4

    sub-int v3, p3, p4

    invoke-virtual {p1, v2, v3, v1, v1}, Ljava/awt/Graphics;->fillOval(IIII)V

    .line 263
    invoke-virtual/range {p0 .. p6}, Lcom/jsyn/swing/RotaryController;->drawIndicator(Ljava/awt/Graphics;IIID)V

    .line 264
    return-void
.end method

.method public getBaseValue()D
    .locals 2

    .line 318
    iget-wide v0, p0, Lcom/jsyn/swing/RotaryController;->baseValue:D

    return-wide v0
.end method

.method public getFractionFromModel()D
    .locals 4

    .line 122
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController;->model:Ljavax/swing/BoundedRangeModel;

    invoke-interface {v0}, Ljavax/swing/BoundedRangeModel;->getValue()I

    move-result v0

    int-to-double v0, v0

    .line 123
    .local v0, "value":D
    invoke-direct {p0, v0, v1}, Lcom/jsyn/swing/RotaryController;->convertValueToFraction(D)D

    move-result-wide v2

    return-wide v2
.end method

.method public getKnobColor()Ljava/awt/Color;
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController;->knobColor:Ljava/awt/Color;

    return-object v0
.end method

.method public getLineColor()Ljava/awt/Color;
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController;->lineColor:Ljava/awt/Color;

    return-object v0
.end method

.method public getModel()Ljavax/swing/BoundedRangeModel;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController;->model:Ljavax/swing/BoundedRangeModel;

    return-object v0
.end method

.method public getStyle()Lcom/jsyn/swing/RotaryController$Style;
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/jsyn/swing/RotaryController;->style:Lcom/jsyn/swing/RotaryController$Style;

    return-object v0
.end method

.method public paintComponent(Ljava/awt/Graphics;)V
    .locals 16
    .param p1, "g"    # Ljava/awt/Graphics;

    .line 271
    invoke-super/range {p0 .. p1}, Ljavax/swing/JPanel;->paintComponent(Ljava/awt/Graphics;)V

    .line 273
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/RotaryController;->getWidth()I

    move-result v0

    .line 274
    .local v0, "width":I
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/RotaryController;->getHeight()I

    move-result v1

    .line 275
    .local v1, "height":I
    div-int/lit8 v9, v0, 0x2

    .line 276
    .local v9, "x":I
    div-int/lit8 v10, v1, 0x2

    .line 279
    .local v10, "y":I
    if-ge v0, v1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 280
    .local v2, "diameter":I
    :goto_0
    add-int/lit8 v11, v2, -0x4

    .line 281
    .end local v2    # "diameter":I
    .local v11, "diameter":I
    div-int/lit8 v12, v11, 0x2

    .line 283
    .local v12, "radius":I
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/RotaryController;->getFractionFromModel()D

    move-result-wide v2

    move-object/from16 v13, p0

    invoke-direct {v13, v2, v3}, Lcom/jsyn/swing/RotaryController;->fractionToAngle(D)D

    move-result-wide v14

    .line 284
    .local v14, "angle":D
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move v4, v9

    move v5, v10

    move v6, v12

    move-wide v7, v14

    invoke-virtual/range {v2 .. v8}, Lcom/jsyn/swing/RotaryController;->drawKnob(Ljava/awt/Graphics;IIID)V

    .line 285
    return-void
.end method

.method public safeRepaint()V
    .locals 0

    .line 80
    invoke-virtual {p0}, Lcom/jsyn/swing/RotaryController;->repaint()V

    .line 81
    return-void
.end method

.method public setBaseValue(D)V
    .locals 2
    .param p1, "baseValue"    # D

    .line 327
    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-gez v0, :cond_0

    .line 328
    const-wide/16 p1, 0x0

    goto :goto_0

    .line 329
    :cond_0
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, p1, v0

    if-lez v0, :cond_1

    .line 330
    const-wide/high16 p1, 0x3ff0000000000000L    # 1.0

    .line 332
    :cond_1
    :goto_0
    iput-wide p1, p0, Lcom/jsyn/swing/RotaryController;->baseValue:D

    .line 333
    return-void
.end method

.method public setKnobColor(Ljava/awt/Color;)V
    .locals 0
    .param p1, "knobColor"    # Ljava/awt/Color;

    .line 295
    iput-object p1, p0, Lcom/jsyn/swing/RotaryController;->knobColor:Ljava/awt/Color;

    .line 296
    return-void
.end method

.method public setLineColor(Ljava/awt/Color;)V
    .locals 0
    .param p1, "lineColor"    # Ljava/awt/Color;

    .line 306
    iput-object p1, p0, Lcom/jsyn/swing/RotaryController;->lineColor:Ljava/awt/Color;

    .line 307
    return-void
.end method

.method public setStyle(Lcom/jsyn/swing/RotaryController$Style;)V
    .locals 0
    .param p1, "style"    # Lcom/jsyn/swing/RotaryController$Style;

    .line 310
    iput-object p1, p0, Lcom/jsyn/swing/RotaryController;->style:Lcom/jsyn/swing/RotaryController$Style;

    .line 311
    return-void
.end method
