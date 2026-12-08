.class public Lcom/sec/internal/ims/config/ImsUtil$Network;
.super Ljava/lang/Object;
.source "ImsUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/ImsUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Network"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1051
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blurNetworkType(I)I
    .locals 2
    .param p0, "network"    # I

    .line 1081
    const/4 v0, 0x1

    const/16 v1, 0x10

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/16 v0, 0xf

    if-eq p0, v0, :cond_0

    if-eq p0, v1, :cond_1

    packed-switch p0, :pswitch_data_0

    .line 1092
    return p0

    .line 1090
    :cond_0
    :pswitch_0
    const/16 v0, 0xa

    return v0

    .line 1085
    :cond_1
    return v1

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static isIPv4Address(Ljava/lang/String;)Z
    .locals 4
    .param p0, "ip"    # Ljava/lang/String;

    .line 1054
    :try_start_0
    invoke-static {p0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    .line 1055
    .local v0, "address":Ljava/net/InetAddress;
    instance-of v1, v0, Ljava/net/Inet4Address;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    .line 1056
    const/4 v1, 0x1

    return v1

    .line 1060
    .end local v0    # "address":Ljava/net/InetAddress;
    :cond_0
    goto :goto_1

    .line 1058
    :catch_0
    move-exception v0

    .line 1059
    .local v0, "e":Ljava/net/UnknownHostException;
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getIPversion : invalid ip : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string/jumbo v3, "xxx"

    goto :goto_0

    :cond_1
    move-object v3, p0

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1061
    .end local v0    # "e":Ljava/net/UnknownHostException;
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method public static isIPv6Address(Ljava/lang/String;)Z
    .locals 4
    .param p0, "ip"    # Ljava/lang/String;

    .line 1066
    :try_start_0
    invoke-static {p0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    .line 1067
    .local v0, "address":Ljava/net/InetAddress;
    instance-of v1, v0, Ljava/net/Inet6Address;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    .line 1068
    const/4 v1, 0x1

    return v1

    .line 1072
    .end local v0    # "address":Ljava/net/InetAddress;
    :cond_0
    goto :goto_1

    .line 1070
    :catch_0
    move-exception v0

    .line 1071
    .local v0, "e":Ljava/net/UnknownHostException;
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getIPversion : invalid ip : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string/jumbo v3, "xxx"

    goto :goto_0

    :cond_1
    move-object v3, p0

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1073
    .end local v0    # "e":Ljava/net/UnknownHostException;
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method public static isLegacy3gppNetwork(I)Z
    .locals 2
    .param p0, "network"    # I

    .line 1097
    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 v1, 0x2

    if-eq p0, v1, :cond_0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_0

    const/16 v1, 0xf

    if-eq p0, v1, :cond_0

    const/16 v1, 0x10

    if-eq p0, v1, :cond_0

    packed-switch p0, :pswitch_data_0

    .line 1108
    const/4 v0, 0x0

    return v0

    .line 1106
    :cond_0
    :pswitch_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static isMobileDataOn(Landroid/content/Context;)Z
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 1077
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->MOBILE_DATA:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static isValidPcscfAddress(Ljava/lang/String;)Z
    .locals 2
    .param p0, "pcscf"    # Ljava/lang/String;

    .line 1113
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1116
    :cond_0
    sget-object v1, Landroid/util/Patterns;->DOMAIN_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1117
    invoke-static {p0}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1118
    invoke-static {p0}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    .line 1116
    :cond_2
    return v0

    .line 1114
    :cond_3
    :goto_0
    return v0
.end method
