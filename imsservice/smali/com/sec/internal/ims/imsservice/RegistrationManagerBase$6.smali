.class Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$6;
.super Ljava/lang/Object;
.source "RegistrationManagerBase.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->buildTask(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/sec/internal/ims/imsservice/RegisterTask;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    .line 2294
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$6;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/RegisterTask;)I
    .locals 2
    .param p1, "task1"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "task2"    # Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2297
    iget-object v0, p2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPriority()I

    move-result v0

    iget-object v1, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPriority()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 2294
    check-cast p1, Lcom/sec/internal/ims/imsservice/RegisterTask;

    check-cast p2, Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$6;->compare(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/RegisterTask;)I

    move-result p1

    return p1
.end method
