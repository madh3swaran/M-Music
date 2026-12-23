.class public abstract Lcom/jsyn/unitgen/UnitGenerator;
.super Ljava/lang/Object;
.source "UnitGenerator.java"


# static fields
.field public static final FALSE:D = 0.0

.field public static final PORT_NAME_AMPLITUDE:Ljava/lang/String; = "Amplitude"

.field public static final PORT_NAME_CUTOFF:Ljava/lang/String; = "Cutoff"

.field public static final PORT_NAME_FREQUENCY:Ljava/lang/String; = "Frequency"

.field public static final PORT_NAME_FREQUENCY_SCALER:Ljava/lang/String; = "FreqScaler"

.field public static final PORT_NAME_INPUT:Ljava/lang/String; = "Input"

.field public static final PORT_NAME_OUTPUT:Ljava/lang/String; = "Output"

.field public static final PORT_NAME_PAN:Ljava/lang/String; = "Pan"

.field public static final PORT_NAME_PHASE:Ljava/lang/String; = "Phase"

.field public static final PORT_NAME_PRESSURE:Ljava/lang/String; = "Pressure"

.field public static final PORT_NAME_TIMBRE:Ljava/lang/String; = "Timbre"

.field public static final PORT_NAME_TIME:Ljava/lang/String; = "Time"

.field public static final TRUE:D = 1.0

.field protected static final VERY_SMALL_FLOAT:D = 1.0E-26

.field private static nextId:I


# instance fields
.field private circuit:Lcom/jsyn/unitgen/Circuit;

.field private enabled:Z

.field private final id:I

.field private lastFrameCount:J

.field private final ports:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/jsyn/ports/UnitPort;",
            ">;"
        }
    .end annotation
.end field

.field protected synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->ports:Ljava/util/LinkedHashMap;

    .line 59
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->enabled:Z

    .line 61
    sget v0, Lcom/jsyn/unitgen/UnitGenerator;->nextId:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/jsyn/unitgen/UnitGenerator;->nextId:I

    iput v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->id:I

    return-void
.end method


# virtual methods
.method public addPort(Lcom/jsyn/ports/UnitPort;)V
    .locals 2
    .param p1, "port"    # Lcom/jsyn/ports/UnitPort;

    .line 78
    invoke-virtual {p1, p0}, Lcom/jsyn/ports/UnitPort;->setUnitGenerator(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 80
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->ports:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Lcom/jsyn/ports/UnitPort;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    return-void
.end method

.method public addPort(Lcom/jsyn/ports/UnitPort;Ljava/lang/String;)V
    .locals 0
    .param p1, "port"    # Lcom/jsyn/ports/UnitPort;
    .param p2, "name"    # Ljava/lang/String;

    .line 84
    invoke-virtual {p1, p2}, Lcom/jsyn/ports/UnitPort;->setName(Ljava/lang/String;)V

    .line 85
    invoke-virtual {p0, p1}, Lcom/jsyn/unitgen/UnitGenerator;->addPort(Lcom/jsyn/ports/UnitPort;)V

    .line 86
    return-void
.end method

.method protected autoStop()V
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->getTopUnit()Lcom/jsyn/unitgen/UnitGenerator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jsyn/engine/SynthesisEngine;->autoStopUnit(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 151
    return-void
.end method

.method public convertHalfLifeToMultiplier(D)D
    .locals 7
    .param p1, "halfLife"    # D

    .line 155
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->getFramePeriod()D

    move-result-wide v2

    mul-double/2addr v2, v0

    cmpg-double v0, p1, v2

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    if-gez v0, :cond_0

    .line 156
    return-wide v1

    .line 159
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine;->getFrameRate()I

    move-result v0

    int-to-double v3, v0

    mul-double/2addr v3, p1

    div-double v3, v1, v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    sub-double/2addr v1, v3

    return-wide v1
.end method

.method protected convertTimeToRate(D)D
    .locals 4
    .param p1, "time"    # D

    .line 176
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine;->getInverseNyquist()D

    move-result-wide v0

    .line 177
    .local v0, "period2X":D
    cmpg-double v2, p1, v0

    if-gez v2, :cond_0

    .line 178
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    return-wide v2

    .line 180
    :cond_0
    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->getFramePeriod()D

    move-result-wide v2

    div-double/2addr v2, p1

    return-wide v2
.end method

.method public flattenOutputs()V
    .locals 3

    .line 186
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->ports:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/ports/UnitPort;

    .line 187
    .local v1, "port":Lcom/jsyn/ports/UnitPort;
    instance-of v2, v1, Lcom/jsyn/ports/UnitOutputPort;

    if-eqz v2, :cond_0

    .line 188
    move-object v2, v1

    check-cast v2, Lcom/jsyn/ports/UnitOutputPort;

    invoke-virtual {v2}, Lcom/jsyn/ports/UnitOutputPort;->flatten()V

    .line 190
    .end local v1    # "port":Lcom/jsyn/ports/UnitPort;
    :cond_0
    goto :goto_0

    .line 191
    :cond_1
    return-void
.end method

.method public generate()V
    .locals 2

    .line 113
    const/4 v0, 0x0

    const/16 v1, 0x8

    invoke-virtual {p0, v0, v1}, Lcom/jsyn/unitgen/UnitGenerator;->generate(II)V

    .line 114
    return-void
.end method

.method public abstract generate(II)V
.end method

.method public getCircuit()Lcom/jsyn/unitgen/Circuit;
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->circuit:Lcom/jsyn/unitgen/Circuit;

    return-object v0
.end method

.method public getFramePeriod()D
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine;->getFramePeriod()D

    move-result-wide v0

    return-wide v0
.end method

.method public getFrameRate()I
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    invoke-virtual {v0}, Lcom/jsyn/engine/SynthesisEngine;->getFrameRate()I

    move-result v0

    return v0
.end method

.method public getId()I
    .locals 1

    .line 64
    iget v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->id:I

    return v0
.end method

.method public getPortByName(Ljava/lang/String;)Lcom/jsyn/ports/UnitPort;
    .locals 2
    .param p1, "portName"    # Ljava/lang/String;

    .line 94
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->ports:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jsyn/ports/UnitPort;

    return-object v0
.end method

.method public getPorts()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/jsyn/ports/UnitPort;",
            ">;"
        }
    .end annotation

    .line 98
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->ports:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    return-object v0
.end method

.method public getSynthesizer()Lcom/jsyn/Synthesizer;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    return-object v0
.end method

.method public getTopUnit()Lcom/jsyn/unitgen/UnitGenerator;
    .locals 2

    .line 141
    move-object v0, p0

    .line 143
    .local v0, "unit":Lcom/jsyn/unitgen/UnitGenerator;
    :goto_0
    iget-object v1, v0, Lcom/jsyn/unitgen/UnitGenerator;->circuit:Lcom/jsyn/unitgen/Circuit;

    if-eqz v1, :cond_0

    .line 144
    iget-object v0, v0, Lcom/jsyn/unitgen/UnitGenerator;->circuit:Lcom/jsyn/unitgen/Circuit;

    goto :goto_0

    .line 146
    :cond_0
    return-object v0
.end method

.method public getUnitGenerator()Lcom/jsyn/unitgen/UnitGenerator;
    .locals 0

    .line 322
    return-object p0
.end method

.method protected incrementWrapPhase(DD)D
    .locals 5
    .param p1, "currentPhase"    # D
    .param p3, "phaseIncrement"    # D

    .line 164
    add-double/2addr p1, p3

    .line 166
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, p1, v0

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    if-ltz v0, :cond_0

    .line 167
    sub-double/2addr p1, v1

    goto :goto_0

    .line 168
    :cond_0
    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    cmpg-double v0, p1, v3

    if-gez v0, :cond_1

    .line 169
    add-double/2addr p1, v1

    .line 171
    :cond_1
    :goto_0
    return-wide p1
.end method

.method public isEnabled()Z
    .locals 1

    .line 222
    iget-boolean v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->enabled:Z

    return v0
.end method

.method public isStartRequired()Z
    .locals 1

    .line 249
    const/4 v0, 0x0

    return v0
.end method

.method public printConnections()V
    .locals 1

    .line 335
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitGenerator;->printConnections(Ljava/io/PrintStream;)V

    .line 336
    return-void
.end method

.method public printConnections(Ljava/io/PrintStream;)V
    .locals 1
    .param p1, "out"    # Ljava/io/PrintStream;

    .line 339
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jsyn/unitgen/UnitGenerator;->printConnections(Ljava/io/PrintStream;I)V

    .line 340
    return-void
.end method

.method public printConnections(Ljava/io/PrintStream;I)V
    .locals 3
    .param p1, "out"    # Ljava/io/PrintStream;
    .param p2, "level"    # I

    .line 343
    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->getPorts()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/ports/UnitPort;

    .line 344
    .local v1, "port":Lcom/jsyn/ports/UnitPort;
    instance-of v2, v1, Lcom/jsyn/ports/UnitInputPort;

    if-eqz v2, :cond_0

    .line 345
    move-object v2, v1

    check-cast v2, Lcom/jsyn/ports/UnitInputPort;

    invoke-virtual {v2, p1, p2}, Lcom/jsyn/ports/UnitInputPort;->printConnections(Ljava/io/PrintStream;I)V

    .line 347
    .end local v1    # "port":Lcom/jsyn/ports/UnitPort;
    :cond_0
    goto :goto_0

    .line 348
    :cond_1
    return-void
.end method

.method public pullData(JII)V
    .locals 3
    .param p1, "frameCount"    # J
    .param p3, "start"    # I
    .param p4, "limit"    # I

    .line 207
    iget-boolean v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->enabled:Z

    if-eqz v0, :cond_2

    iget-wide v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->lastFrameCount:J

    cmp-long v0, p1, v0

    if-lez v0, :cond_2

    .line 209
    iput-wide p1, p0, Lcom/jsyn/unitgen/UnitGenerator;->lastFrameCount:J

    .line 211
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->ports:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jsyn/ports/UnitPort;

    .line 212
    .local v1, "port":Lcom/jsyn/ports/UnitPort;
    instance-of v2, v1, Lcom/jsyn/ports/ConnectableInput;

    if-eqz v2, :cond_0

    .line 213
    move-object v2, v1

    check-cast v2, Lcom/jsyn/ports/ConnectableInput;

    invoke-interface {v2, p1, p2, p3, p4}, Lcom/jsyn/ports/ConnectableInput;->pullData(JII)V

    .line 215
    .end local v1    # "port":Lcom/jsyn/ports/UnitPort;
    :cond_0
    goto :goto_0

    .line 217
    :cond_1
    invoke-virtual {p0, p3, p4}, Lcom/jsyn/unitgen/UnitGenerator;->generate(II)V

    .line 219
    :cond_2
    return-void
.end method

.method public setCircuit(Lcom/jsyn/unitgen/Circuit;)V
    .locals 2
    .param p1, "circuit"    # Lcom/jsyn/unitgen/Circuit;

    .line 194
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->circuit:Lcom/jsyn/unitgen/Circuit;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 195
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unit is already in a circuit."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 198
    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/jsyn/unitgen/UnitGenerator;->circuit:Lcom/jsyn/unitgen/Circuit;

    .line 199
    return-void
.end method

.method public setEnabled(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 236
    iput-boolean p1, p0, Lcom/jsyn/unitgen/UnitGenerator;->enabled:Z

    .line 237
    if-nez p1, :cond_0

    .line 238
    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->flattenOutputs()V

    .line 240
    :cond_0
    return-void
.end method

.method public setFrameRate(I)V
    .locals 0
    .param p1, "rate"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 318
    return-void
.end method

.method public setPort(Ljava/lang/String;DLcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "portName"    # Ljava/lang/String;
    .param p2, "value"    # D
    .param p4, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 327
    invoke-virtual {p0, p1}, Lcom/jsyn/unitgen/UnitGenerator;->getPortByName(Ljava/lang/String;)Lcom/jsyn/ports/UnitPort;

    move-result-object v0

    check-cast v0, Lcom/jsyn/ports/UnitInputPort;

    .line 329
    .local v0, "port":Lcom/jsyn/ports/UnitInputPort;
    if-eqz v0, :cond_0

    .line 330
    invoke-virtual {v0, p2, p3, p4}, Lcom/jsyn/ports/UnitInputPort;->set(DLcom/softsynth/shared/time/TimeStamp;)V

    .line 332
    :cond_0
    return-void
.end method

.method public setSynthesisEngine(Lcom/jsyn/engine/SynthesisEngine;)V
    .locals 2
    .param p1, "synthesisEngine"    # Lcom/jsyn/engine/SynthesisEngine;

    .line 134
    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jsyn/unitgen/UnitGenerator;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 135
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unit synthesisEngine already set."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 137
    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/jsyn/unitgen/UnitGenerator;->synthesisEngine:Lcom/jsyn/engine/SynthesisEngine;

    .line 138
    return-void
.end method

.method public start()V
    .locals 3

    .line 263
    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 267
    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/jsyn/engine/SynthesisEngine;->startUnit(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 268
    return-void

    .line 264
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "This "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " was not add()ed to a Synthesizer."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public start(D)V
    .locals 1
    .param p1, "time"    # D

    .line 277
    new-instance v0, Lcom/softsynth/shared/time/TimeStamp;

    invoke-direct {v0, p1, p2}, Lcom/softsynth/shared/time/TimeStamp;-><init>(D)V

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitGenerator;->start(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 278
    return-void
.end method

.method public start(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 3
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 287
    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 291
    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/jsyn/engine/SynthesisEngine;->startUnit(Lcom/jsyn/unitgen/UnitGenerator;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 292
    return-void

    .line 288
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "This "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " was not add()ed to a Synthesizer."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public stop()V
    .locals 1

    .line 305
    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/jsyn/engine/SynthesisEngine;->stopUnit(Lcom/jsyn/unitgen/UnitGenerator;)V

    .line 306
    return-void
.end method

.method public stop(D)V
    .locals 1
    .param p1, "time"    # D

    .line 301
    new-instance v0, Lcom/softsynth/shared/time/TimeStamp;

    invoke-direct {v0, p1, p2}, Lcom/softsynth/shared/time/TimeStamp;-><init>(D)V

    invoke-virtual {p0, v0}, Lcom/jsyn/unitgen/UnitGenerator;->stop(Lcom/softsynth/shared/time/TimeStamp;)V

    .line 302
    return-void
.end method

.method public stop(Lcom/softsynth/shared/time/TimeStamp;)V
    .locals 1
    .param p1, "timeStamp"    # Lcom/softsynth/shared/time/TimeStamp;

    .line 309
    invoke-virtual {p0}, Lcom/jsyn/unitgen/UnitGenerator;->getSynthesisEngine()Lcom/jsyn/engine/SynthesisEngine;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/jsyn/engine/SynthesisEngine;->stopUnit(Lcom/jsyn/unitgen/UnitGenerator;Lcom/softsynth/shared/time/TimeStamp;)V

    .line 310
    return-void
.end method
