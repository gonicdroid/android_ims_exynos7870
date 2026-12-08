.class public Lcom/sec/internal/ims/ss/UtUtils;
.super Ljava/lang/Object;
.source "UtUtils.java"


# static fields
.field public static final DOMAIN_NAME:Ljava/lang/String; = ".3gppnetwork.org"

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final XCAP_DOMAIN_NAME:Ljava/lang/String; = ".pub.3gppnetwork.org"

.field public static final XMLNS_CP:Ljava/lang/String; = "urn:ietf:params:xml:ns:common-policy"

.field public static final XMLNS_SS:Ljava/lang/String; = "http://uri.etsi.org/ngn/params/xml/simservs/xcap"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/sec/internal/ims/ss/UtUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/ss/UtUtils;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cleanBarringNum(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "oldBarringNum"    # Ljava/lang/String;

    .line 938
    new-instance v0, Ljava/lang/String;

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 939
    .local v0, "newBarringNum":Ljava/lang/String;
    return-object v0
.end method

.method public static doConvertIpVersion(Ljava/lang/String;)I
    .locals 8
    .param p0, "ver"    # Ljava/lang/String;

    .line 510
    sget-object v0, Lcom/sec/internal/ims/ss/UtUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doConvertIpVersion type : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x6

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "naptr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v5

    goto :goto_1

    :sswitch_1
    const-string/jumbo v0, "srv"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v4

    goto :goto_1

    :sswitch_2
    const-string v0, "ipv4v6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_1

    :sswitch_3
    const-string v0, "ipv6pref"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :sswitch_4
    const-string v0, "ipv6only"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v6

    goto :goto_1

    :sswitch_5
    const-string v0, "ipv4pref"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_6
    const-string v0, "ipv4only"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v7

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 526
    return v7

    .line 524
    :pswitch_0
    return v1

    .line 521
    :pswitch_1
    return v2

    .line 519
    :pswitch_2
    return v3

    .line 517
    :pswitch_3
    return v4

    .line 515
    :pswitch_4
    return v5

    .line 513
    :pswitch_5
    return v6

    nop

    :sswitch_data_0
    .sparse-switch
        -0x737decef -> :sswitch_6
        -0x737d6a78 -> :sswitch_5
        -0x7361bded -> :sswitch_4
        -0x73613b76 -> :sswitch_3
        -0x467268db -> :sswitch_2
        0x1bdf7 -> :sswitch_1
        0x63be45b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static doconvertCBType(ZI)I
    .locals 1
    .param p0, "action"    # Z
    .param p1, "type"    # I

    .line 478
    packed-switch p1, :pswitch_data_0

    .line 494
    const/4 v0, 0x0

    return v0

    .line 491
    :pswitch_0
    if-eqz p0, :cond_0

    const/16 v0, 0x77

    goto :goto_0

    :cond_0
    const/16 v0, 0x76

    :goto_0
    return v0

    .line 483
    :pswitch_1
    if-eqz p0, :cond_1

    const/16 v0, 0x69

    goto :goto_1

    :cond_1
    const/16 v0, 0x68

    :goto_1
    return v0

    .line 489
    :pswitch_2
    if-eqz p0, :cond_2

    const/16 v0, 0x67

    goto :goto_2

    :cond_2
    const/16 v0, 0x66

    :goto_2
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public static doconvertCbCondition(I)Ljava/lang/String;
    .locals 3
    .param p0, "condition"    # I

    .line 456
    sget-object v0, Lcom/sec/internal/ims/ss/UtUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "convertICBtype type :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const-string v0, ""

    packed-switch p0, :pswitch_data_0

    .line 474
    return-object v0

    .line 469
    :pswitch_0
    const-string/jumbo v0, "ss:anonymous"

    return-object v0

    .line 467
    :pswitch_1
    const-string/jumbo v0, "roaming"

    return-object v0

    .line 463
    :pswitch_2
    const-string v0, "international-exHC"

    return-object v0

    .line 461
    :pswitch_3
    const-string v0, "international"

    return-object v0

    .line 459
    :pswitch_4
    return-object v0

    .line 465
    :pswitch_5
    return-object v0

    .line 471
    :cond_0
    const-string v0, "cp:identity"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static doconvertCondition(I)Ljava/lang/String;
    .locals 2
    .param p0, "condition"    # I

    .line 439
    const-string v0, ""

    if-eqz p0, :cond_4

    const/4 v1, 0x1

    if-eq p0, v1, :cond_3

    const/4 v1, 0x2

    if-eq p0, v1, :cond_2

    const/4 v1, 0x3

    if-eq p0, v1, :cond_1

    const/4 v1, 0x6

    if-eq p0, v1, :cond_0

    .line 452
    return-object v0

    .line 447
    :cond_0
    const-string v0, "not-registered"

    return-object v0

    .line 445
    :cond_1
    const-string v0, "not-reachable"

    return-object v0

    .line 449
    :cond_2
    const-string v0, "no-answer"

    return-object v0

    .line 443
    :cond_3
    const-string v0, "busy"

    return-object v0

    .line 441
    :cond_4
    return-object v0
.end method

.method public static doconvertMediaTypeToSsClass(Ljava/util/List;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/ss/MEDIA;",
            ">;)I"
        }
    .end annotation

    .line 498
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/ss/MEDIA;>;"
    if-eqz p0, :cond_1

    .line 499
    sget-object v0, Lcom/sec/internal/ims/ss/MEDIA;->VIDEO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 500
    const/16 v0, 0x10

    return v0

    .line 501
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 502
    const/4 v0, 0x1

    return v0

    .line 506
    :cond_1
    const/16 v0, 0xff

    return v0
.end method

.method public static encodeClipResponse(I)I
    .locals 1
    .param p0, "response"    # I

    .line 837
    const/4 v0, 0x1

    if-eqz p0, :cond_2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    .line 845
    const/4 v0, 0x0

    return v0

    .line 843
    :cond_0
    const/4 v0, 0x4

    return v0

    .line 841
    :cond_1
    const/4 v0, 0x3

    return v0

    .line 839
    :cond_2
    return v0
.end method

.method public static encodeClirResponse(I)I
    .locals 2
    .param p0, "response"    # I

    .line 820
    const/4 v0, 0x1

    if-eqz p0, :cond_4

    const/4 v1, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x4

    if-eq p0, v1, :cond_2

    const/4 v1, 0x3

    if-eq p0, v1, :cond_1

    if-eq p0, v0, :cond_0

    .line 832
    const/4 v0, 0x0

    return v0

    .line 830
    :cond_0
    const/4 v0, 0x6

    return v0

    .line 828
    :cond_1
    const/4 v0, 0x5

    return v0

    .line 826
    :cond_2
    return v0

    .line 824
    :cond_3
    return v1

    .line 822
    :cond_4
    return v0
.end method

.method public static getAccpetEncoding(I)Ljava/lang/String;
    .locals 2
    .param p0, "phoneId"    # I

    .line 811
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 812
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->H3G:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SMARTFREN:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELE2_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 816
    :cond_0
    const-string v1, "*"

    return-object v1

    .line 813
    :cond_1
    :goto_0
    const-string v1, ""

    return-object v1
.end method

.method public static getBSFDomain(Landroid/content/Context;I)Ljava/lang/String;
    .locals 13
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 644
    nop

    .line 645
    const-string v0, "bsf_ip"

    const-string v1, ""

    invoke-static {p0, p1, v0, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 647
    .local v0, "defaultBsfip":Ljava/lang/String;
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 648
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v1, :cond_0

    .line 649
    return-object v0

    .line 651
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v2

    .line 653
    .local v2, "operator":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v3

    const/4 v4, 0x5

    const/4 v5, 0x1

    const/4 v6, 0x3

    const/4 v7, 0x0

    if-nez v3, :cond_a

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_3

    .line 672
    :cond_1
    const-string v3, ""

    .line 674
    .local v3, "retVal":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->hasIsim()Z

    move-result v8

    const-string v9, ".pub.3gppnetwork.org"

    if-eqz v8, :cond_7

    .line 675
    const-string v4, ""

    .line 676
    .local v4, "impiDomain":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImpi()Ljava/lang/String;

    move-result-object v5

    .line 677
    .local v5, "impi":Ljava/lang/String;
    if-nez v5, :cond_2

    .line 678
    sget-object v6, Lcom/sec/internal/ims/ss/UtUtils;->LOG_TAG:Ljava/lang/String;

    const-string v7, "NULL IMPI received from SIM :: Returning DEFAULT BSFIP !!"

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    return-object v0

    .line 681
    :cond_2
    const/16 v6, 0x40

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 682
    .local v6, "domainIndex":I
    if-lez v6, :cond_6

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-ne v6, v8, :cond_3

    goto :goto_1

    .line 685
    :cond_3
    add-int/lit8 v8, v6, 0x1

    invoke-virtual {v5, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 686
    const-string v8, ".3gppnetwork.org"

    invoke-virtual {v4, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    const-string v11, "bsf."

    if-eqz v10, :cond_5

    .line 690
    invoke-virtual {v4, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 691
    if-gtz v6, :cond_4

    .line 692
    return-object v0

    .line 694
    :cond_4
    invoke-virtual {v4, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 695
    .local v7, "impiDomainBefore3gpp":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 696
    .end local v7    # "impiDomainBefore3gpp":Ljava/lang/String;
    goto :goto_0

    .line 701
    :cond_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 703
    .end local v4    # "impiDomain":Ljava/lang/String;
    .end local v5    # "impi":Ljava/lang/String;
    .end local v6    # "domainIndex":I
    :goto_0
    nop

    .line 722
    return-object v3

    .line 683
    .restart local v4    # "impiDomain":Ljava/lang/String;
    .restart local v5    # "impi":Ljava/lang/String;
    .restart local v6    # "domainIndex":I
    :cond_6
    :goto_1
    return-object v0

    .line 704
    .end local v4    # "impiDomain":Ljava/lang/String;
    .end local v5    # "impi":Ljava/lang/String;
    .end local v6    # "domainIndex":I
    :cond_7
    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v8, v4, :cond_8

    goto :goto_2

    .line 708
    :cond_8
    :try_start_0
    invoke-virtual {v2, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 709
    .local v4, "mcc":Ljava/lang/String;
    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 710
    .local v6, "mnc":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 711
    .local v8, "sipUriBuilder":Ljava/lang/StringBuilder;
    const-string v10, "bsf.mnc"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 712
    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v11, "%03d"

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v5, v7

    invoke-static {v10, v11, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 713
    const-string v5, ".mcc"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 714
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 715
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 716
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v5

    .line 717
    .end local v4    # "mcc":Ljava/lang/String;
    .end local v6    # "mnc":Ljava/lang/String;
    .end local v8    # "sipUriBuilder":Ljava/lang/StringBuilder;
    :catch_0
    move-exception v4

    .line 718
    .local v4, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v4}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 719
    return-object v0

    .line 705
    .end local v4    # "e":Ljava/lang/NumberFormatException;
    :cond_9
    :goto_2
    return-object v0

    .line 654
    .end local v3    # "retVal":Ljava/lang/String;
    :cond_a
    :goto_3
    const-string v3, "mncXXX.mccXXX"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 655
    const-string v3, "000"

    .line 656
    .local v3, "mcc":Ljava/lang/String;
    const-string v8, "000"

    .line 657
    .local v8, "mnc":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_c

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    if-lt v9, v4, :cond_c

    .line 658
    invoke-virtual {v2, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 659
    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 660
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x2

    if-ne v4, v6, :cond_b

    .line 661
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    .line 662
    :cond_b
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v5, :cond_c

    .line 663
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "00"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 666
    :cond_c
    :goto_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mnc"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "mncXXX"

    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 667
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mcc"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "mccXXX"

    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 669
    .end local v3    # "mcc":Ljava/lang/String;
    .end local v8    # "mnc":Ljava/lang/String;
    :cond_d
    return-object v0
.end method

.method public static getDomainfromImpi(I)Ljava/lang/String;
    .locals 3
    .param p0, "phoneId"    # I

    .line 801
    invoke-static {p0}, Lcom/sec/internal/ims/ss/UtUtils;->getimpi(I)Ljava/lang/String;

    move-result-object v0

    .line 803
    .local v0, "impi":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 804
    const/4 v1, 0x2

    const-string v2, "@"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v1, v1, v2

    return-object v1

    .line 807
    :cond_0
    return-object v0
.end method

.method public static getNAFDomain(Landroid/content/Context;I)Ljava/lang/String;
    .locals 13
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 541
    nop

    .line 542
    const-string v0, "auth_proxy_ip"

    const-string v1, ""

    invoke-static {p0, p1, v0, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 544
    .local v0, "defaultDomain":Ljava/lang/String;
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 545
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v1, :cond_0

    .line 546
    return-object v0

    .line 549
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 550
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v3

    .line 551
    .local v3, "operator":Ljava/lang/String;
    nop

    .line 552
    const/4 v4, 0x0

    const-string v5, "enable_gba"

    invoke-static {p0, p1, v5, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v5

    .line 554
    .local v5, "enableGBA":I
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 555
    return-object v0

    .line 558
    :cond_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    const-string v7, "mnc"

    const/4 v8, 0x5

    const/4 v9, 0x3

    const/4 v10, 0x1

    if-nez v6, :cond_5

    .line 559
    const-string v6, "mncXXX.mccXXX"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 560
    const-string v6, "000"

    .line 561
    .local v6, "mcc":Ljava/lang/String;
    const-string v11, "000"

    .line 562
    .local v11, "mnc":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v12

    if-lt v12, v8, :cond_3

    .line 563
    invoke-virtual {v3, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 564
    invoke-virtual {v3, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    .line 565
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v8, 0x2

    if-ne v4, v8, :cond_2

    .line 566
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "0"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_0

    .line 567
    :cond_2
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v10, :cond_3

    .line 568
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "00"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 571
    :cond_3
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v7, "mncXXX"

    invoke-virtual {v0, v7, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 572
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mcc"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v7, "mccXXX"

    invoke-virtual {v0, v7, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 573
    return-object v0

    .line 576
    .end local v6    # "mcc":Ljava/lang/String;
    .end local v11    # "mnc":Ljava/lang/String;
    :cond_4
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SAMSUNG:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v6, :cond_5

    .line 577
    return-object v0

    .line 581
    :cond_5
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->hasIsim()Z

    move-result v6

    if-eqz v6, :cond_b

    .line 582
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImpi()Ljava/lang/String;

    move-result-object v4

    .line 583
    .local v4, "xcapDomain":Ljava/lang/String;
    if-nez v4, :cond_6

    .line 584
    return-object v0

    .line 587
    :cond_6
    const/16 v6, 0x40

    if-ne v5, v10, :cond_7

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v8, :cond_7

    .line 588
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "naf."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    add-int/2addr v6, v10

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 589
    sget-object v6, Lcom/sec/internal/ims/ss/UtUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "xcapDomain :"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 590
    :cond_7
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    const-string/jumbo v9, "xcap."

    if-ne v2, v8, :cond_9

    .line 591
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    add-int/2addr v6, v10

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 592
    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 593
    .local v6, "foundMnc":I
    if-lez v6, :cond_8

    .line 594
    add-int/lit8 v7, v6, 0x6

    .line 595
    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 594
    const-string v8, "mnc000"

    invoke-virtual {v4, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 597
    .end local v6    # "foundMnc":I
    :cond_8
    goto :goto_1

    .line 598
    :cond_9
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    add-int/2addr v6, v10

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 601
    :goto_1
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 602
    const-string v6, "3gppnetwork.org"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 603
    const-string/jumbo v7, "pub.3gppnetwork.org"

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 605
    :cond_a
    return-object v4

    .line 608
    .end local v4    # "xcapDomain":Ljava/lang/String;
    :cond_b
    if-eqz v3, :cond_10

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v6, v8, :cond_c

    goto :goto_3

    .line 612
    :cond_c
    :try_start_0
    invoke-virtual {v3, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 613
    .local v6, "mcc":Ljava/lang/String;
    invoke-virtual {v3, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 614
    .local v7, "mnc":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v8, :cond_d

    .line 615
    const-string v8, "000"

    move-object v7, v8

    goto :goto_2

    .line 616
    :cond_d
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v8, :cond_e

    .line 617
    const-string v8, "460"

    move-object v6, v8

    .line 618
    const-string v8, "011"

    move-object v7, v8

    goto :goto_2

    .line 619
    :cond_e
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v8, :cond_f

    .line 620
    const-string v8, "455"

    move-object v6, v8

    .line 621
    const-string v8, "007"

    move-object v7, v8

    .line 624
    :cond_f
    :goto_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 625
    .local v8, "sipUriBuilder":Ljava/lang/StringBuilder;
    const-string/jumbo v9, "xcap.ims.mnc"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 626
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v11, "%03d"

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v10, v4

    invoke-static {v9, v11, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 627
    const-string v4, ".mcc"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 628
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 629
    const-string v4, ".pub.3gppnetwork.org"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 630
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v4

    .line 631
    .end local v6    # "mcc":Ljava/lang/String;
    .end local v7    # "mnc":Ljava/lang/String;
    .end local v8    # "sipUriBuilder":Ljava/lang/StringBuilder;
    :catch_0
    move-exception v4

    .line 632
    .local v4, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v4}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 633
    return-object v0

    .line 609
    .end local v4    # "e":Ljava/lang/NumberFormatException;
    :cond_10
    :goto_3
    return-object v0
.end method

.method public static getNumberFromURI(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0, "source"    # Ljava/lang/String;

    .line 726
    move-object v0, p0

    .line 728
    .local v0, "target":Ljava/lang/String;
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 729
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v0, v1, v3

    .line 732
    :cond_0
    const-string/jumbo v1, "sip:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v4, ""

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    .line 733
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 734
    .local v1, "temp":[Ljava/lang/String;
    array-length v2, v1

    if-le v2, v5, :cond_1

    aget-object v4, v1, v5

    :cond_1
    move-object v0, v4

    .line 735
    .end local v1    # "temp":[Ljava/lang/String;
    goto :goto_0

    :cond_2
    const-string/jumbo v1, "tel:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 736
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 737
    .restart local v1    # "temp":[Ljava/lang/String;
    array-length v2, v1

    if-le v2, v5, :cond_3

    aget-object v4, v1, v5

    :cond_3
    move-object v0, v4

    .line 738
    .end local v1    # "temp":[Ljava/lang/String;
    nop

    .line 742
    :goto_0
    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 743
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v0, v1, v3

    .line 745
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/ss/UtUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getNumberFromURI : ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] -> : ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 747
    return-object v0

    .line 739
    :cond_5
    return-object v0
.end method

.method public static getimpi(I)Ljava/lang/String;
    .locals 4
    .param p0, "phoneId"    # I

    .line 781
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 782
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v1, 0x0

    .line 784
    .local v1, "impi":Ljava/lang/String;
    if-eqz v0, :cond_1

    .line 785
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasIsim()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 786
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImpi()Ljava/lang/String;

    move-result-object v1

    .line 788
    :cond_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 789
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getDerivedImpi()Ljava/lang/String;

    move-result-object v1

    .line 792
    :cond_1
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 793
    const-string v1, ""

    .line 794
    sget-object v2, Lcom/sec/internal/ims/ss/UtUtils;->LOG_TAG:Ljava/lang/String;

    const-string v3, "There is no impi"

    invoke-static {v2, p0, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 796
    :cond_2
    return-object v1
.end method

.method public static isCallBarringType(I)Z
    .locals 1
    .param p0, "ssType"    # I

    .line 850
    const/16 v0, 0x66

    if-eq p0, v0, :cond_1

    const/16 v0, 0x67

    if-eq p0, v0, :cond_1

    const/16 v0, 0x68

    if-eq p0, v0, :cond_1

    const/16 v0, 0x69

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 854
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 852
    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public static isNeedCSFB(II)Z
    .locals 2
    .param p0, "statusCode"    # I
    .param p1, "phoneId"    # I

    .line 531
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 532
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELECOM_ITALY:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    .line 533
    const/16 v1, 0x191

    if-ne p0, v1, :cond_0

    .line 534
    const/4 v1, 0x1

    return v1

    .line 537
    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method public static isRealmFromUsername(I)Z
    .locals 2
    .param p0, "phoneId"    # I

    .line 638
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 639
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KPN_NED:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_CZ:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_SLOVAKIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    return v1
.end method

.method public static makeInternationNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "number"    # Ljava/lang/String;
    .param p1, "prefix"    # Ljava/lang/String;

    .line 751
    sget-object v0, Lcom/sec/internal/ims/ss/UtUtils;->LOG_TAG:Ljava/lang/String;

    const-string v1, "makeInternationNumber"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 752
    move-object v0, p0

    .line 753
    .local v0, "phoneNumber":Ljava/lang/String;
    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 754
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 756
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 758
    :goto_0
    return-object v0
.end method

.method public static makeMultipleXml(Lcom/sec/internal/ims/ss/CallBarringData;ILcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 17
    .param p0, "data"    # Lcom/sec/internal/ims/ss/CallBarringData;
    .param p1, "type"    # I
    .param p2, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 150
    move-object/from16 v0, p2

    const/16 v1, 0x69

    move/from16 v2, p1

    if-ne v2, v1, :cond_1

    .line 151
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    const-string/jumbo v1, "ss:outgoing-communication-barring"

    goto :goto_0

    :cond_0
    const-string/jumbo v1, "outgoing-communication-barring"

    goto :goto_0

    .line 152
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_2

    const-string/jumbo v1, "ss:incoming-communication-barring"

    goto :goto_0

    :cond_2
    const-string v1, "incoming-communication-barring"

    :goto_0
    nop

    .line 153
    .local v1, "name":Ljava/lang/String;
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v3, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    const-string v4, "active"

    const-string/jumbo v5, "true"

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    .line 154
    .local v3, "xml":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v4, :cond_3

    .line 155
    const-string/jumbo v4, "xmlns:ss"

    const-string v5, "http://uri.etsi.org/ngn/params/xml/simservs/xcap"

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 158
    :cond_3
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v5, "cp:ruleset"

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 159
    .local v4, "ruleset":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v5, :cond_4

    .line 160
    const-string/jumbo v5, "xmlns:cp"

    const-string/jumbo v6, "urn:ietf:params:xml:ns:common-policy"

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 163
    :cond_4
    move-object/from16 v5, p0

    iget-object v6, v5, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_15

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 164
    .local v7, "rules":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    new-instance v8, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v9, "cp:rule"

    invoke-direct {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 165
    .local v8, "rule":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v9, v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    const-string v10, "id"

    invoke-virtual {v8, v10, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 166
    new-instance v9, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v11, "cp:conditions"

    invoke-direct {v9, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 167
    .local v9, "conditions":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v11, v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v11, v11, Lcom/sec/internal/ims/ss/Condition;->condition:I

    invoke-static {v11}, Lcom/sec/internal/ims/ss/UtUtils;->doconvertCbCondition(I)Ljava/lang/String;

    move-result-object v11

    .line 169
    .local v11, "mCondition":Ljava/lang/String;
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    const/16 v13, 0xa

    const-string/jumbo v14, "ss"

    if-nez v12, :cond_8

    .line 170
    iget-object v12, v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v12, v12, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-ne v12, v13, :cond_6

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v12, :cond_6

    .line 171
    new-instance v12, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v15, "cp:identity"

    invoke-direct {v12, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 172
    .local v12, "identity":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v15, v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->target:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_5

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v13, v16

    check-cast v13, Ljava/lang/String;

    .line 173
    .local v13, "uri":Ljava/lang/String;
    move-object/from16 v16, v1

    .end local v1    # "name":Ljava/lang/String;
    .local v16, "name":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v2, "cp:one"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 174
    .local v1, "oneId":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    invoke-virtual {v1, v10, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 175
    invoke-virtual {v12, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 176
    .end local v1    # "oneId":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .end local v13    # "uri":Ljava/lang/String;
    move/from16 v2, p1

    move-object/from16 v1, v16

    const/16 v13, 0xa

    goto :goto_2

    .line 177
    .end local v16    # "name":Ljava/lang/String;
    .local v1, "name":Ljava/lang/String;
    :cond_5
    move-object/from16 v16, v1

    .end local v1    # "name":Ljava/lang/String;
    .restart local v16    # "name":Ljava/lang/String;
    invoke-virtual {v9, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 178
    .end local v12    # "identity":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    goto :goto_3

    .line 170
    .end local v16    # "name":Ljava/lang/String;
    .restart local v1    # "name":Ljava/lang/String;
    :cond_6
    move-object/from16 v16, v1

    .line 179
    .end local v1    # "name":Ljava/lang/String;
    .restart local v16    # "name":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v1, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 180
    .local v1, "condition":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_7

    .line 181
    const-string/jumbo v2, "ss:"

    invoke-virtual {v11, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "cp:"

    invoke-virtual {v11, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 182
    invoke-virtual {v1, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 184
    :cond_7
    invoke-virtual {v9, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    goto :goto_3

    .line 169
    .end local v16    # "name":Ljava/lang/String;
    .local v1, "name":Ljava/lang/String;
    :cond_8
    move-object/from16 v16, v1

    .line 188
    .end local v1    # "name":Ljava/lang/String;
    .restart local v16    # "name":Ljava/lang/String;
    :goto_3
    iget-object v1, v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v1, v1, Lcom/sec/internal/ims/ss/Condition;->state:Z

    if-nez v1, :cond_b

    .line 189
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v2, "rule-deactivated"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 190
    .local v1, "deactivated":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_9

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_a

    .line 191
    :cond_9
    invoke-virtual {v1, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 193
    :cond_a
    invoke-virtual {v9, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 195
    .end local v1    # "deactivated":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_b
    iget-object v1, v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v1, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/16 v2, 0xa

    if-eq v1, v2, :cond_10

    iget-object v1, v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v1, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/4 v2, 0x6

    if-eq v1, v2, :cond_10

    .line 196
    iget-object v1, v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    if-eqz v1, :cond_10

    iget-object v1, v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_10

    .line 197
    iget-object v1, v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/MEDIA;

    .line 198
    .local v2, "m":Lcom/sec/internal/ims/ss/MEDIA;
    new-instance v10, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v12, "media"

    invoke-direct {v10, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 199
    .local v10, "xmlMedia":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v12, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v12, :cond_c

    .line 200
    invoke-virtual {v10, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 202
    :cond_c
    sget-object v12, Lcom/sec/internal/ims/ss/UtUtils$1;->$SwitchMap$com$sec$internal$ims$ss$MEDIA:[I

    invoke-virtual {v2}, Lcom/sec/internal/ims/ss/MEDIA;->ordinal()I

    move-result v13

    aget v12, v12, v13

    const/4 v13, 0x1

    if-eq v12, v13, :cond_e

    const/4 v13, 0x2

    if-eq v12, v13, :cond_d

    goto :goto_5

    .line 207
    :cond_d
    const-string/jumbo v12, "video"

    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 208
    goto :goto_5

    .line 204
    :cond_e
    const-string v12, "audio"

    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 205
    nop

    .line 213
    :goto_5
    sget-object v12, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    if-eq v2, v12, :cond_f

    .line 214
    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 216
    .end local v2    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    .end local v10    # "xmlMedia":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_f
    goto :goto_4

    .line 220
    :cond_10
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v2, "cp:actions"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 222
    .local v1, "actions":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v10, "allow"

    invoke-direct {v2, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 223
    .local v2, "allow":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v10, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v10, :cond_11

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v10, :cond_12

    .line 224
    :cond_11
    invoke-virtual {v2, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 226
    :cond_12
    const-string v10, "false"

    invoke-virtual {v2, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 227
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 230
    sget-object v10, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v10, :cond_13

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->BATELCO_BAHRAIN:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v10, :cond_13

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->WIND_GREECE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v10, :cond_13

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_DOMINICAN:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v10, :cond_14

    .line 231
    :cond_13
    iget-object v10, v7, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->actions:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_6
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_14

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/ss/ActionElm;

    .line 232
    .local v12, "elm":Lcom/sec/internal/ims/ss/ActionElm;
    new-instance v13, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v14, v12, Lcom/sec/internal/ims/ss/ActionElm;->name:Ljava/lang/String;

    iget-object v15, v12, Lcom/sec/internal/ims/ss/ActionElm;->value:Ljava/lang/String;

    invoke-direct {v13, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    .local v13, "xmlElm":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    invoke-virtual {v1, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 234
    .end local v12    # "elm":Lcom/sec/internal/ims/ss/ActionElm;
    .end local v13    # "xmlElm":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    goto :goto_6

    .line 237
    :cond_14
    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 238
    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 239
    invoke-virtual {v4, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 240
    .end local v1    # "actions":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .end local v2    # "allow":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .end local v7    # "rules":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    .end local v8    # "rule":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .end local v9    # "conditions":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .end local v11    # "mCondition":Ljava/lang/String;
    move/from16 v2, p1

    move-object/from16 v1, v16

    goto/16 :goto_1

    .line 242
    .end local v16    # "name":Ljava/lang/String;
    .local v1, "name":Ljava/lang/String;
    :cond_15
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 244
    return-object v3
.end method

.method public static makeMultipleXml(Lcom/sec/internal/ims/ss/CallForwardingData;Lcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 16
    .param p0, "data"    # Lcom/sec/internal/ims/ss/CallForwardingData;
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 40
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_0

    const-string/jumbo v2, "ss:communication-diversion"

    goto :goto_0

    :cond_0
    const-string v2, "communication-diversion"

    .line 41
    .local v2, "name":Ljava/lang/String;
    :goto_0
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    const-string v4, "active"

    const-string/jumbo v5, "true"

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    .line 42
    .local v3, "xml":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v4, :cond_1

    .line 43
    const-string/jumbo v4, "xmlns:ss"

    const-string v5, "http://uri.etsi.org/ngn/params/xml/simservs/xcap"

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 45
    :cond_1
    iget v4, v0, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    const-string/jumbo v5, "ss"

    if-lez v4, :cond_3

    .line 46
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v6, "NoReplyTimer"

    invoke-direct {v4, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 47
    .local v4, "noreplytimer":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v6, :cond_2

    .line 48
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 50
    :cond_2
    iget v6, v0, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 51
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 53
    .end local v4    # "noreplytimer":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_3
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v6, "cp:ruleset"

    invoke-direct {v4, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 54
    .local v4, "ruleset":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v6, v0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_11

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 55
    .local v7, "rules":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    new-instance v8, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v9, "cp:rule"

    invoke-direct {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 56
    .local v8, "rule":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v9, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    const-string v10, "id"

    invoke-virtual {v8, v10, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 57
    new-instance v9, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v10, "cp:conditions"

    invoke-direct {v9, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 59
    .local v9, "condition":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v10, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v10, v10, Lcom/sec/internal/ims/ss/Condition;->condition:I

    invoke-static {v10}, Lcom/sec/internal/ims/ss/UtUtils;->doconvertCondition(I)Ljava/lang/String;

    move-result-object v10

    .line 60
    .local v10, "mCondition":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_5

    .line 61
    new-instance v11, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v11, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 62
    .local v11, "cfcondition":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v12, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v12, :cond_4

    .line 63
    invoke-virtual {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 65
    :cond_4
    invoke-virtual {v9, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 68
    .end local v11    # "cfcondition":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_5
    iget-object v11, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    if-eqz v11, :cond_a

    iget-object v11, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-lez v11, :cond_a

    .line 69
    iget-object v11, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_a

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/ss/MEDIA;

    .line 70
    .local v12, "m":Lcom/sec/internal/ims/ss/MEDIA;
    new-instance v13, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v14, "media"

    invoke-direct {v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 71
    .local v13, "xmlMedia":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v14, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v14, :cond_6

    .line 72
    invoke-virtual {v13, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 74
    :cond_6
    sget-object v14, Lcom/sec/internal/ims/ss/UtUtils$1;->$SwitchMap$com$sec$internal$ims$ss$MEDIA:[I

    invoke-virtual {v12}, Lcom/sec/internal/ims/ss/MEDIA;->ordinal()I

    move-result v15

    aget v14, v14, v15

    const/4 v15, 0x1

    if-eq v14, v15, :cond_8

    const/4 v15, 0x2

    if-eq v14, v15, :cond_7

    goto :goto_3

    .line 79
    :cond_7
    const-string/jumbo v14, "video"

    invoke-virtual {v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 80
    goto :goto_3

    .line 76
    :cond_8
    const-string v14, "audio"

    invoke-virtual {v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 77
    nop

    .line 85
    :goto_3
    sget-object v14, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    if-eq v12, v14, :cond_9

    .line 86
    invoke-virtual {v9, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 88
    .end local v12    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    .end local v13    # "xmlMedia":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_9
    goto :goto_2

    .line 91
    :cond_a
    iget-object v11, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v11, v11, Lcom/sec/internal/ims/ss/Condition;->state:Z

    if-nez v11, :cond_c

    .line 92
    new-instance v11, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v12, "rule-deactivated"

    invoke-direct {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 93
    .local v11, "deactivate":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v12, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v12, :cond_b

    .line 94
    invoke-virtual {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 96
    :cond_b
    invoke-virtual {v9, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 99
    .end local v11    # "deactivate":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_c
    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 100
    new-instance v11, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v12, "cp:actions"

    invoke-direct {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 102
    .local v11, "actions":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    const/4 v12, 0x0

    .line 103
    .local v12, "forward":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    new-instance v13, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v14, "target"

    invoke-direct {v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 104
    .local v13, "target":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v14, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v14, :cond_d

    .line 105
    new-instance v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v15, "ss:forward-to"

    invoke-direct {v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    move-object v12, v14

    .line 106
    invoke-virtual {v13, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    goto :goto_4

    .line 108
    :cond_d
    new-instance v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v15, "forward-to"

    invoke-direct {v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    move-object v12, v14

    .line 111
    :goto_4
    iget-object v14, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v14, v14, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_e

    .line 112
    iget-object v14, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v14, v14, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-virtual {v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 113
    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    goto :goto_5

    .line 114
    :cond_e
    iget-object v14, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v14, v14, Lcom/sec/internal/ims/ss/Condition;->state:Z

    if-nez v14, :cond_f

    iget-object v14, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v14, v14, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_f

    .line 115
    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 118
    :cond_f
    :goto_5
    iget-object v14, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v14, v14, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    if-eqz v14, :cond_10

    iget-object v14, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v14, v14, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v14

    if-lez v14, :cond_10

    .line 119
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_6
    iget-object v15, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v15, v15, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    if-ge v14, v15, :cond_10

    .line 120
    new-instance v15, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v0, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/ss/ForwardElm;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/ForwardElm;->id:Ljava/lang/String;

    invoke-direct {v15, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    move-object v0, v15

    .line 121
    .local v0, "notify":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v15, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v15, v15, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v15, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/sec/internal/ims/ss/ForwardElm;

    iget-boolean v15, v15, Lcom/sec/internal/ims/ss/ForwardElm;->status:Z

    invoke-static {v15}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 122
    invoke-virtual {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 119
    .end local v0    # "notify":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    goto :goto_6

    .line 126
    .end local v14    # "i":I
    :cond_10
    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 127
    invoke-virtual {v8, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 128
    invoke-virtual {v4, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 129
    .end local v7    # "rules":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .end local v8    # "rule":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .end local v9    # "condition":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .end local v10    # "mCondition":Ljava/lang/String;
    .end local v11    # "actions":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .end local v12    # "forward":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .end local v13    # "target":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    move-object/from16 v0, p0

    goto/16 :goto_1

    .line 131
    :cond_11
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 133
    return-object v3
.end method

.method public static makeNoReplyTimerXml(II)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 3
    .param p0, "time"    # I
    .param p1, "phoneId"    # I

    .line 137
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 139
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 142
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v2, "NoReplyTimer"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .local v1, "mainElement":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    goto :goto_1

    .line 140
    .end local v1    # "mainElement":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_1
    :goto_0
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v2, "ss:NoReplyTimer"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 144
    .restart local v1    # "mainElement":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :goto_1
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 146
    return-object v1
.end method

.method public static makeSingleXml(Lcom/sec/internal/ims/ss/CallBarringData$Rule;Lcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 10
    .param p0, "rules"    # Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 370
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v1, "cp:rule"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 371
    .local v0, "rule":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 373
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v2, "cp:conditions"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 374
    .local v1, "conditions":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtUtils;->doconvertCbCondition(I)Ljava/lang/String;

    move-result-object v2

    .line 375
    .local v2, "mCondition":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string/jumbo v4, "ss"

    if-nez v3, :cond_1

    .line 376
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 377
    .local v3, "condition":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne p1, v5, :cond_0

    .line 378
    const-string/jumbo v5, "ss:"

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "cp:"

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 379
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 381
    :cond_0
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 384
    .end local v3    # "condition":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    if-eqz v3, :cond_6

    iget-object v3, p0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_6

    .line 385
    iget-object v3, p0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/ss/MEDIA;

    .line 386
    .local v5, "m":Lcom/sec/internal/ims/ss/MEDIA;
    new-instance v6, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v7, "media"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 387
    .local v6, "xmlMedia":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne p1, v7, :cond_2

    .line 388
    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 390
    :cond_2
    sget-object v7, Lcom/sec/internal/ims/ss/UtUtils$1;->$SwitchMap$com$sec$internal$ims$ss$MEDIA:[I

    invoke-virtual {v5}, Lcom/sec/internal/ims/ss/MEDIA;->ordinal()I

    move-result v8

    aget v7, v7, v8

    const/4 v8, 0x1

    if-eq v7, v8, :cond_4

    const/4 v8, 0x2

    if-eq v7, v8, :cond_3

    goto :goto_1

    .line 395
    :cond_3
    const-string/jumbo v7, "video"

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 396
    goto :goto_1

    .line 392
    :cond_4
    const-string v7, "audio"

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 393
    nop

    .line 401
    :goto_1
    sget-object v7, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    if-eq v5, v7, :cond_5

    .line 402
    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 404
    .end local v5    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    .end local v6    # "xmlMedia":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_5
    goto :goto_0

    .line 407
    :cond_6
    iget-object v3, p0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v3, v3, Lcom/sec/internal/ims/ss/Condition;->state:Z

    if-nez v3, :cond_8

    .line 408
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v5, "rule-deactivated"

    invoke-direct {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 409
    .local v3, "deactivate":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne p1, v5, :cond_7

    .line 410
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 412
    :cond_7
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 415
    .end local v3    # "deactivate":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_8
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v5, "cp:actions"

    invoke-direct {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 416
    .local v3, "actions":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v6, "allow"

    invoke-direct {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 417
    .local v5, "allow":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq p1, v6, :cond_9

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne p1, v6, :cond_a

    .line 418
    :cond_9
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 420
    :cond_a
    const-string v4, "false"

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 422
    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 425
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-eq p1, v4, :cond_b

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->BATELCO_BAHRAIN:Lcom/sec/internal/ims/util/Mno;

    if-eq p1, v4, :cond_b

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->WIND_GREECE:Lcom/sec/internal/ims/util/Mno;

    if-eq p1, v4, :cond_b

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->CLARO_DOMINICAN:Lcom/sec/internal/ims/util/Mno;

    if-ne p1, v4, :cond_c

    .line 426
    :cond_b
    iget-object v4, p0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->actions:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/ss/ActionElm;

    .line 427
    .local v6, "elm":Lcom/sec/internal/ims/ss/ActionElm;
    new-instance v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v8, v6, Lcom/sec/internal/ims/ss/ActionElm;->name:Ljava/lang/String;

    iget-object v9, v6, Lcom/sec/internal/ims/ss/ActionElm;->value:Ljava/lang/String;

    invoke-direct {v7, v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    .local v7, "xmlElm":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    invoke-virtual {v3, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 429
    .end local v6    # "elm":Lcom/sec/internal/ims/ss/ActionElm;
    .end local v7    # "xmlElm":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    goto :goto_2

    .line 432
    :cond_c
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 433
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 435
    return-object v0
.end method

.method public static makeSingleXml(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;ZLcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 1
    .param p0, "rules"    # Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .param p1, "support_ss"    # Z
    .param p2, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 272
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/sec/internal/ims/ss/UtUtils;->makeSingleXml(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;ZLcom/sec/internal/ims/util/Mno;I)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v0

    return-object v0
.end method

.method public static makeSingleXml(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;ZLcom/sec/internal/ims/util/Mno;I)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 11
    .param p0, "rules"    # Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .param p1, "support_ss"    # Z
    .param p2, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p3, "timer"    # I

    .line 276
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v1, "cp:rule"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 277
    .local v0, "rule":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 279
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v2, "cp:conditions"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 281
    .local v1, "condition":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/Condition;->state:Z

    const-string/jumbo v3, "ss"

    const/4 v4, 0x1

    if-nez v2, :cond_1

    .line 282
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v5, "rule-deactivated"

    invoke-direct {v2, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 283
    .local v2, "deactivate":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    if-ne p1, v4, :cond_0

    .line 284
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 286
    :cond_0
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 289
    .end local v2    # "deactivate":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtUtils;->doconvertCondition(I)Ljava/lang/String;

    move-result-object v2

    .line 290
    .local v2, "mCondition":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    .line 291
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 292
    .local v5, "condition_xml":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    if-ne p1, v4, :cond_2

    .line 293
    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 295
    :cond_2
    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 298
    .end local v5    # "condition_xml":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_3
    iget-object v5, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v5, v5, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    if-eqz v5, :cond_8

    iget-object v5, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v5, v5, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_8

    .line 299
    iget-object v5, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v5, v5, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/ss/MEDIA;

    .line 300
    .local v6, "m":Lcom/sec/internal/ims/ss/MEDIA;
    new-instance v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v8, "media"

    invoke-direct {v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 301
    .local v7, "xmlMedia":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-ne p2, v8, :cond_4

    .line 302
    invoke-virtual {v7, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 304
    :cond_4
    sget-object v8, Lcom/sec/internal/ims/ss/UtUtils$1;->$SwitchMap$com$sec$internal$ims$ss$MEDIA:[I

    invoke-virtual {v6}, Lcom/sec/internal/ims/ss/MEDIA;->ordinal()I

    move-result v9

    aget v8, v8, v9

    if-eq v8, v4, :cond_6

    const/4 v9, 0x2

    if-eq v8, v9, :cond_5

    goto :goto_1

    .line 309
    :cond_5
    const-string/jumbo v8, "video"

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 310
    goto :goto_1

    .line 306
    :cond_6
    const-string v8, "audio"

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 307
    nop

    .line 314
    :goto_1
    sget-object v8, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    if-eq v6, v8, :cond_7

    .line 315
    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 317
    .end local v6    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    .end local v7    # "xmlMedia":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_7
    goto :goto_0

    .line 320
    :cond_8
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v6, "cp:actions"

    invoke-direct {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 322
    .local v5, "actions":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    const/4 v6, 0x0

    .line 323
    .local v6, "forward":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    new-instance v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v8, "target"

    invoke-direct {v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 324
    .local v7, "target":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    if-ne p1, v4, :cond_9

    .line 325
    new-instance v8, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v9, "ss:forward-to"

    invoke-direct {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    move-object v6, v8

    .line 326
    invoke-virtual {v7, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    goto :goto_2

    .line 328
    :cond_9
    new-instance v8, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v9, "forward-to"

    invoke-direct {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    move-object v6, v8

    .line 330
    :goto_2
    iget-object v8, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v8, v8, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_a

    .line 331
    iget-object v8, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v8, v8, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 332
    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    goto :goto_3

    .line 333
    :cond_a
    iget-object v8, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v8, v8, Lcom/sec/internal/ims/ss/Condition;->state:Z

    if-nez v8, :cond_c

    iget-object v8, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v8, v8, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 334
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne p2, v8, :cond_b

    .line 335
    iget-object v8, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v8, v8, Lcom/sec/internal/ims/ss/Condition;->action:I

    const/4 v9, 0x4

    if-ne v8, v9, :cond_c

    .line 336
    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    goto :goto_3

    .line 339
    :cond_b
    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 343
    :cond_c
    :goto_3
    iget-object v8, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v8, v8, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    if-eqz v8, :cond_d

    iget-object v8, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v8, v8, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_d

    .line 344
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_4
    iget-object v9, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v9, v9, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_d

    .line 345
    new-instance v9, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v10, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v10, v10, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/ss/ForwardElm;

    iget-object v10, v10, Lcom/sec/internal/ims/ss/ForwardElm;->id:Ljava/lang/String;

    invoke-direct {v9, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 346
    .local v9, "notify":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v10, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v10, v10, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/ss/ForwardElm;

    iget-boolean v10, v10, Lcom/sec/internal/ims/ss/ForwardElm;->status:Z

    invoke-static {v10}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 347
    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 344
    .end local v9    # "notify":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 351
    .end local v8    # "i":I
    :cond_d
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 353
    if-lez p3, :cond_f

    .line 355
    new-instance v8, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v9, "NoReplyTimer"

    invoke-direct {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 356
    .local v8, "noreplytimer":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    if-ne p1, v4, :cond_e

    .line 357
    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 359
    :cond_e
    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 360
    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 363
    .end local v8    # "noreplytimer":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    :cond_f
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 364
    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 366
    return-object v0
.end method

.method public static makeSingleXml(Ljava/lang/String;IZ)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 5
    .param p0, "root"    # Ljava/lang/String;
    .param p1, "condition"    # I
    .param p2, "support_ss"    # Z

    .line 255
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 256
    .local v0, "mainElement":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v2, "default-behaviour"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 258
    .local v1, "nodeElement":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    if-eqz p2, :cond_0

    .line 259
    const-string/jumbo v2, "ss"

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 260
    const-string/jumbo v3, "xmlns:ss"

    const-string v4, "http://uri.etsi.org/ngn/params/xml/simservs/xcap"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 261
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 264
    :cond_0
    if-nez p1, :cond_1

    const-string v2, "false"

    goto :goto_0

    :cond_1
    const-string/jumbo v2, "true"

    :goto_0
    const-string v3, "active"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 265
    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    const-string/jumbo v2, "presentation-restricted"

    goto :goto_1

    :cond_2
    const-string/jumbo v2, "presentation-not-restricted"

    :goto_1
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 266
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 268
    return-object v0
.end method

.method public static makeSingleXml(Ljava/lang/String;Z)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 3
    .param p0, "root"    # Ljava/lang/String;
    .param p1, "active"    # Z

    .line 248
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 249
    .local v0, "mainElement":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    if-eqz p1, :cond_0

    const-string/jumbo v1, "true"

    goto :goto_0

    :cond_0
    const-string v1, "false"

    :goto_0
    const-string v2, "active"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 251
    return-object v0
.end method

.method public static removeUriPlusPrefix(Ljava/lang/String;Lcom/sec/internal/ims/util/Mno;)Ljava/lang/String;
    .locals 3
    .param p0, "uri"    # Ljava/lang/String;
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 762
    move-object v0, p0

    .line 763
    .local v0, "trimUri":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne p1, v1, :cond_0

    .line 764
    const-string v1, "+81"

    const-string v2, "0"

    invoke-static {p0, v1, v2}, Lcom/sec/internal/ims/ss/UtUtils;->removeUriPlusPrefix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 767
    :cond_0
    return-object v0
.end method

.method private static removeUriPlusPrefix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "uri"    # Ljava/lang/String;
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "replace"    # Ljava/lang/String;

    .line 771
    move-object v0, p0

    .line 772
    .local v0, "trimUri":Ljava/lang/String;
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    if-lt v1, v2, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 773
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 775
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/ss/UtUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "removeUriPlusPrefix : ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] -> : ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    return-object v0
.end method

.method public static setUtForceDisable(IZ)V
    .locals 3
    .param p0, "phoneId"    # I
    .param p1, "disabled"    # Z

    .line 943
    sget-object v0, Lcom/sec/internal/ims/ss/UtUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setUtForceDisable<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "> : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 945
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/ss/UtServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 946
    .local v0, "service":Lcom/sec/internal/ims/ss/UtServiceModule;
    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->setUtForceDisable(IZ)V

    .line 947
    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCapabilities(I)V

    .line 948
    return-void
.end method

.method public static toStringFromError(ILandroid/os/Bundle;)Ljava/lang/String;
    .locals 4
    .param p0, "requestType"    # I
    .param p1, "error"    # Landroid/os/Bundle;

    .line 912
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 914
    .local v0, "responseLogBuilder":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 915
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " error = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    const-string/jumbo v3, "originErrorCode"

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 916
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " converted error = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "errorCode"

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 918
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static toStringFromResponse(I[Landroid/os/Bundle;)Ljava/lang/String;
    .locals 16
    .param p0, "requestType"    # I
    .param p1, "response"    # [Landroid/os/Bundle;

    .line 859
    move/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 861
    .local v2, "responseLogBuilder":Ljava/lang/StringBuilder;
    const/16 v3, 0x64

    const-string v4, " serviceClass = "

    const-string v5, " status = "

    const-string v6, "]"

    const-string v7, " ["

    const-string v8, "condition"

    const-string/jumbo v9, "serviceClass"

    const-string/jumbo v10, "status"

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eq v0, v3, :cond_4

    const/16 v3, 0x66

    if-eq v0, v3, :cond_1

    const/16 v3, 0x68

    if-eq v0, v3, :cond_1

    const/16 v3, 0x72

    if-eq v0, v3, :cond_0

    .line 905
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " requestType = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_3

    .line 902
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " cw status = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v1, v12

    invoke-virtual {v4, v10, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 903
    goto/16 :goto_3

    .line 888
    :cond_1
    array-length v3, v1

    if-nez v3, :cond_2

    .line 889
    const-string v3, " get cb is empty."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 890
    goto/16 :goto_3

    .line 892
    :cond_2
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v13, v1

    if-ge v3, v13, :cond_3

    .line 893
    aget-object v13, v1, v3

    invoke-virtual {v13, v9, v11}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v13

    .line 895
    .local v13, "serviceClass":I
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/sec/internal/ims/ss/UtUtils;->toStringFromServiceClass(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 896
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " cbType = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v15, v1, v3

    invoke-virtual {v15, v8, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 897
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v15, v1, v3

    invoke-virtual {v15, v10, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 898
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 892
    .end local v13    # "serviceClass":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 900
    .end local v3    # "i":I
    :cond_3
    goto/16 :goto_3

    .line 863
    :cond_4
    array-length v3, v1

    if-nez v3, :cond_5

    .line 864
    const-string v3, " get cf is empty."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 865
    goto/16 :goto_3

    .line 867
    :cond_5
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_1
    array-length v13, v1

    if-ge v3, v13, :cond_8

    .line 868
    aget-object v13, v1, v3

    invoke-virtual {v13, v9, v11}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v13

    .line 869
    .restart local v13    # "serviceClass":I
    aget-object v14, v1, v3

    invoke-virtual {v14, v8, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v14

    .line 870
    .local v14, "condition":I
    aget-object v15, v1, v3

    const-string v11, "number"

    invoke-virtual {v15, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 871
    .local v11, "cfUri":Ljava/lang/String;
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_6

    .line 872
    const-string v11, ""

    .line 875
    :cond_6
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/sec/internal/ims/ss/UtUtils;->toStringFromServiceClass(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 876
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " cfType = "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 877
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v15, v1, v3

    const/4 v0, 0x0

    invoke-virtual {v15, v10, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v15

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 878
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " number = "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 879
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 881
    const/4 v0, 0x2

    if-ne v14, v0, :cond_7

    .line 882
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " NoReplyTimer = "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v12, v1, v3

    const-string v15, "NoReplyTimer"

    const/4 v1, 0x0

    invoke-virtual {v12, v15, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 881
    :cond_7
    const/4 v1, 0x0

    .line 867
    .end local v11    # "cfUri":Ljava/lang/String;
    .end local v13    # "serviceClass":I
    .end local v14    # "condition":I
    :goto_2
    add-int/lit8 v3, v3, 0x1

    const/4 v11, 0x1

    move/from16 v0, p0

    move v12, v1

    move-object/from16 v1, p1

    goto/16 :goto_1

    .line 885
    .end local v3    # "i":I
    :cond_8
    nop

    .line 908
    :goto_3
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static toStringFromServiceClass(I)Ljava/lang/String;
    .locals 1
    .param p0, "serviceClass"    # I

    .line 922
    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/16 v0, 0x8

    if-eq p0, v0, :cond_2

    const/16 v0, 0x10

    if-eq p0, v0, :cond_1

    const/16 v0, 0xff

    if-eq p0, v0, :cond_0

    .line 934
    const-string v0, "INVALID CLASS"

    return-object v0

    .line 930
    :cond_0
    const-string v0, "ALL"

    return-object v0

    .line 928
    :cond_1
    const-string v0, "VIDEO"

    return-object v0

    .line 926
    :cond_2
    const-string v0, "SMS"

    return-object v0

    .line 924
    :cond_3
    const-string v0, "AUDIO"

    return-object v0
.end method
