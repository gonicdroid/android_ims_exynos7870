.class public Lcom/sec/internal/ims/entitlement/util/LineMetaDataParser;
.super Ljava/lang/Object;
.source "LineMetaDataParser.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    const-class v0, Lcom/sec/internal/ims/entitlement/util/LineMetaDataParser;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/util/LineMetaDataParser;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLineType(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;)Ljava/lang/String;
    .locals 2
    .param p0, "registeredMsisdn"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;

    .line 14
    const-string/jumbo v0, "regular"

    .line 15
    .local v0, "lineType":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->lineMetadata:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 16
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->lineMetadata:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/util/LineMetaDataParser;->parseLineType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 18
    :cond_0
    return-object v0
.end method

.method private static parseLineType(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "EncodedLineMetaData"    # Ljava/lang/String;

    .line 22
    const-string v0, "\""

    const-string/jumbo v1, "regular"

    const-string v2, ""

    .line 24
    .local v2, "lineMetaData":Ljava/lang/String;
    :try_start_0
    new-instance v3, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {v4, v5}, Landroid/util/Base64;->decode([BI)[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v2, v3

    .line 28
    nop

    .line 29
    const/4 v3, 0x0

    .line 31
    .local v3, "lineType":Ljava/lang/String;
    :try_start_1
    const-string v4, "line-type="

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 32
    .local v4, "indexOfLineType":I
    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    .line 33
    invoke-virtual {v2, v0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    .line 34
    .local v5, "indexOfLineTypeStart":I
    add-int/lit8 v6, v5, 0x1

    invoke-virtual {v2, v0, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 35
    .local v0, "indexOfLineTypeEnd":I
    add-int/lit8 v6, v5, 0x1

    invoke-virtual {v2, v6, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v3, v1

    .line 40
    .end local v0    # "indexOfLineTypeEnd":I
    .end local v4    # "indexOfLineType":I
    .end local v5    # "indexOfLineTypeStart":I
    :cond_0
    nop

    .line 41
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/LineMetaDataParser;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "lineType from http response: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 43
    const-string/jumbo v0, "regular"

    .end local v3    # "lineType":Ljava/lang/String;
    .local v0, "lineType":Ljava/lang/String;
    goto :goto_0

    .line 44
    .end local v0    # "lineType":Ljava/lang/String;
    .restart local v3    # "lineType":Ljava/lang/String;
    :cond_1
    const-string v0, "fax"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 45
    const-string v0, "fax"

    .end local v3    # "lineType":Ljava/lang/String;
    .restart local v0    # "lineType":Ljava/lang/String;
    goto :goto_0

    .line 46
    .end local v0    # "lineType":Ljava/lang/String;
    .restart local v3    # "lineType":Ljava/lang/String;
    :cond_2
    const-string v0, "business"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 47
    const-string v0, "business"

    .end local v3    # "lineType":Ljava/lang/String;
    .restart local v0    # "lineType":Ljava/lang/String;
    goto :goto_0

    .line 49
    .end local v0    # "lineType":Ljava/lang/String;
    .restart local v3    # "lineType":Ljava/lang/String;
    :cond_3
    const-string/jumbo v0, "regular"

    .line 51
    .end local v3    # "lineType":Ljava/lang/String;
    .restart local v0    # "lineType":Ljava/lang/String;
    :goto_0
    return-object v0

    .line 37
    .end local v0    # "lineType":Ljava/lang/String;
    .restart local v3    # "lineType":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 38
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/LineMetaDataParser;->LOG_TAG:Ljava/lang/String;

    const-string v5, "LineType parsing Failed"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    return-object v1

    .line 25
    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    .end local v3    # "lineType":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 26
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    sget-object v3, Lcom/sec/internal/ims/entitlement/util/LineMetaDataParser;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Line Metadata not came as Base64"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    return-object v1
.end method
