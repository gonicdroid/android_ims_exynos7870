.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestManageSteering;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
.source "RequestManageSteering.java"


# instance fields
.field public deviceGroup:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "device-group"
    .end annotation
.end field

.field public deviceInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "device-info"
    .end annotation
.end field

.field public policiesFingerprint:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "policies-fingerprint"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;-><init>()V

    return-void
.end method
