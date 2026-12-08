.class Lcom/google/ims/ImsSmsImpl$SmsEventListener;
.super Lcom/sec/ims/sms/ISmsServiceEventListener$Stub;
.source "ImsSmsImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/ImsSmsImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SmsEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/ImsSmsImpl;


# direct methods
.method private constructor <init>(Lcom/google/ims/ImsSmsImpl;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-direct {p0}, Lcom/sec/ims/sms/ISmsServiceEventListener$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/ims/ImsSmsImpl;Lcom/google/ims/ImsSmsImpl$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/google/ims/ImsSmsImpl;
    .param p2, "x1"    # Lcom/google/ims/ImsSmsImpl$1;

    .line 256
    invoke-direct {p0, p1}, Lcom/google/ims/ImsSmsImpl$SmsEventListener;-><init>(Lcom/google/ims/ImsSmsImpl;)V

    return-void
.end method


# virtual methods
.method public onReceiveIncomingSMS(ILjava/lang/String;[B)V
    .locals 7
    .param p1, "messageId"    # I
    .param p2, "contentType"    # Ljava/lang/String;
    .param p3, "pdu"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 260
    sget-boolean v0, Lcom/android/internal/telephony/TelephonyFeatures;->SHIP_BUILD:Z

    if-nez v0, :cond_0

    .line 261
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v0}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceiveIncomingSMS messageId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " contentType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " pdu = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 262
    invoke-static {p3}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 261
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    :cond_0
    if-nez p2, :cond_1

    .line 265
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v0}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "contentType is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    return-void

    .line 269
    :cond_1
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v0}, Lcom/google/ims/ImsSmsImpl;->access$300(Lcom/google/ims/ImsSmsImpl;)Landroid/telephony/ims/aidl/IImsSmsListener;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 273
    const/4 v0, 0x0

    .line 275
    .local v0, "format":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/ims/sms/SmsMessage;

    invoke-direct {v1}, Lcom/sec/internal/ims/sms/SmsMessage;-><init>()V

    .line 277
    .local v1, "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    const-string v2, "application/vnd.3gpp.sms"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    .line 278
    const-string v0, "3gpp"

    .line 279
    const/4 v2, 0x2

    invoke-static {v2}, Lcom/google/ims/ImsSmsImpl;->access$402(I)I

    .line 280
    invoke-virtual {v1, p3, v0}, Lcom/sec/internal/ims/sms/SmsMessage;->parseDeliverPdu([BLjava/lang/String;)V

    .line 282
    invoke-virtual {v1}, Lcom/sec/internal/ims/sms/SmsMessage;->getMessageType()I

    move-result v4

    if-ne v4, v3, :cond_2

    .line 283
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v2}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[3GPP] SmsReceived messageId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v2}, Lcom/google/ims/ImsSmsImpl;->access$300(Lcom/google/ims/ImsSmsImpl;)Landroid/telephony/ims/aidl/IImsSmsListener;

    move-result-object v2

    invoke-interface {v2, p1, v0, p3}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSmsReceived(ILjava/lang/String;[B)V

    goto/16 :goto_1

    .line 290
    :cond_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/sms/SmsMessage;->getMessageType()I

    move-result v3

    if-ne v3, v2, :cond_3

    .line 291
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/sms/SmsMessage;->getMessageRef()I

    move-result v3

    invoke-static {v2, v3}, Lcom/google/ims/ImsSmsImpl;->access$500(Lcom/google/ims/ImsSmsImpl;I)I

    move-result v2

    .line 292
    .local v2, "token":I
    iget-object v3, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v3}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[3GPP] SmsStatusReportReceived  messageId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/sms/SmsMessage;->getMessageRef()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " token = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    iget-object v3, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v3}, Lcom/google/ims/ImsSmsImpl;->access$300(Lcom/google/ims/ImsSmsImpl;)Landroid/telephony/ims/aidl/IImsSmsListener;

    move-result-object v3

    invoke-interface {v3, v2, p1, v0, p3}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSmsStatusReportReceived(IILjava/lang/String;[B)V

    .line 294
    iget-object v3, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v3}, Lcom/google/ims/ImsSmsImpl;->access$600(Lcom/google/ims/ImsSmsImpl;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    .end local v2    # "token":I
    goto/16 :goto_1

    .line 296
    :cond_3
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v2}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "unknown message Type!!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 298
    :cond_4
    const-string v2, "application/vnd.3gpp2.sms"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 299
    const-string v0, "3gpp2"

    .line 300
    invoke-static {v3}, Lcom/google/ims/ImsSmsImpl;->access$402(I)I

    .line 301
    invoke-virtual {v1, p3}, Lcom/sec/internal/ims/sms/SmsMessage;->convertToFrameworkSmsFormat([B)[B

    move-result-object v2

    .line 302
    .local v2, "convertedPdu":[B
    invoke-virtual {v1}, Lcom/sec/internal/ims/sms/SmsMessage;->getMsgID()I

    move-result v3

    .line 303
    .local v3, "token":I
    invoke-virtual {v1}, Lcom/sec/internal/ims/sms/SmsMessage;->getMessageType()I

    move-result v4

    const/4 v5, 0x4

    if-ne v4, v5, :cond_6

    .line 304
    sget-boolean v4, Lcom/android/internal/telephony/TelephonyFeatures;->SHIP_BUILD:Z

    if-nez v4, :cond_5

    .line 305
    iget-object v4, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v4}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[3GPP2] MESSAGE_TYPE_DELIVERY_ACK Message Received.. Pdu: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 305
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    :cond_5
    iget-object v4, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v4}, Lcom/google/ims/ImsSmsImpl;->access$300(Lcom/google/ims/ImsSmsImpl;)Landroid/telephony/ims/aidl/IImsSmsListener;

    move-result-object v4

    invoke-virtual {v1}, Lcom/sec/internal/ims/sms/SmsMessage;->getMsgID()I

    move-result v5

    invoke-interface {v4, v3, v5, v0, v2}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSmsStatusReportReceived(IILjava/lang/String;[B)V

    goto :goto_0

    .line 310
    :cond_6
    sget-boolean v4, Lcom/android/internal/telephony/TelephonyFeatures;->SHIP_BUILD:Z

    if-nez v4, :cond_7

    .line 311
    iget-object v4, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v4}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[3GPP2] SmsReceived Pdu: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    :cond_7
    iget-object v4, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v4}, Lcom/google/ims/ImsSmsImpl;->access$300(Lcom/google/ims/ImsSmsImpl;)Landroid/telephony/ims/aidl/IImsSmsListener;

    move-result-object v4

    invoke-interface {v4, v3, v0, v2}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSmsReceived(ILjava/lang/String;[B)V

    .line 315
    .end local v2    # "convertedPdu":[B
    .end local v3    # "token":I
    :goto_0
    goto :goto_1

    .line 316
    :cond_8
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v2}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "unknown message format!!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    :goto_1
    return-void

    .line 270
    .end local v0    # "format":Ljava/lang/String;
    .end local v1    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Sms not ready."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onReceiveSMSAck(IILjava/lang/String;[BI)V
    .locals 9
    .param p1, "messageId"    # I
    .param p2, "reasonCode"    # I
    .param p3, "contentType"    # Ljava/lang/String;
    .param p4, "pdu"    # [B
    .param p5, "retryAfter"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 325
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v0}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceiveSMSAck: messageId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " reasonCode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " contentType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " retryAfter = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v0}, Lcom/google/ims/ImsSmsImpl;->access$300(Lcom/google/ims/ImsSmsImpl;)Landroid/telephony/ims/aidl/IImsSmsListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 332
    const-string v0, "application/vnd.3gpp2.sms"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 333
    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 335
    .local v0, "type":I
    :goto_0
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v1, p1}, Lcom/google/ims/ImsSmsImpl;->access$500(Lcom/google/ims/ImsSmsImpl;I)I

    move-result v1

    .line 336
    .local v1, "token":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    .line 337
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v2}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "cannot find token"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    return-void

    .line 340
    :cond_1
    new-instance v8, Lcom/sec/internal/ims/sms/SmsResponse;

    invoke-direct {v8, p1, p2, p4, v0}, Lcom/sec/internal/ims/sms/SmsResponse;-><init>(II[BI)V

    .line 341
    .local v8, "response":Lcom/sec/internal/ims/sms/SmsResponse;
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v2}, Lcom/google/ims/ImsSmsImpl;->access$700(Lcom/google/ims/ImsSmsImpl;)I

    move-result v3

    move v4, v1

    move v5, p1

    move v6, p2

    move v7, p5

    invoke-static/range {v2 .. v8}, Lcom/google/ims/ImsSmsImpl;->access$800(Lcom/google/ims/ImsSmsImpl;IIIIILcom/sec/internal/ims/sms/SmsResponse;)V

    .line 342
    return-void

    .line 329
    .end local v0    # "type":I
    .end local v1    # "token":I
    .end local v8    # "response":Lcom/sec/internal/ims/sms/SmsResponse;
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Sms not ready."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onReceiveSMSDeliveryReportAck(III)V
    .locals 3
    .param p1, "messageId"    # I
    .param p2, "reasonCode"    # I
    .param p3, "retryAfter"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 347
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v0}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceiveSMSDeliveryReportAck : messageId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " reasonCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " retryAfter "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl$SmsEventListener;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v0}, Lcom/google/ims/ImsSmsImpl;->access$300(Lcom/google/ims/ImsSmsImpl;)Landroid/telephony/ims/aidl/IImsSmsListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 353
    return-void

    .line 350
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Sms not ready."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
