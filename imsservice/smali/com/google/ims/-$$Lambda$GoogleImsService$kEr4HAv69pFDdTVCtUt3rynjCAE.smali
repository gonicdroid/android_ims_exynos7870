.class public final synthetic Lcom/google/ims/-$$Lambda$GoogleImsService$kEr4HAv69pFDdTVCtUt3rynjCAE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Predicate;


# static fields
.field public static final synthetic INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$kEr4HAv69pFDdTVCtUt3rynjCAE;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/ims/-$$Lambda$GoogleImsService$kEr4HAv69pFDdTVCtUt3rynjCAE;

    invoke-direct {v0}, Lcom/google/ims/-$$Lambda$GoogleImsService$kEr4HAv69pFDdTVCtUt3rynjCAE;-><init>()V

    sput-object v0, Lcom/google/ims/-$$Lambda$GoogleImsService$kEr4HAv69pFDdTVCtUt3rynjCAE;->INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$kEr4HAv69pFDdTVCtUt3rynjCAE;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Lcom/sec/ims/util/NameAddr;

    invoke-static {p1}, Lcom/google/ims/GoogleImsService;->lambda$extractOwnUrisFromReg$2(Lcom/sec/ims/util/NameAddr;)Z

    move-result p1

    return p1
.end method
