.class public final synthetic Lcom/google/ims/-$$Lambda$GoogleImsService$PNZYbDcijQe7CDlgC8Md7OFCm_M;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$PNZYbDcijQe7CDlgC8Md7OFCm_M;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/ims/-$$Lambda$GoogleImsService$PNZYbDcijQe7CDlgC8Md7OFCm_M;

    invoke-direct {v0}, Lcom/google/ims/-$$Lambda$GoogleImsService$PNZYbDcijQe7CDlgC8Md7OFCm_M;-><init>()V

    sput-object v0, Lcom/google/ims/-$$Lambda$GoogleImsService$PNZYbDcijQe7CDlgC8Md7OFCm_M;->INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$PNZYbDcijQe7CDlgC8Md7OFCm_M;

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

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {p1}, Lcom/google/ims/GoogleImsService;->lambda$open$1(Ljava/util/Map$Entry;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
