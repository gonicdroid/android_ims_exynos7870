.class public Lcom/sec/internal/ims/sms/SmsMessage;
.super Ljava/lang/Object;
.source "SmsMessage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/sms/SmsMessage$CodingException;
    }
.end annotation


# static fields
.field public static final CDMA_NETWORK_TYPE:I = 0x1

.field private static final CDMA_SMS_DIGIT_MODE_4_BIT:I = 0x0

.field private static final CDMA_SMS_DIGIT_MODE_8_BIT:I = 0x1

.field public static final DELIVER_MESSAGE_TYPE:I = 0x1

.field public static final DIGIT_MODE_4BIT_DTMF:I = 0x4

.field public static final DIGIT_MODE_8BIT_CHAR:I = 0x8

.field public static final ENCODING_7BIT_ASCII:I = 0x2

.field public static final ENCODING_GSM_7BIT_ALPHABET:I = 0x9

.field public static final ENCODING_GSM_DCS:I = 0xa

.field public static final ENCODING_IA5:I = 0x3

.field public static final ENCODING_IS91_EXTENDED_PROTOCOL:I = 0x1

.field public static final ENCODING_KOREAN:I = 0x6

.field public static final ENCODING_LATIN:I = 0x8

.field public static final ENCODING_LATIN_HEBREW:I = 0x7

.field public static final ENCODING_OCTET:I = 0x0

.field public static final ENCODING_SHIFT_JIS:I = 0x5

.field public static final ENCODING_UNICODE_16:I = 0x4

.field public static final ERROR_NONE:I = 0x0

.field public static final ERROR_PERMANENT:I = 0x3

.field public static final ERROR_TEMPORARY:I = 0x2

.field public static final FAIL_CAUSE_ENCODING_PROBLEM:I = 0x60

.field public static final FAIL_CAUSE_INVALID_TELESERVICE_ID:I = 0x4

.field public static final FAIL_CAUSE_OTHER_TERMINAL_PROBLEM:I = 0x27

.field public static final FAIL_CAUSE_RESOURCE_SHORTAGE:I = 0x23

.field public static final FORMAT_3GPP:Ljava/lang/String; = "3gpp"

.field public static final FORMAT_3GPP2:Ljava/lang/String; = "3gpp2"

.field public static final GSM_NETWORK_TYPE:I = 0x2

.field public static final IPC_ADDRESS:I = 0x3

.field public static final IPC_BEARER_DATA:I = 0x19

.field public static final IPC_BEARER_REPLY:I = 0x5

.field public static final IPC_SERVICE_CATEGORY:I = 0x2

.field public static final IPC_SMS_FORMAT_PP:I = 0x1

.field public static final IPC_SMS_FORMAT_SR:I = 0x2

.field public static final IPC_SUBADDRESS:I = 0x4

.field public static final IPC_TELESERVICE_ID:I = 0x1

.field public static final LOG_TAG:Ljava/lang/String; = "SmsMessage"

.field public static final MESSAGE_TYPE_CANCELLATION:I = 0x3

.field public static final MESSAGE_TYPE_DELIVER:I = 0x1

.field public static final MESSAGE_TYPE_DELIVERY_ACK:I = 0x4

.field public static final MESSAGE_TYPE_DELIVER_REPORT:I = 0x7

.field public static final MESSAGE_TYPE_READ_ACK:I = 0x6

.field public static final MESSAGE_TYPE_SUBMIT:I = 0x2

.field public static final MESSAGE_TYPE_SUBMIT_REPORT:I = 0x8

.field public static final MESSAGE_TYPE_USER_ACK:I = 0x5

.field public static final NUMBER_MODE_DATA_NETWORK:I = 0x1

.field public static final NUMBER_MODE_NOT_DATA_NETWORK:I = 0x0

.field public static final PARAM_ID_BEARER_DATA:I = 0x8

.field public static final PARAM_ID_BEARER_REPLY_OPTION:I = 0x6

.field public static final PARAM_ID_CAUSE_CODES:I = 0x7

.field public static final PARAM_ID_DESTINATION_ADDRESS:I = 0x4

.field public static final PARAM_ID_DESTINATION_SUB_ADDRESS:I = 0x5

.field public static final PARAM_ID_ORIGINATING_ADDRESS:I = 0x2

.field public static final PARAM_ID_ORIGINATING_SUB_ADDRESS:I = 0x3

.field public static final PARAM_ID_SERVICE_CATEGORY:I = 0x1

.field public static final PARAM_ID_TELESERVICE:I = 0x0

.field public static final PARAM_LENGTH_TELESERVICE:I = 0x2

.field public static final STATUS_REPORT_MESSAGE_TYPE:I = 0x2

.field private static final SUBPARAM_ALERT_ON_MESSAGE_DELIVERY:B = 0xct

.field private static final SUBPARAM_CALLBACK_NUMBER:B = 0xet

.field private static final SUBPARAM_DEFERRED_DELIVERY_TIME_ABSOLUTE:B = 0x6t

.field private static final SUBPARAM_DEFERRED_DELIVERY_TIME_RELATIVE:B = 0x7t

.field private static final SUBPARAM_ID_LAST_DEFINED:B = 0x17t

.field private static final SUBPARAM_LANGUAGE_INDICATOR:B = 0xdt

.field private static final SUBPARAM_MESSAGE_CENTER_TIME_STAMP:B = 0x3t

.field private static final SUBPARAM_MESSAGE_DEPOSIT_INDEX:B = 0x11t

.field private static final SUBPARAM_MESSAGE_DISPLAY_MODE:B = 0xft

.field private static final SUBPARAM_MESSAGE_IDENTIFIER:B = 0x0t

.field private static final SUBPARAM_MESSAGE_STATUS:B = 0x14t

.field private static final SUBPARAM_NUMBER_OF_MESSAGES:B = 0xbt

.field private static final SUBPARAM_PRIORITY_INDICATOR:B = 0x8t

.field private static final SUBPARAM_PRIVACY_INDICATOR:B = 0x9t

.field private static final SUBPARAM_REPLY_OPTION:B = 0xat

.field private static final SUBPARAM_SERVICE_CATEGORY_PROGRAM_DATA:B = 0x12t

.field private static final SUBPARAM_SERVICE_CATEGORY_PROGRAM_RESULTS:B = 0x13t

.field private static final SUBPARAM_USER_DATA:B = 0x1t

.field private static final SUBPARAM_USER_RESPONSE_CODE:B = 0x2t

.field private static final SUBPARAM_VALIDITY_PERIOD_ABSOLUTE:B = 0x4t

.field private static final SUBPARAM_VALIDITY_PERIOD_RELATIVE:B = 0x5t

.field private static mMsgId:I

.field private static mMsgType:I

.field private static mStatusReportRequested:Z

.field private static mUserDataHeader:I


# instance fields
.field private mAddressByte:[B

.field private mBearerData:[B

.field private mBearerDataLength:I

.field private mBearerReplyOptionValue:I

.field private mCauseCode:I

.field private mContentType:I

.field private mCur:I

.field private mDestAddress:Ljava/lang/String;

.field private mDigitMode:I

.field private mErrorClass:I

.field private mMessageRef:I

.field private mMessageType:I

.field private mNetworktype:I

.field private mNoOfAddressDigit:I

.field private mNumberMode:I

.field private mNumberPlan:I

.field private mReplySeqNo:I

.field private mResponse:[B

.field private mScAddress:Ljava/lang/String;

.field private mServiceCategory:I

.field private mServicePresent:I

.field private mTeleServiceid:I

.field private mTpdu:[B

.field private mTpid:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCur:I

    .line 196
    sput v0, Lcom/sec/internal/ims/sms/SmsMessage;->mMsgId:I

    .line 197
    iput v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTpid:I

    .line 198
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mScAddress:Ljava/lang/String;

    .line 199
    return-void
.end method

.method public static convertDtmfToAscii(B)B
    .locals 1
    .param p0, "dtmfDigit"    # B

    .line 652
    packed-switch p0, :pswitch_data_0

    .line 672
    const/16 v0, 0x20

    .local v0, "asciiDigit":B
    goto :goto_0

    .line 670
    .end local v0    # "asciiDigit":B
    :pswitch_0
    const/16 v0, 0x43

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 669
    .end local v0    # "asciiDigit":B
    :pswitch_1
    const/16 v0, 0x42

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 668
    .end local v0    # "asciiDigit":B
    :pswitch_2
    const/16 v0, 0x41

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 667
    .end local v0    # "asciiDigit":B
    :pswitch_3
    const/16 v0, 0x23

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 666
    .end local v0    # "asciiDigit":B
    :pswitch_4
    const/16 v0, 0x2a

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 665
    .end local v0    # "asciiDigit":B
    :pswitch_5
    const/16 v0, 0x30

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 664
    .end local v0    # "asciiDigit":B
    :pswitch_6
    const/16 v0, 0x39

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 663
    .end local v0    # "asciiDigit":B
    :pswitch_7
    const/16 v0, 0x38

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 662
    .end local v0    # "asciiDigit":B
    :pswitch_8
    const/16 v0, 0x37

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 661
    .end local v0    # "asciiDigit":B
    :pswitch_9
    const/16 v0, 0x36

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 660
    .end local v0    # "asciiDigit":B
    :pswitch_a
    const/16 v0, 0x35

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 659
    .end local v0    # "asciiDigit":B
    :pswitch_b
    const/16 v0, 0x34

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 658
    .end local v0    # "asciiDigit":B
    :pswitch_c
    const/16 v0, 0x33

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 657
    .end local v0    # "asciiDigit":B
    :pswitch_d
    const/16 v0, 0x32

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 656
    .end local v0    # "asciiDigit":B
    :pswitch_e
    const/16 v0, 0x31

    .restart local v0    # "asciiDigit":B
    goto :goto_0

    .line 655
    .end local v0    # "asciiDigit":B
    :pswitch_f
    const/16 v0, 0x30

    .line 675
    .restart local v0    # "asciiDigit":B
    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static decodeBearerData([B)V
    .locals 14
    .param p0, "smsData"    # [B

    .line 779
    const-string v0, "BearerData decode failed: "

    const-string v1, "SmsMessage"

    :try_start_0
    new-instance v2, Lcom/android/internal/util/BitwiseInputStream;

    invoke-direct {v2, p0}, Lcom/android/internal/util/BitwiseInputStream;-><init>([B)V

    .line 781
    .local v2, "inStream":Lcom/android/internal/util/BitwiseInputStream;
    const/4 v3, 0x0

    .line 782
    .local v3, "foundSubparamMask":I
    const/4 v4, 0x0

    .line 783
    .local v4, "userDatalength":I
    :goto_0
    invoke-virtual {v2}, Lcom/android/internal/util/BitwiseInputStream;->available()I

    move-result v5

    const/4 v6, 0x1

    if-lez v5, :cond_9

    .line 784
    const/16 v5, 0x8

    invoke-virtual {v2, v5}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v7

    .line 785
    .local v7, "subparamId":I
    invoke-virtual {v2, v5}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v8

    .line 786
    .local v8, "subpramlength":I
    shl-int v9, v6, v7

    .line 787
    .local v9, "subparamIdBit":I
    const/4 v10, 0x0

    .line 789
    .local v10, "ReadBits":I
    const/4 v11, 0x1

    .line 790
    .local v11, "decodeSuccess":Z
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "subparamId = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, " length = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 791
    and-int v12, v3, v9

    const/16 v13, 0x17

    if-eqz v12, :cond_1

    if-ltz v7, :cond_1

    if-le v7, v13, :cond_0

    goto :goto_1

    .line 794
    :cond_0
    new-instance v5, Lcom/sec/internal/ims/sms/SmsMessage$CodingException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "illegal duplicate subparameter ("

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ")"

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/sec/internal/ims/sms/SmsMessage$CodingException;-><init>(Ljava/lang/String;)V

    .end local p0    # "smsData":[B
    throw v5

    .line 797
    .restart local p0    # "smsData":[B
    :cond_1
    :goto_1
    if-eqz v7, :cond_5

    if-eq v7, v6, :cond_3

    const/16 v6, 0xa

    if-eq v7, v6, :cond_2

    .line 830
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_2
    if-ge v6, v8, :cond_7

    .line 831
    invoke-virtual {v2, v5}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v12

    move v10, v12

    .line 830
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 810
    .end local v6    # "i":I
    :cond_2
    const-string v5, "SUBPARAM_REPLY_OPTION"

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    invoke-static {v2}, Lcom/sec/internal/ims/sms/SmsMessage;->decodeReplyOption(Lcom/android/internal/util/BitwiseInputStream;)V

    .line 812
    goto :goto_5

    .line 804
    :cond_3
    const-string v6, "SUBPARAM_USER_DATA"

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 805
    move v4, v8

    .line 806
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_3
    if-ge v6, v8, :cond_4

    .line 807
    invoke-virtual {v2, v5}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v12

    move v10, v12

    .line 806
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 808
    .end local v6    # "i":I
    :cond_4
    goto :goto_5

    .line 799
    :cond_5
    const-string v6, "SUBPARAM_MESSAGE_IDENTIFIER"

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_4
    if-ge v6, v8, :cond_6

    .line 801
    invoke-virtual {v2, v5}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v12

    move v10, v12

    .line 800
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 802
    .end local v6    # "i":I
    :cond_6
    nop

    .line 835
    :cond_7
    :goto_5
    if-eqz v11, :cond_8

    if-ltz v7, :cond_8

    if-gt v7, v13, :cond_8

    .line 838
    or-int/2addr v3, v9

    .line 840
    .end local v7    # "subparamId":I
    .end local v8    # "subpramlength":I
    .end local v9    # "subparamIdBit":I
    .end local v10    # "ReadBits":I
    .end local v11    # "decodeSuccess":Z
    :cond_8
    goto/16 :goto_0

    .line 841
    :cond_9
    and-int/lit8 v5, v3, 0x1

    if-eqz v5, :cond_a

    .line 844
    if-eqz v4, :cond_b

    sget v5, Lcom/sec/internal/ims/sms/SmsMessage;->mUserDataHeader:I

    if-ne v5, v6, :cond_b

    .line 845
    const-string v5, "UserData has header"

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    .line 842
    :cond_a
    new-instance v5, Lcom/sec/internal/ims/sms/SmsMessage$CodingException;

    const-string v6, "missing MESSAGE_IDENTIFIER subparam"

    invoke-direct {v5, v6}, Lcom/sec/internal/ims/sms/SmsMessage$CodingException;-><init>(Ljava/lang/String;)V

    .end local p0    # "smsData":[B
    throw v5
    :try_end_0
    .catch Lcom/android/internal/util/BitwiseInputStream$AccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/sec/internal/ims/sms/SmsMessage$CodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 849
    .end local v2    # "inStream":Lcom/android/internal/util/BitwiseInputStream;
    .end local v3    # "foundSubparamMask":I
    .end local v4    # "userDatalength":I
    .restart local p0    # "smsData":[B
    :catch_0
    move-exception v2

    .line 850
    .local v2, "ex":Lcom/sec/internal/ims/sms/SmsMessage$CodingException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    .line 847
    .end local v2    # "ex":Lcom/sec/internal/ims/sms/SmsMessage$CodingException;
    :catch_1
    move-exception v2

    .line 848
    .local v2, "ex":Lcom/android/internal/util/BitwiseInputStream$AccessException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 851
    .end local v2    # "ex":Lcom/android/internal/util/BitwiseInputStream$AccessException;
    :cond_b
    :goto_6
    nop

    .line 852
    :goto_7
    return-void
.end method

.method private static decodeMessageId(Lcom/android/internal/util/BitwiseInputStream;)V
    .locals 9
    .param p0, "inStream"    # Lcom/android/internal/util/BitwiseInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/util/BitwiseInputStream$AccessException;
        }
    .end annotation

    .line 857
    const/16 v0, 0x18

    .line 859
    .local v0, "EXPECTED_PARAM_SIZE":I
    const/4 v1, 0x0

    .line 860
    .local v1, "msgId":I
    const/4 v2, 0x0

    .line 861
    .local v2, "bearerMsgType":I
    const/4 v3, 0x0

    .line 862
    .local v3, "hasUserDataHeader":I
    const/4 v4, 0x0

    .line 864
    .local v4, "decodeSuccess":Z
    const/16 v5, 0x8

    invoke-virtual {p0, v5}, Lcom/android/internal/util/BitwiseInputStream;->skip(I)V

    .line 866
    invoke-virtual {p0, v5}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v6

    mul-int/2addr v6, v5

    .line 868
    .local v6, "paramBits":I
    const/16 v7, 0x18

    if-lt v6, v7, :cond_3

    .line 869
    add-int/lit8 v6, v6, -0x18

    .line 870
    const/4 v4, 0x1

    .line 872
    const/4 v7, 0x4

    invoke-virtual {p0, v7}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v2

    .line 873
    invoke-virtual {p0, v5}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v8

    shl-int/lit8 v1, v8, 0x8

    .line 874
    invoke-virtual {p0, v5}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v5

    or-int/2addr v1, v5

    .line 875
    invoke-virtual {p0, v7}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v3

    .line 877
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "decodeMessageId : MessageId is : "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " messageType = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "SmsMessage"

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 878
    sput v1, Lcom/sec/internal/ims/sms/SmsMessage;->mMsgId:I

    .line 879
    sput v2, Lcom/sec/internal/ims/sms/SmsMessage;->mMsgType:I

    .line 880
    sput v3, Lcom/sec/internal/ims/sms/SmsMessage;->mUserDataHeader:I

    .line 881
    if-eqz v4, :cond_0

    if-lez v6, :cond_2

    .line 882
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "MESSAGE_IDENTIFIER decode "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 883
    if-eqz v4, :cond_1

    const-string/jumbo v8, "succeeded"

    goto :goto_0

    :cond_1
    const-string v8, "failed"

    :goto_0
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " (extra bits = "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 882
    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 887
    :cond_2
    invoke-virtual {p0, v6}, Lcom/android/internal/util/BitwiseInputStream;->skip(I)V

    .line 889
    :cond_3
    return-void
.end method

.method private static decodeReplyOption(Lcom/android/internal/util/BitwiseInputStream;)V
    .locals 2
    .param p0, "inStream"    # Lcom/android/internal/util/BitwiseInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/util/BitwiseInputStream$AccessException;
        }
    .end annotation

    .line 893
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    .line 894
    invoke-virtual {p0, v0}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sput-boolean v1, Lcom/sec/internal/ims/sms/SmsMessage;->mStatusReportRequested:Z

    .line 895
    invoke-virtual {p0, v0}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    .line 896
    invoke-virtual {p0, v0}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    .line 897
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    .line 899
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mStatusReportRequested = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/sec/internal/ims/sms/SmsMessage;->mStatusReportRequested:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmsMessage"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 901
    return-void
.end method

.method private encodeCdmaAddress(I)[B
    .locals 6
    .param p1, "paramId"    # I

    .line 718
    const/4 v0, 0x0

    .line 719
    .local v0, "digitSize":I
    new-instance v1, Lcom/android/internal/util/BitwiseOutputStream;

    const/16 v2, 0x32

    invoke-direct {v1, v2}, Lcom/android/internal/util/BitwiseOutputStream;-><init>(I)V

    .line 722
    .local v1, "bos":Lcom/android/internal/util/BitwiseOutputStream;
    const/16 v2, 0x8

    :try_start_0
    invoke-virtual {v1, v2, p1}, Lcom/android/internal/util/BitwiseOutputStream;->write(II)V

    .line 723
    invoke-direct {p0}, Lcom/sec/internal/ims/sms/SmsMessage;->getAddressParameterLength()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/android/internal/util/BitwiseOutputStream;->write(II)V

    .line 724
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    const/4 v4, 0x1

    invoke-virtual {v1, v4, v3}, Lcom/android/internal/util/BitwiseOutputStream;->write(II)V

    .line 725
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberMode:I

    invoke-virtual {v1, v4, v3}, Lcom/android/internal/util/BitwiseOutputStream;->write(II)V

    .line 727
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    if-ne v3, v4, :cond_0

    .line 728
    const/4 v3, 0x3

    iget v5, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNetworktype:I

    invoke-virtual {v1, v3, v5}, Lcom/android/internal/util/BitwiseOutputStream;->write(II)V

    .line 731
    :cond_0
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    const/4 v5, 0x4

    if-ne v3, v4, :cond_1

    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberMode:I

    if-nez v3, :cond_1

    .line 732
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberPlan:I

    invoke-virtual {v1, v5, v3}, Lcom/android/internal/util/BitwiseOutputStream;->write(II)V

    .line 735
    :cond_1
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    invoke-virtual {v1, v2, v3}, Lcom/android/internal/util/BitwiseOutputStream;->write(II)V

    .line 737
    iget v2, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    if-nez v2, :cond_2

    .line 738
    const/4 v0, 0x4

    goto :goto_0

    .line 740
    :cond_2
    const/16 v0, 0x8

    .line 743
    :goto_0
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    if-ge v2, v3, :cond_4

    .line 744
    if-ne v0, v5, :cond_3

    .line 745
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    aget-byte v3, v3, v2

    invoke-static {v3}, Lcom/sec/internal/ims/sms/SmsMessage;->parseToDtmf(B)I

    move-result v3

    invoke-virtual {v1, v0, v3}, Lcom/android/internal/util/BitwiseOutputStream;->write(II)V

    goto :goto_2

    .line 747
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    aget-byte v3, v3, v2

    invoke-virtual {v1, v0, v3}, Lcom/android/internal/util/BitwiseOutputStream;->write(II)V

    .line 743
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 750
    .end local v2    # "i":I
    :cond_4
    invoke-virtual {v1}, Lcom/android/internal/util/BitwiseOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_0
    .catch Lcom/android/internal/util/BitwiseOutputStream$AccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 751
    :catch_0
    move-exception v2

    .line 752
    .local v2, "e":Lcom/android/internal/util/BitwiseOutputStream$AccessException;
    const-string v3, "SmsMessage"

    const-string v4, "bitwise exception is thrown"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 753
    invoke-virtual {v2}, Lcom/android/internal/util/BitwiseOutputStream$AccessException;->printStackTrace()V

    .line 755
    .end local v2    # "e":Lcom/android/internal/util/BitwiseOutputStream$AccessException;
    const/4 v2, 0x0

    return-object v2
.end method

.method private getAddressParameterLength()I
    .locals 4

    .line 904
    const/4 v0, 0x0

    .line 906
    .local v0, "numOfBits":I
    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 907
    add-int/2addr v0, v1

    .line 909
    iget v2, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    if-ne v2, v1, :cond_0

    .line 910
    add-int/lit8 v0, v0, 0x3

    .line 913
    :cond_0
    iget v2, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    if-ne v2, v1, :cond_1

    iget v2, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberMode:I

    if-nez v2, :cond_1

    .line 914
    add-int/lit8 v0, v0, 0x4

    .line 917
    :cond_1
    add-int/lit8 v0, v0, 0x8

    .line 919
    iget v2, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    if-nez v2, :cond_2

    .line 920
    const/4 v2, 0x4

    .local v2, "digitSize":I
    goto :goto_0

    .line 922
    .end local v2    # "digitSize":I
    :cond_2
    const/16 v2, 0x8

    .line 925
    .restart local v2    # "digitSize":I
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    array-length v3, v3

    mul-int/2addr v3, v2

    add-int/2addr v0, v3

    .line 927
    rem-int/lit8 v3, v0, 0x8

    if-nez v3, :cond_3

    .line 928
    div-int/lit8 v1, v0, 0x8

    .local v1, "addrParamLen":I
    goto :goto_1

    .line 930
    .end local v1    # "addrParamLen":I
    :cond_3
    div-int/lit8 v3, v0, 0x8

    add-int/2addr v1, v3

    .line 933
    .restart local v1    # "addrParamLen":I
    :goto_1
    return v1
.end method

.method private getByte()I
    .locals 3

    .line 642
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTpdu:[B

    iget v1, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCur:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCur:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method private getGsmAddress()Ljava/lang/String;
    .locals 8

    .line 590
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTpdu:[B

    iget v1, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCur:I

    aget-byte v2, v0, v1

    and-int/lit16 v2, v2, 0xff

    .line 591
    .local v2, "addressLength":I
    add-int/lit8 v3, v2, 0x1

    const/4 v4, 0x2

    div-int/2addr v3, v4

    add-int/2addr v3, v4

    .line 594
    .local v3, "lengthBytes":I
    new-array v5, v3, [B

    .line 595
    .local v5, "origBytes":[B
    const/4 v6, 0x0

    invoke-static {v0, v1, v5, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 597
    const/4 v0, 0x1

    aget-byte v1, v5, v0

    and-int/lit16 v1, v1, 0xff

    .line 599
    .local v1, "toa":I
    const/4 v6, 0x5

    if-ne v1, v6, :cond_0

    .line 600
    mul-int/lit8 v0, v2, 0x4

    div-int/lit8 v0, v0, 0x7

    .line 602
    .local v0, "countSeptets":I
    invoke-static {v5, v4, v0}, Lcom/android/internal/telephony/GsmAlphabet;->gsm7BitPackedToString([BII)Ljava/lang/String;

    move-result-object v0

    .line 604
    .local v0, "result":Ljava/lang/String;
    goto :goto_0

    .line 605
    .end local v0    # "result":Ljava/lang/String;
    :cond_0
    add-int/lit8 v4, v3, -0x1

    aget-byte v4, v5, v4

    .line 607
    .local v4, "lastByte":B
    and-int/lit8 v6, v2, 0x1

    if-ne v6, v0, :cond_1

    .line 608
    add-int/lit8 v6, v3, -0x1

    aget-byte v7, v5, v6

    or-int/lit16 v7, v7, 0xf0

    int-to-byte v7, v7

    aput-byte v7, v5, v6

    .line 611
    :cond_1
    add-int/lit8 v6, v3, -0x1

    invoke-static {v5, v0, v6}, Landroid/telephony/PhoneNumberUtils;->calledPartyBCDToString([BII)Ljava/lang/String;

    move-result-object v0

    .line 614
    .restart local v0    # "result":Ljava/lang/String;
    add-int/lit8 v6, v3, -0x1

    aput-byte v4, v5, v6

    .line 617
    .end local v4    # "lastByte":B
    :goto_0
    return-object v0
.end method

.method private getSCAddress()Ljava/lang/String;
    .locals 4

    .line 624
    invoke-direct {p0}, Lcom/sec/internal/ims/sms/SmsMessage;->getByte()I

    move-result v0

    .line 626
    .local v0, "len":I
    if-nez v0, :cond_0

    .line 627
    const/4 v1, 0x0

    .local v1, "ret":Ljava/lang/String;
    goto :goto_0

    .line 630
    .end local v1    # "ret":Ljava/lang/String;
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTpdu:[B

    iget v2, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCur:I

    .line 631
    invoke-static {v1, v2, v0}, Landroid/telephony/PhoneNumberUtils;->calledPartyBCDToString([BII)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 635
    .restart local v1    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 632
    .end local v1    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 633
    .local v1, "tr":Ljava/lang/RuntimeException;
    const-string v2, "SmsMessage"

    const-string v3, "invalid SC address: "

    invoke-static {v2, v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 634
    const/4 v1, 0x0

    .line 637
    .local v1, "ret":Ljava/lang/String;
    :goto_0
    iget v2, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCur:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCur:I

    .line 638
    return-object v1
.end method

.method private parseCdmaAddress([B)V
    .locals 7
    .param p1, "address"    # [B

    .line 679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "address = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmsMessage"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    new-instance v0, Lcom/android/internal/util/BitwiseInputStream;

    invoke-direct {v0, p1}, Lcom/android/internal/util/BitwiseInputStream;-><init>([B)V

    .line 681
    .local v0, "bis":Lcom/android/internal/util/BitwiseInputStream;
    const/4 v2, 0x0

    .line 684
    .local v2, "digitSize":I
    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {v0, v3}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v4

    iput v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    .line 685
    invoke-virtual {v0, v3}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v4

    iput v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberMode:I

    .line 687
    iget v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    if-nez v4, :cond_0

    .line 688
    const/4 v2, 0x4

    goto :goto_0

    .line 690
    :cond_0
    const/16 v2, 0x8

    .line 693
    :goto_0
    iget v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    if-ne v4, v3, :cond_1

    .line 694
    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v4

    iput v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNetworktype:I

    .line 697
    :cond_1
    iget v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    if-ne v4, v3, :cond_2

    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberMode:I

    if-nez v3, :cond_2

    .line 698
    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v3

    iput v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberPlan:I

    .line 701
    :cond_2
    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v3

    iput v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    .line 702
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    new-array v3, v3, [B

    iput-object v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    .line 704
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    iget v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    if-ge v3, v4, :cond_4

    .line 705
    iget-object v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    invoke-virtual {v0, v2}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v5

    const/16 v6, 0x30

    add-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v4, v3

    .line 706
    iget-object v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    aget-byte v4, v4, v3

    const/16 v5, 0x3a

    if-ne v4, v5, :cond_3

    .line 707
    iget-object v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    aput-byte v6, v4, v3

    .line 704
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 711
    .end local v3    # "i":I
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mAddressByte = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    invoke-static {v4}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lcom/android/internal/util/BitwiseInputStream$AccessException; {:try_start_0 .. :try_end_0} :catch_0

    .line 714
    goto :goto_2

    .line 712
    :catch_0
    move-exception v3

    .line 713
    .local v3, "e":Lcom/android/internal/util/BitwiseInputStream$AccessException;
    const-string v4, "bitwiseinputstream exception is thrown"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 715
    .end local v3    # "e":Lcom/android/internal/util/BitwiseInputStream$AccessException;
    :goto_2
    return-void
.end method

.method private static parseToDtmf(B)I
    .locals 1
    .param p0, "addressByte"    # B

    .line 760
    const/16 v0, 0x31

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    add-int/lit8 v0, p0, -0x30

    .local v0, "val":I
    goto :goto_0

    .line 761
    .end local v0    # "val":I
    :cond_0
    const/16 v0, 0x30

    if-ne p0, v0, :cond_1

    const/16 v0, 0xa

    .restart local v0    # "val":I
    goto :goto_0

    .line 762
    .end local v0    # "val":I
    :cond_1
    const/16 v0, 0x2a

    if-ne p0, v0, :cond_2

    const/16 v0, 0xb

    .restart local v0    # "val":I
    goto :goto_0

    .line 763
    .end local v0    # "val":I
    :cond_2
    const/16 v0, 0x23

    if-ne p0, v0, :cond_3

    const/16 v0, 0xc

    .line 766
    .restart local v0    # "val":I
    :goto_0
    return v0

    .line 764
    .end local v0    # "val":I
    :cond_3
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public convertToFrameworkSmsFormat([B)[B
    .locals 6
    .param p1, "pdu"    # [B

    .line 270
    const-string v0, "SmsMessage"

    const-string v1, "convertFrameworkSmsFormat"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/sms/SmsMessage;->parseCdmaDeliverPdu([B)V

    .line 272
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0x12c

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 273
    .local v1, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Ljava/io/DataOutputStream;

    invoke-direct {v2, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 275
    .local v2, "dos":Ljava/io/DataOutputStream;
    :try_start_0
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mMessageType:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 276
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTeleServiceid:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 277
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mServiceCategory:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 278
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 279
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberMode:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 280
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNetworktype:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 281
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberPlan:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 282
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 283
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write([B)V

    .line 284
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerReplyOptionValue:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 285
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mReplySeqNo:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 286
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mErrorClass:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 287
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCauseCode:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 288
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 289
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerData:[B

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write([B)V

    .line 290
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V

    .line 292
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 293
    :catch_0
    move-exception v3

    .line 294
    .local v3, "ex":Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "createFromPdu: conversion from byte array to object failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 297
    return-object v0

    .line 298
    :catch_1
    move-exception v4

    .line 299
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 300
    return-object v0
.end method

.method public getAddressBytes()[B
    .locals 1

    .line 941
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    return-object v0
.end method

.method public getContentType()I
    .locals 1

    .line 949
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mContentType:I

    return v0
.end method

.method public getDestinationAddress()Ljava/lang/String;
    .locals 1

    .line 937
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDestAddress:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorCause()I
    .locals 1

    .line 961
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCauseCode:I

    return v0
.end method

.method public getErrorClass()I
    .locals 1

    .line 965
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mErrorClass:I

    return v0
.end method

.method public getMessageRef()I
    .locals 1

    .line 559
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mMessageRef:I

    return v0
.end method

.method public getMessageType()I
    .locals 1

    .line 507
    sget v0, Lcom/sec/internal/ims/sms/SmsMessage;->mMsgType:I

    return v0
.end method

.method public getMsgID()I
    .locals 1

    .line 945
    sget v0, Lcom/sec/internal/ims/sms/SmsMessage;->mMsgId:I

    return v0
.end method

.method public getResponse()[B
    .locals 1

    .line 953
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mResponse:[B

    return-object v0
.end method

.method public getServiceCenterAddress()Ljava/lang/String;
    .locals 1

    .line 969
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mScAddress:Ljava/lang/String;

    return-object v0
.end method

.method public getStatusReportRequested()Z
    .locals 1

    .line 511
    sget-boolean v0, Lcom/sec/internal/ims/sms/SmsMessage;->mStatusReportRequested:Z

    return v0
.end method

.method public getTpdu()[B
    .locals 1

    .line 957
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTpdu:[B

    return-object v0
.end method

.method public parseCdmaDeliverPdu([B)V
    .locals 12
    .param p1, "pdu"    # [B

    .line 305
    const-string v0, "SmsMessage"

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 306
    .local v1, "bais":Ljava/io/ByteArrayInputStream;
    new-instance v2, Ljava/io/DataInputStream;

    invoke-direct {v2, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 307
    .local v2, "dis":Ljava/io/DataInputStream;
    const/4 v3, 0x0

    .line 310
    .local v3, "numRead":I
    :try_start_0
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readByte()B

    move-result v4

    iput v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mMessageType:I

    .line 312
    :goto_0
    invoke-virtual {v2}, Ljava/io/DataInputStream;->available()I

    move-result v4

    if-lez v4, :cond_4

    .line 313
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readByte()B

    move-result v4

    .line 314
    .local v4, "parameterId":I
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5

    .line 315
    .local v5, "parameterLen":I
    new-array v6, v5, [B

    .line 316
    .local v6, "parameterData":[B
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "parameterId = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    const/4 v7, 0x6

    const/4 v8, 0x0

    packed-switch v4, :pswitch_data_0

    .line 387
    new-instance v7, Ljava/lang/Exception;

    goto/16 :goto_3

    .line 361
    :pswitch_0
    invoke-virtual {v2, v6, v8, v5}, Ljava/io/DataInputStream;->read([BII)I

    .line 362
    iput v5, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    .line 363
    iput-object v6, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerData:[B

    .line 364
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "mBearerDataLength = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " mBearerData = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerData:[B

    invoke-static {v10}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    iget v9, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    if-eqz v9, :cond_3

    .line 366
    new-array v9, v7, [B

    .line 367
    .local v9, "messageId":[B
    new-instance v10, Ljava/io/ByteArrayInputStream;

    iget-object v11, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerData:[B

    invoke-direct {v10, v11}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 368
    .local v10, "bais2":Ljava/io/ByteArrayInputStream;
    new-instance v11, Ljava/io/DataInputStream;

    invoke-direct {v11, v10}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 369
    .local v11, "dis2":Ljava/io/DataInputStream;
    invoke-virtual {v11, v9, v8, v7}, Ljava/io/DataInputStream;->read([BII)I

    move-result v7

    move v3, v7

    .line 370
    if-gez v3, :cond_0

    .line 371
    const-string/jumbo v7, "parseCdmaDeliverPdu: messageId - the end of the stream has been reached."

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    :cond_0
    new-instance v7, Lcom/android/internal/util/BitwiseInputStream;

    invoke-direct {v7, v9}, Lcom/android/internal/util/BitwiseInputStream;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 377
    .local v7, "inStream":Lcom/android/internal/util/BitwiseInputStream;
    :try_start_1
    invoke-static {v7}, Lcom/sec/internal/ims/sms/SmsMessage;->decodeMessageId(Lcom/android/internal/util/BitwiseInputStream;)V
    :try_end_1
    .catch Lcom/android/internal/util/BitwiseInputStream$AccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 380
    goto :goto_1

    .line 378
    :catch_0
    move-exception v8

    .line 379
    .local v8, "e":Lcom/android/internal/util/BitwiseInputStream$AccessException;
    :try_start_2
    invoke-virtual {v8}, Lcom/android/internal/util/BitwiseInputStream$AccessException;->printStackTrace()V

    .line 381
    .end local v8    # "e":Lcom/android/internal/util/BitwiseInputStream$AccessException;
    :goto_1
    invoke-virtual {v10}, Ljava/io/ByteArrayInputStream;->close()V

    .line 382
    invoke-virtual {v11}, Ljava/io/DataInputStream;->close()V

    .line 383
    .end local v7    # "inStream":Lcom/android/internal/util/BitwiseInputStream;
    .end local v9    # "messageId":[B
    .end local v10    # "bais2":Ljava/io/ByteArrayInputStream;
    .end local v11    # "dis2":Ljava/io/DataInputStream;
    goto/16 :goto_2

    .line 352
    :pswitch_1
    invoke-virtual {v2, v6, v8, v5}, Ljava/io/DataInputStream;->read([BII)I

    .line 353
    new-instance v9, Lcom/android/internal/util/BitwiseInputStream;

    invoke-direct {v9, v6}, Lcom/android/internal/util/BitwiseInputStream;-><init>([B)V

    .line 354
    .local v9, "ccBis":Lcom/android/internal/util/BitwiseInputStream;
    invoke-virtual {v9, v7}, Lcom/android/internal/util/BitwiseInputStream;->readByteArray(I)[B

    move-result-object v7

    aget-byte v7, v7, v8

    iput v7, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mReplySeqNo:I

    .line 355
    const/4 v7, 0x2

    invoke-virtual {v9, v7}, Lcom/android/internal/util/BitwiseInputStream;->readByteArray(I)[B

    move-result-object v7

    aget-byte v7, v7, v8

    iput v7, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mErrorClass:I

    .line 356
    iget v7, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mErrorClass:I

    if-eqz v7, :cond_1

    .line 357
    const/16 v7, 0x8

    invoke-virtual {v9, v7}, Lcom/android/internal/util/BitwiseInputStream;->readByteArray(I)[B

    move-result-object v7

    aget-byte v7, v7, v8

    iput v7, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCauseCode:I

    .line 358
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "mReplySeqNo = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mReplySeqNo:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " mErrorClass = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mErrorClass:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " mCauseCode = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCauseCode:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    goto :goto_2

    .line 346
    .end local v9    # "ccBis":Lcom/android/internal/util/BitwiseInputStream;
    :pswitch_2
    invoke-virtual {v2, v6, v8, v5}, Ljava/io/DataInputStream;->read([BII)I

    .line 347
    new-instance v8, Lcom/android/internal/util/BitwiseInputStream;

    invoke-direct {v8, v6}, Lcom/android/internal/util/BitwiseInputStream;-><init>([B)V

    .line 348
    .local v8, "replyOptBis":Lcom/android/internal/util/BitwiseInputStream;
    invoke-virtual {v8, v7}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v7

    iput v7, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerReplyOptionValue:I

    .line 349
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Bearer Reply option = "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerReplyOptionValue:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    goto :goto_2

    .line 344
    .end local v8    # "replyOptBis":Lcom/android/internal/util/BitwiseInputStream;
    :pswitch_3
    goto :goto_2

    .line 335
    :pswitch_4
    new-array v7, v5, [B

    .line 336
    .local v7, "address":[B
    invoke-virtual {v2, v7}, Ljava/io/DataInputStream;->read([B)I

    move-result v8

    move v3, v8

    .line 337
    if-gez v3, :cond_2

    .line 338
    const-string/jumbo v8, "parseCdmaDeliverPdu: address - the end of the stream has been reached."

    invoke-static {v0, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    :cond_2
    invoke-direct {p0, v7}, Lcom/sec/internal/ims/sms/SmsMessage;->parseCdmaAddress([B)V

    .line 341
    goto :goto_2

    .line 331
    .end local v7    # "address":[B
    :pswitch_5
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v7

    iput v7, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mServiceCategory:I

    .line 332
    goto :goto_2

    .line 324
    :pswitch_6
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v7

    iput v7, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTeleServiceid:I

    .line 325
    nop

    .line 389
    .end local v4    # "parameterId":I
    .end local v5    # "parameterLen":I
    .end local v6    # "parameterData":[B
    :cond_3
    :goto_2
    goto/16 :goto_0

    .line 387
    .restart local v4    # "parameterId":I
    .restart local v5    # "parameterLen":I
    .restart local v6    # "parameterData":[B
    :goto_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "unsupported parameterId ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .end local v2    # "dis":Ljava/io/DataInputStream;
    .end local v3    # "numRead":I
    .end local p0    # "this":Lcom/sec/internal/ims/sms/SmsMessage;
    .end local p1    # "pdu":[B
    throw v7

    .line 390
    .end local v4    # "parameterId":I
    .end local v5    # "parameterLen":I
    .end local v6    # "parameterData":[B
    .restart local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v2    # "dis":Ljava/io/DataInputStream;
    .restart local v3    # "numRead":I
    .restart local p0    # "this":Lcom/sec/internal/ims/sms/SmsMessage;
    .restart local p1    # "pdu":[B
    :cond_4
    invoke-virtual {v1}, Ljava/io/ByteArrayInputStream;->close()V

    .line 391
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 394
    goto :goto_4

    .line 392
    :catch_1
    move-exception v4

    .line 393
    .local v4, "ex":Ljava/lang/Exception;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "parseCdmaDeliverPdu: conversion from pdu to SmsMessage failed"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    .end local v4    # "ex":Ljava/lang/Exception;
    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public parseDeliverPdu([BLjava/lang/String;)V
    .locals 7
    .param p1, "data"    # [B
    .param p2, "format"    # Ljava/lang/String;

    .line 514
    const-string v0, "SmsMessage"

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0x12c

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 515
    .local v1, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Ljava/io/DataOutputStream;

    invoke-direct {v2, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 518
    .local v2, "dos":Ljava/io/DataOutputStream;
    :try_start_0
    invoke-virtual {v2, p1}, Ljava/io/DataOutputStream;->write([B)V

    .line 519
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTpdu:[B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 529
    nop

    .line 530
    const-string v3, "3gpp"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 531
    invoke-direct {p0}, Lcom/sec/internal/ims/sms/SmsMessage;->getSCAddress()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mScAddress:Ljava/lang/String;

    .line 532
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mScAddress "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mScAddress:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    invoke-direct {p0}, Lcom/sec/internal/ims/sms/SmsMessage;->getByte()I

    move-result v3

    .line 534
    .local v3, "firstByte":I
    and-int/lit8 v4, v3, 0x3

    .line 535
    .local v4, "mti":I
    const/4 v5, 0x1

    if-eqz v4, :cond_2

    if-eq v4, v5, :cond_1

    const/4 v6, 0x2

    if-eq v4, v6, :cond_0

    const/4 v6, 0x3

    if-eq v4, v6, :cond_2

    .line 548
    const-string/jumbo v5, "unknown type"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 543
    :cond_0
    sput v6, Lcom/sec/internal/ims/sms/SmsMessage;->mMsgType:I

    .line 545
    invoke-direct {p0}, Lcom/sec/internal/ims/sms/SmsMessage;->getByte()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mMessageRef:I

    .line 546
    goto :goto_0

    .line 537
    :cond_1
    goto :goto_0

    .line 540
    :cond_2
    sput v5, Lcom/sec/internal/ims/sms/SmsMessage;->mMsgType:I

    .line 541
    nop

    .line 552
    .end local v3    # "firstByte":I
    .end local v4    # "mti":I
    :goto_0
    goto :goto_1

    .line 553
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/sms/SmsMessage;->getByte()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mMessageRef:I

    .line 556
    :goto_1
    return-void

    .line 520
    :catch_0
    move-exception v3

    .line 521
    .local v3, "ex":Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getMessageType: conversion from byte array to object failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    :try_start_1
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 524
    return-void

    .line 525
    :catch_1
    move-exception v0

    .line 526
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 527
    return-void
.end method

.method public parseDeliveryAcknowledgement([B)V
    .locals 6
    .param p1, "data"    # [B

    .line 563
    const-string v0, "SmsMessage"

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 564
    .local v1, "bais":Ljava/io/ByteArrayInputStream;
    new-instance v2, Ljava/io/DataInputStream;

    invoke-direct {v2, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 568
    .local v2, "dis":Ljava/io/DataInputStream;
    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {v2, v3}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 569
    invoke-virtual {v2}, Ljava/io/DataInputStream;->read()I

    move-result v3

    .line 570
    .local v3, "causeCode":I
    invoke-virtual {v2}, Ljava/io/DataInputStream;->read()I

    move-result v4

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v4, v3

    iput v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCauseCode:I

    .line 572
    iget v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCauseCode:I

    if-nez v4, :cond_0

    .line 573
    const/4 v4, 0x0

    iput v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mErrorClass:I

    goto :goto_0

    .line 575
    :cond_0
    const/4 v4, 0x2

    iput v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mErrorClass:I

    .line 578
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mCauseCode : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mCauseCode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " mErrorClass : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mErrorClass:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 579
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 587
    goto :goto_1

    .line 580
    .end local v3    # "causeCode":I
    :catch_0
    move-exception v3

    .line 581
    .local v3, "ex":Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Exception : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    :try_start_1
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 586
    goto :goto_1

    .line 584
    :catch_1
    move-exception v0

    .line 585
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 588
    .end local v0    # "e":Ljava/io/IOException;
    .end local v3    # "ex":Ljava/io/IOException;
    :goto_1
    return-void
.end method

.method public parseOutgoingCdmaSms([B)V
    .locals 17
    .param p1, "moPdu"    # [B

    .line 400
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "SmsMessage"

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v4, v0

    .line 401
    .local v4, "bais":Ljava/io/ByteArrayInputStream;
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, v4}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v5, v0

    .line 402
    .local v5, "dis":Ljava/io/DataInputStream;
    array-length v6, v2

    .line 405
    .local v6, "pduLength":I
    :try_start_0
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mTeleServiceid:I

    .line 406
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mServicePresent:I

    .line 407
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mServiceCategory:I

    .line 409
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    .line 410
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberMode:I

    .line 411
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNetworktype:I

    .line 412
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberPlan:I

    .line 414
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    .line 415
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mTeleServiceid = "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mTeleServiceid:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " mServicePresent = "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mServicePresent:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " mServiceCategory = "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mServiceCategory:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " mDigitMode = "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " mNetworktype = "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNetworktype:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " mNumberPlan = "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNumberPlan:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " mNoOfAddressDigit = "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    iget v0, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, " > pdu len "

    if-gt v0, v6, :cond_4

    .line 423
    :try_start_1
    new-array v0, v6, [B

    .line 424
    .local v0, "parameterData":[B
    iget v8, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    const/4 v9, 0x0

    invoke-virtual {v5, v0, v9, v8}, Ljava/io/DataInputStream;->read([BII)I

    .line 425
    new-instance v8, Lcom/android/internal/util/BitwiseInputStream;

    invoke-direct {v8, v0}, Lcom/android/internal/util/BitwiseInputStream;-><init>([B)V

    .line 427
    .local v8, "addrBis":Lcom/android/internal/util/BitwiseInputStream;
    iget v10, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    new-array v10, v10, [B

    .line 428
    .local v10, "data":[B
    iget v11, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    new-array v11, v11, [B

    iput-object v11, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    .line 429
    const/4 v11, 0x0

    .line 431
    .local v11, "b":B
    iget v12, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    if-nez v12, :cond_1

    .line 433
    move v12, v9

    .local v12, "index":I
    :goto_0
    iget v13, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    if-ge v12, v13, :cond_0

    .line 434
    const/4 v13, 0x4

    invoke-virtual {v8, v13}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    .line 435
    invoke-virtual {v8, v13}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v13

    and-int/lit8 v13, v13, 0xf

    int-to-byte v11, v13

    .line 438
    invoke-static {v11}, Lcom/sec/internal/ims/sms/SmsMessage;->convertDtmfToAscii(B)B

    move-result v13

    aput-byte v13, v10, v12

    .line 433
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .end local v12    # "index":I
    :cond_0
    goto :goto_2

    .line 440
    :cond_1
    iget v12, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mDigitMode:I

    const/4 v13, 0x1

    if-ne v12, v13, :cond_2

    .line 442
    move v12, v9

    .restart local v12    # "index":I
    :goto_1
    iget v13, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    if-ge v12, v13, :cond_2

    .line 443
    const/16 v13, 0x8

    invoke-virtual {v8, v13}, Lcom/android/internal/util/BitwiseInputStream;->read(I)I

    move-result v13

    and-int/lit16 v13, v13, 0xff

    int-to-byte v11, v13

    .line 444
    aput-byte v11, v10, v12

    .line 442
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 447
    .end local v12    # "index":I
    :cond_2
    :goto_2
    iput-object v10, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    .line 449
    new-instance v12, Ljava/lang/String;

    iget-object v13, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mAddressByte:[B

    invoke-direct {v12, v13}, Ljava/lang/String;-><init>([B)V

    iput-object v12, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mDestAddress:Ljava/lang/String;

    .line 450
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "mDestAddress = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mDestAddress:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v3, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readByte()B

    move-result v12

    .line 453
    .local v12, "subaddressType":I
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readByte()B

    move-result v13

    .line 454
    .local v13, "subaddr_odd":I
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readByte()B

    move-result v14

    .line 456
    .local v14, "subaddr_nbr_of_digits":I
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "subaddressType = "

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " subaddr_odd = "

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " subaddr_nbr_of_digits = "

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    invoke-virtual {v5}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v9

    iput v9, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    .line 460
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "mBearerDataLength = "

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v15, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    iget v9, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    if-gt v9, v6, :cond_3

    .line 467
    iget v7, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    new-array v7, v7, [B

    iput-object v7, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerData:[B

    .line 468
    iget-object v7, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerData:[B

    iget v9, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    const/4 v15, 0x0

    invoke-virtual {v5, v7, v15, v9}, Ljava/io/DataInputStream;->read([BII)I

    .line 469
    iget-object v7, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerData:[B

    invoke-static {v7}, Lcom/sec/internal/ims/sms/SmsMessage;->decodeBearerData([B)V

    .line 470
    invoke-virtual {v5}, Ljava/io/DataInputStream;->close()V

    .line 476
    .end local v0    # "parameterData":[B
    .end local v8    # "addrBis":Lcom/android/internal/util/BitwiseInputStream;
    .end local v10    # "data":[B
    .end local v11    # "b":B
    .end local v12    # "subaddressType":I
    .end local v13    # "subaddr_odd":I
    .end local v14    # "subaddr_nbr_of_digits":I
    goto :goto_3

    .line 463
    .restart local v0    # "parameterData":[B
    .restart local v8    # "addrBis":Lcom/android/internal/util/BitwiseInputStream;
    .restart local v10    # "data":[B
    .restart local v11    # "b":B
    .restart local v12    # "subaddressType":I
    .restart local v13    # "subaddr_odd":I
    .restart local v14    # "subaddr_nbr_of_digits":I
    :cond_3
    new-instance v9, Ljava/lang/RuntimeException;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v0

    .end local v0    # "parameterData":[B
    .local v16, "parameterData":[B
    const-string/jumbo v0, "parseOutgoingCdmaSms: Invalid pdu, bearerDataLength "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v9, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v4    # "bais":Ljava/io/ByteArrayInputStream;
    .end local v5    # "dis":Ljava/io/DataInputStream;
    .end local v6    # "pduLength":I
    .end local p0    # "this":Lcom/sec/internal/ims/sms/SmsMessage;
    .end local p1    # "moPdu":[B
    throw v9

    .line 419
    .end local v8    # "addrBis":Lcom/android/internal/util/BitwiseInputStream;
    .end local v10    # "data":[B
    .end local v11    # "b":B
    .end local v12    # "subaddressType":I
    .end local v13    # "subaddr_odd":I
    .end local v14    # "subaddr_nbr_of_digits":I
    .end local v16    # "parameterData":[B
    .restart local v4    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v5    # "dis":Ljava/io/DataInputStream;
    .restart local v6    # "pduLength":I
    .restart local p0    # "this":Lcom/sec/internal/ims/sms/SmsMessage;
    .restart local p1    # "moPdu":[B
    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "createFromPdu: Invalid pdu, addr.numberOfDigits "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v1, Lcom/sec/internal/ims/sms/SmsMessage;->mNoOfAddressDigit:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v4    # "bais":Ljava/io/ByteArrayInputStream;
    .end local v5    # "dis":Ljava/io/DataInputStream;
    .end local v6    # "pduLength":I
    .end local p0    # "this":Lcom/sec/internal/ims/sms/SmsMessage;
    .end local p1    # "moPdu":[B
    throw v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 474
    .restart local v4    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v5    # "dis":Ljava/io/DataInputStream;
    .restart local v6    # "pduLength":I
    .restart local p0    # "this":Lcom/sec/internal/ims/sms/SmsMessage;
    .restart local p1    # "moPdu":[B
    :catch_0
    move-exception v0

    .line 475
    .local v0, "ex":Ljava/lang/Exception;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "parseOutgoingCdmaSms2: conversion from byte array to object failed: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_3
    return-void

    .line 471
    :catch_1
    move-exception v0

    .line 472
    .local v0, "ex":Ljava/io/IOException;
    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "parseOutgoingCdmaSms1: conversion from byte array to object failed: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v7, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public parseOutgoingGsmSms()V
    .locals 6

    .line 482
    invoke-direct {p0}, Lcom/sec/internal/ims/sms/SmsMessage;->getSCAddress()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mScAddress:Ljava/lang/String;

    .line 483
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "parseOutgoingGsmSms() : mScAddress "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mScAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmsMessage"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    invoke-direct {p0}, Lcom/sec/internal/ims/sms/SmsMessage;->getByte()I

    move-result v0

    .line 485
    .local v0, "firstByte":I
    and-int/lit8 v2, v0, 0x3

    .line 486
    .local v2, "mti":I
    and-int/lit8 v3, v0, 0x20

    const/4 v4, 0x1

    const/16 v5, 0x20

    if-ne v3, v5, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    sput-boolean v3, Lcom/sec/internal/ims/sms/SmsMessage;->mStatusReportRequested:Z

    .line 487
    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3

    .line 501
    const-string/jumbo v3, "unknown type"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 498
    :cond_1
    const-string v3, "SmsStatusReport"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    goto :goto_1

    .line 489
    :cond_2
    const-string v3, "SmsSubmit"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    invoke-direct {p0}, Lcom/sec/internal/ims/sms/SmsMessage;->getByte()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTpid:I

    .line 491
    invoke-direct {p0}, Lcom/sec/internal/ims/sms/SmsMessage;->getGsmAddress()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mDestAddress:Ljava/lang/String;

    .line 492
    goto :goto_1

    .line 495
    :cond_3
    const-string v3, "SmsDeliver"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    nop

    .line 504
    :goto_1
    return-void
.end method

.method public parseSubmitPdu([BLjava/lang/String;)[B
    .locals 10
    .param p1, "data"    # [B
    .param p2, "format"    # Ljava/lang/String;

    .line 203
    const-string v0, "SmsMessage"

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0x12c

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 204
    .local v1, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Ljava/io/DataOutputStream;

    invoke-direct {v2, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 207
    .local v2, "dos":Ljava/io/DataOutputStream;
    :try_start_0
    const-string v3, "3gpp2"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 208
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/sms/SmsMessage;->parseOutgoingCdmaSms([B)V

    .line 210
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 213
    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 214
    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->write(I)V

    .line 215
    iget v4, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTeleServiceid:I

    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->writeChar(I)V

    .line 217
    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/sms/SmsMessage;->encodeCdmaAddress(I)[B

    move-result-object v4

    .line 218
    .local v4, "encodeCdmaAddr":[B
    if-eqz v4, :cond_0

    .line 219
    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->write([B)V

    .line 223
    :cond_0
    const/16 v5, 0x8

    invoke-virtual {v2, v5}, Ljava/io/DataOutputStream;->write(I)V

    .line 224
    iget v5, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    invoke-virtual {v2, v5}, Ljava/io/DataOutputStream;->write(I)V

    .line 225
    iget-object v5, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerData:[B

    invoke-virtual {v2, v5}, Ljava/io/DataOutputStream;->write([B)V

    .line 227
    iget v5, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerDataLength:I

    if-eqz v5, :cond_2

    .line 228
    const/4 v5, 0x6

    new-array v6, v5, [B

    .line 229
    .local v6, "messageId":[B
    new-instance v7, Ljava/io/ByteArrayInputStream;

    iget-object v8, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerData:[B

    invoke-direct {v7, v8}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 230
    .local v7, "bais":Ljava/io/ByteArrayInputStream;
    new-instance v8, Ljava/io/DataInputStream;

    invoke-direct {v8, v7}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 231
    .local v8, "dis":Ljava/io/DataInputStream;
    invoke-virtual {v8, v6, v3, v5}, Ljava/io/DataInputStream;->read([BII)I

    move-result v3

    .line 232
    .local v3, "numRead":I
    if-gez v3, :cond_1

    .line 233
    const-string/jumbo v5, "parseSubmitPdu: messageId - the end of the stream has been reached."

    invoke-static {v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    :cond_1
    invoke-virtual {v8}, Ljava/io/DataInputStream;->close()V

    .line 236
    new-instance v5, Lcom/android/internal/util/BitwiseInputStream;

    invoke-direct {v5, v6}, Lcom/android/internal/util/BitwiseInputStream;-><init>([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 239
    .local v5, "inStream":Lcom/android/internal/util/BitwiseInputStream;
    :try_start_1
    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsMessage;->decodeMessageId(Lcom/android/internal/util/BitwiseInputStream;)V
    :try_end_1
    .catch Lcom/android/internal/util/BitwiseInputStream$AccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 242
    goto :goto_0

    .line 240
    :catch_0
    move-exception v9

    .line 241
    .local v9, "e":Lcom/android/internal/util/BitwiseInputStream$AccessException;
    :try_start_2
    invoke-virtual {v9}, Lcom/android/internal/util/BitwiseInputStream$AccessException;->printStackTrace()V

    .line 245
    .end local v3    # "numRead":I
    .end local v5    # "inStream":Lcom/android/internal/util/BitwiseInputStream;
    .end local v6    # "messageId":[B
    .end local v7    # "bais":Ljava/io/ByteArrayInputStream;
    .end local v8    # "dis":Ljava/io/DataInputStream;
    .end local v9    # "e":Lcom/android/internal/util/BitwiseInputStream$AccessException;
    :cond_2
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mBearerData:[B

    invoke-static {v3}, Lcom/sec/internal/ims/sms/SmsMessage;->decodeBearerData([B)V

    .line 246
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTpdu:[B

    .line 247
    .end local v4    # "encodeCdmaAddr":[B
    goto :goto_1

    .line 248
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "parse pdu: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    invoke-virtual {v2, p1}, Ljava/io/DataOutputStream;->write([B)V

    .line 250
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTpdu:[B

    .line 251
    invoke-virtual {p0}, Lcom/sec/internal/ims/sms/SmsMessage;->parseOutgoingGsmSms()V

    .line 254
    :goto_1
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V

    .line 255
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "encoded pdu for the stack : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-static {v4}, Lcom/android/internal/util/HexDump;->toHexString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsMessage;->mTpdu:[B
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    return-object v0

    .line 257
    :catch_1
    move-exception v3

    .line 258
    .local v3, "ex":Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "createFromPdu: conversion from byte array to object failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    const/4 v0, 0x0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 261
    return-object v0

    .line 262
    :catch_2
    move-exception v4

    .line 263
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 264
    return-object v0
.end method
