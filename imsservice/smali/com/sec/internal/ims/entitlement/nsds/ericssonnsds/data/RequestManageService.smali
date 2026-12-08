.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestManageService;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
.source "RequestManageService.java"


# instance fields
.field public operation:I

.field public serviceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "service-instance"
    .end annotation
.end field

.field public serviceItem:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "service-item"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;-><init>()V

    return-void
.end method
