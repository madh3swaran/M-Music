.class public Lcom/softsynth/math/PrimeFactors;
.super Ljava/lang/Object;
.source "PrimeFactors.java"


# static fields
.field private static final SIEVE_SIZE:I = 0x3e8

.field private static primes:[I


# instance fields
.field private final factors:[I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 34
    const/16 v0, 0x3e8

    new-array v1, v0, [Z

    .line 35
    .local v1, "sieve":[Z
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 36
    .local v2, "primeList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v3, 0x2

    .line 37
    .local v3, "i":I
    :goto_0
    const/16 v4, 0x1f4

    if-ge v3, v4, :cond_1

    .line 38
    aget-boolean v4, v1, v3

    if-nez v4, :cond_0

    .line 39
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    mul-int/lit8 v4, v3, 0x2

    .line 41
    .local v4, "multiple":I
    :goto_1
    if-ge v4, v0, :cond_0

    .line 42
    const/4 v5, 0x1

    aput-boolean v5, v1, v4

    .line 43
    add-int/2addr v4, v3

    goto :goto_1

    .line 46
    .end local v4    # "multiple":I
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 48
    :cond_1
    invoke-static {v2}, Lcom/softsynth/math/PrimeFactors;->primeListToArray(Ljava/util/ArrayList;)[I

    move-result-object v0

    sput-object v0, Lcom/softsynth/math/PrimeFactors;->primes:[I

    .line 49
    .end local v1    # "sieve":[Z
    .end local v2    # "primeList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v3    # "i":I
    return-void
.end method

.method public constructor <init>(II)V
    .locals 3
    .param p1, "numerator"    # I
    .param p2, "denominator"    # I

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    invoke-static {p1}, Lcom/softsynth/math/PrimeFactors;->factor(I)[I

    move-result-object v0

    .line 65
    .local v0, "topFactors":[I
    invoke-static {p2}, Lcom/softsynth/math/PrimeFactors;->factor(I)[I

    move-result-object v1

    .line 66
    .local v1, "bottomFactors":[I
    invoke-static {v0, v1}, Lcom/softsynth/math/PrimeFactors;->subtract([I[I)[I

    move-result-object v2

    iput-object v2, p0, Lcom/softsynth/math/PrimeFactors;->factors:[I

    .line 67
    return-void
.end method

.method public constructor <init>([I)V
    .locals 0
    .param p1, "factors"    # [I

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/softsynth/math/PrimeFactors;->factors:[I

    .line 61
    return-void
.end method

.method public static add([I[I)[I
    .locals 6
    .param p0, "factorsA"    # [I
    .param p1, "factorsB"    # [I

    .line 109
    array-length v0, p0

    array-length v1, p1

    if-le v0, v1, :cond_0

    .line 110
    array-length v0, p0

    .line 111
    .local v0, "max":I
    array-length v1, p1

    .local v1, "min":I
    goto :goto_0

    .line 113
    .end local v0    # "max":I
    .end local v1    # "min":I
    :cond_0
    array-length v1, p0

    .line 114
    .restart local v1    # "min":I
    array-length v0, p1

    .line 116
    .restart local v0    # "max":I
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 118
    .local v2, "primeList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-ge v3, v1, :cond_1

    .line 119
    aget v4, p0, v3

    aget v5, p1, v3

    add-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 121
    :cond_1
    array-length v4, p0

    array-length v5, p1

    if-le v4, v5, :cond_2

    .line 122
    :goto_2
    if-ge v3, v0, :cond_3

    .line 123
    aget v4, p0, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 125
    :cond_2
    array-length v4, p1

    array-length v5, p0

    if-le v4, v5, :cond_3

    .line 126
    :goto_3
    if-ge v3, v0, :cond_3

    .line 127
    aget v4, p1, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 126
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 130
    :cond_3
    invoke-static {v2}, Lcom/softsynth/math/PrimeFactors;->trimPrimeList(Ljava/util/ArrayList;)V

    .line 131
    invoke-static {v2}, Lcom/softsynth/math/PrimeFactors;->primeListToArray(Ljava/util/ArrayList;)[I

    move-result-object v4

    return-object v4
.end method

.method public static factor(I)[I
    .locals 7
    .param p0, "n"    # I

    .line 147
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 148
    .local v0, "primeList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .line 149
    .local v1, "i":I
    sget-object v2, Lcom/softsynth/math/PrimeFactors;->primes:[I

    aget v2, v2, v1

    .line 150
    .local v2, "p":I
    const/4 v3, 0x0

    .line 151
    .local v3, "exponent":I
    :goto_0
    const/4 v4, 0x1

    if-le p0, v4, :cond_1

    .line 153
    div-int v4, p0, v2

    .line 154
    .local v4, "d":I
    mul-int v5, v4, v2

    .line 155
    .local v5, "m":I
    if-ne v5, p0, :cond_0

    .line 156
    move p0, v4

    .line 157
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 159
    :cond_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 160
    const/4 v3, 0x0

    .line 161
    add-int/lit8 v1, v1, 0x1

    .line 162
    sget-object v6, Lcom/softsynth/math/PrimeFactors;->primes:[I

    aget v2, v6, v1

    .line 164
    .end local v4    # "d":I
    .end local v5    # "m":I
    :goto_1
    goto :goto_0

    .line 165
    :cond_1
    if-lez v3, :cond_2

    .line 166
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    :cond_2
    invoke-static {v0}, Lcom/softsynth/math/PrimeFactors;->primeListToArray(Ljava/util/ArrayList;)[I

    move-result-object v4

    return-object v4
.end method

.method public static getPrime(I)I
    .locals 1
    .param p0, "n"    # I

    .line 179
    sget-object v0, Lcom/softsynth/math/PrimeFactors;->primes:[I

    aget v0, v0, p0

    return v0
.end method

.method public static getPrimeCount()I
    .locals 1

    .line 186
    sget-object v0, Lcom/softsynth/math/PrimeFactors;->primes:[I

    array-length v0, v0

    return v0
.end method

.method private static primeListToArray(Ljava/util/ArrayList;)[I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)[I"
        }
    .end annotation

    .line 52
    .local p0, "primeList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 53
    .local v0, "primes":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 54
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 53
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 56
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private printFactors(Ljava/lang/StringBuffer;I)V
    .locals 6
    .param p1, "buffer"    # Ljava/lang/StringBuffer;
    .param p2, "sign"    # I

    .line 223
    const/4 v0, 0x0

    .line 224
    .local v0, "gotSome":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lcom/softsynth/math/PrimeFactors;->factors:[I

    array-length v2, v2

    if-ge v1, v2, :cond_5

    .line 225
    iget-object v2, p0, Lcom/softsynth/math/PrimeFactors;->factors:[I

    aget v2, v2, v1

    mul-int/2addr v2, p2

    .line 226
    .local v2, "pf":I
    if-lez v2, :cond_4

    .line 227
    if-eqz v0, :cond_0

    .line 228
    const/16 v3, 0x2a

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 229
    :cond_0
    sget-object v3, Lcom/softsynth/math/PrimeFactors;->primes:[I

    aget v3, v3, v1

    .line 230
    .local v3, "prime":I
    const/4 v4, 0x1

    if-ne v2, v4, :cond_1

    .line 231
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 232
    :cond_1
    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    .line 233
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "*"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 234
    :cond_2
    if-le v2, v4, :cond_3

    .line 235
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "^"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 237
    :cond_3
    :goto_1
    const/4 v0, 0x1

    .line 224
    .end local v2    # "pf":I
    .end local v3    # "prime":I
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 240
    .end local v1    # "i":I
    :cond_5
    if-nez v0, :cond_6

    .line 241
    const-string v1, "1"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 243
    :cond_6
    return-void
.end method

.method public static subtract([I[I)[I
    .locals 6
    .param p0, "factorsA"    # [I
    .param p1, "factorsB"    # [I

    .line 80
    array-length v0, p0

    array-length v1, p1

    if-le v0, v1, :cond_0

    .line 81
    array-length v0, p0

    .line 82
    .local v0, "max":I
    array-length v1, p1

    .local v1, "min":I
    goto :goto_0

    .line 85
    .end local v0    # "max":I
    .end local v1    # "min":I
    :cond_0
    array-length v1, p0

    .line 86
    .restart local v1    # "min":I
    array-length v0, p1

    .line 88
    .restart local v0    # "max":I
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 90
    .local v2, "primeList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-ge v3, v1, :cond_1

    .line 91
    aget v4, p0, v3

    aget v5, p1, v3

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 90
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 93
    :cond_1
    array-length v4, p0

    array-length v5, p1

    if-le v4, v5, :cond_2

    .line 94
    :goto_2
    if-ge v3, v0, :cond_3

    .line 95
    aget v4, p0, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 98
    :cond_2
    :goto_3
    if-ge v3, v0, :cond_3

    .line 99
    aget v4, p1, v3

    rsub-int/lit8 v4, v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 102
    :cond_3
    invoke-static {v2}, Lcom/softsynth/math/PrimeFactors;->trimPrimeList(Ljava/util/ArrayList;)V

    .line 103
    invoke-static {v2}, Lcom/softsynth/math/PrimeFactors;->primeListToArray(Ljava/util/ArrayList;)[I

    move-result-object v4

    return-object v4
.end method

.method private static trimPrimeList(Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 137
    .local p0, "primeList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_0
    if-ltz v0, :cond_0

    .line 138
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_0

    .line 139
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 137
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 144
    :cond_0
    return-void
.end method


# virtual methods
.method public add(Lcom/softsynth/math/PrimeFactors;)Lcom/softsynth/math/PrimeFactors;
    .locals 3
    .param p1, "pf"    # Lcom/softsynth/math/PrimeFactors;

    .line 74
    new-instance v0, Lcom/softsynth/math/PrimeFactors;

    iget-object v1, p0, Lcom/softsynth/math/PrimeFactors;->factors:[I

    iget-object v2, p1, Lcom/softsynth/math/PrimeFactors;->factors:[I

    invoke-static {v1, v2}, Lcom/softsynth/math/PrimeFactors;->add([I[I)[I

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/softsynth/math/PrimeFactors;-><init>([I)V

    return-object v0
.end method

.method public getFactors()[I
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/softsynth/math/PrimeFactors;->factors:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public getJustRatio()Lcom/softsynth/math/JustRatio;
    .locals 10

    .line 190
    const-wide/16 v0, 0x1

    .line 191
    .local v0, "n":J
    const-wide/16 v2, 0x1

    .line 192
    .local v2, "d":J
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    iget-object v5, p0, Lcom/softsynth/math/PrimeFactors;->factors:[I

    array-length v5, v5

    if-ge v4, v5, :cond_3

    .line 193
    iget-object v5, p0, Lcom/softsynth/math/PrimeFactors;->factors:[I

    aget v5, v5, v4

    .line 194
    .local v5, "exponent":I
    sget-object v6, Lcom/softsynth/math/PrimeFactors;->primes:[I

    aget v6, v6, v4

    .line 195
    .local v6, "p":I
    if-lez v5, :cond_1

    .line 196
    const/4 v7, 0x0

    .local v7, "k":I
    :goto_1
    if-ge v7, v5, :cond_0

    .line 197
    int-to-long v8, v6

    mul-long/2addr v0, v8

    .line 196
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .end local v7    # "k":I
    :cond_0
    goto :goto_3

    .line 199
    :cond_1
    if-gez v5, :cond_2

    .line 200
    rsub-int/lit8 v5, v5, 0x0

    .line 201
    const/4 v7, 0x0

    .restart local v7    # "k":I
    :goto_2
    if-ge v7, v5, :cond_2

    .line 202
    int-to-long v8, v6

    mul-long/2addr v2, v8

    .line 201
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 192
    .end local v5    # "exponent":I
    .end local v6    # "p":I
    .end local v7    # "k":I
    :cond_2
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 206
    .end local v4    # "i":I
    :cond_3
    new-instance v4, Lcom/softsynth/math/JustRatio;

    invoke-direct {v4, v0, v1, v2, v3}, Lcom/softsynth/math/JustRatio;-><init>(JJ)V

    return-object v4
.end method

.method public subtract(Lcom/softsynth/math/PrimeFactors;)Lcom/softsynth/math/PrimeFactors;
    .locals 3
    .param p1, "pf"    # Lcom/softsynth/math/PrimeFactors;

    .line 70
    new-instance v0, Lcom/softsynth/math/PrimeFactors;

    iget-object v1, p0, Lcom/softsynth/math/PrimeFactors;->factors:[I

    iget-object v2, p1, Lcom/softsynth/math/PrimeFactors;->factors:[I

    invoke-static {v1, v2}, Lcom/softsynth/math/PrimeFactors;->subtract([I[I)[I

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/softsynth/math/PrimeFactors;-><init>([I)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 215
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 216
    .local v0, "buffer":Ljava/lang/StringBuffer;
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/softsynth/math/PrimeFactors;->printFactors(Ljava/lang/StringBuffer;I)V

    .line 217
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 218
    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/softsynth/math/PrimeFactors;->printFactors(Ljava/lang/StringBuffer;I)V

    .line 219
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
