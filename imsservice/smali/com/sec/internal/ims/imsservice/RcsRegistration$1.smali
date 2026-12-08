.class Lcom/sec/internal/ims/imsservice/RcsRegistration$1;
.super Ljava/util/HashMap;
.source "RcsRegistration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/RcsRegistration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/HashMap<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/RcsRegistration;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/RcsRegistration;)V
    .locals 2
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/RcsRegistration;

    .line 10
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RcsRegistration$1;->this$0:Lcom/sec/internal/ims/imsservice/RcsRegistration;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 11
    const-string v0, "UserPwd"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/RcsRegistration$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    return-void
.end method
