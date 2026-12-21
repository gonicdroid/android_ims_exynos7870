.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$-JCVWVa-Zi4HkT1yU0rH-WM1N_c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Ljava/lang/Object;

.field private final synthetic f$1:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/util/concurrent/CountDownLatch;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$-JCVWVa-Zi4HkT1yU0rH-WM1N_c;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$-JCVWVa-Zi4HkT1yU0rH-WM1N_c;->f$1:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$-JCVWVa-Zi4HkT1yU0rH-WM1N_c;->f$0:Ljava/lang/Object;

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$-JCVWVa-Zi4HkT1yU0rH-WM1N_c;->f$1:Ljava/util/concurrent/CountDownLatch;

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService;->lambda$preloadProfileCacheAsync$3(Ljava/lang/Object;Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method
