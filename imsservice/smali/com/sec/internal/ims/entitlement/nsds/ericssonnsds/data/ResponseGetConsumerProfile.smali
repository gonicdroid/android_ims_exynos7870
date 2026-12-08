.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;
.source "ResponseGetConsumerProfile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile$TmoIdProfile;
    }
.end annotation


# instance fields
.field public tmoIdProfile:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile$TmoIdProfile;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "TMO_ID_profile"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;-><init>()V

    return-void
.end method
