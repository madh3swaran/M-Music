.class public Lcom/jsyn/swing/JAppletFrame;
.super Ljavax/swing/JFrame;
.source "JAppletFrame.java"


# static fields
.field private static final serialVersionUID:J = -0x53ec238e8fc90aeaL


# instance fields
.field applet:Ljavax/swing/JApplet;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljavax/swing/JApplet;)V
    .locals 2
    .param p1, "frameTitle"    # Ljava/lang/String;
    .param p2, "pApplet"    # Ljavax/swing/JApplet;

    .line 37
    invoke-direct {p0, p1}, Ljavax/swing/JFrame;-><init>(Ljava/lang/String;)V

    .line 38
    iput-object p2, p0, Lcom/jsyn/swing/JAppletFrame;->applet:Ljavax/swing/JApplet;

    .line 39
    invoke-virtual {p0}, Lcom/jsyn/swing/JAppletFrame;->getContentPane()Ljava/awt/Container;

    move-result-object v0

    iget-object v1, p0, Lcom/jsyn/swing/JAppletFrame;->applet:Ljavax/swing/JApplet;

    invoke-virtual {v0, v1}, Ljava/awt/Container;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 40
    invoke-virtual {p0}, Lcom/jsyn/swing/JAppletFrame;->repaint()V

    .line 42
    new-instance v0, Lcom/jsyn/swing/JAppletFrame$1;

    invoke-direct {v0, p0}, Lcom/jsyn/swing/JAppletFrame$1;-><init>(Lcom/jsyn/swing/JAppletFrame;)V

    invoke-virtual {p0, v0}, Lcom/jsyn/swing/JAppletFrame;->addWindowListener(Ljava/awt/event/WindowListener;)V

    .line 58
    return-void
.end method


# virtual methods
.method public test()V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/jsyn/swing/JAppletFrame;->applet:Ljavax/swing/JApplet;

    invoke-virtual {v0}, Ljavax/swing/JApplet;->init()V

    .line 62
    iget-object v0, p0, Lcom/jsyn/swing/JAppletFrame;->applet:Ljavax/swing/JApplet;

    invoke-virtual {v0}, Ljavax/swing/JApplet;->start()V

    .line 63
    return-void
.end method
