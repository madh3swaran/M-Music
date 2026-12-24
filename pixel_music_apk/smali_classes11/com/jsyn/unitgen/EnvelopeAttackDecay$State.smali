.class final enum Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;
.super Ljava/lang/Enum;
.source "EnvelopeAttackDecay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/unitgen/EnvelopeAttackDecay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

.field public static final enum ATTACKING:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

.field public static final enum DECAYING:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

.field public static final enum IDLE:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 45
    new-instance v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->IDLE:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    new-instance v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    const-string v1, "ATTACKING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->ATTACKING:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    new-instance v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    const-string v1, "DECAYING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->DECAYING:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    .line 44
    sget-object v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->IDLE:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    sget-object v1, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->ATTACKING:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    sget-object v2, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->DECAYING:Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    filled-new-array {v0, v1, v2}, [Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    move-result-object v0

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->$VALUES:[Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 44
    const-class v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    return-object v0
.end method

.method public static values()[Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;
    .locals 1

    .line 44
    sget-object v0, Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->$VALUES:[Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    invoke-virtual {v0}, [Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jsyn/unitgen/EnvelopeAttackDecay$State;

    return-object v0
.end method
