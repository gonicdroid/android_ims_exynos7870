.class public Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;
.super Lcom/sec/internal/ims/util/State;
.source "UtServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RequestState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 2242
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method private initPdnInfo()V
    .locals 4

    .line 2314
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->hasConnection()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$300(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->isNetworkRequested(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2315
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$300(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->stopPdnConnectivity(IILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)I

    .line 2317
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2002(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I

    .line 2318
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2902(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Ljavax/net/SocketFactory;)Ljavax/net/SocketFactory;

    .line 2319
    return-void
.end method

.method private processGetRequest()V
    .locals 2

    .line 2277
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->makeHttpParams()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v0

    .line 2279
    .local v0, "requestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 2280
    return-void
.end method

.method private processPutRequest()V
    .locals 5

    .line 2283
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2102(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I

    .line 2285
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v1, 0x65

    if-ne v0, v1, :cond_6

    .line 2286
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->setAllMediaCF:Z

    const-string v1, "UtServiceModule"

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->support_media:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isCFSingleElement:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    .line 2287
    invoke-static {v0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    if-ne v0, v3, :cond_0

    .line 2288
    const-string v0, "Separated requests for media, send requests for audio and video conditions"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2289
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2402(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2290
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-static {v0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2502(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I

    .line 2293
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isCFSingleElement:Z

    const/4 v3, 0x3

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedSeperateCFNRY:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->timeSeconds:I

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v0, v3, :cond_2

    .line 2295
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v3, "SeperatedRequest CFNRY"

    invoke-static {v1, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2296
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2602(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    goto/16 :goto_1

    .line 2297
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v0, v3, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedSeperateCFNL:Z

    if-eqz v0, :cond_3

    .line 2298
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v3, "SeperatedRequest CFNL"

    invoke-static {v1, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2299
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2702(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    goto :goto_1

    .line 2300
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isCFSingleElement:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedSeperateCFA:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v3, 0x4

    if-eq v0, v3, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v4, 0x5

    if-ne v0, v4, :cond_6

    .line 2302
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v4, v3, :cond_5

    const/4 v3, 0x0

    goto :goto_0

    :cond_5
    move v3, v2

    :goto_0
    iput v3, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    .line 2303
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2802(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2304
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SeparatedRequest CF ALL - start from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2308
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->makeHttpParams()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v0

    .line 2310
    .local v0, "requestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 2311
    return-void
.end method

.method private requestPdn()V
    .locals 9

    .line 2250
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$1702(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I

    .line 2251
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$1800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)V

    .line 2252
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 2253
    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const-string/jumbo v2, "ss_domain_setting"

    const-string v3, "PS"

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2257
    .local v0, "ssRouting":Ljava/lang/String;
    const-string v1, "PSCS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/16 v2, 0x1f7

    const/16 v3, 0xc

    const-string v4, "UtServiceModule"

    if-nez v1, :cond_0

    const-string v1, "PS_ONLY_VOLTEREGIED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2258
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v5

    invoke-static {v1, v5}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1900(Lcom/sec/internal/ims/ss/UtServiceModule;I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2259
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const-string v5, "IMS is not registered, UT request must fail "

    invoke-static {v4, v1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2260
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(II)V

    .line 2261
    return-void

    .line 2264
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->hasConnection()Z

    move-result v1

    const/4 v5, 0x1

    if-nez v1, :cond_3

    .line 2265
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$300(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v1

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v6

    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    iget-object v8, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v8

    invoke-virtual {v1, v6, v7, v8}, Lcom/sec/internal/ims/imsservice/PdnController;->startPdnConnectivity(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;I)I

    move-result v1

    .line 2266
    .local v1, "result":I
    if-eq v1, v5, :cond_2

    .line 2267
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "startPDN fails "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2268
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v4, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(II)V

    .line 2269
    return-void

    .line 2271
    .end local v1    # "result":I
    :cond_2
    goto :goto_0

    .line 2272
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2274
    :goto_0
    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 2246
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "UtServiceModule"

    const-string v2, "Start UtState Machine"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2247
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 12
    .param p1, "msg"    # Landroid/os/Message;

    .line 2323
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RequestState::ProcessMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2324
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "mProfile is null. so ignore"

    const/16 v3, 0xc

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v0, v3, :cond_17

    const/16 v6, 0xe

    if-eq v0, v6, :cond_16

    const/16 v6, 0xf

    if-eq v0, v6, :cond_17

    const/16 v6, 0x64

    if-eq v0, v6, :cond_15

    const/16 v7, 0x65

    if-eq v0, v7, :cond_14

    const-string v8, ""

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    .line 2435
    :pswitch_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "EVENT_SEPARATE_MEDIA"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2437
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v1, 0x10

    iput v1, v0, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    .line 2438
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    .line 2439
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-nez v0, :cond_0

    .line 2440
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput-object v8, v0, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    .line 2442
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->processPutRequest()V

    .line 2443
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mResponseState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2444
    goto/16 :goto_2

    .line 2425
    :pswitch_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "EVENT_SEPARATE_CF_ALL"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2426
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    add-int/2addr v1, v5

    iput v1, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    .line 2427
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-nez v0, :cond_1

    .line 2428
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput-object v8, v0, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    .line 2430
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mProfile.condition = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2431
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->processPutRequest()V

    .line 2432
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mResponseState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2433
    goto/16 :goto_2

    .line 2413
    :pswitch_2
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "EVENT_SEPERATE_CFNRY"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2414
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    const/4 v1, 0x7

    iput v1, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    .line 2415
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->processPutRequest()V

    .line 2416
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mResponseState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2417
    goto/16 :goto_2

    .line 2419
    :pswitch_3
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "EVENT_SEPERATE_CFNL"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2420
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    const/4 v1, 0x6

    iput v1, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    .line 2421
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->processPutRequest()V

    .line 2422
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mResponseState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2423
    goto/16 :goto_2

    .line 2459
    :pswitch_4
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "Reset document cache"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2460
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-boolean v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasCFCache:Z

    .line 2461
    iput-boolean v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasOCBCache:Z

    .line 2462
    iput-boolean v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasICBCache:Z

    .line 2463
    goto/16 :goto_2

    .line 2450
    :pswitch_5
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->processTerminalRequest()V

    .line 2451
    goto/16 :goto_2

    .line 2456
    :pswitch_6
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->initPdnInfo()V

    .line 2457
    goto/16 :goto_2

    .line 2453
    :pswitch_7
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->disconnectPdn()V

    .line 2454
    goto/16 :goto_2

    .line 2330
    :pswitch_8
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    if-nez v0, :cond_2

    .line 2331
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2332
    goto/16 :goto_2

    .line 2334
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3002(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2335
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1502(Lcom/sec/internal/ims/ss/UtServiceModule;Z)Z

    .line 2336
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isTerminalRequest()Z

    move-result v0

    const-wide/16 v8, 0x64

    if-eqz v0, :cond_3

    .line 2337
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)V

    .line 2338
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2339
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, v8, v9}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IJ)V

    .line 2340
    goto/16 :goto_2

    .line 2343
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedFirstGet:Z

    const/16 v1, 0x69

    const/16 v4, 0x68

    const/16 v10, 0x67

    if-ne v0, v5, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const/4 v11, -0x1

    if-ne v0, v11, :cond_6

    .line 2344
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const-string v11, "Send GET before PUT due to no cache."

    if-ne v0, v7, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    if-nez v0, :cond_4

    .line 2345
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    invoke-static {v2, v0, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2346
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2347
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v6, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    goto :goto_0

    .line 2348
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v0, v10, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-nez v0, :cond_5

    .line 2349
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    invoke-static {v2, v0, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2350
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2351
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v11, 0x66

    iput v11, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    goto :goto_0

    .line 2352
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v0, v1, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-nez v0, :cond_6

    .line 2353
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    invoke-static {v2, v0, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2354
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2355
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v4, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 2359
    :cond_6
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v0

    if-ne v0, v5, :cond_7

    .line 2360
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v11, 0x73

    if-ne v0, v11, :cond_7

    .line 2361
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v11, "Send GET after PUT error 412"

    invoke-static {v2, v0, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2362
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v11, 0x72

    iput v11, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 2366
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 2367
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 2369
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->WIND_GREECE:Lcom/sec/internal/ims/util/Mno;

    const/16 v6, 0x199

    if-ne v0, v4, :cond_8

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v4

    if-eqz v4, :cond_8

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3600(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 2370
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const-string v4, "Service is disabled on network side"

    invoke-static {v2, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2371
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1, v3, v6, v8, v9}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 2372
    goto/16 :goto_2

    .line 2375
    :cond_8
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v4

    iget-boolean v4, v4, Lcom/sec/internal/ims/ss/UtFeatureData;->insertNewRule:Z

    if-nez v4, :cond_e

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v4

    iget-boolean v4, v4, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedFirstGet:Z

    if-eqz v4, :cond_e

    .line 2376
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v4

    const-string v11, "Already GET was performed."

    invoke-static {v2, v4, v11}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2377
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v4, v7, :cond_a

    .line 2378
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3700(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 2379
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const-string v4, ":SS_PUT_CF request is blocked."

    invoke-static {v2, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2380
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1, v3, v6, v8, v9}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 2381
    goto/16 :goto_2

    .line 2383
    :cond_a
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v4, v1, :cond_c

    .line 2384
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 2385
    :cond_b
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const-string v4, ":SS_PUT_OCB request is blocked."

    invoke-static {v2, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2386
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1, v3, v6, v8, v9}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 2387
    goto/16 :goto_2

    .line 2389
    :cond_c
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v1, v10, :cond_e

    .line 2390
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-eqz v1, :cond_d

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 2391
    :cond_d
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const-string v4, ":SS_PUT_ICB request is blocked."

    invoke-static {v2, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2392
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1, v3, v6, v8, v9}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 2393
    goto/16 :goto_2

    .line 2397
    :cond_e
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->processPutRequest()V

    .line 2398
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    goto :goto_1

    .line 2399
    :cond_f
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v0, v6, :cond_10

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasCFCache:Z

    if-eq v0, v5, :cond_12

    :cond_10
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v0, v4, :cond_11

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasOCBCache:Z

    if-eq v0, v5, :cond_12

    :cond_11
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v1, 0x66

    if-ne v0, v1, :cond_13

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasICBCache:Z

    if-ne v0, v5, :cond_13

    .line 2402
    :cond_12
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mResponseState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3900(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2403
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2404
    goto :goto_2

    .line 2406
    :cond_13
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->processGetRequest()V

    .line 2409
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mResponseState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2411
    goto :goto_2

    .line 2446
    :cond_14
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->processGetRequest()V

    .line 2447
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mResponseState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2448
    goto :goto_2

    .line 2326
    :cond_15
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "Request XCAP Pdn Open"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2327
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->requestPdn()V

    .line 2328
    goto :goto_2

    .line 2472
    :cond_16
    return v4

    .line 2466
    :cond_17
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    if-nez v0, :cond_18

    .line 2467
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2468
    nop

    .line 2474
    :goto_2
    return v5

    .line 2470
    :cond_18
    return v4

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
