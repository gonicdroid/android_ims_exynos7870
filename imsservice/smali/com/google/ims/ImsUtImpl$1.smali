.class Lcom/google/ims/ImsUtImpl$1;
.super Lcom/sec/ims/ss/IImsUtEventListener$Stub;
.source "ImsUtImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/ImsUtImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/ImsUtImpl;


# direct methods
.method constructor <init>(Lcom/google/ims/ImsUtImpl;)V
    .locals 0
    .param p1, "this$0"    # Lcom/google/ims/ImsUtImpl;

    .line 291
    iput-object p1, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-direct {p0}, Lcom/sec/ims/ss/IImsUtEventListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onUtConfigurationCallBarringQueried(I[Landroid/os/Bundle;[Ljava/lang/String;)V
    .locals 7
    .param p1, "reqId"    # I
    .param p2, "callBarringList"    # [Landroid/os/Bundle;
    .param p3, "numberNDate"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 361
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v0}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 362
    sget-object v0, Landroid/telephony/ims/ImsSsInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    array-length v1, p2

    invoke-interface {v0, v1}, Landroid/os/Parcelable$Creator;->newArray(I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/telephony/ims/ImsSsInfo;

    .line 363
    .local v0, "ssInfoList":[Landroid/telephony/ims/ImsSsInfo;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUtConfigurationCallBarringQueried : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ImsUtImpl"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_1

    .line 365
    aget-object v2, p2, v1

    const/4 v3, 0x0

    const-string/jumbo v4, "status"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 366
    .local v2, "status":I
    aget-object v4, p2, v1

    const-string v5, "condition"

    invoke-virtual {v4, v5, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 367
    .local v3, "cbType":I
    const/16 v4, 0xa

    if-ne v3, v4, :cond_0

    .line 368
    aget-object v4, p2, v1

    const-string v5, "number"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 369
    .local v4, "number":Ljava/lang/String;
    new-instance v5, Landroid/telephony/ims/ImsSsInfo;

    invoke-direct {v5, v2, v4}, Landroid/telephony/ims/ImsSsInfo;-><init>(ILjava/lang/String;)V

    .line 370
    .local v5, "ssInfo":Landroid/telephony/ims/ImsSsInfo;
    aput-object v5, v0, v1

    .line 371
    .end local v4    # "number":Ljava/lang/String;
    .end local v5    # "ssInfo":Landroid/telephony/ims/ImsSsInfo;
    goto :goto_1

    .line 372
    :cond_0
    aget-object v4, p2, v1

    const/4 v5, 0x1

    const-string/jumbo v6, "serviceClass"

    invoke-virtual {v4, v6, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 373
    .local v4, "ssClass":I
    new-instance v5, Landroid/telephony/ims/ImsSsInfo;

    invoke-direct {v5, v2, v3, v4}, Landroid/telephony/ims/ImsSsInfo;-><init>(III)V

    .line 374
    .restart local v5    # "ssInfo":Landroid/telephony/ims/ImsSsInfo;
    aput-object v5, v0, v1

    .line 364
    .end local v2    # "status":I
    .end local v3    # "cbType":I
    .end local v4    # "ssClass":I
    .end local v5    # "ssInfo":Landroid/telephony/ims/ImsSsInfo;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 377
    .end local v1    # "i":I
    :cond_1
    iget-object v1, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v1}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2, p1, v0}, Lcom/android/ims/internal/IImsUtListener;->utConfigurationCallBarringQueried(Lcom/android/ims/internal/IImsUt;I[Landroid/telephony/ims/ImsSsInfo;)V

    .line 379
    .end local v0    # "ssInfoList":[Landroid/telephony/ims/ImsSsInfo;
    :cond_2
    return-void
.end method

.method public onUtConfigurationCallForwardQueried(I[Landroid/os/Bundle;)V
    .locals 18
    .param p1, "reqId"    # I
    .param p2, "callForwardList"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 338
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v2}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 339
    sget-object v2, Landroid/telephony/ims/ImsCallForwardInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    array-length v3, v1

    invoke-interface {v2, v3}, Landroid/os/Parcelable$Creator;->newArray(I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/telephony/ims/ImsCallForwardInfo;

    .line 340
    .local v2, "cfInfoList":[Landroid/telephony/ims/ImsCallForwardInfo;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "onUtConfigurationCallForwardQueried : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ImsUtImpl"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_1

    .line 342
    aget-object v4, v1, v3

    const/4 v5, 0x0

    const-string/jumbo v6, "status"

    invoke-virtual {v4, v6, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 343
    .local v4, "status":I
    aget-object v6, v1, v3

    const-string v7, "condition"

    invoke-virtual {v6, v7, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 344
    .local v6, "cfType":I
    aget-object v7, v1, v3

    const-string v8, "NoReplyTimer"

    invoke-virtual {v7, v8, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v14

    .line 345
    .local v14, "noReplyTimer":I
    aget-object v7, v1, v3

    const-string v8, "ToA"

    invoke-virtual {v7, v8, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 346
    .local v5, "uriType":I
    aget-object v7, v1, v3

    const-string v8, "number"

    invoke-virtual {v7, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 347
    .local v7, "cfUri":Ljava/lang/String;
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 348
    const-string v7, ""

    move-object v15, v7

    goto :goto_1

    .line 347
    :cond_0
    move-object v15, v7

    .line 350
    .end local v7    # "cfUri":Ljava/lang/String;
    .local v15, "cfUri":Ljava/lang/String;
    :goto_1
    aget-object v7, v1, v3

    const/4 v8, 0x1

    const-string/jumbo v9, "serviceClass"

    invoke-virtual {v7, v9, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v16

    .line 351
    .local v16, "ssClass":I
    new-instance v17, Landroid/telephony/ims/ImsCallForwardInfo;

    move-object/from16 v7, v17

    move v8, v6

    move v9, v4

    move v10, v5

    move/from16 v11, v16

    move-object v12, v15

    move v13, v14

    invoke-direct/range {v7 .. v13}, Landroid/telephony/ims/ImsCallForwardInfo;-><init>(IIIILjava/lang/String;I)V

    .line 353
    .local v7, "cfInfo":Landroid/telephony/ims/ImsCallForwardInfo;
    aput-object v7, v2, v3

    .line 341
    .end local v4    # "status":I
    .end local v5    # "uriType":I
    .end local v6    # "cfType":I
    .end local v7    # "cfInfo":Landroid/telephony/ims/ImsCallForwardInfo;
    .end local v14    # "noReplyTimer":I
    .end local v15    # "cfUri":Ljava/lang/String;
    .end local v16    # "ssClass":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 355
    .end local v3    # "i":I
    :cond_1
    iget-object v3, v0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v3}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v3

    const/4 v4, 0x0

    move/from16 v5, p1

    invoke-interface {v3, v4, v5, v2}, Lcom/android/ims/internal/IImsUtListener;->utConfigurationCallForwardQueried(Lcom/android/ims/internal/IImsUt;I[Landroid/telephony/ims/ImsCallForwardInfo;)V

    goto :goto_2

    .line 338
    .end local v2    # "cfInfoList":[Landroid/telephony/ims/ImsCallForwardInfo;
    :cond_2
    move/from16 v5, p1

    .line 357
    :goto_2
    return-void
.end method

.method public onUtConfigurationCallWaitingQueried(IZ)V
    .locals 4
    .param p1, "reqId"    # I
    .param p2, "status"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 328
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v0}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 329
    sget-object v0, Landroid/telephony/ims/ImsSsInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/os/Parcelable$Creator;->newArray(I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/telephony/ims/ImsSsInfo;

    .line 330
    .local v0, "ssInfoList":[Landroid/telephony/ims/ImsSsInfo;
    new-instance v1, Landroid/telephony/ims/ImsSsInfo;

    const-string v2, ""

    invoke-direct {v1, p2, v2}, Landroid/telephony/ims/ImsSsInfo;-><init>(ILjava/lang/String;)V

    .line 331
    .local v1, "ssInfo":Landroid/telephony/ims/ImsSsInfo;
    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 332
    iget-object v2, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v2}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v3, p1, v0}, Lcom/android/ims/internal/IImsUtListener;->utConfigurationCallWaitingQueried(Lcom/android/ims/internal/IImsUt;I[Landroid/telephony/ims/ImsSsInfo;)V

    .line 334
    .end local v0    # "ssInfoList":[Landroid/telephony/ims/ImsSsInfo;
    .end local v1    # "ssInfo":Landroid/telephony/ims/ImsSsInfo;
    :cond_0
    return-void
.end method

.method public onUtConfigurationQueried(ILandroid/os/Bundle;)V
    .locals 2
    .param p1, "reqId"    # I
    .param p2, "data"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 314
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v0}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 315
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v0}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1, p2}, Lcom/android/ims/internal/IImsUtListener;->utConfigurationQueried(Lcom/android/ims/internal/IImsUt;ILandroid/os/Bundle;)V

    .line 317
    :cond_0
    return-void
.end method

.method public onUtConfigurationQueryFailed(ILandroid/os/Bundle;)V
    .locals 5
    .param p1, "reqId"    # I
    .param p2, "data"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 304
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v0}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 305
    const/4 v0, 0x0

    const-string v1, "errorCode"

    invoke-virtual {p2, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 306
    .local v1, "errorCode":I
    const-string v2, "errorMsg"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 307
    .local v2, "errorMsg":Ljava/lang/String;
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v4, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v4, v1}, Lcom/google/ims/ImsUtImpl;->access$100(Lcom/google/ims/ImsUtImpl;I)I

    move-result v4

    invoke-direct {v3, v4, v0, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(IILjava/lang/String;)V

    move-object v0, v3

    .line 308
    .local v0, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v3, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v3}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v3, v4, p1, v0}, Lcom/android/ims/internal/IImsUtListener;->utConfigurationQueryFailed(Lcom/android/ims/internal/IImsUt;ILandroid/telephony/ims/ImsReasonInfo;)V

    .line 310
    .end local v0    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    .end local v1    # "errorCode":I
    .end local v2    # "errorMsg":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method public onUtConfigurationUpdateFailed(ILandroid/os/Bundle;)V
    .locals 5
    .param p1, "reqId"    # I
    .param p2, "data"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 294
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v0}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 295
    const/4 v0, 0x0

    const-string v1, "errorCode"

    invoke-virtual {p2, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 296
    .local v1, "errorCode":I
    const-string v2, "errorMsg"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 297
    .local v2, "errorMsg":Ljava/lang/String;
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v4, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v4, v1}, Lcom/google/ims/ImsUtImpl;->access$100(Lcom/google/ims/ImsUtImpl;I)I

    move-result v4

    invoke-direct {v3, v4, v0, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(IILjava/lang/String;)V

    move-object v0, v3

    .line 298
    .local v0, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v3, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v3}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v3, v4, p1, v0}, Lcom/android/ims/internal/IImsUtListener;->utConfigurationUpdateFailed(Lcom/android/ims/internal/IImsUt;ILandroid/telephony/ims/ImsReasonInfo;)V

    .line 300
    .end local v0    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    .end local v1    # "errorCode":I
    .end local v2    # "errorMsg":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method public onUtConfigurationUpdated(I)V
    .locals 2
    .param p1, "reqId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v0}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 322
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl$1;->this$0:Lcom/google/ims/ImsUtImpl;

    invoke-static {v0}, Lcom/google/ims/ImsUtImpl;->access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Lcom/android/ims/internal/IImsUtListener;->utConfigurationUpdated(Lcom/android/ims/internal/IImsUt;I)V

    .line 324
    :cond_0
    return-void
.end method
