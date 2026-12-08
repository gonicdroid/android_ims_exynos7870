.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/MSISDNLoginResponse;
.source "ResponseGetMsisdnAuthStatus.java"


# instance fields
.field public isRealTMOID:Ljava/lang/Boolean;

.field public msisdns:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/MSISDNLoginResponse;-><init>()V

    return-void
.end method
