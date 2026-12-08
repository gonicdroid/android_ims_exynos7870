.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImSession$T4pc7n02-3jrFkOCdcGQTAiypYg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic INSTANCE:Lcom/sec/internal/ims/im/-$$Lambda$ImSession$T4pc7n02-3jrFkOCdcGQTAiypYg;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/sec/internal/ims/im/-$$Lambda$ImSession$T4pc7n02-3jrFkOCdcGQTAiypYg;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/-$$Lambda$ImSession$T4pc7n02-3jrFkOCdcGQTAiypYg;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/im/-$$Lambda$ImSession$T4pc7n02-3jrFkOCdcGQTAiypYg;->INSTANCE:Lcom/sec/internal/ims/im/-$$Lambda$ImSession$T4pc7n02-3jrFkOCdcGQTAiypYg;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/sec/internal/ims/im/MessageBase;

    check-cast p2, Lcom/sec/internal/ims/im/MessageBase;

    invoke-static {p1, p2}, Lcom/sec/internal/ims/im/ImSession;->lambda$readMessages$0(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/MessageBase;)I

    move-result p1

    return p1
.end method
