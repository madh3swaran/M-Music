.class Lcom/jsyn/swing/JAppletFrame$1;
.super Ljava/awt/event/WindowAdapter;
.source "JAppletFrame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jsyn/swing/JAppletFrame;-><init>(Ljava/lang/String;Ljavax/swing/JApplet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jsyn/swing/JAppletFrame;


# direct methods
.method constructor <init>(Lcom/jsyn/swing/JAppletFrame;)V
    .locals 0
    .param p1, "this$0"    # Lcom/jsyn/swing/JAppletFrame;

    .line 42
    iput-object p1, p0, Lcom/jsyn/swing/JAppletFrame$1;->this$0:Lcom/jsyn/swing/JAppletFrame;

    invoke-direct {p0}, Ljava/awt/event/WindowAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public windowClosed(Ljava/awt/event/WindowEvent;)V
    .locals 0
    .param p1, "e"    # Ljava/awt/event/WindowEvent;

    .line 56
    return-void
.end method

.method public windowClosing(Ljava/awt/event/WindowEvent;)V
    .locals 3
    .param p1, "e"    # Ljava/awt/event/WindowEvent;

    .line 45
    iget-object v0, p0, Lcom/jsyn/swing/JAppletFrame$1;->this$0:Lcom/jsyn/swing/JAppletFrame;

    iget-object v0, v0, Lcom/jsyn/swing/JAppletFrame;->applet:Ljavax/swing/JApplet;

    invoke-virtual {v0}, Ljavax/swing/JApplet;->stop()V

    .line 46
    iget-object v0, p0, Lcom/jsyn/swing/JAppletFrame$1;->this$0:Lcom/jsyn/swing/JAppletFrame;

    iget-object v0, v0, Lcom/jsyn/swing/JAppletFrame;->applet:Ljavax/swing/JApplet;

    invoke-virtual {v0}, Ljavax/swing/JApplet;->destroy()V

    .line 48
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Ljava/lang/System;->exit(I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    goto :goto_0

    .line 49
    :catch_0
    move-exception v0

    .line 50
    .local v0, "exc":Ljava/lang/SecurityException;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "System.exit(0) not allowed by Java VM."

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 52
    .end local v0    # "exc":Ljava/lang/SecurityException;
    :goto_0
    return-void
.end method
