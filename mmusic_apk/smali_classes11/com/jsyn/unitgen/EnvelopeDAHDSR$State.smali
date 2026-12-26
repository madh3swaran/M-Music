.class final enum Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;
.super Ljava/lang/Enum;
.source "EnvelopeDAHDSR.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/unitgen/EnvelopeDAHDSR;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

.field public static final enum ATTACKING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

.field public static final enum DECAYING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

.field public static final enum DELAYING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

.field public static final enum HOLDING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

.field public static final enum IDLE:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

.field public static final enum RELEASING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

.field public static final enum SUSTAINING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 72
    new-instance v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->IDLE:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    new-instance v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    const-string v1, "DELAYING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->DELAYING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    new-instance v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    const-string v1, "ATTACKING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->ATTACKING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    new-instance v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    const-string v1, "HOLDING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->HOLDING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    new-instance v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    const-string v1, "DECAYING"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->DECAYING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    new-instance v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    const-string v1, "SUSTAINING"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->SUSTAINING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    new-instance v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    const-string v1, "RELEASING"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->RELEASING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    .line 71
    sget-object v3, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->IDLE:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    sget-object v4, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->DELAYING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    sget-object v5, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->ATTACKING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    sget-object v6, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->HOLDING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    sget-object v7, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->DECAYING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    sget-object v8, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->SUSTAINING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    sget-object v9, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->RELEASING:Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    filled-new-array/range {v3 .. v9}, [Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    move-result-object v0

    sput-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->$VALUES:[Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 71
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 71
    const-class v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    return-object v0
.end method

.method public static values()[Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;
    .locals 1

    .line 71
    sget-object v0, Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->$VALUES:[Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    invoke-virtual {v0}, [Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jsyn/unitgen/EnvelopeDAHDSR$State;

    return-object v0
.end method
