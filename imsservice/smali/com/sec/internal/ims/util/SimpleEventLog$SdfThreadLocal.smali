.class Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;
.super Ljava/lang/ThreadLocal;
.source "SimpleEventLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/util/SimpleEventLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SdfThreadLocal"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/text/SimpleDateFormat;",
        ">",
        "Ljava/lang/ThreadLocal<",
        "TT;>;"
    }
.end annotation


# static fields
.field protected static final DATE_FORMAT:Ljava/lang/String; = "MM/dd/yyyy HH:mm:ss.SSS"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 75
    .local p0, "this":Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;, "Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal<TT;>;"
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/util/SimpleEventLog$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/util/SimpleEventLog$1;

    .line 75
    .local p0, "this":Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;, "Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal<TT;>;"
    invoke-direct {p0}, Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method public getFormatLength()I
    .locals 1

    .line 79
    .local p0, "this":Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;, "Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal<TT;>;"
    const-string v0, "MM/dd/yyyy HH:mm:ss.SSS"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0
.end method
