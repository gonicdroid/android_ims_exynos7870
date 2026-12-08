.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;
.super Ljava/lang/Object;
.source "DeviceConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$RAT;,
        Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$GetTRNTimeout;,
        Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;,
        Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;
    }
.end annotation


# instance fields
.field public mConfigInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "configInfo"
    .end annotation
.end field

.field public mJanskyConfig:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "janskyConfig"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
