.class public Lcom/sec/internal/ims/translate/ResipTranslatorCollection;
.super Ljava/lang/Object;
.source "ResipTranslatorCollection.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ResipTranslatorCollection"

.field private static final mAcceptContentTranslator:Lcom/sec/internal/ims/translate/MapTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/translate/MapTranslator<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/SupportedFeature;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 47
    new-instance v0, Lcom/sec/internal/ims/translate/MapTranslator;

    new-instance v1, Lcom/sec/internal/ims/translate/ResipTranslatorCollection$1;

    invoke-direct {v1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection$1;-><init>()V

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/translate/MapTranslator;-><init>(Ljava/util/Map;)V

    sput-object v0, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->mAcceptContentTranslator:Lcom/sec/internal/ims/translate/MapTranslator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adjustMessageBody(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "body"    # Ljava/lang/String;
    .param p1, "contentType"    # Ljava/lang/String;

    .line 517
    const-string v0, "ResipTranslatorCollection"

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_1

    .line 522
    :cond_0
    const-string v1, "UTF-8"

    .line 523
    .local v1, "charSet":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 524
    const-string v2, "charset="

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 525
    .local v2, "parts":[Ljava/lang/String;
    array-length v3, v2

    const/4 v4, 0x1

    if-le v3, v4, :cond_1

    .line 526
    aget-object v3, v2, v4

    const-string v4, ";"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aget-object v1, v3, v4

    .line 527
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "adjustMessageBody(): charset = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    .end local v2    # "parts":[Ljava/lang/String;
    :cond_1
    const/4 v2, 0x0

    .line 533
    .local v2, "adjustedBody":Ljava/lang/String;
    :try_start_0
    new-instance v3, Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-direct {v3, v4, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    move-object v2, v3

    .line 535
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v3

    .line 534
    invoke-static {v3}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v3

    .line 536
    .local v3, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    const/4 v4, 0x1

    .line 537
    .local v4, "replaceSpecialCharacter":Z
    if-eqz v3, :cond_2

    .line 538
    const-string/jumbo v5, "replace_specialcharacter"

    invoke-interface {v3, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v5

    move v4, v5

    .line 540
    :cond_2
    if-eqz v4, :cond_3

    .line 541
    const/16 v5, 0xa4

    const/16 v6, 0x20ac

    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v0

    .line 545
    .end local v3    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v4    # "replaceSpecialCharacter":Z
    :cond_3
    goto :goto_0

    .line 543
    :catch_0
    move-exception v3

    .line 544
    .local v3, "e":Ljava/io/UnsupportedEncodingException;
    const-string v4, "adjustMessageBody(): unsupported charset!"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 547
    .end local v3    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_0
    return-object v2

    .line 518
    .end local v1    # "charSet":Ljava/lang/String;
    .end local v2    # "adjustedBody":Ljava/lang/String;
    :cond_4
    :goto_1
    const-string v1, "adjustMessageBody(): invalid data, skip the message!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getWarningCode(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;)I
    .locals 4
    .param p0, "warningHdr"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    .line 398
    const/4 v0, -0x1

    .line 399
    .local v0, "warningCode":I
    if-eqz p0, :cond_0

    .line 400
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->code()I

    move-result v0

    .line 402
    const/16 v1, 0x18f

    if-ne v0, v1, :cond_0

    .line 403
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->text()Ljava/lang/String;

    move-result-object v1

    .line 404
    .local v1, "warningStr":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 405
    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 407
    .local v2, "text":[Ljava/lang/String;
    const/4 v3, 0x0

    :try_start_0
    aget-object v3, v2, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v3

    .line 410
    goto :goto_0

    .line 408
    :catch_0
    move-exception v3

    .line 409
    .local v3, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v3}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 414
    .end local v1    # "warningStr":Ljava/lang/String;
    .end local v2    # "text":[Ljava/lang/String;
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :cond_0
    :goto_0
    return v0
.end method

.method public static translateAcceptContent(Ljava/lang/String;)Lcom/sec/internal/ims/im/SupportedFeature;
    .locals 2
    .param p0, "s"    # Ljava/lang/String;

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "translateAcceptContent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipTranslatorCollection"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    sget-object v0, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->mAcceptContentTranslator:Lcom/sec/internal/ims/translate/MapTranslator;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/translate/MapTranslator;->translate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/SupportedFeature;

    return-object v0
.end method

.method public static translateFtError(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;)Lcom/sec/internal/ims/im/ImError;
    .locals 1
    .param p0, "error"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    .line 355
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtError(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImError;

    move-result-object v0

    return-object v0
.end method

.method public static translateFtError(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImError;
    .locals 3
    .param p0, "error"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;
    .param p1, "hdr"    # Ljava/lang/Object;

    .line 360
    if-nez p0, :cond_0

    .line 361
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    return-object v0

    .line 363
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;->errorType()I

    move-result v0

    .line 364
    .local v0, "errorType":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "translateFtError "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ResipTranslatorCollection"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    .line 366
    instance-of v1, p1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;

    if-eqz v1, :cond_1

    move-object v1, p1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtSessionReleaseError(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;)Lcom/sec/internal/ims/im/ImError;

    move-result-object v1

    return-object v1

    .line 368
    :cond_2
    invoke-static {p0, p1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImError(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImError;

    move-result-object v1

    return-object v1
.end method

.method public static translateFtProgressState(I)Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;
    .locals 2
    .param p0, "state"    # I

    .line 419
    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    .line 429
    const-string v0, "ResipTranslatorCollection"

    const-string/jumbo v1, "translateFtProgressState(): unsupported state! Use TRANSFERRING instead!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    sget-object v0, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->TRANSFERRING:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    return-object v0

    .line 427
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->COMPLETED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    return-object v0

    .line 425
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->CANCELED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    return-object v0

    .line 423
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->INTERRUPTED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    return-object v0

    .line 421
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->TRANSFERRING:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    return-object v0
.end method

.method public static translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;
    .locals 2
    .param p0, "error"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;
    .param p1, "hdr"    # Ljava/lang/Object;

    .line 349
    invoke-static {p0, p1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtError(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImError;

    move-result-object v0

    .line 350
    .local v0, "imError":Lcom/sec/internal/ims/im/ImError;
    invoke-static {v0, p0, p1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateResult(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    return-object v1
.end method

.method public static translateFtSessionReleaseError(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;)Lcom/sec/internal/ims/im/ImError;
    .locals 3
    .param p0, "reasonHdr"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;

    .line 372
    const/4 v0, -0x1

    .line 373
    .local v0, "causeCode":I
    if-eqz p0, :cond_0

    .line 374
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;->code()J

    move-result-wide v1

    long-to-int v0, v1

    .line 376
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "translateFtSessionReleaseError: cause: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ResipTranslatorCollection"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    const/16 v1, 0xc8

    if-eq v0, v1, :cond_4

    const/16 v1, 0x198

    if-eq v0, v1, :cond_3

    const/16 v1, 0x1e0

    if-eq v0, v1, :cond_2

    const/16 v1, 0x1f7

    if-eq v0, v1, :cond_1

    const/16 v1, 0x25b

    if-eq v0, v1, :cond_4

    .line 388
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 386
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SERVICE_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 384
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 382
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SESSION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 380
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_CANCELED:Lcom/sec/internal/ims/im/ImError;

    return-object v1
.end method

.method public static translateFwImExtensionHeaders(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImExtension;)Ljava/util/Map;
    .locals 5
    .param p0, "extension"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImExtension;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImExtension;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 552
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 553
    .local v0, "result":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImExtension;->sipExtensions()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 554
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImExtension;->sipExtensions()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;

    move-result-object v1

    .line 555
    .local v1, "extraHeader":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->pairLength()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 556
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->pair(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader_/Pair;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 557
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ImExtension Header: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->pair(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader_/Pair;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader_/Pair;->key()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " Value: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 558
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->pair(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader_/Pair;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader_/Pair;->value()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 557
    const-string v4, "ResipTranslatorCollection"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->pair(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader_/Pair;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader_/Pair;->key()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->pair(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader_/Pair;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader_/Pair;->value()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 563
    .end local v1    # "extraHeader":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;
    .end local v2    # "i":I
    :cond_1
    return-object v0
.end method

.method public static translateFwImdnNoti(Ljava/util/Set;)[I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;)[I"
        }
    .end annotation

    .line 478
    .local p0, "notifications":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "translateFwImdnNoti(): notifications = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipTranslatorCollection"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [I

    .local v0, "result":[I
    const/4 v2, 0x0

    .line 482
    .local v2, "i":I
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/NotificationStatus;

    .line 483
    .local v4, "noti":Lcom/sec/internal/ims/im/NotificationStatus;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "translateStackImdnNoti(): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    sget-object v5, Lcom/sec/internal/ims/translate/ResipTranslatorCollection$2;->$SwitchMap$com$sec$internal$ims$im$NotificationStatus:[I

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/NotificationStatus;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v6, 0x1

    if-eq v5, v6, :cond_3

    const/4 v7, 0x2

    if-eq v5, v7, :cond_2

    const/4 v6, 0x3

    if-eq v5, v6, :cond_1

    const/4 v7, 0x4

    if-eq v5, v7, :cond_0

    .line 498
    const-string/jumbo v5, "translateStackImdnNoti(): unsupported disposition notification!"

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 495
    :cond_0
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "i":I
    .local v5, "i":I
    aput v6, v0, v2

    .line 496
    move v2, v5

    goto :goto_1

    .line 492
    .end local v5    # "i":I
    .restart local v2    # "i":I
    :cond_1
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "i":I
    .restart local v5    # "i":I
    aput v7, v0, v2

    .line 493
    move v2, v5

    goto :goto_1

    .line 489
    .end local v5    # "i":I
    .restart local v2    # "i":I
    :cond_2
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "i":I
    .restart local v5    # "i":I
    aput v6, v0, v2

    .line 490
    move v2, v5

    goto :goto_1

    .line 486
    .end local v5    # "i":I
    .restart local v2    # "i":I
    :cond_3
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "i":I
    .restart local v5    # "i":I
    const/4 v6, 0x0

    aput v6, v0, v2

    .line 487
    move v2, v5

    .line 502
    .end local v4    # "noti":Lcom/sec/internal/ims/im/NotificationStatus;
    .end local v5    # "i":I
    .restart local v2    # "i":I
    :goto_1
    goto :goto_0

    .line 503
    :cond_4
    return-object v0
.end method

.method public static translateImError(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImError;
    .locals 4
    .param p0, "error"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;
    .param p1, "hdr"    # Ljava/lang/Object;

    .line 147
    if-nez p0, :cond_0

    .line 148
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    return-object v0

    .line 150
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;->errorType()I

    move-result v0

    .line 151
    .local v0, "errorType":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;->errorCode()I

    move-result v1

    .line 152
    .local v1, "errorCode":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "translateImError "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ResipTranslatorCollection"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 177
    :pswitch_0
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 175
    :pswitch_1
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->DEDICATED_BEARER_ERROR:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 157
    :pswitch_2
    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateSIPError(ILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;)Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    return-object v2

    .line 173
    :pswitch_3
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 171
    :pswitch_4
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->SESSION_RSRC_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 169
    :pswitch_5
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 167
    :pswitch_6
    instance-of v3, p1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;

    if-eqz v3, :cond_1

    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;

    .line 166
    :cond_1
    invoke-static {v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImSessionReleaseError(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;)Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    return-object v2

    .line 164
    :pswitch_7
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 162
    :pswitch_8
    invoke-static {v1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateMSRPError(I)Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    return-object v2

    .line 159
    :pswitch_9
    nop

    .line 160
    instance-of v3, p1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    if-eqz v3, :cond_2

    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    .line 159
    :cond_2
    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateSIPError(ILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;)Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    return-object v2

    .line 155
    :pswitch_a
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;
    .locals 2
    .param p0, "error"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;
    .param p1, "hdr"    # Ljava/lang/Object;

    .line 140
    invoke-static {p0, p1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImError(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImError;

    move-result-object v0

    .line 141
    .local v0, "imError":Lcom/sec/internal/ims/im/ImError;
    invoke-static {v0, p0, p1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateResult(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    return-object v1
.end method

.method public static translateImSessionReleaseError(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;)Lcom/sec/internal/ims/im/ImError;
    .locals 4
    .param p0, "reasonHdr"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;

    .line 317
    const/4 v0, -0x1

    .line 318
    .local v0, "causeCode":I
    const-string v1, ""

    .line 319
    .local v1, "causeText":Ljava/lang/String;
    if-eqz p0, :cond_0

    .line 320
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;->code()J

    move-result-wide v2

    long-to-int v0, v2

    .line 321
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;->text()Ljava/lang/String;

    move-result-object v1

    .line 323
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "translateImSessionReleaseError: cause: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", causeText="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ResipTranslatorCollection"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    const/16 v2, 0xc8

    if-eq v0, v2, :cond_4

    const/16 v2, 0x198

    if-eq v0, v2, :cond_3

    const/16 v2, 0x19a

    if-eq v0, v2, :cond_2

    const/16 v2, 0x1e0

    if-eq v0, v2, :cond_1

    .line 343
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 329
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE_BEARER_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 327
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE_GONE:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 331
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->SESSION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 333
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    .line 334
    const-string v3, "check_byecause"

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 335
    const-string v2, "Booted"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 336
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->CONFERENCE_PARTY_BOOTED:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 337
    :cond_5
    const-string v2, "Call Completed"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 338
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->CONFERENCE_CALL_COMPLETED:Lcom/sec/internal/ims/im/ImError;

    return-object v2

    .line 341
    :cond_6
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE:Lcom/sec/internal/ims/im/ImError;

    return-object v2
.end method

.method public static translateMSRPError(I)Lcom/sec/internal/ims/im/ImError;
    .locals 2
    .param p0, "errorCode"    # I

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "translateMSRPError: MSRP: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipTranslatorCollection"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    const/16 v0, 0x190

    if-eq p0, v0, :cond_8

    const/16 v0, 0x193

    if-eq p0, v0, :cond_7

    const/16 v0, 0x198

    if-eq p0, v0, :cond_6

    const/16 v0, 0x19d

    if-eq p0, v0, :cond_5

    const/16 v0, 0x19f

    if-eq p0, v0, :cond_4

    const/16 v0, 0x1a7

    if-eq p0, v0, :cond_3

    const/16 v0, 0x1e1

    if-eq p0, v0, :cond_2

    const/16 v0, 0x1f5

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1fa

    if-eq p0, v0, :cond_0

    .line 312
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    return-object v0

    .line 310
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_ON_OTHER_CONNECTION:Lcom/sec/internal/ims/im/ImError;

    return-object v0

    .line 308
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_METHOD:Lcom/sec/internal/ims/im/ImError;

    return-object v0

    .line 306
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImError;

    return-object v0

    .line 304
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_PARAMETERS_OUT_OF_BOUND:Lcom/sec/internal/ims/im/ImError;

    return-object v0

    .line 302
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_CONTENT_TYPE:Lcom/sec/internal/ims/im/ImError;

    return-object v0

    .line 300
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/ImError;

    return-object v0

    .line 298
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_TRANSACTION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    return-object v0

    .line 296
    :cond_7
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_ACTION_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImError;

    return-object v0

    .line 294
    :cond_8
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_REQUEST_UNINTELLIGIBLE:Lcom/sec/internal/ims/im/ImError;

    return-object v0
.end method

.method public static translateResult(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;
    .locals 11
    .param p0, "imError"    # Lcom/sec/internal/ims/im/ImError;
    .param p1, "error"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;
    .param p2, "hdr"    # Ljava/lang/Object;

    .line 68
    invoke-static {p1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateResultType(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;)Lcom/sec/internal/ims/im/event/Result$Type;

    move-result-object v6

    .line 69
    .local v6, "type":Lcom/sec/internal/ims/im/event/Result$Type;
    const/4 v0, 0x0

    .line 70
    .local v0, "sipResponse":Lcom/sec/internal/ims/im/SipResponse;
    const/4 v1, 0x0

    .line 71
    .local v1, "msrpResponse":Lcom/sec/internal/ims/im/MsrpResponse;
    const/4 v2, 0x0

    .line 72
    .local v2, "warningHeader":Lcom/sec/internal/ims/im/event/Result$WarningHeader;
    const/4 v3, 0x0

    .line 74
    .local v3, "reasonHeader":Lcom/sec/internal/ims/im/event/Result$ReasonHeader;
    if-eqz p1, :cond_2

    .line 75
    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->SIP_PROVISIONAL:Lcom/sec/internal/ims/im/event/Result$Type;

    if-eq v6, v4, :cond_1

    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->SIP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    if-ne v6, v4, :cond_0

    goto :goto_0

    .line 77
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->MSRP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    if-ne v6, v4, :cond_2

    .line 78
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;->errorCode()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/im/MsrpResponse;->fromId(I)Lcom/sec/internal/ims/im/MsrpResponse;

    move-result-object v1

    move-object v7, v0

    move-object v8, v1

    goto :goto_1

    .line 76
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;->errorCode()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/im/SipResponse;->fromId(I)Lcom/sec/internal/ims/im/SipResponse;

    move-result-object v0

    move-object v7, v0

    move-object v8, v1

    goto :goto_1

    .line 81
    :cond_2
    move-object v7, v0

    move-object v8, v1

    .end local v0    # "sipResponse":Lcom/sec/internal/ims/im/SipResponse;
    .end local v1    # "msrpResponse":Lcom/sec/internal/ims/im/MsrpResponse;
    .local v7, "sipResponse":Lcom/sec/internal/ims/im/SipResponse;
    .local v8, "msrpResponse":Lcom/sec/internal/ims/im/MsrpResponse;
    :goto_1
    if-eqz p2, :cond_4

    .line 82
    instance-of v0, p2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    if-eqz v0, :cond_3

    .line 83
    move-object v0, p2

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    .line 84
    .local v0, "warningHdr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;
    new-instance v1, Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    .line 85
    invoke-static {v0}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->getWarningCode(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;)I

    move-result v4

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->text()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v4, v5}, Lcom/sec/internal/ims/im/event/Result$WarningHeader;-><init>(ILjava/lang/String;)V

    move-object v0, v1

    .line 86
    .end local v2    # "warningHeader":Lcom/sec/internal/ims/im/event/Result$WarningHeader;
    .local v0, "warningHeader":Lcom/sec/internal/ims/im/event/Result$WarningHeader;
    move-object v9, v0

    move-object v10, v3

    goto :goto_2

    .end local v0    # "warningHeader":Lcom/sec/internal/ims/im/event/Result$WarningHeader;
    .restart local v2    # "warningHeader":Lcom/sec/internal/ims/im/event/Result$WarningHeader;
    :cond_3
    instance-of v0, p2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;

    if-eqz v0, :cond_4

    .line 87
    move-object v0, p2

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;

    .line 88
    .local v0, "reasonHdr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;
    new-instance v1, Lcom/sec/internal/ims/im/event/Result$ReasonHeader;

    .line 89
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;->code()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;->text()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v4, v5}, Lcom/sec/internal/ims/im/event/Result$ReasonHeader;-><init>(ILjava/lang/String;)V

    move-object v10, v1

    move-object v9, v2

    .end local v3    # "reasonHeader":Lcom/sec/internal/ims/im/event/Result$ReasonHeader;
    .local v1, "reasonHeader":Lcom/sec/internal/ims/im/event/Result$ReasonHeader;
    goto :goto_2

    .line 92
    .end local v0    # "reasonHdr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;
    .end local v1    # "reasonHeader":Lcom/sec/internal/ims/im/event/Result$ReasonHeader;
    .restart local v3    # "reasonHeader":Lcom/sec/internal/ims/im/event/Result$ReasonHeader;
    :cond_4
    move-object v9, v2

    move-object v10, v3

    .end local v2    # "warningHeader":Lcom/sec/internal/ims/im/event/Result$WarningHeader;
    .end local v3    # "reasonHeader":Lcom/sec/internal/ims/im/event/Result$ReasonHeader;
    .local v9, "warningHeader":Lcom/sec/internal/ims/im/event/Result$WarningHeader;
    .local v10, "reasonHeader":Lcom/sec/internal/ims/im/event/Result$ReasonHeader;
    :goto_2
    move-object v0, p0

    move-object v1, v6

    move-object v2, v7

    move-object v3, v8

    move-object v4, v9

    move-object v5, v10

    invoke-static/range {v0 .. v5}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/SipResponse;Lcom/sec/internal/ims/im/MsrpResponse;Lcom/sec/internal/ims/im/event/Result$WarningHeader;Lcom/sec/internal/ims/im/event/Result$ReasonHeader;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v0

    return-object v0
.end method

.method private static translateResultType(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;)Lcom/sec/internal/ims/im/event/Result$Type;
    .locals 2
    .param p0, "error"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    .line 96
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 97
    .local v0, "type":Lcom/sec/internal/ims/im/event/Result$Type;
    if-eqz p0, :cond_0

    .line 98
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;->errorType()I

    move-result v1

    .line 99
    .local v1, "errorType":I
    packed-switch v1, :pswitch_data_0

    .line 131
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    goto :goto_0

    .line 128
    :pswitch_1
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->DEDICATED_BEARER_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 129
    goto :goto_0

    .line 104
    :pswitch_2
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->SIP_PROVISIONAL:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 105
    goto :goto_0

    .line 125
    :pswitch_3
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 126
    goto :goto_0

    .line 122
    :pswitch_4
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->SESSION_RSRC_UNAVAILABLE:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 123
    goto :goto_0

    .line 119
    :pswitch_5
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->NETWORK_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 120
    goto :goto_0

    .line 116
    :pswitch_6
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->SESSION_RELEASE:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 117
    goto :goto_0

    .line 113
    :pswitch_7
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 114
    goto :goto_0

    .line 110
    :pswitch_8
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->MSRP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 111
    goto :goto_0

    .line 107
    :pswitch_9
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->SIP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 108
    goto :goto_0

    .line 101
    :pswitch_a
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->SUCCESS:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 135
    .end local v1    # "errorType":I
    :cond_0
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static translateSIPError(ILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;)Lcom/sec/internal/ims/im/ImError;
    .locals 3
    .param p0, "errorCode"    # I
    .param p1, "warningHdr"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    .line 183
    invoke-static {p1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->getWarningCode(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;)I

    move-result v0

    .line 184
    .local v0, "warningCode":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "translateSIPError: SIP: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "warningCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ResipTranslatorCollection"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    const/16 v1, 0xb4

    if-eq p0, v1, :cond_13

    const/16 v1, 0xb5

    if-eq p0, v1, :cond_12

    const/16 v1, 0x1a4

    if-eq p0, v1, :cond_11

    const/16 v1, 0x1a5

    if-eq p0, v1, :cond_10

    const/16 v1, 0x1ed

    if-eq p0, v1, :cond_f

    const/16 v1, 0x1ee

    if-eq p0, v1, :cond_e

    const/16 v1, 0x25b

    if-eq p0, v1, :cond_d

    const/16 v1, 0x25c

    if-eq p0, v1, :cond_c

    sparse-switch p0, :sswitch_data_0

    packed-switch p0, :pswitch_data_0

    const/16 v1, 0x7b

    packed-switch p0, :pswitch_data_1

    packed-switch p0, :pswitch_data_2

    packed-switch p0, :pswitch_data_3

    packed-switch p0, :pswitch_data_4

    .line 286
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SIP_UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 277
    :pswitch_0
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SIP_VERSION_NOT_SUPPORTED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 276
    :pswitch_1
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SERVER_TIMEOUT:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 275
    :pswitch_2
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SERVICE_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 274
    :pswitch_3
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->BAD_GATEWAY:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 273
    :pswitch_4
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NOT_IMPLEMENTED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 272
    :pswitch_5
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->INTERNAL_SERVER_ERROR:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 268
    :pswitch_6
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NOT_ACCEPTABLE_HERE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 267
    :pswitch_7
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->CONNECTION_RELEASED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 260
    :pswitch_8
    const/16 v1, 0x66

    if-eq v0, v1, :cond_0

    .line 264
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->BUSY_HERE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 262
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->EXCEED_MAXIMUM_RECIPIENTS:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 258
    :pswitch_9
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->AMBIGUOUS:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 257
    :pswitch_a
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->ADDRESS_INCOMPLETE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 256
    :pswitch_b
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->TOO_MANY_HOPS:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 255
    :pswitch_c
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->LOOP_DETECTED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 248
    :pswitch_d
    if-eq v0, v1, :cond_1

    .line 252
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 250
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST_RETRY_FALLBACK:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 246
    :pswitch_e
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 242
    :pswitch_f
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->UNSUPPORTED_URI_SCHEME:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 241
    :pswitch_10
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->UNSUPPORTED_MEDIA_TYPE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 240
    :pswitch_11
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REQUEST_URI_TOO_LARGE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 239
    :pswitch_12
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REQUEST_ENTITY_TOO_LARGE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 236
    :pswitch_13
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NOT_ACCEPTABLE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 235
    :pswitch_14
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->METHOD_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 228
    :pswitch_15
    if-eq v0, v1, :cond_2

    .line 232
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_USER_INVALID:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 230
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SESSION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 198
    :pswitch_16
    const/16 v1, 0x69

    if-eq v0, v1, :cond_b

    const/16 v1, 0x77

    if-eq v0, v1, :cond_a

    const/16 v1, 0x7a

    if-eq v0, v1, :cond_9

    const/16 v1, 0x7f

    if-eq v0, v1, :cond_8

    const/16 v1, 0x81

    if-eq v0, v1, :cond_7

    const/16 v1, 0x17d

    if-eq v0, v1, :cond_6

    const/16 v1, 0x1e8

    if-eq v0, v1, :cond_5

    const/16 v1, 0x84

    if-eq v0, v1, :cond_4

    const/16 v1, 0x85

    if-eq v0, v1, :cond_3

    packed-switch v0, :pswitch_data_5

    .line 224
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_WARNING_HEADER:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 218
    :pswitch_17
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SPAM_SENDER:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 216
    :pswitch_18
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_CHATBOT_DECLINED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 214
    :pswitch_19
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_TOKEN_NOT_FOUND:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 212
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SIZE_EXCEEDED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 210
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_VERSION_NOT_SUPPORTED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 222
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_CHATBOT_CONVERSATION_NEEDED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 220
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_MAX_GROUP_NUMBER:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 208
    :cond_7
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_DESTINATIONS:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 206
    :cond_8
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 204
    :cond_9
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_RESTART_GC_CLOSED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 202
    :cond_a
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_ANONYMITY_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 200
    :cond_b
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_RETRY_FALLBACK:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 193
    :pswitch_1a
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MOVED_TEMPORARILY:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 192
    :pswitch_1b
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MOVED_PERMANENTLY:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 191
    :pswitch_1c
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MULTIPLE_CHOICES:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 284
    :sswitch_0
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NO_RESPONSE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 283
    :sswitch_1
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NO_DNS_RESULTS:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 282
    :sswitch_2
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SERVER_NOT_ACCEPTABLE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 279
    :sswitch_3
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->BUSY_EVERYWHERE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 278
    :sswitch_4
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MESSAGE_TOO_LARGE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 269
    :sswitch_5
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REQUEST_PENDING:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 245
    :sswitch_6
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->INTERVAL_TOO_BRIEF:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 238
    :sswitch_7
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->GONE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 237
    :sswitch_8
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SESSION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 196
    :sswitch_9
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->INVALID_REQUEST:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 195
    :sswitch_a
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->ALTERNATE_SERVICE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 194
    :sswitch_b
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->USE_PROXY:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 190
    :sswitch_c
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SESSION_PROGRESS:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 187
    :sswitch_d
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->TRYING:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 281
    :cond_c
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NOTEXIST_ANYWHERE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 280
    :cond_d
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_DECLINED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 271
    :cond_e
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SECURITY_AGREEMENT_REQD:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 270
    :cond_f
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->UNDECEIPHERABLE:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 244
    :cond_10
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->EXTENSION_REQUIRED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 243
    :cond_11
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->BAD_EXTENSION:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 189
    :cond_12
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->CALL_IS_BEING_FORWARDED:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    .line 188
    :cond_13
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->RINGING:Lcom/sec/internal/ims/im/ImError;

    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x64 -> :sswitch_d
        0xb7 -> :sswitch_c
        0x131 -> :sswitch_b
        0x17c -> :sswitch_a
        0x190 -> :sswitch_9
        0x198 -> :sswitch_8
        0x19a -> :sswitch_7
        0x1a7 -> :sswitch_6
        0x1eb -> :sswitch_5
        0x201 -> :sswitch_4
        0x258 -> :sswitch_3
        0x25e -> :sswitch_2
        0x2bf -> :sswitch_1
        0x2c5 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x12c
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x193
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x19d
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1e0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x1f4
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0xcc
        :pswitch_19
        :pswitch_18
        :pswitch_17
    .end packed-switch
.end method

.method public static translateSlmMode(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;
    .locals 1
    .param p0, "mode"    # I

    .line 436
    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    .line 442
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->UNKOWN:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    return-object v0

    .line 440
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->LARGE_MESSAGE:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    return-object v0

    .line 438
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->PAGER:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    return-object v0
.end method

.method public static translateStackImExtensionHeaders(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/util/Map;)I
    .locals 8
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/flatbuffers/FlatBufferBuilder;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 570
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 571
    .local v0, "pairOffset":[I
    const/4 v1, 0x0

    .line 572
    .local v1, "i":I
    const/4 v2, -0x1

    .line 573
    .local v2, "KeyOffset":I
    const/4 v3, -0x1

    .line 574
    .local v3, "ValueOffset":I
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 575
    .local v5, "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {p0, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 576
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {p0, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 577
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->startPair(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 578
    invoke-static {p0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->addKey(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 579
    invoke-static {p0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->addValue(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 580
    add-int/lit8 v6, v1, 0x1

    .end local v1    # "i":I
    .local v6, "i":I
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->endPair(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v7

    aput v7, v0, v1

    .line 581
    .end local v5    # "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    move v1, v6

    goto :goto_0

    .line 583
    .end local v6    # "i":I
    .restart local v1    # "i":I
    :cond_0
    invoke-static {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->createPairVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v4

    .line 585
    .local v4, "pairVectorOffset":I
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->startExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 586
    invoke-static {p0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->addPair(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 587
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->endExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 590
    .local v5, "extraHeaderOffset":I
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImExtension;->startImExtension(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 591
    invoke-static {p0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImExtension;->addSipExtensions(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 592
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImExtension;->endImExtension(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v6

    return v6
.end method

.method public static translateStackImdnNoti(Ljava/util/List;)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;"
        }
    .end annotation

    .line 448
    .local p0, "notifications":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "translateStackImdnNoti(): notifications = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipTranslatorCollection"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 452
    .local v0, "result":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 453
    .local v3, "noti":Ljava/lang/Integer;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "translateStackImdnNoti(): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eqz v4, :cond_3

    const/4 v5, 0x1

    if-eq v4, v5, :cond_2

    const/4 v5, 0x2

    if-eq v4, v5, :cond_1

    const/4 v5, 0x3

    if-eq v4, v5, :cond_0

    .line 468
    const-string/jumbo v4, "translateStackImdnNoti(): unsupported disposition notification!"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 465
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_MMS:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 466
    goto :goto_1

    .line 462
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_SMS:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 463
    goto :goto_1

    .line 459
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 460
    goto :goto_1

    .line 456
    :cond_3
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 457
    nop

    .line 472
    .end local v3    # "noti":Ljava/lang/Integer;
    :goto_1
    goto :goto_0

    .line 473
    :cond_4
    return-object v0
.end method
