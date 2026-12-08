.class Lcom/sec/internal/ims/util/CriticalLogger$HOLDER;
.super Ljava/lang/Object;
.source "CriticalLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/util/CriticalLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HOLDER"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/sec/internal/ims/util/CriticalLogger;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 89
    new-instance v0, Lcom/sec/internal/ims/util/CriticalLogger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/CriticalLogger;-><init>(Lcom/sec/internal/ims/util/CriticalLogger$1;)V

    sput-object v0, Lcom/sec/internal/ims/util/CriticalLogger$HOLDER;->INSTANCE:Lcom/sec/internal/ims/util/CriticalLogger;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    return-void
.end method

.method static synthetic access$000()Lcom/sec/internal/ims/util/CriticalLogger;
    .locals 1

    .line 88
    sget-object v0, Lcom/sec/internal/ims/util/CriticalLogger$HOLDER;->INSTANCE:Lcom/sec/internal/ims/util/CriticalLogger;

    return-object v0
.end method
