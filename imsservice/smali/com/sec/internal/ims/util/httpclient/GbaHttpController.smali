.class public Lcom/sec/internal/ims/util/httpclient/GbaHttpController;
.super Ljava/lang/Object;
.source "GbaHttpController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static volatile sInstance:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;


# instance fields
.field private mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

.field private mLastAuthInfoMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;",
            ">;"
        }
    .end annotation
.end field

.field request:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    .line 44
    new-instance v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->sInstance:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mLastAuthInfoMap:Ljava/util/HashMap;

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->request:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mLastAuthInfoMap:Ljava/util/HashMap;

    .line 60
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 41
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # I

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->loggingHttpMessage(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/io/IOException;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;
    .param p1, "x1"    # Ljava/io/IOException;

    .line 41
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->gbaFailCallbacksDeQ(Ljava/io/IOException;)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 41
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->useGba(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;
    .param p1, "x1"    # Ljava/lang/String;

    .line 41
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->getNafUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;)Ljava/util/HashMap;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    .line 41
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mLastAuthInfoMap:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;)Lcom/sec/internal/ims/gba/GbaServiceModule;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    .line 41
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    return-object v0
.end method

.method static synthetic access$602(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Lcom/sec/internal/ims/gba/GbaServiceModule;)Lcom/sec/internal/ims/gba/GbaServiceModule;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;
    .param p1, "x1"    # Lcom/sec/internal/ims/gba/GbaServiceModule;

    .line 41
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    return-object p1
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/net/URL;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;
    .param p1, "x1"    # Ljava/net/URL;
    .param p2, "x2"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .param p3, "x3"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .param p4, "x4"    # Ljava/lang/String;
    .param p5, "x5"    # Ljava/lang/String;
    .param p6, "x6"    # Z

    .line 41
    invoke-direct/range {p0 .. p6}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->sendRequestWithAuthorization(Ljava/net/URL;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Z
    .param p4, "x4"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 41
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->gbaCallbacksDeQ(Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;Ljava/lang/String;[B[BZLcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p4, "x4"    # Ljava/lang/String;
    .param p5, "x5"    # Ljava/lang/String;
    .param p6, "x6"    # [B
    .param p7, "x7"    # [B
    .param p8, "x8"    # Z
    .param p9, "x9"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 41
    invoke-direct/range {p0 .. p9}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->sendBsfRequestWithAuthorization(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;Ljava/lang/String;[B[BZLcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    return-void
.end method

.method private buildUrl(IZLjava/lang/String;I)Ljava/lang/String;
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "useTls"    # Z
    .param p3, "bsfIP"    # Ljava/lang/String;
    .param p4, "bsfPort"    # I

    .line 661
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 662
    .local v0, "url":Ljava/lang/StringBuilder;
    const/16 v1, 0x1bb

    if-eq p4, v1, :cond_1

    if-eqz p2, :cond_0

    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SPARK:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 665
    :cond_0
    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 663
    :cond_1
    :goto_0
    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 668
    :goto_1
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3a

    .line 669
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 670
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x2f

    .line 671
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 672
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private gbaCallbacksDeQ(Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 2
    .param p1, "btid"    # Ljava/lang/String;
    .param p2, "gbaKey"    # Ljava/lang/String;
    .param p3, "isGbaSupported"    # Z
    .param p4, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 682
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    iget-object v0, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGbaCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 683
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    iget-object v0, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGbaCallbacks:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;

    .line 684
    .local v0, "gbaCallback":Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;->onComplete(Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 685
    .end local v0    # "gbaCallback":Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;
    goto :goto_0

    .line 686
    :cond_0
    return-void
.end method

.method private gbaFailCallbacksDeQ(Ljava/io/IOException;)V
    .locals 2
    .param p1, "arg1"    # Ljava/io/IOException;

    .line 689
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    iget-object v0, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGbaCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 690
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    iget-object v0, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGbaCallbacks:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;

    .line 691
    .local v0, "gbaCallback":Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;
    invoke-interface {v0, p1}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;->onFail(Ljava/io/IOException;)V

    .line 692
    .end local v0    # "gbaCallback":Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;
    goto :goto_0

    .line 693
    :cond_0
    return-void
.end method

.method public static getInstance()Lcom/sec/internal/ims/util/httpclient/GbaHttpController;
    .locals 1

    .line 63
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->sInstance:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    return-object v0
.end method

.method private getNafUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "url"    # Ljava/lang/String;

    .line 676
    const-string/jumbo v0, "simservs"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 678
    .local v0, "splitStr":[Ljava/lang/String;
    const/4 v1, 0x0

    aget-object v1, v0, v1

    return-object v1
.end method

.method private hidePrivateInfoFromMsg(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "msg"    # Ljava/lang/String;

    .line 716
    invoke-static {}, Lcom/sec/internal/ims/util/os/Debug;->isProductShip()I

    move-result v0

    if-nez v0, :cond_0

    .line 717
    return-object p1

    .line 720
    :cond_0
    move-object v0, p1

    .line 723
    .local v0, "message":Ljava/lang/String;
    const-string/jumbo v1, "sip:+[0-9+-]+"

    const-string/jumbo v2, "sip:xxxxxxxxxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 725
    const-string/jumbo v1, "tel:+[0-9+-]+"

    const-string/jumbo v2, "tel:xxxxxxxxxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 727
    const-string v1, "imei:+[0-9+-]+"

    const-string v2, "imei:xxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 729
    const-string/jumbo v1, "username=\"+[^\"]+"

    const-string/jumbo v2, "username=xxxxxxxxxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 732
    const-string v1, "\"+[0-9+-]+\""

    const-string v2, "\"xxxxxxxxxxxxxxx\""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 734
    const-string/jumbo v1, "target>+.+</.*target"

    const-string/jumbo v2, "target>xxxxxxxxxxxxxxx</target"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 736
    return-object v0
.end method

.method private loggingHttpMessage(Ljava/lang/String;I)V
    .locals 12
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "direction"    # I

    .line 696
    if-nez p1, :cond_0

    .line 697
    return-void

    .line 699
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/os/Debug;->isProductShip()I

    move-result v0

    if-eqz v0, :cond_1

    .line 700
    return-void

    .line 702
    :cond_1
    const-string v0, "HttpRequestParams.*\r\n.*mMethod: "

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 703
    const-string v0, "HttpResponseParams.*\r\n.*mStatusCode="

    const-string v1, "HTTP/1.1 "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 704
    const-string v0, "\r\n.*mUrl: "

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 705
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->hidePrivateInfoFromMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 707
    .local v9, "msg":Ljava/lang/String;
    new-instance v0, Ljava/text/SimpleDateFormat;

    .line 708
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "MM/dd/yyyy HH:mm:ss.SSS"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object v10, v0

    .line 709
    .local v10, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v10, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    .line 710
    .local v11, "timestamp":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getImsDiagMonitor()Lcom/sec/internal/ims/imsservice/imslogger/ImsDiagnosticMonitorNotificationManager;

    move-result-object v0

    const/4 v1, 0x1

    const/16 v3, 0x64

    const-string v6, ""

    const-string v7, ""

    const-string v8, ""

    move-object v2, v9

    move v4, p2

    move-object v5, v11

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/imsservice/imslogger/ImsDiagnosticMonitorNotificationManager;->onIndication(ILjava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 713
    return-void
.end method

.method private makeHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 3
    .param p1, "method"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    .param p2, "url"    # Ljava/lang/String;
    .param p4, "callback"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    .param p5, "requestParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;",
            "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;",
            ")",
            "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;"
        }
    .end annotation

    .line 741
    .local p3, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;-><init>(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)V

    .line 743
    .local v0, "newRequestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    invoke-virtual {p5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 744
    invoke-virtual {p5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setSocketFactory(Ljavax/net/SocketFactory;)V

    .line 747
    :cond_0
    invoke-virtual {p5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getDns()Lcom/squareup/okhttp/Dns;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 748
    invoke-virtual {p5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getDns()Lcom/squareup/okhttp/Dns;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setDns(Lcom/squareup/okhttp/Dns;)V

    .line 751
    :cond_1
    invoke-virtual {p5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPhoneId(I)V

    .line 752
    invoke-virtual {p5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUseTls()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setUseTls(Z)V

    .line 753
    invoke-virtual {p5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getConnectionTimeout()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setConnectionTimeout(J)V

    .line 754
    invoke-virtual {p5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getReadTimeout()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setReadTimeout(J)V

    .line 755
    invoke-virtual {p5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getProxy()Ljava/net/Proxy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setProxy(Ljava/net/Proxy;)V

    .line 756
    invoke-virtual {p5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUseProxy()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setUseProxy(Z)V

    .line 758
    return-object v0
.end method

.method private sendBsfRequestWithAuthorization(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;Ljava/lang/String;[B[BZLcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V
    .locals 21
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "username"    # Ljava/lang/String;
    .param p3, "wwwAuthParsedHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p4, "bsfServer"    # Ljava/lang/String;
    .param p5, "imei"    # Ljava/lang/String;
    .param p6, "gbaType"    # [B
    .param p7, "nafId"    # [B
    .param p8, "isGbaSupported"    # Z
    .param p9, "requestParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 533
    move-object/from16 v10, p0

    move/from16 v11, p8

    sget-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GBA: sendBsfRequestWithAuthorization(): username: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, p2

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 534
    iget-object v0, v10, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getNonce()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p9 .. p9}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v1, v11, v2}, Lcom/sec/internal/ims/gba/GbaServiceModule;->getPassword(Ljava/lang/String;ZI)Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;

    move-result-object v19

    .line 536
    .local v19, "akakeys":Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v8, v0

    .line 537
    .local v8, "requestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "Host"

    move-object/from16 v7, p4

    invoke-interface {v8, v0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GBA-service; 0.1; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v11, :cond_0

    const-string v1, "3gpp-gba-uicc"

    goto :goto_0

    :cond_0
    const-string v1, "3gpp-gba"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "User-Agent"

    invoke-interface {v8, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 539
    const-string v0, "X-TMUS-IMEI"

    move-object/from16 v6, p5

    invoke-interface {v8, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 540
    if-nez v19, :cond_1

    .line 541
    new-instance v0, Ljava/io/IOException;

    const-string v1, "GBA FAIL akakeys null"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->gbaFailCallbacksDeQ(Ljava/io/IOException;)V

    .line 542
    return-void

    .line 544
    :cond_1
    invoke-virtual/range {v19 .. v19}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->getPassword()Ljava/lang/String;

    move-result-object v5

    .line 547
    .local v5, "akaPassword":Ljava/lang/String;
    const-string v0, "dc"

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "Authorization"

    if-eqz v0, :cond_4

    .line 548
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "sendBsfRequestWithAuthorization - AUTH_SQN_FAIL"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    iget-object v0, v10, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/gba/GbaServiceModule;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v4

    .line 550
    .local v4, "simResponse":[B
    const/4 v0, 0x0

    .line 551
    .local v0, "autslen":I
    array-length v2, v4

    const/4 v3, 0x0

    const/4 v12, 0x1

    if-le v2, v12, :cond_3

    .line 552
    aget-byte v20, v4, v12

    .line 559
    .end local v0    # "autslen":I
    .local v20, "autslen":I
    if-lez v20, :cond_2

    .line 560
    new-instance v0, Ljava/lang/String;

    add-int/lit8 v2, v20, 0x2

    const/4 v3, 0x2

    invoke-static {v4, v3, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    invoke-static {v2}, Lorg/apache/commons/codec/binary/Base64;->encodeBase64([B)[B

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([B)V

    move-object/from16 v17, v0

    .line 566
    .local v17, "auts":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getRealm()Ljava/lang/String;

    move-result-object v14

    const-string v13, ""

    const-string v15, "GET"

    const-string v16, "/"

    move-object/from16 v12, p2

    move-object/from16 v18, p3

    invoke-static/range {v12 .. v18}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v8, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 568
    new-instance v12, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$4;

    move-object v0, v12

    move-object/from16 v1, p0

    move/from16 v2, p8

    move-object/from16 v3, p1

    move-object v13, v4

    .end local v4    # "simResponse":[B
    .local v13, "simResponse":[B
    move-object/from16 v4, p2

    move-object v14, v5

    .end local v5    # "akaPassword":Ljava/lang/String;
    .local v14, "akaPassword":Ljava/lang/String;
    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object v15, v8

    .end local v8    # "requestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v15, "requestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v8, p7

    move-object/from16 v9, p9

    invoke-direct/range {v0 .. v9}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$4;-><init>(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B[BLcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 609
    .end local v13    # "simResponse":[B
    .end local v17    # "auts":Ljava/lang/String;
    .end local v20    # "autslen":I
    .local v0, "BsfRequestCallback":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    move-object v6, v0

    goto :goto_1

    .line 562
    .end local v0    # "BsfRequestCallback":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    .end local v14    # "akaPassword":Ljava/lang/String;
    .end local v15    # "requestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v4    # "simResponse":[B
    .restart local v5    # "akaPassword":Ljava/lang/String;
    .restart local v8    # "requestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v20    # "autslen":I
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    const-string v1, "Invalid autslen."

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 563
    invoke-direct {v10, v3}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->gbaFailCallbacksDeQ(Ljava/io/IOException;)V

    .line 564
    return-void

    .line 554
    .end local v20    # "autslen":I
    .local v0, "autslen":I
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    const-string v2, "Invalid simResponse."

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    invoke-direct {v10, v3}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->gbaFailCallbacksDeQ(Ljava/io/IOException;)V

    .line 556
    return-void

    .line 610
    .end local v0    # "autslen":I
    .end local v4    # "simResponse":[B
    :cond_4
    move-object v14, v5

    move-object v15, v8

    .end local v5    # "akaPassword":Ljava/lang/String;
    .end local v8    # "requestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v14    # "akaPassword":Ljava/lang/String;
    .restart local v15    # "requestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual/range {v19 .. v19}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->getPassword()Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getRealm()Ljava/lang/String;

    move-result-object v5

    const-string v6, "GET"

    const-string v7, "/"

    move-object/from16 v3, p2

    move-object/from16 v8, p3

    invoke-static/range {v3 .. v8}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v15, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 612
    new-instance v8, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;

    move-object v0, v8

    move-object/from16 v1, p0

    move/from16 v2, p8

    move-object/from16 v3, p3

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-object/from16 v6, v19

    move-object/from16 v7, p9

    invoke-direct/range {v0 .. v7}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;-><init>(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;ZLcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;[B[BLcom/sec/internal/ims/gba/GbaServiceModule$GbaData;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    move-object v6, v0

    .line 654
    .local v6, "BsfRequestCallback":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object v3, v15

    move-object v4, v6

    move-object/from16 v5, p9

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->makeHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v0

    .line 656
    .local v0, "bsfRequestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 657
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v10, v1, v2}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->loggingHttpMessage(Ljava/lang/String;I)V

    .line 658
    return-void
.end method

.method private sendRequestWithAuthorization(Ljava/net/URL;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 28
    .param p1, "url"    # Ljava/net/URL;
    .param p2, "requestParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .param p3, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .param p4, "username"    # Ljava/lang/String;
    .param p5, "password"    # Ljava/lang/String;
    .param p6, "gbaUicc"    # Z

    .line 218
    move-object/from16 v7, p0

    sget-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    const-string v1, "GBA: sendRequestWithAuthorization()"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getHeaders()Ljava/util/Map;

    move-result-object v8

    .line 223
    .local v8, "responseHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const-string v0, "WWW-Authenticate"

    invoke-interface {v8, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 224
    .local v1, "wwwAuthHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v9, v1

    goto :goto_1

    .line 225
    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/List;

    move-object v9, v1

    .line 227
    .end local v1    # "wwwAuthHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v9, "wwwAuthHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_1
    if-eqz v9, :cond_13

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    move-object/from16 v2, p2

    goto/16 :goto_b

    .line 233
    :cond_2
    new-instance v0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;-><init>()V

    move-object v10, v0

    .line 234
    .local v10, "wwwAuthHeaderParser":Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;
    const/4 v11, 0x0

    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/lang/String;

    .line 235
    .local v12, "headerValue":Ljava/lang/String;
    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->parseHeaderValue(Ljava/lang/String;)Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    move-result-object v13

    .line 236
    .local v13, "wwwAuthParsedHeader":Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    invoke-virtual {v13}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getRealm()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {v13}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getQop()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    move-object/from16 v2, p2

    goto/16 :goto_a

    .line 240
    :cond_3
    invoke-virtual {v13}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getRealm()Ljava/lang/String;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    .line 241
    .local v14, "realms":[Ljava/lang/String;
    const-string v0, ""

    .line 242
    .local v0, "realm":Ljava/lang/String;
    invoke-virtual {v13}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getRealm()Ljava/lang/String;

    move-result-object v15

    .line 244
    .local v15, "fqdn":Ljava/lang/String;
    array-length v1, v14

    move v2, v11

    :goto_2
    if-ge v2, v1, :cond_6

    aget-object v3, v14, v2

    .line 245
    .local v3, "val":Ljava/lang/String;
    const-string/jumbo v4, "uicc"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    if-eqz p6, :cond_4

    .line 246
    move-object v0, v3

    .line 247
    move-object/from16 v26, v0

    goto :goto_3

    .line 248
    :cond_4
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    if-nez p6, :cond_5

    .line 249
    move-object v0, v3

    .line 250
    move-object/from16 v26, v0

    goto :goto_3

    .line 244
    .end local v3    # "val":Ljava/lang/String;
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_6
    move-object/from16 v26, v0

    .line 256
    .end local v0    # "realm":Ljava/lang/String;
    .local v26, "realm":Ljava/lang/String;
    :goto_3
    iget-object v0, v7, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mLastAuthInfoMap:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v2}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->getNafUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;

    .line 257
    .local v6, "lastAuthInfo":Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;
    iget-object v5, v6, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->digestAuth:Lcom/sec/internal/ims/util/httpclient/DigestAuth;

    .line 258
    .local v5, "digestAuth":Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    invoke-virtual {v13}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getQop()Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v27

    .line 259
    .local v27, "qop":[Ljava/lang/String;
    iget-object v0, v6, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->nextNonce:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 260
    iget-object v0, v6, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->nextNonce:Ljava/lang/String;

    invoke-virtual {v13, v0}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->setNonce(Ljava/lang/String;)V

    .line 263
    :cond_7
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getMethod()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->PUT:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string v2, "/"

    if-ne v0, v1, :cond_a

    .line 264
    invoke-virtual/range {p1 .. p1}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_8
    invoke-virtual/range {p1 .. p1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 265
    .local v0, "fullUrl":Ljava/lang/String;
    :goto_4
    nop

    .line 266
    invoke-virtual {v13}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getNonce()Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getMethodString()Ljava/lang/String;

    move-result-object v21

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    move-object/from16 v22, v2

    goto :goto_5

    :cond_9
    move-object/from16 v22, v0

    .line 267
    :goto_5
    invoke-virtual {v13}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getAlgorithm()Ljava/lang/String;

    move-result-object v23

    aget-object v24, v27, v11

    new-instance v1, Ljava/lang/String;

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPostBody()Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getData()[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    .line 265
    move-object/from16 v16, v5

    move-object/from16 v17, p4

    move-object/from16 v18, p5

    move-object/from16 v19, v26

    move-object/from16 v25, v1

    invoke-virtual/range {v16 .. v25}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->setDigestAuth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    .end local v0    # "fullUrl":Ljava/lang/String;
    goto :goto_7

    .line 269
    :cond_a
    nop

    .line 270
    invoke-virtual {v13}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getNonce()Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getMethodString()Ljava/lang/String;

    move-result-object v21

    invoke-virtual/range {p1 .. p1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    move-object/from16 v22, v2

    goto :goto_6

    :cond_b
    invoke-virtual/range {p1 .. p1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v22, v0

    .line 271
    :goto_6
    invoke-virtual {v13}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getAlgorithm()Ljava/lang/String;

    move-result-object v23

    aget-object v24, v27, v11

    .line 269
    move-object/from16 v16, v5

    move-object/from16 v17, p4

    move-object/from16 v18, p5

    move-object/from16 v19, v26

    invoke-virtual/range {v16 .. v24}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->setDigestAuth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    :goto_7
    invoke-static {v5, v13}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getAuthorizationHeader(Lcom/sec/internal/ims/util/httpclient/DigestAuth;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;)Ljava/lang/String;

    move-result-object v4

    .line 276
    .local v4, "authHeader":Ljava/lang/String;
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v3, v0

    .line 277
    .local v3, "nafRequestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "Host"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "User-Agent"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    const-string v0, "Authorization"

    invoke-interface {v3, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    const-string v0, "Accept"

    const-string v1, "*/*"

    invoke-interface {v3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtUtils;->getAccpetEncoding(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Accept-Encoding"

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getMethod()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->PUT:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    if-ne v0, v1, :cond_c

    .line 284
    iget-object v0, v6, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->etag:Ljava/lang/String;

    const-string v1, "If-Match"

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "Content-Type"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    :cond_c
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "X-TMUS-IMEI"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 289
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    :cond_d
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "X-3GPP-Intended-Identity"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 292
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    :cond_e
    new-instance v16, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v17, v3

    .end local v3    # "nafRequestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v17, "nafRequestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v3, p2

    move-object/from16 v18, v4

    .end local v4    # "authHeader":Ljava/lang/String;
    .local v18, "authHeader":Ljava/lang/String;
    move-object/from16 v4, p4

    move-object/from16 v19, v5

    .end local v5    # "digestAuth":Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    .local v19, "digestAuth":Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    move-object/from16 v5, p5

    move-object/from16 v20, v6

    .end local v6    # "lastAuthInfo":Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;
    .local v20, "lastAuthInfo":Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;
    move-object v6, v15

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;-><init>(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/net/URL;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v4, v16

    .line 424
    .local v4, "nafRequestCallback":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getMethod()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUrl()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    move-object/from16 v3, v17

    move-object/from16 v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->makeHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v0

    .line 426
    .local v0, "nafRequestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getMethod()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->PUT:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    if-ne v1, v2, :cond_f

    .line 427
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPostBody()Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPostBody(Lcom/sec/internal/ims/util/httpclient/HttpPostBody;)V

    .line 430
    :cond_f
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getDns()Lcom/squareup/okhttp/Dns;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 431
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getIpVersion()I

    move-result v1

    if-lez v1, :cond_10

    .line 432
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getDns()Lcom/squareup/okhttp/Dns;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/util/httpclient/DnsController;

    .line 433
    .local v1, "dns":Lcom/sec/internal/ims/util/httpclient/DnsController;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/httpclient/DnsController;->setNaf(Z)V

    .line 434
    move-object/from16 v2, p2

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setDns(Lcom/squareup/okhttp/Dns;)V

    goto :goto_8

    .line 431
    .end local v1    # "dns":Lcom/sec/internal/ims/util/httpclient/DnsController;
    :cond_10
    move-object/from16 v2, p2

    .line 436
    :goto_8
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getDns()Lcom/squareup/okhttp/Dns;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setDns(Lcom/squareup/okhttp/Dns;)V

    goto :goto_9

    .line 430
    :cond_11
    move-object/from16 v2, p2

    .line 439
    :goto_9
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 440
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v1, v11}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->loggingHttpMessage(Ljava/lang/String;I)V

    .line 441
    return-void

    .line 236
    .end local v0    # "nafRequestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .end local v4    # "nafRequestCallback":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    .end local v14    # "realms":[Ljava/lang/String;
    .end local v15    # "fqdn":Ljava/lang/String;
    .end local v17    # "nafRequestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v18    # "authHeader":Ljava/lang/String;
    .end local v19    # "digestAuth":Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    .end local v20    # "lastAuthInfo":Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;
    .end local v26    # "realm":Ljava/lang/String;
    .end local v27    # "qop":[Ljava/lang/String;
    :cond_12
    move-object/from16 v2, p2

    .line 237
    :goto_a
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v0

    new-instance v1, Ljava/io/IOException;

    const-string/jumbo v3, "realm or Qop is null"

    invoke-direct {v1, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;->onFail(Ljava/io/IOException;)V

    .line 238
    return-void

    .line 227
    .end local v10    # "wwwAuthHeaderParser":Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;
    .end local v12    # "headerValue":Ljava/lang/String;
    .end local v13    # "wwwAuthParsedHeader":Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    :cond_13
    move-object/from16 v2, p2

    .line 228
    :goto_b
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendRequestWithAuthorization(): missing header: WWW-Authenticate"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v0

    move-object/from16 v1, p3

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;->onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 230
    return-void
.end method

.method private useGba(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Z
    .locals 5
    .param p1, "requestParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 444
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    .line 445
    .local v0, "headers":Ljava/util/Map;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 446
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "useGba(): no headers"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    return v1

    .line 449
    :cond_0
    const-string v2, "User-Agent"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 450
    .local v2, "userAgent":Ljava/lang/String;
    if-nez v2, :cond_1

    .line 451
    sget-object v3, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "useGba(): no headerUser-Agent"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    return v1

    .line 454
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "useGba(): User-Agent: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    const-string v1, "3gpp-gba"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    return v1
.end method


# virtual methods
.method public clearLastAuthInfo()V
    .locals 2

    .line 67
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    const-string v1, "clearLastAuthInfo()"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mLastAuthInfoMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 69
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGbaService()Lcom/sec/internal/ims/gba/GbaServiceModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->initGbaAccessibleObj()Z

    .line 70
    return-void
.end method

.method public execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V
    .locals 11
    .param p1, "requestParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 73
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUrl()Ljava/lang/String;

    move-result-object v8

    .line 74
    .local v8, "url":Ljava/lang/String;
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->request:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 75
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->mLastAuthInfoMap:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v8}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->getNafUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;

    .line 77
    .local v9, "lastAuthInfo":Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;
    if-eqz v9, :cond_1

    iget-object v0, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->btid:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->LifeTime:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 80
    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1

    .line 84
    .local v2, "tUrl":Ljava/net/URL;
    nop

    .line 86
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    const-string v1, "execute(): send exist BTID and gbaKey."

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    new-instance v0, Ljava/text/SimpleDateFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v3, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    invoke-direct {v0, v3, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object v10, v0

    .line 88
    .local v10, "sdf":Ljava/text/SimpleDateFormat;
    const-string v0, "GMT"

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 89
    const/4 v1, 0x0

    .line 91
    .local v1, "keyLifeTime":Ljava/util/Date;
    const/4 v3, 0x0

    :try_start_1
    iget-object v0, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->LifeTime:Ljava/lang/String;

    invoke-virtual {v10, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0
    :try_end_1
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v1, v0

    .line 100
    goto :goto_0

    .line 92
    :catch_0
    move-exception v0

    .line 93
    .local v0, "e1":Ljava/text/ParseException;
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 94
    iput-object v3, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->btid:Ljava/lang/String;

    .line 95
    iput-object v3, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->gbaKey:Ljava/lang/String;

    .line 96
    iput-object v3, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->lastNafResult:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 97
    iput-object v3, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->digestAuth:Lcom/sec/internal/ims/util/httpclient/DigestAuth;

    .line 98
    iput-object v3, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->nextNonce:Ljava/lang/String;

    .line 99
    iput-object v3, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->LifeTime:Ljava/lang/String;

    move-object v0, v1

    .line 102
    .end local v1    # "keyLifeTime":Ljava/util/Date;
    .local v0, "keyLifeTime":Ljava/util/Date;
    :goto_0
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->isKeyExpired(Ljava/util/Date;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 103
    iget-object v4, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->lastNafResult:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    iget-object v5, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->btid:Ljava/lang/String;

    iget-object v6, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->gbaKey:Ljava/lang/String;

    const/4 v7, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->sendRequestWithAuthorization(Ljava/net/URL;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 104
    return-void

    .line 106
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    const-string v4, "Btid LifeTime expired"

    invoke-static {v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    iput-object v3, v9, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->LifeTime:Ljava/lang/String;

    goto :goto_1

    .line 81
    .end local v0    # "keyLifeTime":Ljava/util/Date;
    .end local v2    # "tUrl":Ljava/net/URL;
    .end local v10    # "sdf":Ljava/text/SimpleDateFormat;
    :catch_1
    move-exception v0

    .line 82
    .local v0, "e":Ljava/net/MalformedURLException;
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 83
    return-void

    .line 111
    .end local v0    # "e":Ljava/net/MalformedURLException;
    :cond_1
    :goto_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    .line 112
    .local v0, "requestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getMethod()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v7

    .line 113
    .local v7, "method":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    new-instance v5, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;

    invoke-direct {v5, p0, p1}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;-><init>(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 206
    .local v5, "NafRequestCallback":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    move-object v1, p0

    move-object v2, v7

    move-object v3, v8

    move-object v4, v0

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->makeHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v1

    .line 208
    .local v1, "NafRequestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPostBody()Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 209
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPostBody()Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPostBody(Lcom/sec/internal/ims/util/httpclient/HttpPostBody;)V

    .line 212
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 213
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->loggingHttpMessage(Ljava/lang/String;I)V

    .line 214
    return-void
.end method

.method public isKeyExpired(Ljava/util/Date;)Z
    .locals 11
    .param p1, "keyLifeTime"    # Ljava/util/Date;

    .line 461
    new-instance v0, Ljava/text/SimpleDateFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v2, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 462
    .local v0, "sdf":Ljava/text/SimpleDateFormat;
    const/4 v1, 0x0

    .line 463
    .local v1, "threshold":I
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    .line 464
    .local v2, "currentdate":Ljava/util/Date;
    const-string v3, "GMT"

    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 465
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    int-to-long v7, v1

    const-wide/16 v9, 0x3e8

    mul-long/2addr v7, v9

    add-long/2addr v5, v7

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 466
    const/4 v3, 0x0

    return v3

    .line 468
    :cond_0
    const/4 v3, 0x1

    return v3
.end method

.method public sendBsfRequest(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[B[BZLcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V
    .locals 17
    .param p1, "bsfServer"    # Ljava/lang/String;
    .param p2, "bsfPort"    # I
    .param p3, "username"    # Ljava/lang/String;
    .param p4, "imei"    # Ljava/lang/String;
    .param p5, "realm"    # Ljava/lang/String;
    .param p6, "gbaType"    # [B
    .param p7, "nafId"    # [B
    .param p8, "isGbaSupported"    # Z
    .param p9, "requestParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 474
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-virtual/range {p9 .. p9}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPhoneId()I

    move-result v0

    invoke-virtual/range {p9 .. p9}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUseTls()Z

    move-result v1

    move/from16 v12, p2

    invoke-direct {v10, v0, v1, v11, v12}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->buildUrl(IZLjava/lang/String;I)Ljava/lang/String;

    move-result-object v13

    .line 476
    .local v13, "url":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->TAG:Ljava/lang/String;

    const-string v1, "GBA: sendBsfRequest()"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 477
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v14, v0

    .line 478
    .local v14, "requestHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "Host"

    invoke-interface {v14, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GBA-service; 0.1; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p8, :cond_0

    const-string v1, "3gpp-gba-uicc"

    goto :goto_0

    :cond_0
    const-string v1, "3gpp-gba"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "User-Agent"

    invoke-interface {v14, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 480
    const-string v0, "X-TMUS-IMEI"

    move-object/from16 v15, p4

    invoke-interface {v14, v0, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    const-string v0, ""

    const-string v1, "/"

    move-object/from16 v9, p3

    move-object/from16 v8, p5

    invoke-static {v9, v8, v1, v0, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Authorization"

    invoke-interface {v14, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 482
    new-instance v16, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$3;

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    move/from16 v2, p8

    move-object v3, v13

    move-object/from16 v4, p3

    move-object/from16 v5, p1

    move-object/from16 v6, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p9

    invoke-direct/range {v0 .. v9}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$3;-><init>(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B[BLcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    move-object/from16 v4, v16

    .line 524
    .local v4, "BsfRequestCallback":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-object/from16 v0, p0

    move-object v2, v13

    move-object v3, v14

    move-object/from16 v5, p9

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->makeHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v0

    .line 526
    .local v0, "bsfRequestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 527
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v10, v1, v2}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->loggingHttpMessage(Ljava/lang/String;I)V

    .line 528
    return-void
.end method
