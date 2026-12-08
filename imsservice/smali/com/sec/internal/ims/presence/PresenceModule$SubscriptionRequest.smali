.class public Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;
.super Ljava/lang/Object;
.source "PresenceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/presence/PresenceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubscriptionRequest"
.end annotation


# instance fields
.field public isAlwaysForce:Z

.field public phoneId:I

.field public type:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

.field public uri:Lcom/sec/ims/util/ImsUri;


# direct methods
.method public constructor <init>(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZI)V
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "type"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    .param p3, "isAlwaysForce"    # Z
    .param p4, "phoneId"    # I

    .line 2892
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2890
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->isAlwaysForce:Z

    .line 2893
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->uri:Lcom/sec/ims/util/ImsUri;

    .line 2894
    iput-object p2, p0, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->type:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    .line 2895
    iput-boolean p3, p0, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->isAlwaysForce:Z

    .line 2896
    iput p4, p0, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->phoneId:I

    .line 2897
    return-void
.end method
