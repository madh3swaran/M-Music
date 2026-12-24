.class Lcom/jsyn/engine/SynthesisEngine$EngineThread;
.super Ljava/lang/Thread;
.source "SynthesisEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jsyn/engine/SynthesisEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EngineThread"
.end annotation


# instance fields
.field private audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

.field private audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

.field private volatile go:Z

.field final synthetic this$0:Lcom/jsyn/engine/SynthesisEngine;


# direct methods
.method constructor <init>(Lcom/jsyn/engine/SynthesisEngine;IIII)V
    .locals 2
    .param p2, "inputDeviceID"    # I
    .param p3, "numInputChannels"    # I
    .param p4, "outputDeviceID"    # I
    .param p5, "numOutputChannels"    # I

    .line 287
    iput-object p1, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 284
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->go:Z

    .line 288
    if-lez p3, :cond_0

    .line 289
    invoke-static {p1}, Lcom/jsyn/engine/SynthesisEngine;->access$200(Lcom/jsyn/engine/SynthesisEngine;)Lcom/jsyn/devices/AudioDeviceManager;

    move-result-object v0

    invoke-static {p1}, Lcom/jsyn/engine/SynthesisEngine;->access$100(Lcom/jsyn/engine/SynthesisEngine;)I

    move-result v1

    invoke-interface {v0, p2, v1, p3}, Lcom/jsyn/devices/AudioDeviceManager;->createInputStream(III)Lcom/jsyn/devices/AudioDeviceInputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    .line 292
    :cond_0
    if-lez p5, :cond_1

    .line 293
    invoke-static {p1}, Lcom/jsyn/engine/SynthesisEngine;->access$200(Lcom/jsyn/engine/SynthesisEngine;)Lcom/jsyn/devices/AudioDeviceManager;

    move-result-object v0

    .line 294
    invoke-static {p1}, Lcom/jsyn/engine/SynthesisEngine;->access$100(Lcom/jsyn/engine/SynthesisEngine;)I

    move-result p1

    .line 293
    invoke-interface {v0, p4, p1, p5}, Lcom/jsyn/devices/AudioDeviceManager;->createOutputStream(III)Lcom/jsyn/devices/AudioDeviceOutputStream;

    move-result-object p1

    iput-object p1, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    .line 296
    :cond_1
    return-void
.end method


# virtual methods
.method public requestStop()V
    .locals 1

    .line 299
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->go:Z

    .line 300
    invoke-virtual {p0}, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->interrupt()V

    .line 301
    return-void
.end method

.method public run()V
    .locals 6

    .line 305
    const-string v0, "JSyn synthesis thread in finally code."

    sget-object v1, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    const-string v2, "JSyn synthesis thread starting."

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 307
    :try_start_0
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    const-wide v2, 0x408f400000000000L    # 1000.0

    if-eqz v1, :cond_0

    .line 308
    sget-object v1, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    const-string v4, "JSyn synthesis thread trying to start audio INPUT!"

    invoke-virtual {v1, v4}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 309
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    invoke-interface {v1}, Lcom/jsyn/devices/AudioDeviceInputStream;->start()V

    .line 310
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    iget-object v4, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    invoke-interface {v4}, Lcom/jsyn/devices/AudioDeviceInputStream;->getLatency()D

    move-result-wide v4

    invoke-static {v1, v4, v5}, Lcom/jsyn/engine/SynthesisEngine;->access$302(Lcom/jsyn/engine/SynthesisEngine;D)D

    .line 311
    const-string v1, "Input Latency in = %5.1f msec"

    iget-object v4, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    .line 312
    invoke-static {v4}, Lcom/jsyn/engine/SynthesisEngine;->access$300(Lcom/jsyn/engine/SynthesisEngine;)D

    move-result-wide v4

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 311
    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 313
    .local v1, "msg":Ljava/lang/String;
    sget-object v4, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    invoke-virtual {v4, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 315
    .end local v1    # "msg":Ljava/lang/String;
    :cond_0
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    if-eqz v1, :cond_1

    .line 316
    sget-object v1, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    const-string v4, "JSyn synthesis thread trying to start audio OUTPUT!"

    invoke-virtual {v1, v4}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 317
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    invoke-interface {v1}, Lcom/jsyn/devices/AudioDeviceOutputStream;->start()V

    .line 318
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    iget-object v4, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    invoke-interface {v4}, Lcom/jsyn/devices/AudioDeviceOutputStream;->getLatency()D

    move-result-wide v4

    invoke-static {v1, v4, v5}, Lcom/jsyn/engine/SynthesisEngine;->access$402(Lcom/jsyn/engine/SynthesisEngine;D)D

    .line 319
    const-string v1, "Output Latency = %5.1f msec"

    iget-object v4, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    .line 320
    invoke-static {v4}, Lcom/jsyn/engine/SynthesisEngine;->access$400(Lcom/jsyn/engine/SynthesisEngine;)D

    move-result-wide v4

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 319
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 321
    .restart local v1    # "msg":Ljava/lang/String;
    sget-object v2, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    invoke-virtual {v2, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 323
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    iget-object v3, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    invoke-static {v3}, Lcom/jsyn/engine/SynthesisEngine;->access$500(Lcom/jsyn/engine/SynthesisEngine;)Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    move-result-object v3

    invoke-static {v3}, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->access$600(Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;)[D

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/jsyn/devices/AudioDeviceOutputStream;->write([D)V

    .line 325
    .end local v1    # "msg":Ljava/lang/String;
    :cond_1
    iget-object v1, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    new-instance v2, Lcom/jsyn/engine/LoadAnalyzer;

    invoke-direct {v2}, Lcom/jsyn/engine/LoadAnalyzer;-><init>()V

    invoke-static {v1, v2}, Lcom/jsyn/engine/SynthesisEngine;->access$702(Lcom/jsyn/engine/SynthesisEngine;Lcom/jsyn/engine/LoadAnalyzer;)Lcom/jsyn/engine/LoadAnalyzer;

    .line 326
    :goto_0
    iget-boolean v1, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->go:Z

    if-eqz v1, :cond_5

    .line 327
    const/4 v1, 0x0

    .line 328
    .local v1, "throttled":Z
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    if-eqz v2, :cond_2

    .line 330
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    iget-object v3, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    invoke-static {v3}, Lcom/jsyn/engine/SynthesisEngine;->access$800(Lcom/jsyn/engine/SynthesisEngine;)Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    move-result-object v3

    invoke-static {v3}, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->access$600(Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;)[D

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/jsyn/devices/AudioDeviceInputStream;->read([D)I

    .line 331
    const/4 v1, 0x1

    .line 334
    :cond_2
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    invoke-static {v2}, Lcom/jsyn/engine/SynthesisEngine;->access$700(Lcom/jsyn/engine/SynthesisEngine;)Lcom/jsyn/engine/LoadAnalyzer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jsyn/engine/LoadAnalyzer;->start()V

    .line 335
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    invoke-static {v2}, Lcom/jsyn/engine/SynthesisEngine;->access$900(Lcom/jsyn/engine/SynthesisEngine;)V

    .line 336
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v2}, Lcom/jsyn/engine/SynthesisEngine;->generateNextBuffer()V

    .line 337
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    invoke-static {v2}, Lcom/jsyn/engine/SynthesisEngine;->access$700(Lcom/jsyn/engine/SynthesisEngine;)Lcom/jsyn/engine/LoadAnalyzer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jsyn/engine/LoadAnalyzer;->stop()V

    .line 339
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    if-eqz v2, :cond_3

    .line 341
    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    iget-object v3, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    invoke-static {v3}, Lcom/jsyn/engine/SynthesisEngine;->access$500(Lcom/jsyn/engine/SynthesisEngine;)Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;

    move-result-object v3

    invoke-static {v3}, Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;->access$600(Lcom/jsyn/engine/SynthesisEngine$InterleavingBuffer;)[D

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/jsyn/devices/AudioDeviceOutputStream;->write([D)V

    .line 342
    const/4 v1, 0x1

    .line 344
    :cond_3
    if-nez v1, :cond_4

    iget-object v2, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->this$0:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v2}, Lcom/jsyn/engine/SynthesisEngine;->isRealTime()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 345
    const-wide/16 v2, 0x2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 347
    .end local v1    # "throttled":Z
    :cond_4
    goto :goto_0

    .line 354
    :cond_5
    sget-object v1, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    invoke-virtual {v1, v0}, Ljava/util/logging/Logger;->info(Ljava/lang/String;)V

    .line 356
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    if-eqz v0, :cond_6

    .line 357
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    invoke-interface {v0}, Lcom/jsyn/devices/AudioDeviceInputStream;->stop()V

    .line 359
    :cond_6
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    if-eqz v0, :cond_8

    .line 360
    goto :goto_1

    .line 349
    :catchall_0
    move-exception v1

    .line 350
    .local v1, "e":Ljava/lang/Throwable;
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 351
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->go:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 354
    .end local v1    # "e":Ljava/lang/Throwable;
    sget-object v1, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    invoke-virtual {v1, v0}, Ljava/util/logging/Logger;->info(Ljava/lang/String;)V

    .line 356
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    if-eqz v0, :cond_7

    .line 357
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    invoke-interface {v0}, Lcom/jsyn/devices/AudioDeviceInputStream;->stop()V

    .line 359
    :cond_7
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    if-eqz v0, :cond_8

    .line 360
    :goto_1
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    invoke-interface {v0}, Lcom/jsyn/devices/AudioDeviceOutputStream;->stop()V

    .line 363
    :cond_8
    sget-object v0, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    const-string v1, "JSyn synthesis thread exiting."

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 364
    return-void

    .line 354
    :catchall_1
    move-exception v1

    sget-object v2, Lcom/jsyn/engine/SynthesisEngine;->logger:Ljava/util/logging/Logger;

    invoke-virtual {v2, v0}, Ljava/util/logging/Logger;->info(Ljava/lang/String;)V

    .line 356
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    if-eqz v0, :cond_9

    .line 357
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioInputStream:Lcom/jsyn/devices/AudioDeviceInputStream;

    invoke-interface {v0}, Lcom/jsyn/devices/AudioDeviceInputStream;->stop()V

    .line 359
    :cond_9
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    if-eqz v0, :cond_a

    .line 360
    iget-object v0, p0, Lcom/jsyn/engine/SynthesisEngine$EngineThread;->audioOutputStream:Lcom/jsyn/devices/AudioDeviceOutputStream;

    invoke-interface {v0}, Lcom/jsyn/devices/AudioDeviceOutputStream;->stop()V

    .line 362
    :cond_a
    throw v1
.end method
