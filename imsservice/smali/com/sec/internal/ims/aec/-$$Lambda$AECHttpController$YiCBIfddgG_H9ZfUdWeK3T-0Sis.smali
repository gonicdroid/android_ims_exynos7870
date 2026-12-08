.class public final synthetic Lcom/sec/internal/ims/aec/-$$Lambda$AECHttpController$YiCBIfddgG_H9ZfUdWeK3T-0Sis;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljavax/net/ssl/HostnameVerifier;


# static fields
.field public static final synthetic INSTANCE:Lcom/sec/internal/ims/aec/-$$Lambda$AECHttpController$YiCBIfddgG_H9ZfUdWeK3T-0Sis;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/sec/internal/ims/aec/-$$Lambda$AECHttpController$YiCBIfddgG_H9ZfUdWeK3T-0Sis;

    invoke-direct {v0}, Lcom/sec/internal/ims/aec/-$$Lambda$AECHttpController$YiCBIfddgG_H9ZfUdWeK3T-0Sis;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/aec/-$$Lambda$AECHttpController$YiCBIfddgG_H9ZfUdWeK3T-0Sis;->INSTANCE:Lcom/sec/internal/ims/aec/-$$Lambda$AECHttpController$YiCBIfddgG_H9ZfUdWeK3T-0Sis;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .locals 0

    invoke-static {p1, p2}, Lcom/sec/internal/ims/aec/AECHttpController;->lambda$static$0(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result p1

    return p1
.end method
