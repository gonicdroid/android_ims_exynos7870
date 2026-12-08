.class Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;
.super Ljava/lang/Object;
.source "VolteServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/VolteServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MobileCareController"
.end annotation


# static fields
.field public static final ACTIONCALLDROP:Ljava/lang/String; = "com.samsung.intent.action.IMS_CALL_DROP"

.field public static final CALLTYPE:Ljava/lang/String; = "CallType"

.field public static final ERRORREASON:Ljava/lang/String; = "ErrorReason"

.field public static final ERRORSTRING:Ljava/lang/String; = "ErrorString"

.field public static final NETWORKTYPE:Ljava/lang/String; = "NetworkType"

.field public static final RSRP:Ljava/lang/String; = "RSRP"

.field public static final RSRQ:Ljava/lang/String; = "RSRQ"

.field public static final TIMEINFO:Ljava/lang/String; = "TimeInfo"


# instance fields
.field private mErrorSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/VolteServiceModule;)V
    .locals 0

    .line 5381
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5379
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    .line 5382
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->initErrorList()V

    .line 5383
    return-void
.end method

.method private getCurrentTimeShort()Ljava/lang/String;
    .locals 10

    .line 5437
    const/4 v0, 0x0

    .line 5438
    .local v0, "hour":Ljava/lang/String;
    const/4 v1, 0x0

    .line 5439
    .local v1, "minute":Ljava/lang/String;
    const/4 v2, 0x0

    .line 5440
    .local v2, "second":Ljava/lang/String;
    const/4 v3, 0x0

    .line 5441
    .local v3, "milliSecond":Ljava/lang/String;
    const/4 v4, 0x0

    .line 5442
    .local v4, "currentTime":Ljava/lang/String;
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    .line 5444
    .local v5, "calendar":Ljava/util/Calendar;
    new-instance v6, Ljava/text/DecimalFormat;

    const-string v7, "00"

    invoke-direct {v6, v7}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    const/16 v8, 0xb

    invoke-virtual {v5, v8}, Ljava/util/Calendar;->get(I)I

    move-result v8

    int-to-long v8, v8

    invoke-virtual {v6, v8, v9}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v0

    .line 5445
    new-instance v6, Ljava/text/DecimalFormat;

    invoke-direct {v6, v7}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    const/16 v8, 0xc

    invoke-virtual {v5, v8}, Ljava/util/Calendar;->get(I)I

    move-result v8

    int-to-long v8, v8

    invoke-virtual {v6, v8, v9}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v1

    .line 5446
    new-instance v6, Ljava/text/DecimalFormat;

    invoke-direct {v6, v7}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    const/16 v7, 0xd

    invoke-virtual {v5, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    int-to-long v7, v7

    invoke-virtual {v6, v7, v8}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v2

    .line 5447
    new-instance v6, Ljava/text/DecimalFormat;

    const-string v7, "000"

    invoke-direct {v6, v7}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    const/16 v7, 0xe

    invoke-virtual {v5, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    int-to-long v7, v7

    invoke-virtual {v6, v7, v8}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v3

    .line 5449
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 5450
    return-object v4
.end method

.method private initErrorList()V
    .locals 2

    .line 5386
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x190

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5387
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x195

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5388
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x196

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5389
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x198

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5390
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x1e0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5391
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x1e4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5392
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x1f4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5393
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x244

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5394
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x44f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5395
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x454

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5396
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x45a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5397
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x4b1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5398
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x4b2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5399
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x4b3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5400
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x4b4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5401
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x579

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5402
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x6a5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5403
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    const/16 v1, 0x6a6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5404
    return-void
.end method


# virtual methods
.method public isEnabled()Z
    .locals 1

    .line 5407
    const/4 v0, 0x1

    return v0
.end method

.method public sendMobileCareEvent(IIILjava/lang/String;)V
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "callType"    # I
    .param p3, "error"    # I
    .param p4, "msg"    # Ljava/lang/String;

    .line 5411
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->mErrorSet:Ljava/util/Set;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5412
    invoke-static {p2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v0

    .line 5413
    .local v0, "isVideo":Z
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v1

    .line 5415
    .local v1, "isePDG":Z
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendMobileCareEvent : isVideo ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "] isePDG ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "] mRSRP ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 5417
    invoke-static {v4}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$000(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[I

    move-result-object v4

    aget v4, v4, p1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] mRSRQ ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$100(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[I

    move-result-object v4

    aget v4, v4, p1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] mErrorCode ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] mErrorDesc ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5415
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5420
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 5421
    .local v2, "callDropIntent":Landroid/content/Intent;
    const-string v3, "com.samsung.intent.action.IMS_CALL_DROP"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 5422
    const-string v3, "CallType"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 5423
    const-string v3, "NetworkType"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 5424
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->getCurrentTimeShort()Ljava/lang/String;

    move-result-object v3

    const-string v4, "TimeInfo"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 5425
    const-string v3, "ErrorReason"

    invoke-virtual {v2, v3, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 5426
    nop

    .line 5427
    if-eqz p4, :cond_0

    move-object v3, p4

    goto :goto_0

    :cond_0
    invoke-static {p3}, Lcom/sec/ims/volte2/data/VolteConstants$ErrorCode;->toString(I)Ljava/lang/String;

    move-result-object v3

    .line 5426
    :goto_0
    const-string v4, "ErrorString"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 5428
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$000(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[I

    move-result-object v3

    aget v3, v3, p1

    const-string v4, "RSRP"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 5429
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$100(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[I

    move-result-object v3

    aget v3, v3, p1

    const-string v4, "RSRQ"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 5430
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$MobileCareController;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$1100(Lcom/sec/internal/ims/volte2/VolteServiceModule;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 5431
    .end local v0    # "isVideo":Z
    .end local v1    # "isePDG":Z
    .end local v2    # "callDropIntent":Landroid/content/Intent;
    goto :goto_1

    .line 5432
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "sendMobileCareEvent : Don\'t need to send event"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5434
    :goto_1
    return-void
.end method
