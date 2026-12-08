.class public Lcom/google/ims/ImsUtImpl;
.super Lcom/android/ims/internal/IImsUt$Stub;
.source "ImsUtImpl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ImsUtImpl"


# instance fields
.field private mListener:Lcom/android/ims/internal/IImsUtListener;

.field private mPhoneId:I

.field private mUtEventListener:Lcom/sec/ims/ss/IImsUtEventListener;

.field private mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;


# direct methods
.method public constructor <init>(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 27
    invoke-direct {p0}, Lcom/android/ims/internal/IImsUt$Stub;-><init>()V

    .line 23
    const/4 v0, -0x1

    iput v0, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    .line 24
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 25
    iput-object v0, p0, Lcom/google/ims/ImsUtImpl;->mListener:Lcom/android/ims/internal/IImsUtListener;

    .line 290
    new-instance v0, Lcom/google/ims/ImsUtImpl$1;

    invoke-direct {v0, p0}, Lcom/google/ims/ImsUtImpl$1;-><init>(Lcom/google/ims/ImsUtImpl;)V

    iput-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtEventListener:Lcom/sec/ims/ss/IImsUtEventListener;

    .line 28
    iput p1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "created with Phone Id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsUtImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    const-class v1, Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 31
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/ss/UtServiceModule;

    iput-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 32
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-eqz v0, :cond_0

    .line 33
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    iget-object v2, p0, Lcom/google/ims/ImsUtImpl;->mUtEventListener:Lcom/sec/ims/ss/IImsUtEventListener;

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->registerForUtEvent(ILcom/sec/ims/ss/IImsUtEventListener;)V

    .line 35
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/google/ims/ImsUtImpl;)Lcom/android/ims/internal/IImsUtListener;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsUtImpl;

    .line 20
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mListener:Lcom/android/ims/internal/IImsUtListener;

    return-object v0
.end method

.method static synthetic access$100(Lcom/google/ims/ImsUtImpl;I)I
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsUtImpl;
    .param p1, "x1"    # I

    .line 20
    invoke-direct {p0, p1}, Lcom/google/ims/ImsUtImpl;->convertErrorReasonToFw(I)I

    move-result v0

    return v0
.end method

.method private convertErrorReasonToFw(I)I
    .locals 2
    .param p1, "error"    # I

    .line 270
    const/4 v0, 0x0

    .line 271
    .local v0, "errReason":I
    const/16 v1, 0x193

    if-eq p1, v1, :cond_3

    const/16 v1, 0x194

    if-eq p1, v1, :cond_2

    const/16 v1, 0x198

    if-eq p1, v1, :cond_1

    const/16 v1, 0x1389

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 279
    :cond_0
    const/16 v0, 0x325

    .line 280
    goto :goto_0

    .line 273
    :cond_1
    const/16 v0, 0x324

    .line 274
    goto :goto_0

    .line 282
    :cond_2
    const/16 v0, 0x321

    .line 283
    goto :goto_0

    .line 276
    :cond_3
    const/16 v0, 0x323

    .line 277
    nop

    .line 287
    :goto_0
    return v0
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 42
    const-string v0, "ImsUtImpl"

    const-string v1, "close"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    return-void
.end method

.method public isUssdEnabled()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 265
    const-string v0, "ImsUtImpl"

    const-string v1, "isUssdEnabled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->isUssdEnabled(I)Z

    move-result v0

    return v0
.end method

.method public queryCLIP()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 101
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "queryCLIP"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 103
    const/4 v0, -0x1

    return v0

    .line 105
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->queryCLIP(I)I

    move-result v0

    return v0
.end method

.method public queryCLIR()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 89
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "queryCLIR"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 91
    const/4 v0, -0x1

    return v0

    .line 93
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->queryCLIR(I)I

    move-result v0

    return v0
.end method

.method public queryCOLP()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 125
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "queryCOLP"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 127
    const/4 v0, -0x1

    return v0

    .line 129
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->queryCOLP(I)I

    move-result v0

    return v0
.end method

.method public queryCOLR()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 113
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "queryCOLR"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 115
    const/4 v0, -0x1

    return v0

    .line 117
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->queryCOLR(I)I

    move-result v0

    return v0
.end method

.method public queryCallBarring(I)I
    .locals 3
    .param p1, "cbType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "queryCallBarring cbType"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsUtImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 54
    const/4 v0, -0x1

    return v0

    .line 56
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    const/16 v2, 0xff

    invoke-virtual {v0, v1, p1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->queryCallBarring(III)I

    move-result v0

    return v0
.end method

.method public queryCallBarringForServiceClass(II)I
    .locals 2
    .param p1, "cbType"    # I
    .param p2, "serviceClass"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 247
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 248
    const/4 v0, -0x1

    return v0

    .line 250
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1, p1, p2}, Lcom/sec/internal/ims/ss/UtServiceModule;->queryCallBarring(III)I

    move-result v0

    return v0
.end method

.method public queryCallForward(ILjava/lang/String;)I
    .locals 2
    .param p1, "condition"    # I
    .param p2, "number"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "queryCallForward condition "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " number "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsUtImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 67
    const/4 v0, -0x1

    return v0

    .line 69
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1, p1, p2}, Lcom/sec/internal/ims/ss/UtServiceModule;->queryCallForward(IILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public queryCallWaiting()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 77
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "queryCallWaiting"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 79
    const/4 v0, -0x1

    return v0

    .line 81
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->queryCallWaiting(I)I

    move-result v0

    return v0
.end method

.method public setListener(Lcom/android/ims/internal/IImsUtListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/android/ims/internal/IImsUtListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 240
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "setListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    iput-object p1, p0, Lcom/google/ims/ImsUtImpl;->mListener:Lcom/android/ims/internal/IImsUtListener;

    .line 242
    return-void
.end method

.method public transact(Landroid/os/Bundle;)I
    .locals 2
    .param p1, "ssInfo"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 137
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "transact"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 139
    return v1

    .line 142
    :cond_0
    return v1
.end method

.method public updateCLIP(Z)I
    .locals 2
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 202
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "updateCLIP"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 204
    const/4 v0, -0x1

    return v0

    .line 207
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCLIP(IZ)I

    move-result v0

    return v0
.end method

.method public updateCLIR(I)I
    .locals 2
    .param p1, "clirMode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 189
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "updateCLIR"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 191
    const/4 v0, -0x1

    return v0

    .line 194
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCLIR(II)I

    move-result v0

    return v0
.end method

.method public updateCOLP(Z)I
    .locals 2
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 228
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "updateCOLP"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 230
    const/4 v0, -0x1

    return v0

    .line 232
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCOLP(IZ)I

    move-result v0

    return v0
.end method

.method public updateCOLR(I)I
    .locals 2
    .param p1, "presentation"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 215
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "updateCOLR"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 217
    const/4 v0, -0x1

    return v0

    .line 220
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCOLR(II)I

    move-result v0

    return v0
.end method

.method public updateCallBarring(II[Ljava/lang/String;)I
    .locals 9
    .param p1, "cbType"    # I
    .param p2, "action"    # I
    .param p3, "barrList"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 151
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "updateCallBarring"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iget-object v2, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v2, :cond_0

    .line 153
    const/4 v0, -0x1

    return v0

    .line 155
    :cond_0
    iget v3, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    const/16 v6, 0xff

    const/4 v7, 0x0

    move v4, p1

    move v5, p2

    move-object v8, p3

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCallBarring(IIIILjava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public updateCallBarringForServiceClass(II[Ljava/lang/String;I)I
    .locals 9
    .param p1, "cbType"    # I
    .param p2, "action"    # I
    .param p3, "barrList"    # [Ljava/lang/String;
    .param p4, "serviceClass"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 255
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "updateCallBarringForServiceClass"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    iget-object v2, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v2, :cond_0

    .line 258
    const/4 v0, -0x1

    return v0

    .line 260
    :cond_0
    iget v3, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    const/4 v7, 0x0

    move v4, p1

    move v5, p2

    move v6, p4

    move-object v8, p3

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCallBarring(IIIILjava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public updateCallForward(IILjava/lang/String;II)I
    .locals 9
    .param p1, "action"    # I
    .param p2, "condition"    # I
    .param p3, "number"    # Ljava/lang/String;
    .param p4, "serviceClass"    # I
    .param p5, "timeSeconds"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 164
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "updateCallForward"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iget-object v2, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v2, :cond_0

    .line 166
    const/4 v0, -0x1

    return v0

    .line 168
    :cond_0
    iget v3, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    move v4, p1

    move v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCallForward(IIILjava/lang/String;II)I

    move-result v0

    return v0
.end method

.method public updateCallWaiting(ZI)I
    .locals 2
    .param p1, "enable"    # Z
    .param p2, "serviceClass"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 177
    const-string v0, "ImsUtImpl"

    const-string/jumbo v1, "updateCallWaiting"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    iget-object v0, p0, Lcom/google/ims/ImsUtImpl;->mUtService:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-nez v0, :cond_0

    .line 179
    const/4 v0, -0x1

    return v0

    .line 181
    :cond_0
    iget v1, p0, Lcom/google/ims/ImsUtImpl;->mPhoneId:I

    invoke-virtual {v0, v1, p1, p2}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCallWaiting(IZI)I

    move-result v0

    return v0
.end method
