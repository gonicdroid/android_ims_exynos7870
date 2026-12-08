.class public Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$EventListener;
.super Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
.source "ResipRegistrationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1994
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$EventListener;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 2

    .line 1997
    const-string v0, "ResipRegiMgr"

    const-string v1, "onConnected:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1999
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$EventListener;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const/16 v1, 0x6a

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendEmptyMessage(I)Z

    .line 2000
    return-void
.end method

.method public onDnsResponse(Ljava/lang/String;Ljava/util/List;II)V
    .locals 8
    .param p1, "hostname"    # Ljava/lang/String;
    .param p3, "port"    # I
    .param p4, "handle"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II)V"
        }
    .end annotation

    .line 2038
    .local p2, "ipAddrList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDnsResponse: hostname "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ipAddrList "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " port "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2040
    invoke-static {p4}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getRegistrationTasks()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2041
    .local v2, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->RESOLVING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v3, v4, :cond_7

    .line 2042
    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->RESOLVED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 2043
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v3, v2, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->checkValidPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 2044
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_1

    const v3, 0xffff

    if-le p3, v3, :cond_0

    goto :goto_1

    .line 2047
    :cond_0
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v3, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->updatePcscfIpList(Ljava/util/List;)V

    .line 2049
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3, p3}, Lcom/sec/ims/settings/ImsProfile;->setSipPort(I)V

    .line 2050
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDnsQueryRetryCount(I)V

    goto :goto_2

    .line 2045
    :cond_1
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$EventListener;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iput-boolean v4, v3, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mAresLookupRequired:Z

    .line 2053
    :goto_2
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 2056
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$EventListener;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iget-object v3, v3, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    .line 2057
    .local v3, "rcsAs":Ljava/lang/String;
    iget-object v4, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_3

    .line 2058
    :cond_2
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v4

    const/16 v5, 0x12

    if-eq v4, v5, :cond_4

    :cond_3
    nop

    .line 2059
    const-string v4, "jibe"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 2060
    :cond_4
    const-string v4, "onDnsResponse: stop EVENT_TRY_REGISTER ."

    invoke-static {v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2061
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getDnsQueryRetryCount()I

    move-result v4

    .line 2062
    .local v4, "retrycount":I
    const/4 v5, 0x5

    if-gt v4, v5, :cond_5

    .line 2063
    add-int/lit8 v4, v4, 0x1

    .line 2064
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDnsQueryRetryCount(I)V

    .line 2065
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$EventListener;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const-wide/16 v6, 0x2710

    invoke-virtual {v5, v2, v6, v7}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;J)V

    .line 2066
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onDnsResponse TRY_REGISTER retrycount:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 2068
    :cond_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onDnsResponse stop: TRY_REGISTER retrycount:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2069
    goto/16 :goto_0

    .line 2074
    .end local v3    # "rcsAs":Ljava/lang/String;
    .end local v4    # "retrycount":I
    :cond_6
    :goto_3
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    .line 2075
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$EventListener;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 2078
    .end local v2    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_7
    goto/16 :goto_0

    .line 2079
    :cond_8
    return-void
.end method

.method public onX509CertVerifyRequested(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/X509CertVerifyRequest;)V
    .locals 10
    .param p1, "request"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/X509CertVerifyRequest;

    .line 2004
    const-string v0, "ResipRegiMgr"

    const-string/jumbo v1, "onX509CertVerifyRequested"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2005
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2007
    .local v1, "certList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/security/cert/X509Certificate;>;"
    :try_start_0
    const-string v2, "X.509"

    invoke-static {v2}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v2

    .line 2008
    .local v2, "certFactory":Ljava/security/cert/CertificateFactory;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/X509CertVerifyRequest;->certLength()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 2009
    invoke-virtual {p1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/X509CertVerifyRequest;->cert(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/Cert;

    move-result-object v4

    .line 2010
    .local v4, "cert":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/Cert;
    const/4 v5, 0x0

    .line 2012
    .local v5, "certDataLen":I
    if-eqz v4, :cond_0

    .line 2013
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/Cert;->certDataLength()I

    move-result v6

    move v5, v6

    .line 2016
    :cond_0
    new-array v6, v5, [B

    .line 2018
    .local v6, "certData":[B
    const/4 v7, 0x0

    .local v7, "index":I
    :goto_1
    if-ge v7, v5, :cond_1

    .line 2019
    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/Cert;->certData(I)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, v6, v7

    .line 2018
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 2022
    .end local v7    # "index":I
    :cond_1
    new-instance v7, Ljava/io/ByteArrayInputStream;

    invoke-direct {v7, v6}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v2, v7}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v7

    check-cast v7, Ljava/security/cert/X509Certificate;

    .line 2024
    .local v7, "curCert":Ljava/security/cert/X509Certificate;
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2025
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Subject: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object v9

    invoke-interface {v9}, Ljava/security/Principal;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", Issuer: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2026
    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getIssuerDN()Ljava/security/Principal;

    move-result-object v9

    invoke-interface {v9}, Ljava/security/Principal;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2025
    invoke-static {v0, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2008
    .end local v4    # "cert":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/Cert;
    .end local v5    # "certDataLen":I
    .end local v6    # "certData":[B
    .end local v7    # "curCert":Ljava/security/cert/X509Certificate;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2030
    .end local v2    # "certFactory":Ljava/security/cert/CertificateFactory;
    .end local v3    # "i":I
    :cond_2
    goto :goto_2

    .line 2028
    :catch_0
    move-exception v2

    .line 2029
    .local v2, "e":Ljava/security/cert/CertificateException;
    const-string/jumbo v3, "something wrong with certificate"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2031
    .end local v2    # "e":Ljava/security/cert/CertificateException;
    :goto_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/security/cert/X509Certificate;

    .line 2032
    .local v0, "chain":[Ljava/security/cert/X509Certificate;
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, [Ljava/security/cert/X509Certificate;

    .line 2033
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$EventListener;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const/16 v3, 0x1e

    invoke-virtual {v2, v3, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 2034
    return-void
.end method
