.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;
.super Ljava/lang/Object;
.source "ConsumerProfile.java"


# instance fields
.field public msisdn:Ljava/lang/String;

.field public tmoId:Ljava/lang/String;

.field public tmoPw:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "pw"    # Ljava/lang/String;
    .param p3, "msisdn"    # Ljava/lang/String;

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;->tmoId:Ljava/lang/String;

    .line 10
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;->tmoPw:Ljava/lang/String;

    .line 11
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;->msisdn:Ljava/lang/String;

    .line 12
    return-void
.end method
