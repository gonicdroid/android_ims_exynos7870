.class public final synthetic Lcom/sec/internal/ims/imsservice/-$$Lambda$RegistrationManagerBase$hnKkVvYrA9LQX26suse5vqPCUtg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

.field private final synthetic f$1:I

.field private final synthetic f$2:I

.field private final synthetic f$3:Lcom/sec/internal/ims/util/Mno;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;IILcom/sec/internal/ims/util/Mno;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/-$$Lambda$RegistrationManagerBase$hnKkVvYrA9LQX26suse5vqPCUtg;->f$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    iput p2, p0, Lcom/sec/internal/ims/imsservice/-$$Lambda$RegistrationManagerBase$hnKkVvYrA9LQX26suse5vqPCUtg;->f$1:I

    iput p3, p0, Lcom/sec/internal/ims/imsservice/-$$Lambda$RegistrationManagerBase$hnKkVvYrA9LQX26suse5vqPCUtg;->f$2:I

    iput-object p4, p0, Lcom/sec/internal/ims/imsservice/-$$Lambda$RegistrationManagerBase$hnKkVvYrA9LQX26suse5vqPCUtg;->f$3:Lcom/sec/internal/ims/util/Mno;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/-$$Lambda$RegistrationManagerBase$hnKkVvYrA9LQX26suse5vqPCUtg;->f$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/-$$Lambda$RegistrationManagerBase$hnKkVvYrA9LQX26suse5vqPCUtg;->f$1:I

    iget v2, p0, Lcom/sec/internal/ims/imsservice/-$$Lambda$RegistrationManagerBase$hnKkVvYrA9LQX26suse5vqPCUtg;->f$2:I

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/-$$Lambda$RegistrationManagerBase$hnKkVvYrA9LQX26suse5vqPCUtg;->f$3:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->lambda$sendDeregister$0$RegistrationManagerBase(IILcom/sec/internal/ims/util/Mno;)V

    return-void
.end method
