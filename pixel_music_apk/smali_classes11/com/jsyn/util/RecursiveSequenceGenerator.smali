.class public Lcom/jsyn/util/RecursiveSequenceGenerator;
.super Ljava/lang/Object;
.source "RecursiveSequenceGenerator.java"


# instance fields
.field private actualDensity:D

.field private beatsPerMeasure:I

.field private countdown:I

.field private cursor:I

.field private delay:I

.field private desiredDensity:D

.field private enables:[Z

.field private maxInterval:I

.field private maxValue:I

.field private offset:I

.field private random:Ljava/util/Random;

.field private values:[I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 53
    const/4 v0, 0x7

    const/16 v1, 0x40

    const/16 v2, 0x19

    invoke-direct {p0, v2, v0, v1}, Lcom/jsyn/util/RecursiveSequenceGenerator;-><init>(III)V

    .line 54
    return-void
.end method

.method public constructor <init>(III)V
    .locals 3
    .param p1, "maxValue"    # I
    .param p2, "maxInterval"    # I
    .param p3, "arraySize"    # I

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x1

    iput v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->delay:I

    .line 41
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    iput-wide v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->desiredDensity:D

    .line 47
    const/4 v0, -0x1

    iput v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->countdown:I

    .line 49
    const/16 v0, 0x8

    iput v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->beatsPerMeasure:I

    .line 57
    new-array v0, p3, [I

    iput-object v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->values:[I

    .line 58
    new-array v0, p3, [Z

    iput-object v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->enables:[Z

    .line 59
    iput p1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxValue:I

    .line 60
    iput p2, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxInterval:I

    .line 61
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->values:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 62
    iget-object v1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->values:[I

    div-int/lit8 v2, p1, 0x2

    aput v2, v1, v0

    .line 63
    iget-object v1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->enables:[Z

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/jsyn/util/RecursiveSequenceGenerator;->isNextEnabled(Z)Z

    move-result v2

    aput-boolean v2, v1, v0

    .line 61
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 65
    .end local v0    # "i":I
    :cond_0
    return-void
.end method


# virtual methods
.method calcNewOffset()V
    .locals 1

    .line 117
    invoke-virtual {p0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->randomEvenInterval()I

    move-result v0

    iput v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->offset:I

    .line 118
    return-void
.end method

.method public getDensity()D
    .locals 2

    .line 73
    iget-wide v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->desiredDensity:D

    return-wide v0
.end method

.method public getMaxInterval()I
    .locals 1

    .line 91
    iget v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxInterval:I

    return v0
.end method

.method public getMaxValue()I
    .locals 1

    .line 82
    iget v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxValue:I

    return v0
.end method

.method public getRandom()Ljava/util/Random;
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->random:Ljava/util/Random;

    return-object v0
.end method

.method public isNextEnabled(Z)Z
    .locals 14
    .param p1, "preferance"    # Z

    .line 97
    iget-wide v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->actualDensity:D

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v0, v2

    const-wide v4, 0x3fb999999999999aL    # 0.1

    const-wide/16 v6, 0x0

    if-eqz p1, :cond_0

    move-wide v8, v4

    goto :goto_0

    :cond_0
    move-wide v8, v6

    :goto_0
    add-double/2addr v0, v8

    .line 99
    .local v0, "newDensity":D
    const-wide v8, 0x3fe6666666666666L    # 0.7

    if-eqz p1, :cond_1

    iget-wide v10, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->desiredDensity:D

    mul-double/2addr v10, v8

    const-wide v12, 0x3fd3333333333333L    # 0.3

    add-double/2addr v10, v12

    cmpl-double v10, v0, v10

    if-lez v10, :cond_1

    .line 100
    const/4 p1, 0x0

    goto :goto_1

    .line 101
    :cond_1
    if-nez p1, :cond_2

    iget-wide v10, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->desiredDensity:D

    mul-double/2addr v10, v8

    cmpg-double v8, v0, v10

    if-gez v8, :cond_2

    .line 102
    const/4 p1, 0x1

    .line 103
    :cond_2
    :goto_1
    iget-wide v8, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->actualDensity:D

    mul-double/2addr v8, v2

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    move-wide v4, v6

    :goto_2
    add-double/2addr v8, v4

    iput-wide v8, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->actualDensity:D

    .line 104
    return p1
.end method

.method public next()I
    .locals 2

    .line 131
    iget v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->countdown:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->countdown:I

    if-gez v0, :cond_0

    .line 132
    invoke-virtual {p0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->randomize()V

    .line 133
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->randomPowerOf2(I)I

    move-result v0

    iput v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->countdown:I

    .line 135
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->nextValue()I

    move-result v0

    return v0
.end method

.method public next(I)I
    .locals 5
    .param p1, "beatIndex"    # I

    .line 140
    iget v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->beatsPerMeasure:I

    rem-int v0, p1, v0

    .line 141
    .local v0, "beatMod":I
    packed-switch v0, :pswitch_data_0

    .line 156
    :pswitch_0
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide v3, 0x3fb1eb851eb851ecL    # 0.07

    cmpg-double v1, v1, v3

    if-gez v1, :cond_0

    .line 157
    invoke-virtual {p0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->randomize()V

    goto :goto_0

    .line 152
    :pswitch_1
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide v3, 0x3fd3333333333333L    # 0.3

    cmpg-double v1, v1, v3

    if-gez v1, :cond_0

    .line 153
    invoke-virtual {p0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->randomize()V

    goto :goto_0

    .line 148
    :pswitch_2
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide v3, 0x3fc3333333333333L    # 0.15

    cmpg-double v1, v1, v3

    if-gez v1, :cond_0

    .line 149
    invoke-virtual {p0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->randomize()V

    goto :goto_0

    .line 143
    :pswitch_3
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide v3, 0x3feccccccccccccdL    # 0.9

    cmpg-double v1, v1, v3

    if-gez v1, :cond_0

    .line 144
    invoke-virtual {p0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->randomize()V

    .line 160
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->nextValue()I

    move-result v1

    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public nextValue()I
    .locals 7

    .line 166
    iget v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->cursor:I

    iget v1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->delay:I

    sub-int/2addr v0, v1

    .line 167
    .local v0, "idx":I
    if-gez v0, :cond_0

    .line 168
    iget-object v1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->values:[I

    array-length v1, v1

    add-int/2addr v0, v1

    .line 171
    :cond_0
    const/4 v1, 0x0

    .line 172
    .local v1, "nextVal":I
    const/16 v2, 0x64

    .line 173
    .local v2, "timeout":I
    :goto_0
    if-lez v2, :cond_3

    .line 174
    iget-object v3, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->values:[I

    aget v3, v3, v0

    iget v4, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->offset:I

    add-int v1, v3, v4

    .line 175
    if-ltz v1, :cond_1

    iget v3, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxValue:I

    if-ge v1, v3, :cond_1

    .line 176
    goto :goto_1

    .line 178
    :cond_1
    iget v3, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxValue:I

    iget v4, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxInterval:I

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x1

    if-le v1, v3, :cond_2

    .line 179
    iget v1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxValue:I

    .line 180
    goto :goto_1

    .line 182
    :cond_2
    invoke-virtual {p0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->calcNewOffset()V

    .line 183
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 187
    :cond_3
    :goto_1
    const/4 v3, 0x0

    if-gtz v2, :cond_4

    .line 188
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "RecursiveSequence: nextValue timed out. offset = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->offset:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 189
    iget v4, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxValue:I

    div-int/lit8 v1, v4, 0x2

    .line 190
    iput v3, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->offset:I

    .line 194
    :cond_4
    iget-object v4, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->values:[I

    iget v5, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->cursor:I

    aput v1, v4, v5

    .line 196
    iget-object v4, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->enables:[Z

    iget v5, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->cursor:I

    iget-object v6, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->enables:[Z

    aget-boolean v6, v6, v0

    invoke-virtual {p0, v6}, Lcom/jsyn/util/RecursiveSequenceGenerator;->isNextEnabled(Z)Z

    move-result v6

    aput-boolean v6, v4, v5

    move v4, v6

    .line 197
    .local v4, "playIt":Z
    iget v5, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->cursor:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->cursor:I

    .line 198
    iget v5, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->cursor:I

    iget-object v6, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->values:[I

    array-length v6, v6

    if-lt v5, v6, :cond_5

    .line 199
    iput v3, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->cursor:I

    .line 203
    :cond_5
    if-eqz v4, :cond_6

    move v3, v1

    goto :goto_2

    :cond_6
    const/4 v3, -0x1

    :goto_2
    return v3
.end method

.method public randomEvenInterval()I
    .locals 4

    .line 113
    iget-object v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->random:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextDouble()D

    move-result-wide v0

    iget v2, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxInterval:I

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    int-to-double v2, v2

    mul-double/2addr v0, v2

    double-to-int v0, v0

    iget v1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxInterval:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public randomPowerOf2(I)I
    .locals 4
    .param p1, "maxExp"    # I

    .line 108
    iget-object v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->random:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextDouble()D

    move-result-wide v0

    add-int/lit8 v2, p1, 0x1

    int-to-double v2, v2

    mul-double/2addr v0, v2

    double-to-int v0, v0

    const/4 v1, 0x1

    shl-int v0, v1, v0

    return v0
.end method

.method public randomize()V
    .locals 1

    .line 122
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->randomPowerOf2(I)I

    move-result v0

    iput v0, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->delay:I

    .line 123
    invoke-virtual {p0}, Lcom/jsyn/util/RecursiveSequenceGenerator;->calcNewOffset()V

    .line 126
    return-void
.end method

.method public setDensity(D)V
    .locals 0
    .param p1, "density"    # D

    .line 69
    iput-wide p1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->desiredDensity:D

    .line 70
    return-void
.end method

.method public setMaxInterval(I)V
    .locals 0
    .param p1, "maxInterval"    # I

    .line 87
    iput p1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxInterval:I

    .line 88
    return-void
.end method

.method public setMaxValue(I)V
    .locals 0
    .param p1, "maxValue"    # I

    .line 78
    iput p1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->maxValue:I

    .line 79
    return-void
.end method

.method public setRandom(Ljava/util/Random;)V
    .locals 0
    .param p1, "random"    # Ljava/util/Random;

    .line 211
    iput-object p1, p0, Lcom/jsyn/util/RecursiveSequenceGenerator;->random:Ljava/util/Random;

    .line 212
    return-void
.end method
