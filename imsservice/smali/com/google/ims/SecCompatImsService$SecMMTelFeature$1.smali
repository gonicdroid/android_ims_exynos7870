.class Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;
.super Landroid/telephony/ims/stub/ImsUtImplBase;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getUtInterface()Landroid/telephony/ims/stub/ImsUtImplBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

.field final synthetic val$ut:Lcom/android/ims/internal/IImsUt;


# direct methods
.method constructor <init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsUt;)V
    .registers 3

    .line 156
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iput-object p2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->val$ut:Lcom/android/ims/internal/IImsUt;

    invoke-direct {p0}, Landroid/telephony/ims/stub/ImsUtImplBase;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterface()Lcom/android/ims/internal/IImsUt;
    .registers 2

    .line 159
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->val$ut:Lcom/android/ims/internal/IImsUt;

    if-eqz v0, :cond_5

    goto :goto_9

    :cond_5
    invoke-super {p0}, Landroid/telephony/ims/stub/ImsUtImplBase;->getInterface()Lcom/android/ims/internal/IImsUt;

    move-result-object v0

    :goto_9
    return-object v0
.end method
