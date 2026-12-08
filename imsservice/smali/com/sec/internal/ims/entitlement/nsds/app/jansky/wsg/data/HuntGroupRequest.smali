.class public Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;
.super Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
.source "HuntGroupRequest.java"


# instance fields
.field public akaToken:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "aka_token"
    .end annotation
.end field

.field public smsCode:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "code"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;-><init>()V

    return-void
.end method
