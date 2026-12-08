.class public Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;
.super Ljava/lang/Object;
.source "AkaAuthResponse.java"


# instance fields
.field public nonce:Ljava/lang/String;

.field public requestId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "requestId"
    .end annotation
.end field

.field public responseCode:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
