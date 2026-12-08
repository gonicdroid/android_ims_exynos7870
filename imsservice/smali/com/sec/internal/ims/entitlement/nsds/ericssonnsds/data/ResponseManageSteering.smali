.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
.source "ResponseManageSteering.java"


# instance fields
.field public mqttInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/MQTTInfo;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "mqtt-info"
    .end annotation
.end field

.field public policiesFingerprint:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "policies-fingerprint"
    .end annotation
.end field

.field public rawData:Ljava/lang/String;

.field public refreshCondition:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RefreshCondition;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "refresh-condition"
    .end annotation
.end field

.field public steeringMetadata:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "steering-metadata"
    .end annotation
.end field

.field public steeringRules:Ljava/util/ArrayList;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "steering-rules"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/SteeringRule;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 0
    .param p1, "in"    # Landroid/os/Parcel;

    .line 28
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;-><init>(Landroid/os/Parcel;)V

    .line 29
    return-void
.end method
