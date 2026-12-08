.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile$TmoIdProfile;
.super Ljava/lang/Object;
.source "ResponseGetConsumerProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TmoIdProfile"
.end annotation


# instance fields
.field public email:Ljava/lang/String;

.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;

    .line 14
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile$TmoIdProfile;->this$0:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
