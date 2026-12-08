.class Lcom/sec/internal/ims/imsservice/GeolocationController$1;
.super Ljava/lang/Object;
.source "GeolocationController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/GeolocationController;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

.field final synthetic val$isEmergency:Z

.field final synthetic val$phoneId:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/GeolocationController;IZ)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;

    .line 140
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$1;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    iput p2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$1;->val$phoneId:I

    iput-boolean p3, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$1;->val$isEmergency:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 143
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$1;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$1;->val$phoneId:I

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$1;->val$isEmergency:Z

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$400(Lcom/sec/internal/ims/imsservice/GeolocationController;IZ)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$302(Lcom/sec/internal/ims/imsservice/GeolocationController;Z)Z

    .line 144
    return-void
.end method
