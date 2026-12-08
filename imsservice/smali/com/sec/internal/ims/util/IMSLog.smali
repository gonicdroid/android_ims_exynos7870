.class public Lcom/sec/internal/ims/util/IMSLog;
.super Ljava/lang/Object;
.source "IMSLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;
    }
.end annotation


# static fields
.field private static final ENG_MODE:Z

.field private static final EOL:Ljava/lang/String;

.field private static final INDENT:Ljava/lang/String; = "  "

.field private static final MAX_DUMP_LEN:I = 0x400

.field private static final SALES_CODE:Ljava/lang/String;

.field private static final SHIP_BUILD:Z

.field private static final TAG:Ljava/lang/String;

.field private static mIsOtpAuthorized:Z = false

.field private static final mLengthOfPlaneText:I = 0x4

.field private static mShowSLogInShipBuildSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sByteBuffer:Ljava/nio/ByteBuffer;

.field private static sDumpStartTime:J

.field private static sFileChannel:Ljava/nio/channels/FileChannel;

.field private static sIndent:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sPw:Ljava/io/PrintWriter;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 29
    const-class v0, Lcom/sec/internal/ims/util/IMSLog;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/IMSLog;->TAG:Ljava/lang/String;

    .line 31
    const/4 v0, 0x0

    const-string/jumbo v1, "ro.debuggable"

    invoke-static {v1, v0}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    sput-boolean v2, Lcom/sec/internal/ims/util/IMSLog;->ENG_MODE:Z

    .line 35
    const-string v1, "line.separator"

    const-string v2, "\n"

    invoke-static {v1, v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/util/IMSLog;->EOL:Ljava/lang/String;

    .line 37
    nop

    .line 38
    const-string/jumbo v1, "ro.product_ship"

    const-string v2, "false"

    invoke-static {v1, v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "true"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    sput-boolean v1, Lcom/sec/internal/ims/util/IMSLog;->SHIP_BUILD:Z

    .line 39
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/util/IMSLog;->SALES_CODE:Ljava/lang/String;

    .line 41
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lcom/sec/internal/ims/util/IMSLog;->mShowSLogInShipBuildSet:Ljava/util/HashSet;

    .line 43
    const/4 v1, 0x0

    sput-object v1, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    .line 44
    sput-object v1, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    .line 45
    sput-object v1, Lcom/sec/internal/ims/util/IMSLog;->sPw:Ljava/io/PrintWriter;

    .line 47
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/sec/internal/ims/util/IMSLog;->sDumpStartTime:J

    .line 49
    sput-boolean v0, Lcom/sec/internal/ims/util/IMSLog;->mIsOtpAuthorized:Z

    .line 54
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->mShowSLogInShipBuildSet:Ljava/util/HashSet;

    const-string v1, "ATX"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 55
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->mShowSLogInShipBuildSet:Ljava/util/HashSet;

    const-string v1, "OMX"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 56
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->mShowSLogInShipBuildSet:Ljava/util/HashSet;

    const-string v1, "VDR"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 57
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->mShowSLogInShipBuildSet:Ljava/util/HashSet;

    const-string v1, "VDP"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 58
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->mShowSLogInShipBuildSet:Ljava/util/HashSet;

    const-string v1, "VOP"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 61
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/util/IMSLog;->sIndent:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static c(I)V
    .locals 1
    .param p0, "logClass"    # I

    .line 350
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 351
    return-void
.end method

.method public static c(ILjava/lang/String;)V
    .locals 1
    .param p0, "logClass"    # I
    .param p1, "description"    # Ljava/lang/String;

    .line 354
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;Z)V

    .line 355
    return-void
.end method

.method public static c(ILjava/lang/String;Z)V
    .locals 1
    .param p0, "logClass"    # I
    .param p1, "description"    # Ljava/lang/String;
    .param p2, "flush"    # Z

    .line 358
    invoke-static {}, Lcom/sec/internal/ims/util/CriticalLogger;->getInstance()Lcom/sec/internal/ims/util/CriticalLogger;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/util/CriticalLogger;->write(ILjava/lang/String;)V

    .line 360
    if-eqz p2, :cond_0

    .line 361
    invoke-static {}, Lcom/sec/internal/ims/util/CriticalLogger;->getInstance()Lcom/sec/internal/ims/util/CriticalLogger;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/CriticalLogger;->flush()V

    .line 363
    :cond_0
    return-void
.end method

.method public static checker(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2
    .param p0, "obj"    # Ljava/lang/Object;

    .line 305
    if-nez p0, :cond_0

    .line 306
    const/4 v0, 0x0

    return-object v0

    .line 309
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 310
    const-string/jumbo v0, "xxxxx"

    return-object v0

    .line 313
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static d(Ljava/lang/String;ILjava/lang/String;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "phoneId"    # I
    .param p2, "msg"    # Ljava/lang/String;

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;

    .line 258
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    return-void
.end method

.method public static decreaseIndent(Ljava/lang/String;)V
    .locals 4
    .param p0, "tag"    # Ljava/lang/String;

    .line 151
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sIndent:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 152
    return-void

    .line 155
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sIndent:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "  "

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    return-void
.end method

.method public static dump(Ljava/lang/String;ILjava/lang/String;)V
    .locals 1
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "phoneId"    # I
    .param p2, "msg"    # Ljava/lang/String;

    .line 235
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;Z)V

    .line 236
    return-void
.end method

.method public static dump(Ljava/lang/String;ILjava/lang/String;Z)V
    .locals 3
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "phoneId"    # I
    .param p2, "msg"    # Ljava/lang/String;
    .param p3, "needShipCheck"    # Z

    .line 243
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sIndent:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 244
    .local v0, "indent":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 245
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 248
    :cond_0
    invoke-static {p2, p3}, Lcom/sec/internal/ims/util/IMSLog;->filterLog(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    .line 250
    .local v1, "filteredLog":Ljava/lang/String;
    invoke-static {p0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 251
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->dumpToFile(Ljava/lang/String;)V

    .line 252
    sget-object v2, Lcom/sec/internal/ims/util/IMSLog;->sPw:Ljava/io/PrintWriter;

    if-eqz v2, :cond_1

    .line 253
    invoke-virtual {v2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 255
    :cond_1
    return-void
.end method

.method public static dump(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;

    .line 231
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;Z)V

    .line 232
    return-void
.end method

.method public static dump(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "needShipCheck"    # Z

    .line 239
    const/4 v0, 0x0

    invoke-static {p0, v0, p1, p2}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;Z)V

    .line 240
    return-void
.end method

.method private static dumpToFile(Ljava/lang/String;)V
    .locals 4
    .param p0, "msg"    # Ljava/lang/String;

    .line 116
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    if-nez v0, :cond_0

    .line 117
    return-void

    .line 121
    :cond_0
    const/4 v0, 0x0

    .local v0, "index":I
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 122
    add-int/lit16 v1, v0, 0x400

    .line 123
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 125
    .local v1, "subStr":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 126
    sget-object v2, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 127
    sget-object v2, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    sget-object v3, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v3}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 128
    sget-object v2, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 121
    nop

    .end local v1    # "subStr":Ljava/lang/String;
    add-int/lit16 v0, v0, 0x400

    goto :goto_0

    .line 132
    .end local v0    # "index":I
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    sget-object v1, Lcom/sec/internal/ims/util/IMSLog;->EOL:Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 133
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 134
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    sget-object v1, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 135
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 138
    goto :goto_1

    .line 136
    :catch_0
    move-exception v0

    .line 140
    :goto_1
    return-void
.end method

.method public static e(Ljava/lang/String;ILjava/lang/String;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "phoneId"    # I
    .param p2, "msg"    # Ljava/lang/String;

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;

    .line 275
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    return-void
.end method

.method private static filterLog(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2
    .param p0, "log"    # Ljava/lang/String;
    .param p1, "needShipCheck"    # Z

    .line 340
    sget-boolean v0, Lcom/sec/internal/ims/util/IMSLog;->mIsOtpAuthorized:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 341
    const-string v0, "[0-9]{4,}"

    const-string/jumbo v1, "xxxx"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 343
    :cond_0
    return-object p0
.end method

.method public static g(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;

    .line 300
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    return-void
.end method

.method private static getImsDumpPath()Ljava/lang/String;
    .locals 18

    .line 70
    const/4 v1, 0x0

    .line 71
    .local v1, "rtn":Ljava/lang/String;
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    .line 72
    .local v0, "path":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 73
    const-string v2, ""

    return-object v2

    .line 75
    :cond_0
    const-string v2, "/log/ims_logs/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 78
    .end local v0    # "path":Ljava/lang/String;
    .local v2, "path":Ljava/lang/String;
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 79
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 80
    new-instance v3, Lcom/sec/internal/ims/util/IMSLog$1;

    invoke-direct {v3}, Lcom/sec/internal/ims/util/IMSLog$1;-><init>()V

    invoke-virtual {v0, v3}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v3

    .line 87
    .local v3, "subDirs":[Ljava/io/File;
    const-wide/16 v4, -0x1

    .line 88
    .local v4, "lastModified":J
    array-length v6, v3
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2

    move-object v8, v1

    const/4 v1, 0x0

    .end local v1    # "rtn":Ljava/lang/String;
    .local v8, "rtn":Ljava/lang/String;
    :goto_0
    if-ge v1, v6, :cond_5

    :try_start_1
    aget-object v9, v3, v1

    .line 89
    .local v9, "subDir":Ljava/io/File;
    const/4 v10, 0x0

    .line 90
    .local v10, "isValid":Z
    invoke-virtual {v9}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v11

    array-length v12, v11

    move v13, v10

    const/4 v10, 0x0

    .end local v10    # "isValid":Z
    .local v13, "isValid":Z
    :goto_1
    if-ge v10, v12, :cond_3

    aget-object v14, v11, v10

    .line 91
    .local v14, "sub":Ljava/io/File;
    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    .line 92
    .local v15, "name":Ljava/lang/String;
    const-string v7, "."

    invoke-virtual {v15, v7}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    .line 93
    .local v7, "pos":I
    invoke-virtual {v14}, Ljava/io/File;->isFile()Z

    move-result v17

    if-eqz v17, :cond_1

    if-lez v7, :cond_1

    .line 94
    move-object/from16 v17, v0

    const/4 v0, 0x0

    .end local v0    # "dir":Ljava/io/File;
    .local v17, "dir":Ljava/io/File;
    invoke-virtual {v15, v0, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v15, v16

    .line 95
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 96
    const/4 v0, 0x1

    move v13, v0

    .end local v13    # "isValid":Z
    .local v0, "isValid":Z
    goto :goto_2

    .line 93
    .end local v17    # "dir":Ljava/io/File;
    .local v0, "dir":Ljava/io/File;
    .restart local v13    # "isValid":Z
    :cond_1
    move-object/from16 v17, v0

    .line 90
    .end local v0    # "dir":Ljava/io/File;
    .end local v7    # "pos":I
    .end local v14    # "sub":Ljava/io/File;
    .end local v15    # "name":Ljava/lang/String;
    .restart local v17    # "dir":Ljava/io/File;
    :cond_2
    :goto_2
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, v17

    goto :goto_1

    .line 101
    .end local v17    # "dir":Ljava/io/File;
    .restart local v0    # "dir":Ljava/io/File;
    :cond_3
    move-object/from16 v17, v0

    .end local v0    # "dir":Ljava/io/File;
    .restart local v17    # "dir":Ljava/io/File;
    if-eqz v13, :cond_4

    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    cmp-long v0, v4, v10

    if-gez v0, :cond_4

    .line 102
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v7, v0

    .line 103
    .end local v8    # "rtn":Ljava/lang/String;
    .local v7, "rtn":Ljava/lang/String;
    :try_start_2
    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v10
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0

    move-wide v4, v10

    move-object v8, v7

    goto :goto_3

    .line 107
    .end local v3    # "subDirs":[Ljava/io/File;
    .end local v4    # "lastModified":J
    .end local v9    # "subDir":Ljava/io/File;
    .end local v13    # "isValid":Z
    .end local v17    # "dir":Ljava/io/File;
    :catch_0
    move-exception v0

    move-object v8, v7

    goto :goto_5

    .line 88
    .end local v7    # "rtn":Ljava/lang/String;
    .restart local v3    # "subDirs":[Ljava/io/File;
    .restart local v4    # "lastModified":J
    .restart local v8    # "rtn":Ljava/lang/String;
    .restart local v17    # "dir":Ljava/io/File;
    :cond_4
    :goto_3
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v0, v17

    goto :goto_0

    .line 107
    .end local v3    # "subDirs":[Ljava/io/File;
    .end local v4    # "lastModified":J
    .end local v17    # "dir":Ljava/io/File;
    :catch_1
    move-exception v0

    goto :goto_5

    .line 88
    .restart local v0    # "dir":Ljava/io/File;
    .restart local v3    # "subDirs":[Ljava/io/File;
    .restart local v4    # "lastModified":J
    :cond_5
    move-object/from16 v17, v0

    .end local v0    # "dir":Ljava/io/File;
    .restart local v17    # "dir":Ljava/io/File;
    move-object v1, v8

    goto :goto_4

    .line 79
    .end local v3    # "subDirs":[Ljava/io/File;
    .end local v4    # "lastModified":J
    .end local v8    # "rtn":Ljava/lang/String;
    .end local v17    # "dir":Ljava/io/File;
    .restart local v0    # "dir":Ljava/io/File;
    .restart local v1    # "rtn":Ljava/lang/String;
    :cond_6
    move-object/from16 v17, v0

    .line 110
    .end local v0    # "dir":Ljava/io/File;
    :goto_4
    goto :goto_6

    .line 107
    :catch_2
    move-exception v0

    move-object v8, v1

    .line 108
    .end local v1    # "rtn":Ljava/lang/String;
    .local v0, "e":Ljava/lang/SecurityException;
    .restart local v8    # "rtn":Ljava/lang/String;
    :goto_5
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 109
    const-string v1, ""

    .line 112
    .end local v0    # "e":Ljava/lang/SecurityException;
    .end local v8    # "rtn":Ljava/lang/String;
    .restart local v1    # "rtn":Ljava/lang/String;
    :goto_6
    return-object v1
.end method

.method public static i(Ljava/lang/String;ILjava/lang/String;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "phoneId"    # I
    .param p2, "msg"    # Ljava/lang/String;

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    return-void
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;

    .line 266
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    return-void
.end method

.method public static increaseIndent(Ljava/lang/String;)V
    .locals 3
    .param p0, "tag"    # Ljava/lang/String;

    .line 143
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sIndent:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 144
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sIndent:Ljava/util/Map;

    const-string v1, ""

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sIndent:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    return-void
.end method

.method public static isEngMode()Z
    .locals 1

    .line 321
    sget-boolean v0, Lcom/sec/internal/ims/util/IMSLog;->ENG_MODE:Z

    return v0
.end method

.method public static isShipBuild()Z
    .locals 2

    .line 317
    sget-boolean v0, Lcom/sec/internal/ims/util/IMSLog;->SHIP_BUILD:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->mShowSLogInShipBuildSet:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/util/IMSLog;->SALES_CODE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static lazer(Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/lang/String;)V
    .locals 2
    .param p0, "type"    # Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "log"    # Ljava/lang/String;

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 335
    invoke-static {p0, p2}, Lcom/sec/internal/ims/util/IMSLog;->lazer(Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;Ljava/lang/String;)V

    .line 336
    return-void
.end method

.method public static lazer(Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;Ljava/lang/String;)V
    .locals 1
    .param p0, "type"    # Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;
    .param p1, "log"    # Ljava/lang/String;

    .line 326
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;->CALL:Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;

    if-ne p0, v0, :cond_0

    .line 327
    const-string v0, "#IMSCALL"

    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 328
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;->REGI:Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;

    if-ne p0, v0, :cond_1

    .line 329
    const-string v0, "#IMSREGI"

    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    :cond_1
    :goto_0
    return-void
.end method

.method public static postDump(Ljava/io/PrintWriter;)V
    .locals 10
    .param p0, "pw"    # Ljava/io/PrintWriter;

    .line 193
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    if-eqz v0, :cond_4

    .line 194
    const-class v0, Lcom/sec/internal/ims/util/IMSLog;

    monitor-enter v0

    .line 195
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 196
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "MM/dd/yyyy HH:mm:ss.SSS"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 198
    .local v1, "sdf":Ljava/text/SimpleDateFormat;
    sget-object v3, Lcom/sec/internal/ims/util/IMSLog;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dump finished at "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    sget-wide v3, Lcom/sec/internal/ims/util/IMSLog;->sDumpStartTime:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 201
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sget-wide v7, Lcom/sec/internal/ims/util/IMSLog;->sDumpStartTime:J

    sub-long/2addr v3, v7

    .line 202
    .local v3, "elapsedTime":J
    sget-object v7, Lcom/sec/internal/ims/util/IMSLog;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "elapsed time: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "msecs"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    .end local v3    # "elapsedTime":J
    :cond_0
    sput-wide v5, Lcom/sec/internal/ims/util/IMSLog;->sDumpStartTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 207
    :try_start_1
    sget-object v3, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v3}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 211
    :try_start_2
    sput-object v2, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 212
    :goto_0
    goto :goto_1

    .line 211
    :catchall_0
    move-exception v3

    goto :goto_2

    .line 208
    :catch_0
    move-exception v3

    .line 209
    .local v3, "e":Ljava/io/IOException;
    :try_start_3
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 211
    .end local v3    # "e":Ljava/io/IOException;
    :try_start_4
    sput-object v2, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    goto :goto_0

    .line 214
    :goto_1
    if-eqz p0, :cond_1

    .line 215
    invoke-virtual {p0}, Ljava/io/PrintWriter;->close()V

    .line 217
    :cond_1
    sput-object v2, Lcom/sec/internal/ims/util/IMSLog;->sPw:Ljava/io/PrintWriter;

    goto :goto_3

    .line 211
    :goto_2
    sput-object v2, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    .end local p0    # "pw":Ljava/io/PrintWriter;
    throw v3

    .line 220
    .end local v1    # "sdf":Ljava/text/SimpleDateFormat;
    .restart local p0    # "pw":Ljava/io/PrintWriter;
    :cond_2
    :goto_3
    sget-object v1, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    if-eqz v1, :cond_3

    .line 221
    sget-object v1, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 222
    sput-object v2, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    .line 224
    :cond_3
    monitor-exit v0

    goto :goto_4

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1

    .line 227
    :cond_4
    :goto_4
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sec/internal/ims/util/IMSLog;->mIsOtpAuthorized:Z

    .line 228
    return-void
.end method

.method public static prepareDump(Ljava/io/PrintWriter;)V
    .locals 7
    .param p0, "pw"    # Ljava/io/PrintWriter;

    .line 160
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    if-nez v0, :cond_2

    .line 161
    const-class v0, Lcom/sec/internal/ims/util/IMSLog;

    monitor-enter v0

    .line 162
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    if-nez v1, :cond_1

    .line 163
    sput-object p0, Lcom/sec/internal/ims/util/IMSLog;->sPw:Ljava/io/PrintWriter;

    .line 165
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->getImsDumpPath()Ljava/lang/String;

    move-result-object v1

    .line 166
    .local v1, "imsDumpPath":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    .line 168
    :try_start_1
    new-instance v2, Ljava/io/File;

    const-string v3, "/ims_dump.log"

    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 169
    .local v2, "dumpFile":Ljava/io/File;
    new-instance v3, Ljava/io/FileOutputStream;

    const/4 v4, 0x1

    invoke-direct {v3, v2, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v3

    sput-object v3, Lcom/sec/internal/ims/util/IMSLog;->sFileChannel:Ljava/nio/channels/FileChannel;

    .line 170
    const/16 v3, 0x400

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 171
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    .line 170
    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    sput-object v3, Lcom/sec/internal/ims/util/IMSLog;->sByteBuffer:Ljava/nio/ByteBuffer;

    .line 173
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "MM/dd/yyyy HH:mm:ss.SSS"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 175
    .local v3, "sdf":Ljava/text/SimpleDateFormat;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sput-wide v4, Lcom/sec/internal/ims/util/IMSLog;->sDumpStartTime:J

    .line 176
    sget-object v4, Lcom/sec/internal/ims/util/IMSLog;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dump started at "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v2    # "dumpFile":Ljava/io/File;
    .end local v3    # "sdf":Ljava/text/SimpleDateFormat;
    goto :goto_0

    .line 177
    :catch_0
    move-exception v2

    .line 178
    .local v2, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 179
    invoke-static {p0}, Lcom/sec/internal/ims/util/IMSLog;->postDump(Ljava/io/PrintWriter;)V

    .line 180
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_0
    goto :goto_1

    .line 182
    :cond_0
    invoke-static {p0}, Lcom/sec/internal/ims/util/IMSLog;->postDump(Ljava/io/PrintWriter;)V

    .line 185
    .end local v1    # "imsDumpPath":Ljava/lang/String;
    :cond_1
    :goto_1
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    .line 189
    :cond_2
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isOtpAuthorized()Z

    move-result v0

    sput-boolean v0, Lcom/sec/internal/ims/util/IMSLog;->mIsOtpAuthorized:Z

    .line 190
    return-void
.end method

.method public static s(Ljava/lang/String;ILjava/lang/String;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "phoneId"    # I
    .param p2, "msg"    # Ljava/lang/String;

    .line 291
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 292
    return-void

    .line 295
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    return-void
.end method

.method public static s(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;

    .line 283
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 284
    return-void

    .line 287
    :cond_0
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    return-void
.end method
