.class Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;
.super Ljava/lang/Object;
.source "PaniGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/PaniGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PaniGeneratorBase"
.end annotation


# static fields
.field protected static final IWLAN_COUNTRY_TAG:Ljava/lang/String; = "country="

.field protected static final IWLAN_NODE_ID_TAG:Ljava/lang/String; = "i-wlan-node-id="

.field protected static final TEMPLATE_COUNTRY:Ljava/lang/String; = "<COUNTRY>"

.field protected static final TEMPLATE_NODE_ID:Ljava/lang/String; = "<NODE_ID>"

.field protected static final TEMPLATE_PREFIX:Ljava/lang/String; = "<PREFIX>"

.field protected static final TEMPLATE_TIMESTAMP:Ljava/lang/String; = "<TIMESTAMP>"


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/imsservice/PaniGenerator;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/PaniGenerator;Lcom/sec/internal/ims/imsservice/PaniGenerator$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/PaniGenerator;
    .param p2, "x1"    # Lcom/sec/internal/ims/imsservice/PaniGenerator$1;

    .line 132
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;-><init>(Lcom/sec/internal/ims/imsservice/PaniGenerator;)V

    return-void
.end method


# virtual methods
.method public generate(II)Ljava/lang/String;
    .locals 1
    .param p1, "network"    # I
    .param p2, "phoneId"    # I

    .line 142
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generate(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public generate(ILjava/lang/String;I)Ljava/lang/String;
    .locals 7
    .param p1, "network"    # I
    .param p2, "fallbackPlmn"    # Ljava/lang/String;
    .param p3, "phoneId"    # I

    .line 149
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "generate: network="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", fallbackPlmn="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 151
    const-string v0, ""

    .line 152
    .local v0, "retVal":Ljava/lang/String;
    const/16 v1, 0x12

    if-ne p1, v1, :cond_0

    .line 153
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateWifiPani(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 157
    :cond_0
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->getPsPlmn(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 158
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$200(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v2

    invoke-interface {v2, p3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getNetworkOperatorForPhone(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 159
    .local v1, "plmn":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x5

    const-string v4, ""

    if-lt v2, v3, :cond_2

    const-string v2, "00000"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 174
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "generate: change to NW PLMN("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 160
    :cond_2
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "generate: invalid network operator "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 162
    move-object v1, p2

    goto :goto_2

    .line 164
    :cond_3
    nop

    .line 165
    const-string/jumbo v2, "persist.ril.ims.sipserverDebug"

    const-string v3, "false"

    invoke-static {v2, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 164
    const-string/jumbo v3, "true"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 166
    invoke-static {p3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    .line 167
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v2, :cond_4

    move-object v3, v4

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v3

    :goto_1
    move-object v1, v3

    .line 168
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "generate: use SIM operator "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    nop

    .line 177
    :goto_2
    const/16 v2, 0xd

    if-ne p1, v2, :cond_5

    .line 178
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$200(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v2

    const-string/jumbo v3, "ril.ltenetworktype"

    invoke-interface {v2, p3, v3, v4}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "TDD"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 179
    const/16 p1, 0x1f

    .line 183
    :cond_5
    const/4 v2, 0x1

    if-eq p1, v2, :cond_8

    const/4 v2, 0x2

    if-eq p1, v2, :cond_8

    const/4 v2, 0x3

    if-eq p1, v2, :cond_7

    const/16 v2, 0x1e

    if-eq p1, v2, :cond_7

    const/16 v2, 0x1f

    if-eq p1, v2, :cond_6

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    .line 208
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PaniGenerator: Not supported network."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 197
    :pswitch_0
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateEhrpdPani(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 198
    goto :goto_3

    .line 185
    :pswitch_1
    invoke-virtual {p0, p3, v1}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateLtePani(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 186
    goto :goto_3

    .line 205
    :cond_6
    invoke-virtual {p0, p3, v1}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateTdLtePani(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 206
    goto :goto_3

    .line 194
    :cond_7
    :pswitch_2
    invoke-virtual {p0, p3, v1}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateUmtsPani(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 195
    goto :goto_3

    .line 202
    :cond_8
    :pswitch_3
    invoke-virtual {p0, p3, v1}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateGeranPani(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 203
    nop

    .line 212
    :goto_3
    return-object v0

    .line 170
    :cond_9
    const/4 v2, 0x0

    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xd
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method protected generateCountryCode()Ljava/lang/String;
    .locals 5

    .line 452
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v0

    .line 453
    .local v0, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    if-eqz v0, :cond_1

    .line 454
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v1

    .line 455
    .local v1, "currentLocation":Lcom/sec/internal/ims/gls/LocationInfo;
    const-string v2, ""

    .line 456
    .local v2, "countryCode":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 457
    iget-object v2, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    .line 459
    :cond_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 460
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "country="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 464
    .end local v1    # "currentLocation":Lcom/sec/internal/ims/gls/LocationInfo;
    .end local v2    # "countryCode":Ljava/lang/String;
    :cond_1
    const-string v1, ""

    return-object v1
.end method

.method protected generateEhrpdPani(Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p1, "plmn"    # Ljava/lang/String;

    .line 350
    const/4 v0, 0x0

    .line 351
    .local v0, "pAccessNwkInfo":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$500(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getCurrentUATI(Landroid/content/Context;)[B

    move-result-object v1

    .line 353
    .local v1, "currentUATI":[B
    if-eqz v1, :cond_1

    .line 354
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "generateEhrpdPaniHeaderString(SectorId+SubnetLen) len= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    .line 358
    .local v2, "sSectorIdSubLen":Ljava/lang/String;
    array-length v3, v1

    const/16 v4, 0x11

    if-ne v3, v4, :cond_0

    .line 359
    const/4 v3, 0x1

    new-array v4, v3, [B

    .line 361
    .local v4, "bArrSubLen":[B
    const/16 v5, 0x10

    new-array v6, v5, [B

    .line 362
    .local v6, "bArrSectorId":[B
    const/4 v7, 0x0

    aget-byte v8, v1, v7

    aput-byte v8, v4, v7

    .line 368
    invoke-static {v1, v3, v6, v7, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 370
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v3

    .line 371
    .local v3, "sSectorId":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    .line 372
    .local v5, "sSubnetLen":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 373
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "3GPP2-1X-HRPD;ci-3gpp2="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 376
    .end local v2    # "sSectorIdSubLen":Ljava/lang/String;
    .end local v3    # "sSectorId":Ljava/lang/String;
    .end local v4    # "bArrSubLen":[B
    .end local v5    # "sSubnetLen":Ljava/lang/String;
    .end local v6    # "bArrSectorId":[B
    :cond_0
    goto :goto_0

    .line 377
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Got NULL UATI from RIL!!!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    :goto_0
    return-object v0
.end method

.method protected generateGeranPani(ILjava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "plmn"    # Ljava/lang/String;

    .line 326
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$600(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 331
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "3GPP-GERAN;cgi-3gpp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 332
    invoke-static {v4, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$600(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    .line 331
    const-string v3, "%s%04x%04x"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 327
    :cond_1
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Invalid Cell Id : return empty."

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 328
    const-string v0, ""

    return-object v0
.end method

.method protected generateIwlanNodeId()Ljava/lang/String;
    .locals 5

    .line 430
    const-string v0, ""

    .line 431
    .local v0, "iWlanNode":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$800(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Ljava/lang/String;

    move-result-object v1

    .line 433
    .local v1, "bssid":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 434
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "i-wlan-node-id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 437
    :cond_0
    return-object v0
.end method

.method protected generateLtePani(ILjava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "phoneId"    # I
    .param p2, "plmn"    # Ljava/lang/String;

    .line 271
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$400(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v0

    if-ne v0, v1, :cond_0

    goto/16 :goto_1

    .line 276
    :cond_0
    const/4 v0, 0x0

    .line 277
    .local v0, "pAccessNwkInfo":Ljava/lang/String;
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 278
    invoke-static {v5, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$400(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v4

    const/4 v4, 0x2

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v5, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v4

    .line 277
    const-string v4, "%s%04x%07x"

    invoke-static {v1, v4, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 279
    .local v1, "cellLocationStr":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "3GPP-E-UTRAN-FDD;utran-cell-id-3gpp="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 293
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    .line 294
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 295
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$500(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Landroid/content/Context;

    move-result-object v4

    const-string/jumbo v5, "sprint_ir92_support"

    invoke-static {v4, p1, v5, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v3

    .line 296
    .local v3, "isSprintVolteSupportedDevice":Z
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 297
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    const-string v6, ";"

    if-ne v4, v5, :cond_1

    if-nez v3, :cond_1

    .line 298
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateTimeStamp(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 300
    :cond_1
    if-eqz v2, :cond_2

    invoke-interface {v2}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->MOVISTAR_PERU:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v7, :cond_2

    .line 301
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateCountryCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 303
    :cond_2
    :goto_0
    return-object v0

    .line 272
    .end local v0    # "pAccessNwkInfo":Ljava/lang/String;
    .end local v1    # "cellLocationStr":Ljava/lang/String;
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .end local v3    # "isSprintVolteSupportedDevice":Z
    .end local v4    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_3
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Invalid Cell Id : return empty."

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 273
    const-string v0, ""

    return-object v0
.end method

.method protected generateNrPani(ILjava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "plmn"    # Ljava/lang/String;

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "3GPP-NR-FDD;utran-cell-id-3gpp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 267
    invoke-static {v3, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$400(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    .line 266
    const-string v3, "%s%06x%09x"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected generateTdLtePani(ILjava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p1, "phoneId"    # I
    .param p2, "plmn"    # Ljava/lang/String;

    .line 336
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$400(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v0

    if-ne v0, v1, :cond_0

    goto/16 :goto_0

    .line 341
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 342
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    const-string v5, "%s%04x%07x"

    const-string v6, "3GPP-E-UTRAN-TDD;utran-cell-id-3gpp="

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->MOVISTAR_PERU:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_1

    .line 343
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p2, v4, v3

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-static {v3, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$400(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v2

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v6, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateCountryCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 345
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p2, v4, v3

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-static {v3, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$400(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v2

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v6, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 337
    .end local v0    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    :cond_2
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Invalid Cell Id : return empty."

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 338
    const-string v0, ""

    return-object v0
.end method

.method protected generateTimeStamp(I)Ljava/lang/String;
    .locals 5
    .param p1, "phoneId"    # I

    .line 441
    const-string/jumbo v0, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    .line 442
    .local v0, "pattern":Ljava/lang/String;
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 443
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_0

    .line 444
    const-string/jumbo v0, "yyyy-MM-dd\'T\'HH:mm:ss.SSSXXX"

    .line 446
    :cond_0
    new-instance v2, Ljava/text/SimpleDateFormat;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v0, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 447
    .local v2, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "local-time-zone=\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method protected generateUmtsPani(ILjava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "plmn"    # Ljava/lang/String;

    .line 307
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 308
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_0

    .line 309
    new-array v3, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    const-string v4, "%07x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 311
    .local v3, "tempCid":Ljava/lang/String;
    const-string v4, "7fffffff"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 312
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->queryCellInfoForQualcomm()V

    .line 316
    .end local v3    # "tempCid":Ljava/lang/String;
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-static {v3, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$600(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v3

    if-ne v3, v4, :cond_1

    goto :goto_0

    .line 321
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "3GPP-UTRAN-FDD;utran-cell-id-3gpp="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p2, v5, v1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 322
    invoke-static {v1, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$600(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v2

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v5, v1

    .line 321
    const-string v1, "%s%04x%07x"

    invoke-static {v4, v1, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 317
    :cond_2
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Invalid Cell Id : return empty."

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 318
    const-string v1, ""

    return-object v1
.end method

.method protected generateWifiPani(I)Ljava/lang/String;
    .locals 7
    .param p1, "phoneId"    # I

    .line 383
    const-string v0, "<PREFIX><NODE_ID>"

    .line 384
    .local v0, "paniFormat":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 385
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$500(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Landroid/content/Context;

    move-result-object v1

    const-string v2, "iwlan_pani_format"

    const-string v3, "<PREFIX><NODE_ID>"

    invoke-static {v1, p1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 387
    .local v1, "paniFormatFromGS":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 388
    move-object v0, v1

    .line 396
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$700(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Z

    move-result v2

    const-string v3, "<PREFIX>"

    if-eqz v2, :cond_1

    .line 400
    const-string v2, "<PREFIX><COUNTRY>"

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 405
    :cond_1
    const-string v2, "><"

    const-string v4, ">;<"

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 406
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "generateWiFiPani: Format for generating PANI - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 409
    const-string v2, "IEEE-802.11"

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 410
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateIwlanNodeId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "<NODE_ID>"

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 411
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateCountryCode()Ljava/lang/String;

    move-result-object v3

    const-string v4, "<COUNTRY>"

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 412
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generateTimeStamp(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "<TIMESTAMP>"

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 416
    .local v2, "normalizedPani":Ljava/lang/String;
    :goto_0
    const-string v3, ";;"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 417
    const-string v4, ";"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 420
    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .line 421
    .local v3, "lastIdx":I
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x3b

    if-ne v4, v5, :cond_3

    .line 422
    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 424
    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "generateWiFiPani: normalized PANI: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 426
    return-object v2
.end method

.method protected getPsPlmn(I)Ljava/lang/String;
    .locals 9
    .param p1, "phoneId"    # I

    .line 216
    const/4 v0, 0x0

    .line 217
    .local v0, "retPlmn":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->this$0:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$300(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->getCellLocation(IZ)Landroid/telephony/CellLocation;

    move-result-object v1

    .line 218
    .local v1, "cellLocation":Landroid/telephony/CellLocation;
    instance-of v3, v1, Landroid/telephony/cdma/CdmaCellLocation;

    if-eqz v3, :cond_2

    .line 219
    move-object v3, v1

    check-cast v3, Landroid/telephony/cdma/CdmaCellLocation;

    .line 221
    .local v3, "location":Landroid/telephony/cdma/CdmaCellLocation;
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getDataPlmn"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2

    .line 223
    .local v4, "getDataPlmn":Ljava/lang/reflect/Method;
    :try_start_1
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    .line 224
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v5, 0x0

    if-nez v2, :cond_1

    .line 225
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v6, 0x5

    if-lt v2, v6, :cond_1

    const-string v2, "00000"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 231
    :cond_0
    :try_start_2
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_2} :catch_2

    .line 237
    nop

    .line 241
    goto :goto_1

    .line 232
    :catch_0
    move-exception v2

    .line 233
    .local v2, "e":Ljava/lang/NumberFormatException;
    :try_start_3
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "rePlmn by RIL is not guaranteed to be a numeric String. : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    return-object v5

    .line 226
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :cond_1
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getDataPlmn from RIL returns invalid dataPlmn: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3 .. :try_end_3} :catch_2

    .line 228
    return-object v5

    .line 238
    :catch_1
    move-exception v2

    .line 240
    .local v2, "e":Ljava/lang/Exception;
    :try_start_4
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_4} :catch_2

    .line 244
    .end local v2    # "e":Ljava/lang/Exception;
    .end local v4    # "getDataPlmn":Ljava/lang/reflect/Method;
    :goto_1
    goto :goto_2

    .line 242
    :catch_2
    move-exception v2

    .line 243
    .local v2, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v2}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 246
    .end local v2    # "e":Ljava/lang/NoSuchMethodException;
    .end local v3    # "location":Landroid/telephony/cdma/CdmaCellLocation;
    :cond_2
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getDataPlmn returns "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    return-object v0
.end method
