.class public final enum Lcom/jsyn/scope/AudioScope$TriggerMode;
.super Ljava/lang/Enum;
.source "AudioScope.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/scope/AudioScope;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TriggerMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jsyn/scope/AudioScope$TriggerMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jsyn/scope/AudioScope$TriggerMode;

.field public static final enum AUTO:Lcom/jsyn/scope/AudioScope$TriggerMode;

.field public static final enum NORMAL:Lcom/jsyn/scope/AudioScope$TriggerMode;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 35
    new-instance v0, Lcom/jsyn/scope/AudioScope$TriggerMode;

    const-string v1, "AUTO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jsyn/scope/AudioScope$TriggerMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/scope/AudioScope$TriggerMode;->AUTO:Lcom/jsyn/scope/AudioScope$TriggerMode;

    new-instance v0, Lcom/jsyn/scope/AudioScope$TriggerMode;

    const-string v1, "NORMAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jsyn/scope/AudioScope$TriggerMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/scope/AudioScope$TriggerMode;->NORMAL:Lcom/jsyn/scope/AudioScope$TriggerMode;

    .line 34
    sget-object v0, Lcom/jsyn/scope/AudioScope$TriggerMode;->AUTO:Lcom/jsyn/scope/AudioScope$TriggerMode;

    sget-object v1, Lcom/jsyn/scope/AudioScope$TriggerMode;->NORMAL:Lcom/jsyn/scope/AudioScope$TriggerMode;

    filled-new-array {v0, v1}, [Lcom/jsyn/scope/AudioScope$TriggerMode;

    move-result-object v0

    sput-object v0, Lcom/jsyn/scope/AudioScope$TriggerMode;->$VALUES:[Lcom/jsyn/scope/AudioScope$TriggerMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jsyn/scope/AudioScope$TriggerMode;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 34
    const-class v0, Lcom/jsyn/scope/AudioScope$TriggerMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jsyn/scope/AudioScope$TriggerMode;

    return-object v0
.end method

.method public static values()[Lcom/jsyn/scope/AudioScope$TriggerMode;
    .locals 1

    .line 34
    sget-object v0, Lcom/jsyn/scope/AudioScope$TriggerMode;->$VALUES:[Lcom/jsyn/scope/AudioScope$TriggerMode;

    invoke-virtual {v0}, [Lcom/jsyn/scope/AudioScope$TriggerMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jsyn/scope/AudioScope$TriggerMode;

    return-object v0
.end method
