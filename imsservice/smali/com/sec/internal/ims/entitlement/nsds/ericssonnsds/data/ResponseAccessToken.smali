.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;
.source "ResponseAccessToken.java"


# instance fields
.field public accessToken:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "access_token"
    .end annotation
.end field

.field public expiresIn:I
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "expires_in"
    .end annotation
.end field

.field public refreshToken:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "refresh_token"
    .end annotation
.end field

.field public scope:Ljava/lang/String;

.field public tmobileid:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "tmobileid"
    .end annotation
.end field

.field public tokenType:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "token_type"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;-><init>()V

    return-void
.end method
