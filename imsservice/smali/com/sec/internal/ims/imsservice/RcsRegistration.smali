.class public Lcom/sec/internal/ims/imsservice/RcsRegistration;
.super Ljava/lang/Object;
.source "RcsRegistration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;
    }
.end annotation


# instance fields
.field private mStringParams:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;)V
    .locals 3
    .param p1, "builder"    # Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsRegistration$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/RcsRegistration$1;-><init>(Lcom/sec/internal/ims/imsservice/RcsRegistration;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RcsRegistration;->mStringParams:Ljava/util/Map;

    .line 19
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RcsRegistration;->mStringParams:Ljava/util/Map;

    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;->access$000(Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserPwd"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    return-void
.end method

.method public static getBuilder()Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;
    .locals 1

    .line 23
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "path"    # Ljava/lang/String;

    .line 15
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RcsRegistration;->mStringParams:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
