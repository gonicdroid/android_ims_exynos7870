.class public final Lcom/sec/internal/ims/entitlement/nsds/app/namespaces/JanskyNamespaces$OAuthMethodNamespace;
.super Ljava/lang/Object;
.source "JanskyNamespaces.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/namespaces/JanskyNamespaces;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OAuthMethodNamespace"
.end annotation


# static fields
.field public static final GET_CONSUMER_PROFILE:Ljava/lang/String; = "getConsumerProfile"

.field public static final IAM_LOGOUT:Ljava/lang/String; = "IAMLogout"

.field public static final REQUEST_ACCESS_TOKEN:Ljava/lang/String; = "requestAccessToken"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
