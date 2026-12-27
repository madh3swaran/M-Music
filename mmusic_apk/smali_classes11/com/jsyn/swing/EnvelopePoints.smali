.class public Lcom/jsyn/swing/EnvelopePoints;
.super Ljava/util/Vector;
.source "EnvelopePoints.java"


# instance fields
.field private dirty:Z

.field private maximumValue:D

.field private name:Ljava/lang/String;

.field private releaseBegin:I

.field private releaseEnd:I

.field private sustainBegin:I

.field private sustainEnd:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/util/Vector;-><init>()V

    .line 31
    const-string v0, ""

    iput-object v0, p0, Lcom/jsyn/swing/EnvelopePoints;->name:Ljava/lang/String;

    .line 32
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jsyn/swing/EnvelopePoints;->maximumValue:D

    .line 33
    const/4 v0, -0x1

    iput v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    .line 34
    iput v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    .line 35
    iput v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    .line 36
    iput v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    .line 37
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/swing/EnvelopePoints;->dirty:Z

    return-void
.end method


# virtual methods
.method public add(DD)V
    .locals 2
    .param p1, "dur"    # D
    .param p3, "value"    # D

    .line 82
    const/4 v0, 0x2

    new-array v0, v0, [D

    const/4 v1, 0x0

    aput-wide p1, v0, v1

    const/4 v1, 0x1

    aput-wide p3, v0, v1

    .line 85
    .local v0, "dar":[D
    invoke-virtual {p0, v0}, Lcom/jsyn/swing/EnvelopePoints;->addElement(Ljava/lang/Object;)V

    .line 86
    iput-boolean v1, p0, Lcom/jsyn/swing/EnvelopePoints;->dirty:Z

    .line 87
    return-void
.end method

.method public getDuration(I)D
    .locals 3
    .param p1, "index"    # I

    .line 142
    invoke-virtual {p0, p1}, Lcom/jsyn/swing/EnvelopePoints;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    check-cast v0, [D

    const/4 v1, 0x0

    aget-wide v1, v0, v1

    return-wide v1
.end method

.method public getMaximumValue()D
    .locals 2

    .line 78
    iget-wide v0, p0, Lcom/jsyn/swing/EnvelopePoints;->maximumValue:D

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/jsyn/swing/EnvelopePoints;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPoint(I)[D
    .locals 1
    .param p1, "index"    # I

    .line 150
    invoke-virtual {p0, p1}, Lcom/jsyn/swing/EnvelopePoints;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    check-cast v0, [D

    return-object v0
.end method

.method public getReleaseBegin()I
    .locals 1

    .line 209
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    return v0
.end method

.method public getReleaseEnd()I
    .locals 1

    .line 216
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    return v0
.end method

.method public getReleaseSize()I
    .locals 2

    .line 223
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    iget v1, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getSustainBegin()I
    .locals 1

    .line 177
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    return v0
.end method

.method public getSustainEnd()I
    .locals 1

    .line 184
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    return v0
.end method

.method public getSustainSize()I
    .locals 2

    .line 191
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    iget v1, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getTotalDuration()D
    .locals 6

    .line 154
    const-wide/16 v0, 0x0

    .line 155
    .local v0, "sum":D
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 156
    invoke-virtual {p0, v2}, Lcom/jsyn/swing/EnvelopePoints;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [D

    check-cast v3, [D

    .line 157
    .local v3, "dar":[D
    const/4 v4, 0x0

    aget-wide v4, v3, v4

    add-double/2addr v0, v4

    .line 155
    .end local v3    # "dar":[D
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 159
    .end local v2    # "i":I
    :cond_0
    return-wide v0
.end method

.method public getValue(I)D
    .locals 3
    .param p1, "index"    # I

    .line 146
    invoke-virtual {p0, p1}, Lcom/jsyn/swing/EnvelopePoints;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    check-cast v0, [D

    const/4 v1, 0x1

    aget-wide v1, v0, v1

    return-wide v1
.end method

.method public insert(IDD)V
    .locals 6
    .param p1, "index"    # I
    .param p2, "dur"    # D
    .param p4, "y"    # D

    .line 93
    const/4 v0, 0x2

    new-array v0, v0, [D

    const/4 v1, 0x0

    aput-wide p2, v0, v1

    const/4 v2, 0x1

    aput-wide p4, v0, v2

    .line 96
    .local v0, "dar":[D
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v3

    if-ge p1, v3, :cond_0

    .line 97
    invoke-virtual {p0, p1}, Lcom/jsyn/swing/EnvelopePoints;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [D

    check-cast v3, [D

    aget-wide v4, v3, v1

    sub-double/2addr v4, p2

    aput-wide v4, v3, v1

    .line 99
    :cond_0
    invoke-virtual {p0, v0, p1}, Lcom/jsyn/swing/EnvelopePoints;->insertElementAt(Ljava/lang/Object;I)V

    .line 101
    iget v1, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    if-gt p1, v1, :cond_1

    .line 102
    iget v1, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    .line 103
    :cond_1
    iget v1, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    if-gt p1, v1, :cond_2

    .line 104
    iget v1, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    .line 105
    :cond_2
    iget v1, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    if-gt p1, v1, :cond_3

    .line 106
    iget v1, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    .line 107
    :cond_3
    iget v1, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    if-gt p1, v1, :cond_4

    .line 108
    iget v1, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    .line 109
    :cond_4
    iput-boolean v2, p0, Lcom/jsyn/swing/EnvelopePoints;->dirty:Z

    .line 110
    return-void
.end method

.method public isDirty()Z
    .locals 1

    .line 227
    iget-boolean v0, p0, Lcom/jsyn/swing/EnvelopePoints;->dirty:Z

    return v0
.end method

.method public removePoint(I)V
    .locals 4
    .param p1, "index"    # I

    .line 117
    invoke-super {p0, p1}, Ljava/util/Vector;->removeElementAt(I)V

    .line 119
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    const/4 v1, 0x1

    if-ge p1, v0, :cond_0

    .line 120
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    .line 121
    :cond_0
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    if-gt p1, v0, :cond_1

    .line 122
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    .line 123
    :cond_1
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    if-ge p1, v0, :cond_2

    .line 124
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    .line 125
    :cond_2
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    if-gt p1, v0, :cond_3

    .line 126
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    .line 129
    :cond_3
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    iget v2, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    const/4 v3, -0x1

    if-le v0, v2, :cond_4

    .line 130
    iput v3, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    .line 131
    iput v3, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    .line 134
    :cond_4
    iget v0, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    iget v2, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    if-le v0, v2, :cond_5

    .line 135
    iput v3, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    .line 136
    iput v3, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    .line 138
    :cond_5
    iput-boolean v1, p0, Lcom/jsyn/swing/EnvelopePoints;->dirty:Z

    .line 139
    return-void
.end method

.method public setDirty(Z)V
    .locals 0
    .param p1, "b"    # Z

    .line 231
    iput-boolean p1, p0, Lcom/jsyn/swing/EnvelopePoints;->dirty:Z

    .line 232
    return-void
.end method

.method public setMaximumValue(D)V
    .locals 0
    .param p1, "maximumValue"    # D

    .line 74
    iput-wide p1, p0, Lcom/jsyn/swing/EnvelopePoints;->maximumValue:D

    .line 75
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .line 66
    iput-object p1, p0, Lcom/jsyn/swing/EnvelopePoints;->name:Ljava/lang/String;

    .line 67
    return-void
.end method

.method public setReleaseLoop(II)V
    .locals 1
    .param p1, "startFrame"    # I
    .param p2, "endFrame"    # I

    .line 200
    iput p1, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseBegin:I

    .line 201
    iput p2, p0, Lcom/jsyn/swing/EnvelopePoints;->releaseEnd:I

    .line 202
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/swing/EnvelopePoints;->dirty:Z

    .line 203
    return-void
.end method

.method public setSustainLoop(II)V
    .locals 1
    .param p1, "startFrame"    # I
    .param p2, "endFrame"    # I

    .line 168
    iput p1, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainBegin:I

    .line 169
    iput p2, p0, Lcom/jsyn/swing/EnvelopePoints;->sustainEnd:I

    .line 170
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/swing/EnvelopePoints;->dirty:Z

    .line 171
    return-void
.end method

.method public updateEnvelope(Lcom/jsyn/data/SegmentedEnvelope;)V
    .locals 5
    .param p1, "envelope"    # Lcom/jsyn/data/SegmentedEnvelope;

    .line 53
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopePoints;->size()I

    move-result v0

    .line 54
    .local v0, "numFrames":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x0

    if-ge v1, v0, :cond_0

    .line 55
    invoke-virtual {p0, v1}, Lcom/jsyn/swing/EnvelopePoints;->getPoint(I)[D

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {p1, v1, v3, v2, v4}, Lcom/jsyn/data/SegmentedEnvelope;->write(I[DII)V

    .line 54
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 57
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopePoints;->getSustainBegin()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/jsyn/data/SegmentedEnvelope;->setSustainBegin(I)V

    .line 58
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopePoints;->getSustainEnd()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/jsyn/data/SegmentedEnvelope;->setSustainEnd(I)V

    .line 59
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopePoints;->getReleaseBegin()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/jsyn/data/SegmentedEnvelope;->setReleaseBegin(I)V

    .line 60
    invoke-virtual {p0}, Lcom/jsyn/swing/EnvelopePoints;->getReleaseEnd()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/jsyn/data/SegmentedEnvelope;->setReleaseEnd(I)V

    .line 61
    invoke-virtual {p1, v0}, Lcom/jsyn/data/SegmentedEnvelope;->setNumFrames(I)V

    .line 62
    iput-boolean v2, p0, Lcom/jsyn/swing/EnvelopePoints;->dirty:Z

    .line 63
    return-void
.end method

.method public updateEnvelopeIfDirty(Lcom/jsyn/data/SegmentedEnvelope;)V
    .locals 1
    .param p1, "envelope"    # Lcom/jsyn/data/SegmentedEnvelope;

    .line 43
    iget-boolean v0, p0, Lcom/jsyn/swing/EnvelopePoints;->dirty:Z

    if-eqz v0, :cond_0

    .line 44
    invoke-virtual {p0, p1}, Lcom/jsyn/swing/EnvelopePoints;->updateEnvelope(Lcom/jsyn/data/SegmentedEnvelope;)V

    .line 46
    :cond_0
    return-void
.end method
