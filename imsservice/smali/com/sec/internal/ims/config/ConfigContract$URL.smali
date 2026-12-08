.class public Lcom/sec/internal/ims/config/ConfigContract$URL;
.super Ljava/lang/Object;
.source "ConfigContract.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/ConfigContract;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "URL"
.end annotation


# static fields
.field public static final CONFIG_TEMPLATE:Ljava/lang/String; = "http://config.rcs.mnc<MNC>.mcc<MCC>.pub.3gppnetwork.org"

.field public static final INTERNAL_CONFIG_PROXY_AUTHORITY:Ljava/lang/String; = "http://127.0.0.1:1080/test/"

.field public static final INTERNAL_CONFIG_PROXY_TEMPLATE:Ljava/lang/String; = "http://localhost:1080/cookie/mnc<MNC>/mcc<MCC>/"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
