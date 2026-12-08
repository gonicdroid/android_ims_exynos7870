.class Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;
.super Lcom/sec/internal/ims/util/State;
.source "UserAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/UserAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RegisteredState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/UserAgent;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 0

    .line 1258
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "x1"    # Lcom/sec/internal/ims/imsservice/UserAgent$1;

    .line 1258
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V

    return-void
.end method

.method private onRegInfoNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;)V
    .locals 8
    .param p1, "regInfo"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;

    .line 1693
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v0

    const-string v1, "UserAgent"

    const-string v2, "onRegInfoNotify:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1695
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3200(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1696
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UserAgent["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegInfoNotify: unexpected RegInfoNotify. mHandle "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1697
    return-void

    .line 1700
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;->contactsLength()I

    move-result v0

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged_/Contact;

    .line 1701
    .local v0, "contactList":[Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged_/Contact;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 1702
    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;->contacts(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged_/Contact;

    move-result-object v3

    aput-object v3, v0, v2

    .line 1701
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1704
    .end local v2    # "i":I
    :cond_1
    array-length v2, v0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_4

    aget-object v4, v0, v3

    .line 1705
    .local v4, "contact":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged_/Contact;
    new-instance v5, Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged_/Contact;->displayName()Ljava/lang/String;

    move-result-object v6

    .line 1706
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged_/Contact;->uri()Ljava/lang/String;

    move-result-object v7

    .line 1705
    invoke-static {v7}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lcom/sec/ims/util/NameAddr;-><init>(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)V

    .line 1707
    .local v5, "addr":Lcom/sec/ims/util/NameAddr;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onRegInfoNotify: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, "="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged_/Contact;->state()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1709
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged_/Contact;->state()I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_2

    .line 1711
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v6, v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/NameAddr;)V

    .line 1712
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v6, v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3600(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/NameAddr;)V

    goto :goto_2

    .line 1713
    :cond_2
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged_/Contact;->state()I

    move-result v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_3

    .line 1715
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v5}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3700(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/ImsUri;)V

    .line 1716
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v5}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3800(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/ImsUri;)V

    .line 1704
    .end local v4    # "contact":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged_/Contact;
    .end local v5    # "addr":Lcom/sec/ims/util/NameAddr;
    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1719
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3400(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3202(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/ImsRegistration;

    .line 1720
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 1721
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;->onRegistered(Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1723
    :cond_5
    return-void
.end method

.method private onRegistered()V
    .locals 3

    .line 1682
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3400(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3202(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/ImsRegistration;

    .line 1684
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1685
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3200(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1684
    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->setPreferredImpu(ILjava/lang/String;)V

    .line 1687
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1688
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;->onRegistered(Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1690
    :cond_0
    return-void
.end method

.method private sendSms(Landroid/os/Bundle;)V
    .locals 19
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 1726
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string/jumbo v2, "sca"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1727
    .local v2, "scaUri":Ljava/lang/String;
    const-string v3, "localuri"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 1729
    .local v13, "localUri":Ljava/lang/String;
    const-string/jumbo v3, "pdu"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->bytesToHex([B)Ljava/lang/String;

    move-result-object v14

    .line 1730
    .local v14, "hexStr":Ljava/lang/String;
    const-string v3, "contentType"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 1731
    .local v15, "contentType":Ljava/lang/String;
    const-string v3, "]"

    const-string v4, "UserAgent["

    if-nez v15, :cond_0

    .line 1732
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "sendSms: null contentType. "

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1733
    return-void

    .line 1735
    :cond_0
    const-string v5, "/"

    invoke-virtual {v15, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 1736
    .local v12, "cTypes":[Ljava/lang/String;
    array-length v5, v12

    const/4 v6, 0x2

    if-ge v5, v6, :cond_1

    .line 1737
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "sendSms: invalid contentType. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1738
    return-void

    .line 1740
    :cond_1
    const-string v3, "callId"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 1742
    .local v16, "callId":Ljava/lang/String;
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    const/4 v5, 0x0

    aget-object v8, v12, v5

    const/4 v5, 0x1

    aget-object v9, v12, v5

    .line 1743
    const-string v5, "isDeliveryReport"

    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v10

    .line 1744
    const-string/jumbo v5, "result"

    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    move-object/from16 v17, v5

    check-cast v17, Landroid/os/Message;

    .line 1742
    move-object v5, v2

    move-object v6, v13

    move-object v7, v14

    move-object/from16 v11, v16

    move-object/from16 v18, v12

    .end local v12    # "cTypes":[Ljava/lang/String;
    .local v18, "cTypes":[Ljava/lang/String;
    move-object/from16 v12, v17

    invoke-interface/range {v3 .. v12}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->sendSms(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Landroid/os/Message;)V

    .line 1745
    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 1261
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserAgent"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1262
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->onRegistered()V

    .line 1263
    return-void
.end method

.method public exit()V
    .locals 5

    .line 1267
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$2900(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->REGISTERED:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    if-ne v0, v1, :cond_0

    .line 1268
    return-void

    .line 1271
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$2900(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1272
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$2900(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->TERMINATING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    if-eq v0, v1, :cond_2

    .line 1273
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1275
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3000(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/ims/util/SipError;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UserAgent["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "exit: Unknown error."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1277
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->UNKNOWN_LOCAL_ERROR:Lcom/sec/ims/util/SipError;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3002(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 1279
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/4 v2, 0x0

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3000(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/ims/util/SipError;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;->onDeregistered(Lcom/sec/internal/ims/imsservice/UserAgent;ZLcom/sec/ims/util/SipError;I)V

    .line 1283
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$2900(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->REREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_3

    .line 1284
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3202(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/ImsRegistration;

    .line 1286
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3002(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 1287
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 33
    .param p1, "msg"    # Landroid/os/Message;

    .line 1291
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    .line 1293
    .local v2, "retVal":Z
    iget v3, v1, Landroid/os/Message;->what:I

    const/4 v4, 0x4

    if-eq v3, v4, :cond_8

    const/4 v4, 0x6

    if-eq v3, v4, :cond_7

    const/16 v4, 0x65

    if-eq v3, v4, :cond_6

    const/16 v4, 0x66

    if-eq v3, v4, :cond_5

    const/16 v4, 0x3e8

    if-eq v3, v4, :cond_4

    const/16 v4, 0x3e9

    if-eq v3, v4, :cond_3

    const-string/jumbo v4, "supportPrematureEnd"

    const-string/jumbo v6, "useAnonymousUpdate"

    const-string/jumbo v7, "referUriAsserted"

    const-string/jumbo v8, "removeReferUriType"

    const-string/jumbo v9, "referUriType"

    const-string v10, "dialogType"

    const-string v11, "eventSubscribe"

    const-string v12, "confuri"

    const-string v15, "calltype"

    const-string/jumbo v13, "origUri"

    const-string/jumbo v5, "result"

    const-string/jumbo v14, "sessionId"

    sparse-switch v3, :sswitch_data_0

    packed-switch v3, :pswitch_data_0

    packed-switch v3, :pswitch_data_1

    packed-switch v3, :pswitch_data_2

    packed-switch v3, :pswitch_data_3

    packed-switch v3, :pswitch_data_4

    packed-switch v3, :pswitch_data_5

    packed-switch v3, :pswitch_data_6

    .line 1674
    const/4 v2, 0x0

    goto/16 :goto_1

    .line 1560
    :pswitch_0
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1561
    .local v3, "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 1562
    const-string v7, "oldQual"

    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string v8, "newQual"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 1561
    invoke-interface {v4, v5, v6, v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->modifyVideoQuality(IIII)V

    .line 1563
    goto/16 :goto_1

    .line 1660
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_1
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->stopLocalRingBackTone(I)V

    .line 1661
    goto/16 :goto_1

    .line 1654
    :pswitch_2
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1655
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v6

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v7

    const-string/jumbo v4, "streamType"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    const-string/jumbo v4, "volume"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 1656
    const-string/jumbo v4, "toneType"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Landroid/os/Message;

    .line 1655
    invoke-interface/range {v6 .. v11}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->startLocalRingBackTone(IIIILandroid/os/Message;)V

    .line 1657
    goto/16 :goto_1

    .line 1457
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_3
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1458
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v16

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v17

    invoke-virtual {v3, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 1459
    invoke-virtual {v3, v15}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v19

    .line 1460
    invoke-virtual {v3, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v3, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 1461
    const-string/jumbo v5, "participants"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v22

    .line 1462
    const-string/jumbo v5, "sessId"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v23

    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    .line 1463
    invoke-virtual {v3, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    .line 1464
    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    .line 1465
    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    .line 1466
    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    .line 1467
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v29

    .line 1458
    invoke-interface/range {v16 .. v29}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->extendToConfCall(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1468
    goto/16 :goto_1

    .line 1580
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_4
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1581
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 1582
    const-string/jumbo v7, "reason"

    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1581
    invoke-interface {v4, v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->rejectModifyCallType(III)V

    .line 1583
    goto/16 :goto_1

    .line 1573
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_5
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1574
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v5

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v6

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1575
    const-string/jumbo v4, "reqType"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    const-string v4, "curType"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 1576
    const-string/jumbo v4, "repType"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v10

    const-string v4, "cmcCallTime"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1574
    invoke-interface/range {v5 .. v11}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->replyModifyCallType(IIIIILjava/lang/String;)V

    .line 1577
    goto/16 :goto_1

    .line 1567
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_6
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1568
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 1569
    const-string v7, "oldType"

    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string v8, "newType"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 1568
    invoke-interface {v4, v5, v6, v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->modifyCallType(IIII)V

    .line 1570
    goto/16 :goto_1

    .line 1669
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_7
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1670
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v4, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->stopRecord(II)V

    .line 1671
    goto/16 :goto_1

    .line 1664
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_8
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1665
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "filePath"

    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->startRecord(IILjava/lang/String;)V

    .line 1666
    goto/16 :goto_1

    .line 1643
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_9
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1644
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v4, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->handleCmcCsfb(II)V

    .line 1645
    goto/16 :goto_1

    .line 1638
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_a
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1639
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v4, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->startVideoEarlyMedia(II)V

    .line 1640
    goto/16 :goto_1

    .line 1598
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_b
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->deleteTcpClientSocket(I)V

    .line 1599
    goto/16 :goto_1

    .line 1617
    :pswitch_c
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1619
    .restart local v3    # "bundle":Landroid/os/Bundle;
    const-string v4, "additionalContentsContents"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1620
    .local v4, "infoContents":Ljava/lang/String;
    const-string v6, "additionalContentsMime"

    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1622
    .local v6, "mimeType":Ljava/lang/String;
    const/4 v7, 0x0

    .line 1623
    .local v7, "addC":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    new-instance v8, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1624
    .local v8, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v8, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 1625
    .local v9, "contentsOffset":I
    invoke-virtual {v8, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 1626
    .local v10, "mimeOffset":I
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->startAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1627
    invoke-static {v8, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->addMimeType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1628
    invoke-static {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->addContents(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1629
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->endAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v11

    invoke-virtual {v8, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;->finish(I)V

    .line 1630
    invoke-virtual {v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->dataBuffer()Ljava/nio/ByteBuffer;

    move-result-object v11

    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->getRootAsAdditionalContents(Ljava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v7

    .line 1632
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v16

    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v17

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 1633
    invoke-virtual {v3, v15}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v19

    const-string/jumbo v11, "ussdtype"

    invoke-virtual {v3, v11}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v20

    .line 1634
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    move-object/from16 v22, v5

    check-cast v22, Landroid/os/Message;

    .line 1632
    move-object/from16 v21, v7

    invoke-interface/range {v16 .. v22}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->sendInfo(IIIILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;Landroid/os/Message;)V

    .line 1635
    goto/16 :goto_1

    .line 1507
    .end local v3    # "bundle":Landroid/os/Bundle;
    .end local v4    # "infoContents":Ljava/lang/String;
    .end local v6    # "mimeType":Ljava/lang/String;
    .end local v7    # "addC":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    .end local v8    # "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    .end local v9    # "contentsOffset":I
    .end local v10    # "mimeOffset":I
    :pswitch_d
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1508
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v6

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v7

    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1509
    const-string v4, "dispName"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v4, "body"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1510
    const-string v4, "expires"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v11

    .line 1511
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Landroid/os/Message;

    .line 1508
    invoke-interface/range {v6 .. v12}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->publishDialog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/os/Message;)V

    .line 1512
    goto/16 :goto_1

    .line 1613
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_e
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->requestUnpublish(I)V

    .line 1614
    goto/16 :goto_1

    .line 1606
    :pswitch_f
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1607
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v6

    .line 1608
    const-string/jumbo v7, "presenceInfo"

    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/presence/PresenceInfo;

    .line 1609
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Landroid/os/Message;

    .line 1607
    invoke-interface {v4, v6, v7, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->requestPublish(ILcom/sec/ims/presence/PresenceInfo;Landroid/os/Message;)V

    .line 1610
    goto/16 :goto_1

    .line 1602
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_10
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    iget-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-interface {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->updateVceConfig(IZ)V

    .line 1603
    goto/16 :goto_1

    .line 1594
    :pswitch_11
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    iget v5, v1, Landroid/os/Message;->arg1:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    invoke-interface {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->networkSuspended(IZ)V

    .line 1595
    goto/16 :goto_1

    .line 1586
    :pswitch_12
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1587
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v5

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v6

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1588
    const-string v4, "action"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 1589
    const-string v4, "codecType"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 1590
    const-string v4, "cause"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v10

    const-string/jumbo v4, "reasonText"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1587
    invoke-interface/range {v5 .. v11}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->updateCall(IIIIILjava/lang/String;)V

    .line 1591
    goto/16 :goto_1

    .line 1443
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_13
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1444
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v16

    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v17

    invoke-virtual {v3, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 1445
    invoke-virtual {v3, v15}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v19

    .line 1446
    invoke-virtual {v3, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v3, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 1447
    const-string/jumbo v10, "participants"

    invoke-virtual {v3, v10}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v22

    .line 1448
    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    invoke-virtual {v3, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    .line 1449
    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    .line 1450
    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    .line 1451
    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    .line 1452
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v28

    .line 1453
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    move-object/from16 v29, v4

    check-cast v29, Landroid/os/Message;

    .line 1444
    invoke-interface/range {v16 .. v29}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->conference(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/os/Message;)V

    .line 1454
    goto/16 :goto_1

    .line 1471
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_14
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1472
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v5

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v6

    const-string v4, "confsession"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1473
    const-string/jumbo v4, "updateCmd"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    const-string/jumbo v4, "participantId"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 1474
    const-string/jumbo v4, "participant"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1472
    invoke-interface/range {v5 .. v10}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->updateConfCall(IIIILjava/lang/String;)V

    .line 1475
    goto/16 :goto_1

    .line 1536
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_15
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    iget-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget v6, v1, Landroid/os/Message;->arg1:I

    invoke-interface {v3, v4, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->sendSmsResponse(ILjava/lang/String;I)V

    .line 1537
    goto/16 :goto_1

    .line 1532
    :pswitch_16
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    iget-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-interface {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->sendSmsRpAckResponse(ILjava/lang/String;)V

    .line 1533
    goto/16 :goto_1

    .line 1528
    :pswitch_17
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->sendSms(Landroid/os/Bundle;)V

    .line 1529
    goto/16 :goto_1

    .line 1424
    :pswitch_18
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->stopCamera(I)V

    .line 1425
    goto/16 :goto_1

    .line 1491
    :pswitch_19
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1493
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v6

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v7

    const-string/jumbo v4, "pullingUri"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1494
    const-string/jumbo v4, "targetUri"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1495
    const-string/jumbo v4, "targetDialog"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Lcom/sec/ims/Dialog;

    .line 1496
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Landroid/os/Message;

    .line 1493
    invoke-interface/range {v6 .. v12}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->pullingCall(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/Dialog;Landroid/os/Message;)V

    .line 1497
    goto/16 :goto_1

    .line 1418
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_1a
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1419
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 1420
    const-string v7, "cameraId"

    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1419
    invoke-interface {v4, v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->startCamera(III)V

    .line 1421
    goto/16 :goto_1

    .line 1412
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_1b
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1413
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v6

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1414
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Landroid/os/Message;

    .line 1413
    invoke-interface {v4, v6, v7, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->resumeVideo(IILandroid/os/Message;)V

    .line 1415
    goto/16 :goto_1

    .line 1406
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_1c
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1407
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v6

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1408
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Landroid/os/Message;

    .line 1407
    invoke-interface {v4, v6, v7, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->holdVideo(IILandroid/os/Message;)V

    .line 1409
    goto/16 :goto_1

    .line 1381
    .end local v3    # "bundle":Landroid/os/Bundle;
    :pswitch_1d
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    iget v5, v1, Landroid/os/Message;->arg1:I

    iget-object v6, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Ljava/util/HashMap;

    const/4 v7, 0x0

    invoke-interface {v3, v4, v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->progressIncomingCall(IILjava/util/HashMap;Landroid/os/Message;)V

    .line 1383
    goto/16 :goto_1

    .line 1522
    :sswitch_0
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1523
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 1524
    const-string/jumbo v7, "text"

    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "len"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 1523
    invoke-interface {v4, v5, v6, v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->sendText(IILjava/lang/String;I)V

    .line 1525
    goto/16 :goto_1

    .line 1485
    .end local v3    # "bundle":Landroid/os/Bundle;
    :sswitch_1
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1486
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v6

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1487
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Landroid/os/Message;

    .line 1486
    invoke-interface {v4, v6, v7, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->cancelTransferCall(IILandroid/os/Message;)V

    .line 1488
    goto/16 :goto_1

    .line 1515
    .end local v3    # "bundle":Landroid/os/Bundle;
    :sswitch_2
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1516
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v6

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v7

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 1517
    const-string v4, "code"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v9

    const-string v4, "mode"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v10

    const-string/jumbo v4, "operation"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v11

    .line 1518
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Landroid/os/Message;

    .line 1516
    invoke-interface/range {v6 .. v12}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->handleDtmf(IIIIILandroid/os/Message;)V

    .line 1519
    goto/16 :goto_1

    .line 1377
    .end local v3    # "bundle":Landroid/os/Bundle;
    :sswitch_3
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    iget v5, v1, Landroid/os/Message;->arg1:I

    iget-object v6, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Lcom/sec/ims/util/SipError;

    const/4 v7, 0x0

    invoke-interface {v3, v4, v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->rejectCall(IILcom/sec/ims/util/SipError;Landroid/os/Message;)V

    .line 1378
    goto/16 :goto_1

    .line 1500
    :sswitch_4
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1501
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v5

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v6

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1502
    const-string v4, "accepted"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    const-string/jumbo v4, "status"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 1503
    const-string/jumbo v4, "reason"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    .line 1501
    invoke-interface/range {v5 .. v11}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->acceptCallTransfer(IIZILjava/lang/String;Landroid/os/Message;)V

    .line 1504
    goto/16 :goto_1

    .line 1478
    .end local v3    # "bundle":Landroid/os/Bundle;
    :sswitch_5
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1479
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v6

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v7

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 1480
    const-string/jumbo v4, "targetUri"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v4, "replacingSessionId"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 1481
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Landroid/os/Message;

    .line 1479
    invoke-interface/range {v6 .. v11}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->transferCall(IILjava/lang/String;ILandroid/os/Message;)V

    .line 1482
    goto/16 :goto_1

    .line 1428
    .end local v3    # "bundle":Landroid/os/Bundle;
    :sswitch_6
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1429
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v16

    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v17

    const-string/jumbo v14, "session1"

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 1430
    const-string/jumbo v14, "session2"

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v19

    invoke-virtual {v3, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 1431
    invoke-virtual {v3, v15}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v21

    .line 1432
    invoke-virtual {v3, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v3, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 1433
    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    invoke-virtual {v3, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    .line 1434
    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    .line 1435
    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    .line 1436
    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    .line 1437
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v29

    .line 1438
    const-string v4, "extraHeaders"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v4

    move-object/from16 v30, v4

    check-cast v30, Ljava/util/HashMap;

    .line 1439
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    move-object/from16 v31, v4

    check-cast v31, Landroid/os/Message;

    .line 1429
    invoke-interface/range {v16 .. v31}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->mergeCall(IIILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/HashMap;Landroid/os/Message;)V

    .line 1440
    goto/16 :goto_1

    .line 1400
    .end local v3    # "bundle":Landroid/os/Bundle;
    :sswitch_7
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1401
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v6

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1402
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Landroid/os/Message;

    .line 1401
    invoke-interface {v4, v6, v7, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->resumeCall(IILandroid/os/Message;)V

    .line 1403
    goto/16 :goto_1

    .line 1394
    .end local v3    # "bundle":Landroid/os/Bundle;
    :sswitch_8
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1395
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v6

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1396
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Landroid/os/Message;

    .line 1395
    invoke-interface {v4, v6, v7, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->holdCall(IILandroid/os/Message;)V

    .line 1397
    goto/16 :goto_1

    .line 1390
    .end local v3    # "bundle":Landroid/os/Bundle;
    :sswitch_9
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    iget v5, v1, Landroid/os/Message;->arg1:I

    iget v6, v1, Landroid/os/Message;->arg2:I

    iget-object v7, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-interface {v3, v4, v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->answerCall(IIILjava/lang/String;)V

    .line 1391
    goto/16 :goto_1

    .line 1386
    :sswitch_a
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    iget v5, v1, Landroid/os/Message;->arg1:I

    iget-object v6, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Lcom/sec/internal/ims/util/SipReason;

    const/4 v7, 0x0

    invoke-interface {v3, v4, v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->endCall(IILcom/sec/internal/ims/util/SipReason;Landroid/os/Message;)V

    .line 1387
    goto/16 :goto_1

    .line 1319
    :sswitch_b
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1320
    .restart local v3    # "bundle":Landroid/os/Bundle;
    const-string v4, "additionalContentsContents"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1321
    .local v4, "contents":Ljava/lang/String;
    const-string v6, "additionalContentsMime"

    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1323
    .local v6, "mime":Ljava/lang/String;
    const/4 v7, 0x0

    .line 1324
    .local v7, "ac":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    if-eqz v4, :cond_1

    if-eqz v6, :cond_1

    .line 1325
    new-instance v8, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1326
    .restart local v8    # "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v8, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 1327
    .restart local v9    # "contentsOffset":I
    invoke-virtual {v8, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 1328
    .restart local v10    # "mimeOffset":I
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->startAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1329
    invoke-static {v8, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->addMimeType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1330
    invoke-static {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->addContents(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1331
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->endAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v11

    invoke-virtual {v8, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;->finish(I)V

    .line 1332
    invoke-virtual {v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->dataBuffer()Ljava/nio/ByteBuffer;

    move-result-object v11

    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->getRootAsAdditionalContents(Ljava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v7

    .line 1335
    .end local v8    # "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    .end local v9    # "contentsOffset":I
    .end local v10    # "mimeOffset":I
    :cond_1
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v14

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v15

    const-string v8, "destUri"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 1336
    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 1337
    const-string/jumbo v8, "type"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 1338
    const-string v8, "dispName"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v8, "dialedNumber"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const/16 v21, 0x0

    const/16 v22, -0x1

    .line 1339
    const-string v8, "cli"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    .line 1340
    const-string/jumbo v8, "pEmergencyInfoOfAtt"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    .line 1342
    const-string v8, "additionalSipHeaders"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v8

    move-object/from16 v26, v8

    check-cast v26, Ljava/util/HashMap;

    .line 1343
    const-string v8, "alertInfo"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    .line 1344
    const-string v8, "isLteEpsOnlyAttached"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v28

    .line 1345
    const-string/jumbo v8, "p2p"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v29

    .line 1346
    const-string v8, "mdecBoundSessionId"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v30

    .line 1347
    const-string v8, "composer_data"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v31

    .line 1348
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    move-object/from16 v32, v5

    check-cast v32, Landroid/os/Message;

    .line 1335
    move-object/from16 v23, v7

    invoke-interface/range {v14 .. v32}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->makeCall(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;ZLjava/util/List;ILandroid/os/Bundle;Landroid/os/Message;)V

    .line 1374
    goto/16 :goto_1

    .line 1540
    .end local v3    # "bundle":Landroid/os/Bundle;
    .end local v4    # "contents":Ljava/lang/String;
    .end local v6    # "mime":Ljava/lang/String;
    .end local v7    # "ac":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    :sswitch_c
    const/4 v9, 0x0

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    iget v5, v1, Landroid/os/Message;->arg1:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_2

    const/4 v9, 0x1

    :cond_2
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/16 v6, 0xb

    .line 1541
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    .line 1540
    invoke-interface {v3, v4, v9, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->deregister(IZLandroid/os/Message;)V

    .line 1542
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v4, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1543
    goto/16 :goto_1

    .line 1295
    :sswitch_d
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " reRegistered."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "UserAgent"

    invoke-static {v5, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1296
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->onRegistered()V

    .line 1297
    goto/16 :goto_1

    .line 1648
    :cond_3
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    .line 1649
    .restart local v3    # "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    const-string/jumbo v6, "target"

    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 1650
    const-string v7, "event"

    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string v8, "eventType"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 1649
    invoke-interface {v4, v5, v6, v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->sendMediaEvent(IIII)V

    .line 1651
    goto/16 :goto_1

    .line 1304
    .end local v3    # "bundle":Landroid/os/Bundle;
    :cond_4
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    iget-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;

    invoke-interface {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->send(ILcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;)V

    .line 1305
    goto/16 :goto_1

    .line 1553
    :cond_5
    iget v3, v1, Landroid/os/Message;->arg1:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_9

    .line 1554
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 1555
    .local v3, "address":Ljava/lang/String;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v5, v1, Landroid/os/Message;->arg1:I

    invoke-static {v4, v5, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$3300(Lcom/sec/internal/ims/imsservice/UserAgent;ILjava/lang/String;)V

    .line 1556
    .end local v3    # "address":Ljava/lang/String;
    goto/16 :goto_1

    .line 1300
    :cond_6
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->onRegInfoNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;)V

    .line 1301
    goto/16 :goto_1

    .line 1308
    :cond_7
    :sswitch_e
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1309
    .local v3, "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$700(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getServiceList()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1310
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$700(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getPcscfIp()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1311
    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$700(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getPcscfPort()I

    move-result v7

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$700(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getRegExpires()I

    move-result v8

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1312
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$700(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getLinkedImpuList()Ljava/util/List;

    move-result-object v10

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1313
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$700(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getOwnCapabilities()Lcom/sec/ims/options/Capabilities;

    move-result-object v11

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$2100(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/util/List;

    move-result-object v12

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1314
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$700(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getAccessToken()Ljava/lang/String;

    move-result-object v13

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$700(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getAuthServerUrl()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x0

    .line 1310
    move-object v9, v3

    invoke-interface/range {v4 .. v15}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->register(ILjava/lang/String;IILjava/util/List;Ljava/util/List;Lcom/sec/ims/options/Capabilities;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 1315
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v5, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->REREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v4, v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1316
    goto :goto_1

    .line 1547
    .end local v3    # "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_8
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/16 v6, 0xb

    .line 1548
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    .line 1547
    const/4 v6, 0x1

    invoke-interface {v3, v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->deregister(IZLandroid/os/Message;)V

    .line 1549
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteredState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v4, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1550
    nop

    .line 1678
    :cond_9
    :goto_1
    return v2

    nop

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_e
        0x8 -> :sswitch_d
        0xa -> :sswitch_c
        0xe -> :sswitch_b
        0xf -> :sswitch_a
        0x10 -> :sswitch_9
        0x11 -> :sswitch_8
        0x12 -> :sswitch_7
        0x13 -> :sswitch_6
        0x14 -> :sswitch_5
        0x15 -> :sswitch_4
        0x16 -> :sswitch_3
        0x17 -> :sswitch_2
        0x2d -> :sswitch_1
        0x33 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x19
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x23
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x28
        :pswitch_10
        :pswitch_f
        :pswitch_e
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x2f
        :pswitch_d
        :pswitch_c
        :pswitch_b
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x36
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x68
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x6d
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
