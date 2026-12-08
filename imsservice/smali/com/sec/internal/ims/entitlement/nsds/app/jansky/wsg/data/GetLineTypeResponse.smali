.class public Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/GetLineTypeResponse;
.super Ljava/lang/Object;
.source "GetLineTypeResponse.java"


# instance fields
.field public lineType:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "LineType"
    .end annotation
.end field

.field public msisdn:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "MSISDN"
    .end annotation
.end field

.field public responseCode:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
