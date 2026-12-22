.class public Lcom/jsyn/JSyn;
.super Ljava/lang/Object;
.source "JSyn.java"


# static fields
.field public static final BUILD_NUMBER:I = 0x1d1

.field private static final BUILD_TIME:J

.field public static final VERSION:Ljava/lang/String; = "17.1.0"

.field public static final VERSION_CODE:I = 0x110100

.field private static final VERSION_MAJOR:I = 0x11

.field private static final VERSION_MINOR:I = 0x1

.field private static final VERSION_REVISION:I

.field public static final VERSION_TEXT:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 61
    new-instance v0, Ljava/util/GregorianCalendar;

    const/4 v1, 0x3

    const/16 v2, 0xa

    const/16 v3, 0x7e7

    invoke-direct {v0, v3, v1, v2}, Ljava/util/GregorianCalendar;-><init>(III)V

    .line 62
    invoke-virtual {v0}, Ljava/util/GregorianCalendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    sput-wide v0, Lcom/jsyn/JSyn;->BUILD_TIME:J

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "V17.1.0 (build 465, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/sql/Date;

    sget-wide v2, Lcom/jsyn/JSyn;->BUILD_TIME:J

    invoke-direct {v1, v2, v3}, Ljava/sql/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jsyn/JSyn;->VERSION_TEXT:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createSynthesizer()Lcom/jsyn/Synthesizer;
    .locals 1

    .line 72
    new-instance v0, Lcom/jsyn/engine/SynthesisEngine;

    invoke-direct {v0}, Lcom/jsyn/engine/SynthesisEngine;-><init>()V

    return-object v0
.end method

.method public static createSynthesizer(Lcom/jsyn/devices/AudioDeviceManager;)Lcom/jsyn/Synthesizer;
    .locals 1
    .param p0, "audioDeviceManager"    # Lcom/jsyn/devices/AudioDeviceManager;

    .line 76
    new-instance v0, Lcom/jsyn/engine/SynthesisEngine;

    invoke-direct {v0, p0}, Lcom/jsyn/engine/SynthesisEngine;-><init>(Lcom/jsyn/devices/AudioDeviceManager;)V

    return-object v0
.end method
