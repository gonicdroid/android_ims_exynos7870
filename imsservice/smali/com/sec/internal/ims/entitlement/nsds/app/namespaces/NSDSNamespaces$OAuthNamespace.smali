.class public final Lcom/sec/internal/ims/entitlement/nsds/app/namespaces/NSDSNamespaces$OAuthNamespace;
.super Ljava/lang/Object;
.source "NSDSNamespaces.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/namespaces/NSDSNamespaces;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OAuthNamespace"
.end annotation


# static fields
.field public static final ACTION_OAUTHCANCEL:Ljava/lang/String; = "com.sec.internal.vsim.action.OAUTH_CANCEL"

.field public static final ACTION_OAUTHLOGIN:Ljava/lang/String; = "com.sec.internal.vsim.action.OAUTH_LOGIN"

.field public static final ACTION_OAUTHRESULT:Ljava/lang/String; = "com.sec.internal.vsim.action.OAUTH_RESULT"

.field public static final OAUTH_AUTHORIZATIONCODE:Ljava/lang/String; = "com.sec.internal.vsim.OAUTH_AUTHORIZATION_CODE"

.field public static final OAUTH_MSISDN_LOGIN_REQUESTED:Ljava/lang/String; = "com.sec.internal.vsim.OAUTH_MSISDN_LOGIN_REQUESTED"

.field public static final OAUTH_SESSION_COOKIE:Ljava/lang/String; = "com.sec.internal.vsim.OAUTH_SESSION_COOKIE"

.field public static final OAUTH_URL:Ljava/lang/String; = "com.sec.internal.vsim.OAUTH_URL"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 420
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
