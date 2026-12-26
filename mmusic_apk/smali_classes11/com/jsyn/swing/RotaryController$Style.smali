.class public final enum Lcom/jsyn/swing/RotaryController$Style;
.super Ljava/lang/Enum;
.source "RotaryController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/swing/RotaryController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Style"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jsyn/swing/RotaryController$Style;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jsyn/swing/RotaryController$Style;

.field public static final enum ARC:Lcom/jsyn/swing/RotaryController$Style;

.field public static final enum ARROW:Lcom/jsyn/swing/RotaryController$Style;

.field public static final enum LINE:Lcom/jsyn/swing/RotaryController$Style;

.field public static final enum LINEDOT:Lcom/jsyn/swing/RotaryController$Style;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 58
    new-instance v0, Lcom/jsyn/swing/RotaryController$Style;

    const-string v1, "LINE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jsyn/swing/RotaryController$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/swing/RotaryController$Style;->LINE:Lcom/jsyn/swing/RotaryController$Style;

    new-instance v0, Lcom/jsyn/swing/RotaryController$Style;

    const-string v1, "LINEDOT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jsyn/swing/RotaryController$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/swing/RotaryController$Style;->LINEDOT:Lcom/jsyn/swing/RotaryController$Style;

    new-instance v0, Lcom/jsyn/swing/RotaryController$Style;

    const-string v1, "ARROW"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jsyn/swing/RotaryController$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/swing/RotaryController$Style;->ARROW:Lcom/jsyn/swing/RotaryController$Style;

    new-instance v0, Lcom/jsyn/swing/RotaryController$Style;

    const-string v1, "ARC"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jsyn/swing/RotaryController$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jsyn/swing/RotaryController$Style;->ARC:Lcom/jsyn/swing/RotaryController$Style;

    .line 57
    sget-object v0, Lcom/jsyn/swing/RotaryController$Style;->LINE:Lcom/jsyn/swing/RotaryController$Style;

    sget-object v1, Lcom/jsyn/swing/RotaryController$Style;->LINEDOT:Lcom/jsyn/swing/RotaryController$Style;

    sget-object v2, Lcom/jsyn/swing/RotaryController$Style;->ARROW:Lcom/jsyn/swing/RotaryController$Style;

    sget-object v3, Lcom/jsyn/swing/RotaryController$Style;->ARC:Lcom/jsyn/swing/RotaryController$Style;

    filled-new-array {v0, v1, v2, v3}, [Lcom/jsyn/swing/RotaryController$Style;

    move-result-object v0

    sput-object v0, Lcom/jsyn/swing/RotaryController$Style;->$VALUES:[Lcom/jsyn/swing/RotaryController$Style;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 57
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jsyn/swing/RotaryController$Style;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 57
    const-class v0, Lcom/jsyn/swing/RotaryController$Style;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jsyn/swing/RotaryController$Style;

    return-object v0
.end method

.method public static values()[Lcom/jsyn/swing/RotaryController$Style;
    .locals 1

    .line 57
    sget-object v0, Lcom/jsyn/swing/RotaryController$Style;->$VALUES:[Lcom/jsyn/swing/RotaryController$Style;

    invoke-virtual {v0}, [Lcom/jsyn/swing/RotaryController$Style;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jsyn/swing/RotaryController$Style;

    return-object v0
.end method
