.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/MSISDNLoginResponse;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;
.source "MSISDNLoginResponse.java"


# instance fields
.field public errorCode:Ljava/lang/String;

.field public errorDescription:Ljava/lang/String;

.field public statusCode:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;-><init>()V

    return-void
.end method
