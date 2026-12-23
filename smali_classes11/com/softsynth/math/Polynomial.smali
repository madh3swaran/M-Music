.class public Lcom/softsynth/math/Polynomial;
.super Ljava/lang/Object;
.source "Polynomial.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/softsynth/math/Polynomial$DoubleHolder;
    }
.end annotation


# instance fields
.field private final terms:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/softsynth/math/Polynomial;->terms:Ljava/util/Vector;

    .line 54
    return-void
.end method

.method public constructor <init>(D)V
    .locals 0
    .param p1, "c0"    # D

    .line 58
    invoke-direct {p0}, Lcom/softsynth/math/Polynomial;-><init>()V

    .line 59
    invoke-virtual {p0, p1, p2}, Lcom/softsynth/math/Polynomial;->appendTerm(D)V

    .line 60
    return-void
.end method

.method public constructor <init>(DD)V
    .locals 0
    .param p1, "c1"    # D
    .param p3, "c0"    # D

    .line 64
    invoke-direct {p0, p3, p4}, Lcom/softsynth/math/Polynomial;-><init>(D)V

    .line 65
    invoke-virtual {p0, p1, p2}, Lcom/softsynth/math/Polynomial;->appendTerm(D)V

    .line 66
    return-void
.end method

.method public constructor <init>(DDD)V
    .locals 0
    .param p1, "c2"    # D
    .param p3, "c1"    # D
    .param p5, "c0"    # D

    .line 70
    invoke-direct {p0, p3, p4, p5, p6}, Lcom/softsynth/math/Polynomial;-><init>(DD)V

    .line 71
    invoke-virtual {p0, p1, p2}, Lcom/softsynth/math/Polynomial;->appendTerm(D)V

    .line 72
    return-void
.end method

.method public constructor <init>(DDDD)V
    .locals 7
    .param p1, "c3"    # D
    .param p3, "c2"    # D
    .param p5, "c1"    # D
    .param p7, "c0"    # D

    .line 76
    move-object v0, p0

    move-wide v1, p3

    move-wide v3, p5

    move-wide v5, p7

    invoke-direct/range {v0 .. v6}, Lcom/softsynth/math/Polynomial;-><init>(DDD)V

    .line 77
    invoke-virtual {p0, p1, p2}, Lcom/softsynth/math/Polynomial;->appendTerm(D)V

    .line 78
    return-void
.end method

.method public constructor <init>(DDDDD)V
    .locals 9
    .param p1, "c4"    # D
    .param p3, "c3"    # D
    .param p5, "c2"    # D
    .param p7, "c1"    # D
    .param p9, "c0"    # D

    .line 82
    move-object v0, p0

    move-wide v1, p3

    move-wide v3, p5

    move-wide/from16 v5, p7

    move-wide/from16 v7, p9

    invoke-direct/range {v0 .. v8}, Lcom/softsynth/math/Polynomial;-><init>(DDDD)V

    .line 83
    invoke-virtual {p0, p1, p2}, Lcom/softsynth/math/Polynomial;->appendTerm(D)V

    .line 84
    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 17
    .param p0, "args"    # [Ljava/lang/String;

    .line 222
    new-instance v0, Lcom/softsynth/math/Polynomial;

    invoke-direct {v0}, Lcom/softsynth/math/Polynomial;-><init>()V

    .line 223
    .local v0, "p1":Lcom/softsynth/math/Polynomial;
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "p1="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 224
    new-instance v1, Lcom/softsynth/math/Polynomial;

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    invoke-direct {v1, v2, v3}, Lcom/softsynth/math/Polynomial;-><init>(D)V

    .line 225
    .local v1, "p2":Lcom/softsynth/math/Polynomial;
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "p2="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 226
    new-instance v4, Lcom/softsynth/math/Polynomial;

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    invoke-direct {v4, v5, v6, v2, v3}, Lcom/softsynth/math/Polynomial;-><init>(DD)V

    move-object v2, v4

    .line 227
    .local v2, "p3":Lcom/softsynth/math/Polynomial;
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "p3="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 228
    new-instance v3, Lcom/softsynth/math/Polynomial;

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    const-wide/high16 v12, 0x4008000000000000L    # 3.0

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    move-object v7, v3

    invoke-direct/range {v7 .. v13}, Lcom/softsynth/math/Polynomial;-><init>(DDD)V

    .line 229
    .local v3, "p4":Lcom/softsynth/math/Polynomial;
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "p4="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 230
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "p4*5="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-wide/high16 v8, 0x4014000000000000L    # 5.0

    invoke-static {v8, v9, v3}, Lcom/softsynth/math/Polynomial;->mult(DLcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 232
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    invoke-virtual {v3, v7, v8}, Lcom/softsynth/math/Polynomial;->evaluate(D)D

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Ljava/io/PrintStream;->println(D)V

    .line 234
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v3, v0}, Lcom/softsynth/math/Polynomial;->plus(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 235
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v3, v2}, Lcom/softsynth/math/Polynomial;->minus(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 236
    const-wide v7, 0x4028666666666666L    # 12.2

    const/4 v4, 0x5

    invoke-virtual {v3, v7, v8, v4}, Lcom/softsynth/math/Polynomial;->setTerm(DI)V

    .line 237
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v7, v3}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 238
    const-wide v7, 0x3fe999999999999aL    # 0.8

    invoke-virtual {v3, v7, v8, v4}, Lcom/softsynth/math/Polynomial;->addTerm(DI)V

    .line 239
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 240
    const/4 v4, 0x7

    invoke-virtual {v3, v7, v8, v4}, Lcom/softsynth/math/Polynomial;->addTerm(DI)V

    .line 241
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 242
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v2, v1}, Lcom/softsynth/math/Polynomial;->mult(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 243
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v2, v2}, Lcom/softsynth/math/Polynomial;->mult(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 244
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v1, v1}, Lcom/softsynth/math/Polynomial;->mult(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 246
    new-instance v4, Lcom/softsynth/math/Polynomial;

    const-wide/16 v11, 0x0

    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    move-object v8, v4

    invoke-direct/range {v8 .. v14}, Lcom/softsynth/math/Polynomial;-><init>(DDD)V

    .line 247
    .local v4, "t2":Lcom/softsynth/math/Polynomial;
    new-instance v16, Lcom/softsynth/math/Polynomial;

    const-wide/high16 v12, -0x3ff8000000000000L    # -3.0

    const-wide/16 v14, 0x0

    const-wide/high16 v8, 0x4010000000000000L    # 4.0

    const-wide/16 v10, 0x0

    move-object/from16 v7, v16

    invoke-direct/range {v7 .. v15}, Lcom/softsynth/math/Polynomial;-><init>(DDDD)V

    .line 249
    .local v7, "t3":Lcom/softsynth/math/Polynomial;
    new-instance v8, Lcom/softsynth/math/Polynomial;

    const-wide/16 v9, 0x0

    invoke-direct {v8, v5, v6, v9, v10}, Lcom/softsynth/math/Polynomial;-><init>(DD)V

    invoke-static {v7, v8}, Lcom/softsynth/math/Polynomial;->mult(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/softsynth/math/Polynomial;->minus(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;

    move-result-object v5

    .line 250
    .local v5, "t4":Lcom/softsynth/math/Polynomial;
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 253
    return-void
.end method

.method public static minus(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;
    .locals 6
    .param p0, "p1"    # Lcom/softsynth/math/Polynomial;
    .param p1, "p2"    # Lcom/softsynth/math/Polynomial;

    .line 146
    new-instance v0, Lcom/softsynth/math/Polynomial;

    invoke-direct {v0}, Lcom/softsynth/math/Polynomial;-><init>()V

    .line 147
    .local v0, "sum":Lcom/softsynth/math/Polynomial;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/softsynth/math/Polynomial;->size()I

    move-result v2

    invoke-virtual {p1}, Lcom/softsynth/math/Polynomial;->size()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 148
    invoke-virtual {p0, v1}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v2

    invoke-virtual {p1, v1}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v4

    sub-double/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Lcom/softsynth/math/Polynomial;->appendTerm(D)V

    .line 147
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 150
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public static mult(DLcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;
    .locals 4
    .param p0, "scaler"    # D
    .param p2, "p1"    # Lcom/softsynth/math/Polynomial;

    .line 176
    new-instance v0, Lcom/softsynth/math/Polynomial;

    invoke-direct {v0}, Lcom/softsynth/math/Polynomial;-><init>()V

    .line 177
    .local v0, "product":Lcom/softsynth/math/Polynomial;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p2}, Lcom/softsynth/math/Polynomial;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 178
    invoke-virtual {p2, v1}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v2

    mul-double/2addr v2, p0

    invoke-virtual {v0, v2, v3}, Lcom/softsynth/math/Polynomial;->appendTerm(D)V

    .line 177
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 180
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public static mult(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;
    .locals 7
    .param p0, "p1"    # Lcom/softsynth/math/Polynomial;
    .param p1, "p2"    # Lcom/softsynth/math/Polynomial;

    .line 160
    new-instance v0, Lcom/softsynth/math/Polynomial;

    invoke-direct {v0}, Lcom/softsynth/math/Polynomial;-><init>()V

    .line 161
    .local v0, "product":Lcom/softsynth/math/Polynomial;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/softsynth/math/Polynomial;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 162
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_1
    invoke-virtual {p1}, Lcom/softsynth/math/Polynomial;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 163
    invoke-virtual {p0, v1}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v3

    invoke-virtual {p1, v2}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-int v5, v1, v2

    invoke-virtual {v0, v3, v4, v5}, Lcom/softsynth/math/Polynomial;->addTerm(DI)V

    .line 162
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 161
    .end local v2    # "j":I
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 166
    .end local v1    # "i":I
    :cond_1
    return-object v0
.end method

.method public static plus(Lcom/softsynth/math/Polynomial;Lcom/softsynth/math/Polynomial;)Lcom/softsynth/math/Polynomial;
    .locals 6
    .param p0, "p1"    # Lcom/softsynth/math/Polynomial;
    .param p1, "p2"    # Lcom/softsynth/math/Polynomial;

    .line 133
    new-instance v0, Lcom/softsynth/math/Polynomial;

    invoke-direct {v0}, Lcom/softsynth/math/Polynomial;-><init>()V

    .line 134
    .local v0, "sum":Lcom/softsynth/math/Polynomial;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/softsynth/math/Polynomial;->size()I

    move-result v2

    invoke-virtual {p1}, Lcom/softsynth/math/Polynomial;->size()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 135
    invoke-virtual {p0, v1}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v2

    invoke-virtual {p1, v1}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v4

    add-double/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Lcom/softsynth/math/Polynomial;->appendTerm(D)V

    .line 134
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 137
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method


# virtual methods
.method public addTerm(DI)V
    .locals 2
    .param p1, "coefficient"    # D
    .param p3, "power"    # I

    .line 111
    invoke-virtual {p0, p3}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v0

    add-double/2addr v0, p1

    invoke-virtual {p0, v0, v1, p3}, Lcom/softsynth/math/Polynomial;->setTerm(DI)V

    .line 112
    return-void
.end method

.method public appendTerm(D)V
    .locals 2
    .param p1, "coefficient"    # D

    .line 91
    iget-object v0, p0, Lcom/softsynth/math/Polynomial;->terms:Ljava/util/Vector;

    new-instance v1, Lcom/softsynth/math/Polynomial$DoubleHolder;

    invoke-direct {v1, p1, p2}, Lcom/softsynth/math/Polynomial$DoubleHolder;-><init>(D)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 92
    return-void
.end method

.method public evaluate(D)D
    .locals 7
    .param p1, "x"    # D

    .line 185
    const-wide/16 v0, 0x0

    .line 186
    .local v0, "result":D
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lcom/softsynth/math/Polynomial;->terms:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 187
    invoke-virtual {p0, v2}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v3

    int-to-double v5, v2

    invoke-static {p1, p2, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v0, v3

    .line 186
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 189
    .end local v2    # "i":I
    :cond_0
    return-wide v0
.end method

.method public get(I)D
    .locals 2
    .param p1, "power"    # I

    .line 116
    iget-object v0, p0, Lcom/softsynth/math/Polynomial;->terms:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    .line 117
    const-wide/16 v0, 0x0

    return-wide v0

    .line 119
    :cond_0
    iget-object v0, p0, Lcom/softsynth/math/Polynomial;->terms:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/softsynth/math/Polynomial$DoubleHolder;

    invoke-virtual {v0}, Lcom/softsynth/math/Polynomial$DoubleHolder;->get()D

    move-result-wide v0

    return-wide v0
.end method

.method public setTerm(DI)V
    .locals 4
    .param p1, "coefficient"    # D
    .param p3, "power"    # I

    .line 97
    iget-object v0, p0, Lcom/softsynth/math/Polynomial;->terms:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    .line 98
    .local v0, "size":I
    if-lt p3, v0, :cond_0

    .line 99
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    sub-int v2, p3, v0

    add-int/lit8 v2, v2, 0x1

    if-ge v1, v2, :cond_0

    .line 100
    const-wide/16 v2, 0x0

    invoke-virtual {p0, v2, v3}, Lcom/softsynth/math/Polynomial;->appendTerm(D)V

    .line 99
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 103
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/softsynth/math/Polynomial;->terms:Ljava/util/Vector;

    invoke-virtual {v1, p3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/softsynth/math/Polynomial$DoubleHolder;

    invoke-virtual {v1, p1, p2}, Lcom/softsynth/math/Polynomial$DoubleHolder;->set(D)V

    .line 104
    return-void
.end method

.method public size()I
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/softsynth/math/Polynomial;->terms:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    .line 194
    const-string v0, ""

    .line 195
    .local v0, "s":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/softsynth/math/Polynomial;->size()I

    move-result v1

    if-nez v1, :cond_0

    .line 196
    const-string v0, "empty polynomial"

    .line 197
    :cond_0
    const/4 v1, 0x0

    .line 198
    .local v1, "somethingPrinted":Z
    invoke-virtual {p0}, Lcom/softsynth/math/Polynomial;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .local v2, "i":I
    :goto_0
    if-ltz v2, :cond_7

    .line 199
    invoke-virtual {p0, v2}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmpl-double v4, v4, v6

    if-eqz v4, :cond_6

    .line 200
    if-eqz v1, :cond_1

    .line 201
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " + "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 202
    :cond_1
    const-string v4, ""

    .line 205
    .local v4, "coeff":Ljava/lang/String;
    invoke-virtual {p0, v2}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v5

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    cmpl-double v5, v5, v7

    if-nez v5, :cond_2

    if-nez v2, :cond_3

    .line 206
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p0, v2}, Lcom/softsynth/math/Polynomial;->get(I)D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 207
    :cond_3
    if-nez v2, :cond_4

    .line 208
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 210
    :cond_4
    const-string v5, ""

    .line 211
    .local v5, "power":Ljava/lang/String;
    if-eq v2, v3, :cond_5

    .line 212
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "^"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 213
    :cond_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "x"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 215
    .end local v5    # "power":Ljava/lang/String;
    :goto_1
    const/4 v1, 0x1

    .line 198
    .end local v4    # "coeff":Ljava/lang/String;
    :cond_6
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_0

    .line 218
    .end local v2    # "i":I
    :cond_7
    return-object v0
.end method
