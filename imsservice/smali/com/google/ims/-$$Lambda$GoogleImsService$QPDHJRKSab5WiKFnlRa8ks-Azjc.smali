.class public final synthetic Lcom/google/ims/-$$Lambda$GoogleImsService$QPDHJRKSab5WiKFnlRa8ks-Azjc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/IntFunction;


# static fields
.field public static final synthetic INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$QPDHJRKSab5WiKFnlRa8ks-Azjc;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/ims/-$$Lambda$GoogleImsService$QPDHJRKSab5WiKFnlRa8ks-Azjc;

    invoke-direct {v0}, Lcom/google/ims/-$$Lambda$GoogleImsService$QPDHJRKSab5WiKFnlRa8ks-Azjc;-><init>()V

    sput-object v0, Lcom/google/ims/-$$Lambda$GoogleImsService$QPDHJRKSab5WiKFnlRa8ks-Azjc;->INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$QPDHJRKSab5WiKFnlRa8ks-Azjc;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .locals 0

    invoke-static {p1}, Lcom/google/ims/GoogleImsService;->lambda$extractOwnUrisFromReg$4(I)[Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method
