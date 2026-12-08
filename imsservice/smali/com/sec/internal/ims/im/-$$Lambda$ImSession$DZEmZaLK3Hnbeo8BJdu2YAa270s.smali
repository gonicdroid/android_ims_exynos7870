.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImSession$DZEmZaLK3Hnbeo8BJdu2YAa270s;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic INSTANCE:Lcom/sec/internal/ims/im/-$$Lambda$ImSession$DZEmZaLK3Hnbeo8BJdu2YAa270s;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/sec/internal/ims/im/-$$Lambda$ImSession$DZEmZaLK3Hnbeo8BJdu2YAa270s;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/-$$Lambda$ImSession$DZEmZaLK3Hnbeo8BJdu2YAa270s;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/im/-$$Lambda$ImSession$DZEmZaLK3Hnbeo8BJdu2YAa270s;->INSTANCE:Lcom/sec/internal/ims/im/-$$Lambda$ImSession$DZEmZaLK3Hnbeo8BJdu2YAa270s;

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

    invoke-static {p1, p2}, Lcom/sec/internal/ims/im/ImSession;->lambda$processPendingNotifications$2(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/MessageBase;)I

    move-result p1

    return p1
.end method
