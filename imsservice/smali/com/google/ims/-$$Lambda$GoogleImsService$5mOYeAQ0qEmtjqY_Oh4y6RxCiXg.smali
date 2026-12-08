.class public final synthetic Lcom/google/ims/-$$Lambda$GoogleImsService$5mOYeAQ0qEmtjqY_Oh4y6RxCiXg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$5mOYeAQ0qEmtjqY_Oh4y6RxCiXg;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/ims/-$$Lambda$GoogleImsService$5mOYeAQ0qEmtjqY_Oh4y6RxCiXg;

    invoke-direct {v0}, Lcom/google/ims/-$$Lambda$GoogleImsService$5mOYeAQ0qEmtjqY_Oh4y6RxCiXg;-><init>()V

    sput-object v0, Lcom/google/ims/-$$Lambda$GoogleImsService$5mOYeAQ0qEmtjqY_Oh4y6RxCiXg;->INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$5mOYeAQ0qEmtjqY_Oh4y6RxCiXg;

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

    check-cast p1, Lcom/sec/ims/util/NameAddr;

    invoke-static {p1}, Lcom/google/ims/GoogleImsService;->lambda$extractOwnUrisFromReg$3(Lcom/sec/ims/util/NameAddr;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method
