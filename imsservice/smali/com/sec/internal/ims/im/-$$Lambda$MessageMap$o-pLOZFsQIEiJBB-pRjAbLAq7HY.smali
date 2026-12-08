.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$MessageMap$o-pLOZFsQIEiJBB-pRjAbLAq7HY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/sec/internal/ims/im/-$$Lambda$MessageMap$o-pLOZFsQIEiJBB-pRjAbLAq7HY;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/sec/internal/ims/im/-$$Lambda$MessageMap$o-pLOZFsQIEiJBB-pRjAbLAq7HY;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/-$$Lambda$MessageMap$o-pLOZFsQIEiJBB-pRjAbLAq7HY;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/im/-$$Lambda$MessageMap$o-pLOZFsQIEiJBB-pRjAbLAq7HY;->INSTANCE:Lcom/sec/internal/ims/im/-$$Lambda$MessageMap$o-pLOZFsQIEiJBB-pRjAbLAq7HY;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageMap;->lambda$put$0(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method
