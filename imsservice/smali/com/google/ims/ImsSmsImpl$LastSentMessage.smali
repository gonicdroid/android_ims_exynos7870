.class public final Lcom/google/ims/ImsSmsImpl$LastSentMessage;
.super Ljava/lang/Object;
.source "ImsSmsImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/ImsSmsImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1c
    name = "LastSentMessage"
.end annotation


# instance fields
.field public mContentType:Ljava/lang/String;

.field public mDestAddress:Ljava/lang/String;

.field public mMessageId:I

.field public mPdu:[B

.field public mRetryCount:I

.field public mSendToken:I

.field public mSmsreponse:Lcom/sec/internal/ims/sms/SmsResponse;

.field public mStatusReportRequested:Z


# direct methods
.method public constructor <init>(II)V
    .locals 0
    .param p1, "token"    # I
    .param p2, "retryCount"    # I

    .line 1229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1230
    iput p1, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mSendToken:I

    .line 1231
    iput p2, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    .line 1232
    return-void
.end method


# virtual methods
.method public getContentType()Ljava/lang/String;
    .locals 1

    .line 1259
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mContentType:Ljava/lang/String;

    return-object v0
.end method

.method public getDestAddr()Ljava/lang/String;
    .locals 1

    .line 1275
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mDestAddress:Ljava/lang/String;

    return-object v0
.end method

.method public getMessageId()I
    .locals 1

    .line 1251
    iget v0, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mMessageId:I

    return v0
.end method

.method public getRetryCount()I
    .locals 1

    .line 1263
    iget v0, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    return v0
.end method

.method public getStatusReportRequested()Z
    .locals 1

    .line 1279
    iget-boolean v0, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mStatusReportRequested:Z

    return v0
.end method

.method public getToken()I
    .locals 1

    .line 1255
    iget v0, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mSendToken:I

    return v0
.end method

.method public setContentType(Ljava/lang/String;)V
    .locals 0
    .param p1, "contentType"    # Ljava/lang/String;

    .line 1247
    iput-object p1, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mContentType:Ljava/lang/String;

    .line 1248
    return-void
.end method

.method public setDestAddr(Ljava/lang/String;)V
    .locals 0
    .param p1, "destAddr"    # Ljava/lang/String;

    .line 1271
    iput-object p1, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mDestAddress:Ljava/lang/String;

    .line 1272
    return-void
.end method

.method public setMessageId(I)V
    .locals 0
    .param p1, "tpmr"    # I

    .line 1239
    iput p1, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mMessageId:I

    .line 1240
    return-void
.end method

.method public setPdu([B)V
    .locals 0
    .param p1, "pdu"    # [B

    .line 1243
    iput-object p1, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mPdu:[B

    .line 1244
    return-void
.end method

.method public setStatusReportRequested(Z)V
    .locals 0
    .param p1, "flag"    # Z

    .line 1283
    iput-boolean p1, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mStatusReportRequested:Z

    .line 1284
    return-void
.end method

.method public setToken(I)V
    .locals 0
    .param p1, "token"    # I

    .line 1267
    iput p1, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mSendToken:I

    .line 1268
    return-void
.end method

.method public storeSmsReponse(Lcom/sec/internal/ims/sms/SmsResponse;)V
    .locals 0
    .param p1, "smsreponse"    # Lcom/sec/internal/ims/sms/SmsResponse;

    .line 1235
    iput-object p1, p0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mSmsreponse:Lcom/sec/internal/ims/sms/SmsResponse;

    .line 1236
    return-void
.end method
