.class public Lcom/jsyn/util/JavaTools;
.super Ljava/lang/Object;
.source "JavaTools.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static loadClass(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1
    .param p0, "className"    # Ljava/lang/String;

    .line 52
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/jsyn/util/JavaTools;->loadClass(Ljava/lang/String;Z)Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public static loadClass(Ljava/lang/String;Z)Ljava/lang/Class;
    .locals 6
    .param p0, "className"    # Ljava/lang/String;
    .param p1, "verbose"    # Z

    .line 23
    const/4 v0, 0x0

    .line 25
    .local v0, "newClass":Ljava/lang/Class;
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v1

    .line 34
    goto :goto_0

    .line 26
    :catchall_0
    move-exception v1

    .line 28
    .local v1, "e1":Ljava/lang/Throwable;
    :try_start_1
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 29
    .local v2, "systemLoader":Ljava/lang/ClassLoader;
    const/4 v3, 0x1

    invoke-static {p0, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v0, v3

    .line 33
    .end local v2    # "systemLoader":Ljava/lang/ClassLoader;
    goto :goto_0

    .line 30
    :catchall_1
    move-exception v2

    .line 31
    .local v2, "e2":Ljava/lang/Throwable;
    if-eqz p1, :cond_0

    .line 32
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Caught "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 35
    .end local v1    # "e1":Ljava/lang/Throwable;
    .end local v2    # "e2":Ljava/lang/Throwable;
    :cond_0
    :goto_0
    return-object v0
.end method
