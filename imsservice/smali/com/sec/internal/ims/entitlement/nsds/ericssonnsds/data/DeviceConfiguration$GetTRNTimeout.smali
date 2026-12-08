.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$GetTRNTimeout;
.super Ljava/lang/Object;
.source "DeviceConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "GetTRNTimeout"
.end annotation


# instance fields
.field public rats:Ljava/util/List;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "RAT"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$RAT;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;

    .line 106
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$GetTRNTimeout;->this$0:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
