.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/MSISDNLoginRequest;
.source "RequestAccessToken.java"


# instance fields
.field public clientId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "client_id"
    .end annotation
.end field

.field public clientSecret:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "client_secret"
    .end annotation
.end field

.field public code:Ljava/lang/String;

.field public grantType:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "grant_type"
    .end annotation
.end field

.field public redirectUri:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "redirect_uri"
    .end annotation
.end field

.field public scope:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/MSISDNLoginRequest;-><init>()V

    return-void
.end method
