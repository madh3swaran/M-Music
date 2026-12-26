.class Lcom/jsyn/apps/InstrumentTester$CustomReceiver;
.super Ljava/lang/Object;
.source "InstrumentTester.java"

# interfaces
.implements Ljavax/sound/midi/Receiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/apps/InstrumentTester;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CustomReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/apps/InstrumentTester;


# direct methods
.method constructor <init>(Lcom/jsyn/apps/InstrumentTester;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/apps/InstrumentTester;

    .line 83
    iput-object p1, p0, Lcom/jsyn/apps/InstrumentTester$CustomReceiver;->this$0:Lcom/jsyn/apps/InstrumentTester;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 86
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Closed."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 87
    return-void
.end method

.method public send(Ljavax/sound/midi/MidiMessage;J)V
    .locals 2
    .param p1, "message"    # Ljavax/sound/midi/MidiMessage;
    .param p2, "timeStamp"    # J

    .line 91
    invoke-virtual {p1}, Ljavax/sound/midi/MidiMessage;->getMessage()[B

    move-result-object v0

    .line 92
    .local v0, "bytes":[B
    iget-object v1, p0, Lcom/jsyn/apps/InstrumentTester$CustomReceiver;->this$0:Lcom/jsyn/apps/InstrumentTester;

    invoke-static {v1}, Lcom/jsyn/apps/InstrumentTester;->access$100(Lcom/jsyn/apps/InstrumentTester;)Lcom/jsyn/apps/InstrumentTester$MyParser;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/jsyn/apps/InstrumentTester$MyParser;->parse([B)V

    .line 93
    return-void
.end method
