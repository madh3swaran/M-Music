.class public Lcom/jsyn/swing/EnvelopeEditorBox;
.super Lcom/jsyn/swing/XYController;
.source "EnvelopeEditorBox.java"

# interfaces
.implements Ljava/awt/event/MouseListener;
.implements Ljava/awt/event/MouseMotionListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jsyn/swing/EnvelopeEditorBox$EditListener;
    }
.end annotation


# static fields
.field public static final EDIT_POINTS:I = 0x0

.field public static final SELECT_RELEASE:I = 0x2

.field public static final SELECT_SUSTAIN:I = 0x1


# instance fields
.field dragHighLimit:D

.field dragIndex:I

.field dragLowLimit:D

.field dragWX:D

.field dragWY:D

.field draggedPoint:[D

.field firstLineColor:Ljava/awt/Color;

.field listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jsyn/swing/EnvelopeEditorBox$EditListener;",
            ">;"
        }
    .end annotation
.end field

.field maxPoints:I

.field maximumXRange:D

.field minimumXRange:D

.field mode:I

.field overlapColor:Ljava/awt/Color;

.field points:Lcom/jsyn/swing/EnvelopePoints;

.field radius:I

.field rangeColor:Ljava/awt/Color;

.field rangeEnd:I

.field rangeStart:I

.field releaseColor:Ljava/awt/Color;

.field sustainColor:Ljava/awt/Color;

.field verticalBarSpacing:D

.field verticalBarsEnabled:Z

.field xBefore:D

.field xPicked:D


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 73
    invoke-direct {p0}, Lcom/jsyn/swing/XYController;-><init>()V

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->listeners:Ljava/util/ArrayList;

    .line 42
    const/4 v0, -0x1

    iput v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    .line 50
    const v1, 0x7fffffff

    iput v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->maxPoints:I

    .line 51
    const/4 v1, 0x4

    iput v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->radius:I

    .line 52
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    iput-wide v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->verticalBarSpacing:D

    .line 53
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->verticalBarsEnabled:Z

    .line 54
    const-wide v2, 0x7fefffffffffffffL    # Double.MAX_VALUE

    iput-wide v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->maximumXRange:D

    .line 55
    const-wide v2, 0x3fb999999999999aL    # 0.1

    iput-wide v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->minimumXRange:D

    .line 56
    iput v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeStart:I

    .line 57
    iput v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeEnd:I

    .line 58
    iput v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->mode:I

    .line 63
    sget-object v0, Ljava/awt/Color;->RED:Ljava/awt/Color;

    iput-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeColor:Ljava/awt/Color;

    .line 64
    sget-object v0, Ljava/awt/Color;->BLUE:Ljava/awt/Color;

    iput-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->sustainColor:Ljava/awt/Color;

    .line 65
    sget-object v0, Ljava/awt/Color;->YELLOW:Ljava/awt/Color;

    iput-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->releaseColor:Ljava/awt/Color;

    .line 66
    sget-object v0, Ljava/awt/Color;->GREEN:Ljava/awt/Color;

    iput-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->overlapColor:Ljava/awt/Color;

    .line 67
    sget-object v0, Ljava/awt/Color;->GRAY:Ljava/awt/Color;

    iput-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->firstLineColor:Ljava/awt/Color;

    .line 74
    invoke-virtual {p0, p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->addMouseListener(Ljava/awt/event/MouseListener;)V

    .line 75
    invoke-virtual {p0, p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->addMouseMotionListener(Ljava/awt/event/MouseMotionListener;)V

    .line 76
    return-void
.end method

.method private clickDownPoints(ZII)V
    .locals 21
    .param p1, "shiftDown"    # Z
    .param p2, "gx"    # I
    .param p3, "gy"    # I

    .line 248
    move-object/from16 v9, p0

    const/4 v0, -0x1

    iput v0, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    .line 249
    move/from16 v10, p2

    invoke-virtual {v9, v10}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertGXtoWX(I)D

    move-result-wide v11

    .line 250
    .local v11, "wx":D
    move/from16 v13, p3

    invoke-virtual {v9, v13}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertGYtoWY(I)D

    move-result-wide v14

    .line 252
    .local v14, "wy":D
    iget v0, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->radius:I

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {v9, v0}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertGXtoWX(I)D

    move-result-wide v0

    const/4 v7, 0x0

    invoke-virtual {v9, v7}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertGXtoWX(I)D

    move-result-wide v2

    sub-double v16, v0, v2

    .line 254
    .local v16, "wxAp":D
    invoke-virtual {v9, v7}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertGYtoWY(I)D

    move-result-wide v0

    iget v2, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->radius:I

    add-int/lit8 v2, v2, 0x2

    invoke-virtual {v9, v2}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertGYtoWY(I)D

    move-result-wide v2

    sub-double v18, v0, v2

    .line 256
    .local v18, "wyAp":D
    move-object/from16 v0, p0

    move-wide v1, v11

    move-wide/from16 v3, v16

    move-wide v5, v14

    move/from16 v20, v7

    move-wide/from16 v7, v18

    invoke-direct/range {v0 .. v8}, Lcom/jsyn/swing/EnvelopeEditorBox;->pickPoint(DDDD)I

    move-result v0

    .line 258
    .local v0, "pnt":I
    if-eqz p1, :cond_0

    .line 259
    if-ltz v0, :cond_4

    .line 260
    iget-object v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v1, v0}, Lcom/jsyn/swing/EnvelopePoints;->removePoint(I)V

    .line 261
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->repaint()V

    goto/16 :goto_2

    .line 264
    :cond_0
    if-gez v0, :cond_2

    .line 266
    iget-object v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v1}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v1

    iget v2, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->maxPoints:I

    if-ge v1, v2, :cond_4

    .line 268
    invoke-direct {v9, v11, v12}, Lcom/jsyn/swing/EnvelopeEditorBox;->findPointBefore(D)I

    move-result v6

    .line 270
    .end local v0    # "pnt":I
    .local v6, "pnt":I
    add-int/lit8 v0, v6, 0x1

    iput v0, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    .line 271
    iget-object v0, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v0}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne v6, v0, :cond_1

    .line 272
    iget-object v0, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    iget-wide v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->xBefore:D

    sub-double v1, v11, v1

    invoke-virtual {v0, v1, v2, v14, v15}, Lcom/jsyn/swing/EnvelopePoints;->add(DD)V

    goto :goto_0

    .line 274
    :cond_1
    iget-object v0, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    iget v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    iget-wide v2, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->xBefore:D

    sub-double v2, v11, v2

    move-wide v4, v14

    invoke-virtual/range {v0 .. v5}, Lcom/jsyn/swing/EnvelopePoints;->insert(IDD)V

    .line 276
    :goto_0
    iget-wide v0, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->xBefore:D

    iput-wide v0, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragLowLimit:D

    .line 277
    iget-wide v0, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->maximumXRange:D

    iget-object v2, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v2}, Lcom/jsyn/swing/EnvelopePoints;->getTotalDuration()D

    move-result-wide v2

    sub-double/2addr v0, v2

    add-double/2addr v0, v11

    iput-wide v0, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragHighLimit:D

    .line 278
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->repaint()V

    move v0, v6

    goto :goto_2

    .line 283
    .end local v6    # "pnt":I
    .restart local v0    # "pnt":I
    :cond_2
    iput v0, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    .line 284
    iget v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    if-gtz v1, :cond_3

    .line 285
    const-wide/16 v1, 0x0

    iput-wide v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragLowLimit:D

    goto :goto_1

    .line 287
    :cond_3
    iget-wide v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->xPicked:D

    iget-object v3, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    iget v4, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    invoke-virtual {v3, v4}, Lcom/jsyn/swing/EnvelopePoints;->getPoint(I)[D

    move-result-object v3

    aget-wide v4, v3, v20

    sub-double/2addr v1, v4

    iput-wide v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragLowLimit:D

    .line 288
    :goto_1
    iget-wide v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->xPicked:D

    iget-wide v3, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->maximumXRange:D

    iget-object v5, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v5}, Lcom/jsyn/swing/EnvelopePoints;->getTotalDuration()D

    move-result-wide v5

    sub-double/2addr v3, v5

    add-double/2addr v1, v3

    iput-wide v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragHighLimit:D

    .line 293
    :cond_4
    :goto_2
    iget v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    if-ltz v1, :cond_5

    .line 294
    iget-object v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    iget v2, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    invoke-virtual {v1, v2}, Lcom/jsyn/swing/EnvelopePoints;->getPoint(I)[D

    move-result-object v1

    iput-object v1, v9, Lcom/jsyn/swing/EnvelopeEditorBox;->draggedPoint:[D

    .line 297
    :cond_5
    return-void
.end method

.method private clickDownRange(ZII)V
    .locals 1
    .param p1, "shiftDown"    # Z
    .param p2, "gx"    # I
    .param p3, "gy"    # I

    .line 206
    const/4 v0, -0x1

    invoke-virtual {p0, v0, v0}, Lcom/jsyn/swing/EnvelopeEditorBox;->setSelection(II)V

    .line 207
    iput p2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeEnd:I

    iput p2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeStart:I

    .line 208
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->repaint()V

    .line 209
    return-void
.end method

.method private clickUpPoints(II)V
    .locals 1
    .param p1, "gx"    # I
    .param p2, "gy"    # I

    .line 320
    invoke-direct {p0, p1, p2}, Lcom/jsyn/swing/EnvelopeEditorBox;->dragPoint(II)V

    .line 321
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->fireObjectEdited()V

    .line 322
    const/4 v0, -0x1

    iput v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    .line 323
    return-void
.end method

.method private clickUpRange(II)V
    .locals 6
    .param p1, "gx"    # I
    .param p2, "gy"    # I

    .line 217
    invoke-direct {p0, p1, p2}, Lcom/jsyn/swing/EnvelopeEditorBox;->dragRange(II)V

    .line 218
    iget v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeEnd:I

    iget v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeStart:I

    if-ge v0, v1, :cond_0

    .line 219
    iget v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeEnd:I

    .line 220
    .local v0, "temp":I
    iget v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeStart:I

    iput v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeEnd:I

    .line 221
    iput v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeStart:I

    .line 225
    .end local v0    # "temp":I
    :cond_0
    iget v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeStart:I

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertGXtoWX(I)D

    move-result-wide v0

    .line 226
    .local v0, "wx":D
    invoke-direct {p0, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->findPointBefore(D)I

    move-result v2

    .line 227
    .local v2, "i0":I
    iget v3, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeEnd:I

    invoke-virtual {p0, v3}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertGXtoWX(I)D

    move-result-wide v0

    .line 228
    invoke-direct {p0, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->findPointBefore(D)I

    move-result v3

    .line 230
    .local v3, "i1":I
    if-ne v3, v2, :cond_1

    .line 232
    if-gez p1, :cond_3

    .line 233
    const/4 v4, 0x0

    invoke-virtual {p0, v4, v4}, Lcom/jsyn/swing/EnvelopeEditorBox;->setSelection(II)V

    goto :goto_0

    .line 236
    :cond_1
    add-int/lit8 v4, v2, 0x1

    if-ne v3, v4, :cond_2

    .line 237
    add-int/lit8 v4, v3, 0x1

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {p0, v4, v5}, Lcom/jsyn/swing/EnvelopeEditorBox;->setSelection(II)V

    goto :goto_0

    .line 238
    :cond_2
    add-int/lit8 v4, v2, 0x1

    if-le v3, v4, :cond_3

    .line 239
    add-int/lit8 v4, v2, 0x1

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {p0, v4, v5}, Lcom/jsyn/swing/EnvelopeEditorBox;->setSelection(II)V

    .line 242
    :cond_3
    :goto_0
    const/4 v4, -0x1

    iput v4, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeStart:I

    .line 243
    iput v4, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeEnd:I

    .line 244
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->fireObjectEdited()V

    .line 245
    return-void
.end method

.method private dragPoint(II)V
    .locals 6
    .param p1, "gx"    # I
    .param p2, "gy"    # I

    .line 300
    iget v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    if-gez v0, :cond_0

    .line 301
    return-void

    .line 303
    :cond_0
    invoke-virtual {p0, p1}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertGXtoWX(I)D

    move-result-wide v0

    .line 304
    .local v0, "wx":D
    iget-wide v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragLowLimit:D

    cmpg-double v2, v0, v2

    if-gez v2, :cond_1

    .line 305
    iget-wide v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragLowLimit:D

    goto :goto_0

    .line 306
    :cond_1
    iget-wide v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragHighLimit:D

    cmpl-double v2, v0, v2

    if-lez v2, :cond_2

    .line 307
    iget-wide v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragHighLimit:D

    .line 308
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->draggedPoint:[D

    iget-wide v3, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragLowLimit:D

    sub-double v3, v0, v3

    const/4 v5, 0x0

    aput-wide v3, v2, v5

    .line 310
    invoke-virtual {p0, p2}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertGYtoWY(I)D

    move-result-wide v2

    .line 311
    .local v2, "wy":D
    invoke-virtual {p0, v2, v3}, Lcom/jsyn/swing/EnvelopeEditorBox;->clipWorldY(D)D

    move-result-wide v2

    .line 312
    iget-object v4, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->draggedPoint:[D

    const/4 v5, 0x1

    aput-wide v2, v4, v5

    .line 313
    iput-wide v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragWY:D

    .line 314
    iput-wide v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragWX:D

    .line 315
    iget-object v4, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v4, v5}, Lcom/jsyn/swing/EnvelopePoints;->setDirty(Z)V

    .line 316
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->repaint()V

    .line 317
    return-void
.end method

.method private dragRange(II)V
    .locals 0
    .param p1, "gx"    # I
    .param p2, "gy"    # I

    .line 212
    iput p1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeEnd:I

    .line 213
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->repaint()V

    .line 214
    return-void
.end method

.method private drawRange(Ljava/awt/Graphics;)V
    .locals 5
    .param p1, "g"    # Ljava/awt/Graphics;

    .line 386
    iget v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeStart:I

    if-ltz v0, :cond_1

    .line 387
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getHeight()I

    move-result v0

    .line 388
    .local v0, "height":I
    const/4 v1, 0x0

    .local v1, "gx0":I
    const/4 v2, 0x0

    .line 390
    .local v2, "gx1":I
    iget v3, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeEnd:I

    iget v4, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeStart:I

    if-ge v3, v4, :cond_0

    .line 391
    iget v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeEnd:I

    .line 392
    iget v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeStart:I

    goto :goto_0

    .line 394
    :cond_0
    iget v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeStart:I

    .line 395
    iget v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeEnd:I

    .line 397
    :goto_0
    iget-object v3, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->rangeColor:Ljava/awt/Color;

    invoke-virtual {p1, v3}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 398
    const/4 v3, 0x0

    sub-int v4, v2, v1

    invoke-virtual {p1, v1, v3, v4, v0}, Ljava/awt/Graphics;->fillRect(IIII)V

    .line 400
    .end local v0    # "height":I
    .end local v1    # "gx0":I
    .end local v2    # "gx1":I
    :cond_1
    return-void
.end method

.method private drawSelections(Ljava/awt/Graphics;)V
    .locals 6
    .param p1, "g"    # Ljava/awt/Graphics;

    .line 424
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v0}, Lcom/jsyn/swing/EnvelopePoints;->getSustainBegin()I

    move-result v0

    .line 425
    .local v0, "sus0":I
    iget-object v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v1}, Lcom/jsyn/swing/EnvelopePoints;->getSustainEnd()I

    move-result v1

    .line 426
    .local v1, "sus1":I
    iget-object v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v2}, Lcom/jsyn/swing/EnvelopePoints;->getReleaseBegin()I

    move-result v2

    .line 427
    .local v2, "rel0":I
    iget-object v3, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v3}, Lcom/jsyn/swing/EnvelopePoints;->getReleaseEnd()I

    move-result v3

    .line 429
    .local v3, "rel1":I
    iget-object v4, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->sustainColor:Ljava/awt/Color;

    invoke-virtual {p1, v4}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 430
    invoke-direct {p0, p1, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->drawUnderSelection(Ljava/awt/Graphics;II)V

    .line 431
    iget-object v4, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->releaseColor:Ljava/awt/Color;

    invoke-virtual {p1, v4}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 432
    invoke-direct {p0, p1, v2, v3}, Lcom/jsyn/swing/EnvelopeEditorBox;->drawUnderSelection(Ljava/awt/Graphics;II)V

    .line 434
    if-lt v1, v2, :cond_1

    .line 435
    if-ge v3, v1, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v1

    .line 436
    .local v4, "sel1":I
    :goto_0
    iget-object v5, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->overlapColor:Ljava/awt/Color;

    invoke-virtual {p1, v5}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 437
    invoke-direct {p0, p1, v2, v4}, Lcom/jsyn/swing/EnvelopeEditorBox;->drawUnderSelection(Ljava/awt/Graphics;II)V

    .line 439
    .end local v4    # "sel1":I
    :cond_1
    return-void
.end method

.method private drawUnderSelection(Ljava/awt/Graphics;II)V
    .locals 9
    .param p1, "g"    # Ljava/awt/Graphics;
    .param p2, "start"    # I
    .param p3, "end"    # I

    .line 403
    if-ltz p2, :cond_4

    .line 404
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getHeight()I

    move-result v0

    .line 405
    .local v0, "height":I
    const/4 v1, 0x0

    .local v1, "gx0":I
    iget v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->radius:I

    .line 406
    .local v2, "gx1":I
    const-wide/16 v3, 0x0

    .line 407
    .local v3, "wx":D
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    add-int/lit8 v6, p3, -0x1

    const/4 v7, 0x0

    if-gt v5, v6, :cond_2

    .line 408
    iget-object v6, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v6, v5}, Lcom/jsyn/swing/EnvelopePoints;->elementAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [D

    check-cast v6, [D

    .line 409
    .local v6, "dar":[D
    aget-wide v7, v6, v7

    add-double/2addr v3, v7

    .line 410
    add-int/lit8 v7, v5, 0x1

    if-ne p2, v7, :cond_0

    .line 411
    invoke-virtual {p0, v3, v4}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertWXtoGX(D)I

    move-result v7

    iget v8, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->radius:I

    add-int/2addr v7, v8

    move v1, v7

    .line 413
    :cond_0
    add-int/lit8 v7, v5, 0x1

    if-ne p3, v7, :cond_1

    .line 414
    invoke-virtual {p0, v3, v4}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertWXtoGX(D)I

    move-result v7

    iget v8, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->radius:I

    add-int/2addr v7, v8

    move v2, v7

    .line 407
    .end local v6    # "dar":[D
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 417
    .end local v5    # "i":I
    :cond_2
    if-ne v1, v2, :cond_3

    .line 418
    iget v5, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->radius:I

    sub-int/2addr v1, v5

    .line 419
    :cond_3
    sub-int v5, v2, v1

    invoke-virtual {p1, v1, v7, v5, v0}, Ljava/awt/Graphics;->fillRect(IIII)V

    .line 421
    .end local v0    # "height":I
    .end local v1    # "gx0":I
    .end local v2    # "gx1":I
    .end local v3    # "wx":D
    :cond_4
    return-void
.end method

.method private drawVerticalBars(Ljava/awt/Graphics;)V
    .locals 7
    .param p1, "g"    # Ljava/awt/Graphics;

    .line 476
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getWidth()I

    move-result v0

    .line 477
    .local v0, "width":I
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getHeight()I

    move-result v1

    .line 478
    .local v1, "height":I
    iget-wide v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->verticalBarSpacing:D

    .line 482
    .local v2, "wx":D
    sget-object v4, Ljava/awt/Color;->lightGray:Ljava/awt/Color;

    invoke-virtual {p1, v4}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 484
    :goto_0
    invoke-virtual {p0, v2, v3}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertWXtoGX(D)I

    move-result v4

    .line 485
    .local v4, "gx":I
    if-le v4, v0, :cond_0

    .line 486
    nop

    .line 490
    return-void

    .line 487
    :cond_0
    const/4 v5, 0x0

    invoke-virtual {p1, v4, v5, v4, v1}, Ljava/awt/Graphics;->drawLine(IIII)V

    .line 488
    iget-wide v5, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->verticalBarSpacing:D

    add-double/2addr v2, v5

    goto :goto_0
.end method

.method private findPointBefore(D)I
    .locals 6
    .param p1, "wx"    # D

    .line 159
    const/4 v0, -0x1

    .line 160
    .local v0, "pnt":I
    const-wide/16 v1, 0x0

    .line 161
    .local v1, "px":D
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->xBefore:D

    .line 162
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget-object v4, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v4}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 163
    iget-object v4, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v4, v3}, Lcom/jsyn/swing/EnvelopePoints;->getDuration(I)D

    move-result-wide v4

    add-double/2addr v1, v4

    .line 164
    cmpl-double v4, v1, p1

    if-lez v4, :cond_0

    .line 165
    goto :goto_1

    .line 166
    :cond_0
    move v0, v3

    .line 167
    iput-wide v1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->xBefore:D

    .line 162
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 169
    .end local v3    # "i":I
    :cond_1
    :goto_1
    return v0
.end method

.method private pickPoint(DDDD)I
    .locals 32
    .param p1, "wx"    # D
    .param p3, "wxAperture"    # D
    .param p5, "wy"    # D
    .param p7, "wyAperture"    # D

    .line 173
    move-object/from16 v0, p0

    const-wide/16 v1, 0x0

    .line 174
    .local v1, "px":D
    sub-double v3, p1, p3

    .line 175
    .local v3, "wxLow":D
    add-double v5, p1, p3

    .line 177
    .local v5, "wxHigh":D
    sub-double v7, p5, p7

    .line 178
    .local v7, "wyLow":D
    add-double v9, p5, p7

    .line 180
    .local v9, "wyHigh":D
    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    div-double v13, v11, p3

    .line 181
    .local v13, "wxScale":D
    div-double v11, v11, p7

    .line 182
    .local v11, "wyScale":D
    const/4 v15, -0x1

    .line 183
    .local v15, "bestPoint":I
    const-wide v16, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 184
    .local v16, "bestDistance":D
    const/16 v18, 0x0

    move/from16 v31, v18

    move/from16 v18, v15

    move/from16 v15, v31

    .local v15, "i":I
    .local v18, "bestPoint":I
    :goto_0
    move-wide/from16 v19, v11

    .end local v11    # "wyScale":D
    .local v19, "wyScale":D
    iget-object v11, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v11}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v11

    if-ge v15, v11, :cond_1

    .line 185
    iget-object v11, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v11, v15}, Lcom/jsyn/swing/EnvelopePoints;->getPoint(I)[D

    move-result-object v11

    .line 186
    .local v11, "dar":[D
    const/4 v12, 0x0

    aget-wide v21, v11, v12

    add-double v1, v1, v21

    .line 187
    const/4 v12, 0x1

    aget-wide v21, v11, v12

    .line 189
    .local v21, "py":D
    cmpl-double v12, v1, v3

    if-lez v12, :cond_0

    cmpg-double v12, v1, v5

    if-gez v12, :cond_0

    cmpl-double v12, v21, v7

    if-lez v12, :cond_0

    cmpg-double v12, v21, v9

    if-gez v12, :cond_0

    .line 191
    sub-double v23, v1, p1

    mul-double v23, v23, v13

    .line 192
    .local v23, "ndx":D
    sub-double v25, v21, p5

    mul-double v25, v25, v19

    .line 193
    .local v25, "ndy":D
    mul-double v27, v23, v23

    mul-double v29, v25, v25

    add-double v27, v27, v29

    .line 195
    .local v27, "dist":D
    cmpg-double v12, v27, v16

    if-gez v12, :cond_0

    .line 196
    move v12, v15

    .line 197
    .end local v18    # "bestPoint":I
    .local v12, "bestPoint":I
    move-wide/from16 v16, v27

    .line 198
    iput-wide v1, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->xPicked:D

    move/from16 v18, v12

    .line 184
    .end local v11    # "dar":[D
    .end local v12    # "bestPoint":I
    .end local v21    # "py":D
    .end local v23    # "ndx":D
    .end local v25    # "ndy":D
    .end local v27    # "dist":D
    .restart local v18    # "bestPoint":I
    :cond_0
    add-int/lit8 v15, v15, 0x1

    move-wide/from16 v11, v19

    goto :goto_0

    .line 202
    .end local v15    # "i":I
    :cond_1
    return v18
.end method


# virtual methods
.method public addEditListener(Lcom/jsyn/swing/EnvelopeEditorBox$EditListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/jsyn/swing/EnvelopeEditorBox$EditListener;

    .line 120
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    return-void
.end method

.method public areVerticalBarsEnabled()Z
    .locals 1

    .line 458
    iget-boolean v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->verticalBarsEnabled:Z

    return v0
.end method

.method public drawAllPoints(Ljava/awt/Graphics;)V
    .locals 1
    .param p1, "g"    # Ljava/awt/Graphics;

    .line 517
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getForeground()Ljava/awt/Color;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jsyn/swing/EnvelopeEditorBox;->drawPoints(Ljava/awt/Graphics;Ljava/awt/Color;)V

    .line 518
    return-void
.end method

.method public drawPoints(Ljava/awt/Graphics;Ljava/awt/Color;)V
    .locals 13
    .param p1, "g"    # Ljava/awt/Graphics;
    .param p2, "lineColor"    # Ljava/awt/Color;

    .line 493
    const-wide/16 v0, 0x0

    .line 494
    .local v0, "wx":D
    const/4 v2, 0x0

    .line 495
    .local v2, "gx1":I
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getHeight()I

    move-result v3

    .line 496
    .local v3, "gy1":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    iget-object v5, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v5}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v5

    if-ge v4, v5, :cond_4

    .line 497
    iget-object v5, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v5, v4}, Lcom/jsyn/swing/EnvelopePoints;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [D

    check-cast v5, [D

    .line 498
    .local v5, "dar":[D
    const/4 v6, 0x0

    aget-wide v6, v5, v6

    add-double/2addr v0, v6

    .line 499
    const/4 v6, 0x1

    aget-wide v7, v5, v6

    .line 500
    .local v7, "wy":D
    invoke-virtual {p0, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertWXtoGX(D)I

    move-result v9

    .line 501
    .local v9, "gx2":I
    invoke-virtual {p0, v7, v8}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertWYtoGY(D)I

    move-result v10

    .line 502
    .local v10, "gy2":I
    if-nez v4, :cond_2

    .line 503
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->isEnabled()Z

    move-result v11

    if-eqz v11, :cond_0

    iget-object v11, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->firstLineColor:Ljava/awt/Color;

    goto :goto_1

    :cond_0
    iget-object v11, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->firstLineColor:Ljava/awt/Color;

    invoke-virtual {v11}, Ljava/awt/Color;->darker()Ljava/awt/Color;

    move-result-object v11

    :goto_1
    invoke-virtual {p1, v11}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 504
    invoke-virtual {p1, v2, v3, v9, v10}, Ljava/awt/Graphics;->drawLine(IIII)V

    .line 505
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->isEnabled()Z

    move-result v11

    if-eqz v11, :cond_1

    move-object v11, p2

    goto :goto_2

    :cond_1
    invoke-virtual {p2}, Ljava/awt/Color;->darker()Ljava/awt/Color;

    move-result-object v11

    :goto_2
    invoke-virtual {p1, v11}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    goto :goto_3

    .line 506
    :cond_2
    if-lez v4, :cond_3

    .line 507
    invoke-virtual {p1, v2, v3, v9, v10}, Ljava/awt/Graphics;->drawLine(IIII)V

    .line 509
    :cond_3
    :goto_3
    iget v11, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->radius:I

    mul-int/lit8 v11, v11, 0x2

    add-int/2addr v11, v6

    .line 510
    .local v11, "diameter":I
    iget v6, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->radius:I

    sub-int v6, v9, v6

    iget v12, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->radius:I

    sub-int v12, v10, v12

    invoke-virtual {p1, v6, v12, v11, v11}, Ljava/awt/Graphics;->fillOval(IIII)V

    .line 511
    move v2, v9

    .line 512
    move v3, v10

    .line 496
    .end local v5    # "dar":[D
    .end local v7    # "wy":D
    .end local v9    # "gx2":I
    .end local v10    # "gy2":I
    .end local v11    # "diameter":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 514
    .end local v4    # "i":I
    :cond_4
    return-void
.end method

.method public drawUnderlay(Ljava/awt/Graphics;)V
    .locals 1
    .param p1, "g"    # Ljava/awt/Graphics;

    .line 445
    iget v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    if-gez v0, :cond_0

    .line 446
    invoke-direct {p0, p1}, Lcom/jsyn/swing/EnvelopeEditorBox;->drawSelections(Ljava/awt/Graphics;)V

    .line 447
    invoke-direct {p0, p1}, Lcom/jsyn/swing/EnvelopeEditorBox;->drawRange(Ljava/awt/Graphics;)V

    .line 449
    :cond_0
    iget-boolean v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->verticalBarsEnabled:Z

    if-eqz v0, :cond_1

    .line 450
    invoke-direct {p0, p1}, Lcom/jsyn/swing/EnvelopeEditorBox;->drawVerticalBars(Ljava/awt/Graphics;)V

    .line 451
    :cond_1
    return-void
.end method

.method public fireObjectEdited()V
    .locals 3

    .line 129
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/swing/EnvelopeEditorBox$EditListener;

    .line 130
    .local v1, "listener":Lcom/jsyn/swing/EnvelopeEditorBox$EditListener;
    iget-object v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-interface {v1, p0, v2}, Lcom/jsyn/swing/EnvelopeEditorBox$EditListener;->objectEdited(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 131
    .end local v1    # "listener":Lcom/jsyn/swing/EnvelopeEditorBox$EditListener;
    goto :goto_0

    .line 132
    :cond_0
    return-void
.end method

.method public getMaxPoints()I
    .locals 1

    .line 139
    iget v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->maxPoints:I

    return v0
.end method

.method public getMaximumXRange()D
    .locals 2

    .line 83
    iget-wide v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->maximumXRange:D

    return-wide v0
.end method

.method public getMinimumXRange()D
    .locals 2

    .line 91
    iget-wide v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->minimumXRange:D

    return-wide v0
.end method

.method public getMode()I
    .locals 1

    .line 112
    iget v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->mode:I

    return v0
.end method

.method public getNumPoints()I
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v0}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v0

    return v0
.end method

.method public getPoints()Lcom/jsyn/swing/EnvelopePoints;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    return-object v0
.end method

.method public getVerticalBarSpacing()D
    .locals 2

    .line 469
    iget-wide v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->verticalBarSpacing:D

    return-wide v0
.end method

.method public mouseClicked(Ljava/awt/event/MouseEvent;)V
    .locals 0
    .param p1, "e"    # Ljava/awt/event/MouseEvent;

    .line 359
    return-void
.end method

.method public mouseDragged(Ljava/awt/event/MouseEvent;)V
    .locals 3
    .param p1, "e"    # Ljava/awt/event/MouseEvent;

    .line 328
    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->getX()I

    move-result v0

    .line 329
    .local v0, "x":I
    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->getY()I

    move-result v1

    .line 330
    .local v1, "y":I
    iget-object v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    if-nez v2, :cond_0

    .line 331
    return-void

    .line 332
    :cond_0
    iget v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->mode:I

    if-nez v2, :cond_1

    .line 333
    invoke-direct {p0, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->dragPoint(II)V

    goto :goto_0

    .line 335
    :cond_1
    invoke-direct {p0, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->dragRange(II)V

    .line 337
    :goto_0
    return-void
.end method

.method public mouseEntered(Ljava/awt/event/MouseEvent;)V
    .locals 0
    .param p1, "e"    # Ljava/awt/event/MouseEvent;

    .line 376
    return-void
.end method

.method public mouseExited(Ljava/awt/event/MouseEvent;)V
    .locals 0
    .param p1, "e"    # Ljava/awt/event/MouseEvent;

    .line 380
    return-void
.end method

.method public mouseMoved(Ljava/awt/event/MouseEvent;)V
    .locals 0
    .param p1, "e"    # Ljava/awt/event/MouseEvent;

    .line 341
    return-void
.end method

.method public mousePressed(Ljava/awt/event/MouseEvent;)V
    .locals 3
    .param p1, "e"    # Ljava/awt/event/MouseEvent;

    .line 346
    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->getX()I

    move-result v0

    .line 347
    .local v0, "x":I
    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->getY()I

    move-result v1

    .line 348
    .local v1, "y":I
    iget-object v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    if-nez v2, :cond_0

    .line 349
    return-void

    .line 350
    :cond_0
    iget v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->mode:I

    if-nez v2, :cond_1

    .line 351
    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->isShiftDown()Z

    move-result v2

    invoke-direct {p0, v2, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->clickDownPoints(ZII)V

    goto :goto_0

    .line 353
    :cond_1
    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->isShiftDown()Z

    move-result v2

    invoke-direct {p0, v2, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->clickDownRange(ZII)V

    .line 355
    :goto_0
    return-void
.end method

.method public mouseReleased(Ljava/awt/event/MouseEvent;)V
    .locals 3
    .param p1, "e"    # Ljava/awt/event/MouseEvent;

    .line 363
    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->getX()I

    move-result v0

    .line 364
    .local v0, "x":I
    invoke-virtual {p1}, Ljava/awt/event/MouseEvent;->getY()I

    move-result v1

    .line 365
    .local v1, "y":I
    iget-object v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    if-nez v2, :cond_0

    .line 366
    return-void

    .line 367
    :cond_0
    iget v2, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->mode:I

    if-nez v2, :cond_1

    .line 368
    invoke-direct {p0, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->clickUpPoints(II)V

    goto :goto_0

    .line 370
    :cond_1
    invoke-direct {p0, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->clickUpRange(II)V

    .line 372
    :goto_0
    return-void
.end method

.method public paint(Ljava/awt/Graphics;)V
    .locals 17
    .param p1, "g"    # Ljava/awt/Graphics;

    .line 523
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide/16 v2, 0x0

    .line 524
    .local v2, "wx":D
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getWidth()I

    move-result v4

    .line 525
    .local v4, "width":I
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getHeight()I

    move-result v5

    .line 528
    .local v5, "height":I
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->isEnabled()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getBackground()Ljava/awt/Color;

    move-result-object v6

    goto :goto_0

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getBackground()Ljava/awt/Color;

    move-result-object v6

    invoke-virtual {v6}, Ljava/awt/Color;->darker()Ljava/awt/Color;

    move-result-object v6

    :goto_0
    invoke-virtual {v1, v6}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 529
    const/4 v6, 0x0

    invoke-virtual {v1, v6, v6, v4, v5}, Ljava/awt/Graphics;->fillRect(IIII)V

    .line 531
    iget-object v7, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    const/16 v8, 0x1e

    if-nez v7, :cond_1

    .line 532
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getForeground()Ljava/awt/Color;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/awt/Graphics;->setColor(Ljava/awt/Color;)V

    .line 533
    const-string v6, "No EnvelopePoints"

    const/16 v7, 0xa

    invoke-virtual {v1, v6, v7, v8}, Ljava/awt/Graphics;->drawString(Ljava/lang/String;II)V

    .line 534
    return-void

    .line 538
    :cond_1
    iget-object v7, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v7}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v7

    if-lez v7, :cond_6

    .line 539
    iget-object v7, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v7}, Lcom/jsyn/swing/EnvelopePoints;->getTotalDuration()D

    move-result-wide v2

    .line 541
    iget v7, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->radius:I

    invoke-virtual {v0, v7}, Lcom/jsyn/swing/EnvelopeEditorBox;->convertGXtoWX(I)D

    move-result-wide v9

    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getMinWorldX()D

    move-result-wide v11

    sub-double/2addr v9, v11

    .line 542
    .local v9, "radiusWX":D
    add-double v11, v2, v9

    .line 543
    .local v11, "wxFar":D
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getMaxWorldX()D

    move-result-wide v13

    cmpl-double v7, v11, v13

    if-lez v7, :cond_3

    .line 544
    iget-wide v13, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->maximumXRange:D

    cmpl-double v7, v2, v13

    if-lez v7, :cond_2

    .line 545
    iget-wide v11, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->maximumXRange:D

    .line 546
    :cond_2
    invoke-virtual {v0, v11, v12}, Lcom/jsyn/swing/EnvelopeEditorBox;->setMaxWorldX(D)V

    goto :goto_1

    .line 547
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/jsyn/swing/EnvelopeEditorBox;->getMaxWorldX()D

    move-result-wide v13

    const-wide v15, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v13, v15

    cmpg-double v7, v2, v13

    if-gez v7, :cond_5

    .line 548
    const-wide v13, 0x3fe667381d7dbf48L    # 0.7001

    div-double v13, v2, v13

    .line 553
    .local v13, "newMax":D
    move-wide v15, v9

    .end local v9    # "radiusWX":D
    .local v15, "radiusWX":D
    iget-wide v8, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->minimumXRange:D

    cmpg-double v8, v13, v8

    if-gez v8, :cond_4

    .line 554
    iget-wide v13, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->minimumXRange:D

    .line 555
    :cond_4
    invoke-virtual {v0, v13, v14}, Lcom/jsyn/swing/EnvelopeEditorBox;->setMaxWorldX(D)V

    goto :goto_1

    .line 547
    .end local v13    # "newMax":D
    .end local v15    # "radiusWX":D
    .restart local v9    # "radiusWX":D
    :cond_5
    move-wide v15, v9

    .line 560
    .end local v9    # "radiusWX":D
    .end local v11    # "wxFar":D
    :cond_6
    :goto_1
    invoke-virtual/range {p0 .. p1}, Lcom/jsyn/swing/EnvelopeEditorBox;->drawUnderlay(Ljava/awt/Graphics;)V

    .line 562
    invoke-virtual/range {p0 .. p1}, Lcom/jsyn/swing/EnvelopeEditorBox;->drawAllPoints(Ljava/awt/Graphics;)V

    .line 565
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v9}, Lcom/jsyn/swing/EnvelopePoints;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", len="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    const-string v10, "%7.3f"

    invoke-static {v10, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0xf

    const/4 v11, 0x5

    invoke-virtual {v1, v8, v11, v9}, Ljava/awt/Graphics;->drawString(Ljava/lang/String;II)V

    .line 566
    iget-object v8, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->draggedPoint:[D

    if-eqz v8, :cond_7

    iget v8, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    if-ltz v8, :cond_7

    .line 567
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "i="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->dragIndex:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", dur="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->draggedPoint:[D

    aget-wide v12, v9, v6

    .line 568
    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v10, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, ", y = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v0, Lcom/jsyn/swing/EnvelopeEditorBox;->draggedPoint:[D

    const/4 v9, 0x1

    aget-wide v9, v8, v9

    .line 569
    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "%8.4f"

    invoke-static {v9, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 570
    .local v6, "s":Ljava/lang/String;
    const/16 v7, 0x1e

    invoke-virtual {v1, v6, v11, v7}, Ljava/awt/Graphics;->drawString(Ljava/lang/String;II)V

    .line 572
    .end local v6    # "s":Ljava/lang/String;
    :cond_7
    return-void
.end method

.method public removeEditListener(Lcom/jsyn/swing/EnvelopeEditorBox$EditListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/jsyn/swing/EnvelopeEditorBox$EditListener;

    .line 124
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 125
    return-void
.end method

.method public setMaxPoints(I)V
    .locals 0
    .param p1, "maxPoints"    # I

    .line 135
    iput p1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->maxPoints:I

    .line 136
    return-void
.end method

.method public setMaximumXRange(D)V
    .locals 0
    .param p1, "maxXRange"    # D

    .line 79
    iput-wide p1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->maximumXRange:D

    .line 80
    return-void
.end method

.method public setMinimumXRange(D)V
    .locals 0
    .param p1, "minXRange"    # D

    .line 87
    iput-wide p1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->minimumXRange:D

    .line 88
    return-void
.end method

.method public setMode(I)V
    .locals 0
    .param p1, "mode"    # I

    .line 108
    iput p1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->mode:I

    .line 109
    return-void
.end method

.method public setPoints(Lcom/jsyn/swing/EnvelopePoints;)V
    .locals 2
    .param p1, "points"    # Lcom/jsyn/swing/EnvelopePoints;

    .line 147
    iput-object p1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    .line 148
    invoke-virtual {p1}, Lcom/jsyn/swing/EnvelopePoints;->getMaximumValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/swing/EnvelopeEditorBox;->setMaxWorldY(D)V

    .line 149
    return-void
.end method

.method public setSelection(II)V
    .locals 1
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 95
    iget v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->mode:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 100
    :pswitch_0
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/swing/EnvelopePoints;->setReleaseLoop(II)V

    goto :goto_0

    .line 97
    :pswitch_1
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->points:Lcom/jsyn/swing/EnvelopePoints;

    invoke-virtual {v0, p1, p2}, Lcom/jsyn/swing/EnvelopePoints;->setSustainLoop(II)V

    .line 98
    nop

    .line 104
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setVerticalBarSpacing(D)V
    .locals 0
    .param p1, "spacing"    # D

    .line 465
    iput-wide p1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->verticalBarSpacing:D

    .line 466
    return-void
.end method

.method public setVerticalBarsEnabled(Z)V
    .locals 0
    .param p1, "flag"    # Z

    .line 454
    iput-boolean p1, p0, Lcom/jsyn/swing/EnvelopeEditorBox;->verticalBarsEnabled:Z

    .line 455
    return-void
.end method
