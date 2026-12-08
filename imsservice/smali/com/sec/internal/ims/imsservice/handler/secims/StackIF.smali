.class public Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;
.super Ljava/lang/Object;
.source "StackIF.java"

# interfaces
.implements Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;,
        Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "StackIF"

.field private static final MAX_STACK_MSG_SIZE:I = 0x80000

.field private static volatile sInstance:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

.field private static translateMnoMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sec/internal/ims/util/Mno;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mBuffer:[B

.field private final mCallStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mCdpnInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mConferenceUpdateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mDedicatedBearerEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mDialogEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mDialogSubscribeStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mDtmfRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mEcholocateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mEucrRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private mHandle:I

.field private final mImRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mImdnRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mIshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private mMiscListener:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;

.field private final mModifyCallRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mModifyVideoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mNewIncomingCallRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mNewIncomingSmsRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mOptionsRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mPresenceRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mRawSipRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mReferReceivedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mReferStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private mRequestList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;",
            ">;"
        }
    .end annotation
.end field

.field private final mRrcConnectionEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mRtpLossRateNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSIPMSGRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSSEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private mSipHistory:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;",
            ">;"
        }
    .end annotation
.end field

.field private final mSlmRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSmsRpAckRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private mStackDumpData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/DumpRequest;",
            ">;"
        }
    .end annotation
.end field

.field private final mTextRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private mUaListenerList:Ljava/util/Map;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UseSparseArrays"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private mUaRegisterResponseRawSip:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mVideoEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mVshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mXdmRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mXqMtripRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private sNextSerial:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 376
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    .line 414
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sInstance:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    .line 5414
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5415
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SAMSUNG:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5416
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ROGERS:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5417
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5418
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5419
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELUS:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5420
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MDMN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x12

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5421
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->EASTLINK:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x7c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5422
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VTR:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x81

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5423
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->WIND:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x82

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5424
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SASKTEL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x89

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5425
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KOODO:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xc2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5428
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5429
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5430
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5431
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5432
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5435
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5436
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5437
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5440
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5441
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5442
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5445
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CSL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5446
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->HK3:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x14

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5447
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->PCCW:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x15

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5448
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CMHK:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x16

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5449
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SMARTONE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x17

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5452
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CTM:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x18

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5453
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MACAU_THREE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x19

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5454
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MACAU_SMARTONE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x1a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5455
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x1b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5458
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->APT:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x1c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5459
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TWM:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x1d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5460
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->FET:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x1e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5461
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TSTAR:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x1f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5462
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x20

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5465
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x21

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5466
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x22

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5467
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SOFTBANK:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x23

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5468
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->RAKUTEN_JAPAN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xc1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5471
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->EE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x24

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5472
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x25

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5473
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELENOR_NORWAY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x28

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5474
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELENOR_DK:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x29

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5475
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELENOR_SWE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x90

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5476
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TDC_DK:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x2a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5477
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ELISA_FINLAND:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x2c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5478
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DNA_FINLAND:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x2d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5479
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELE2NL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x2f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5480
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x30

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5481
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->AUSTRIA_A1:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x31

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5482
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SFR:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x32

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5483
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELECOM_ITALY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x33

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5484
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x34

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5485
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE_CZ:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x61

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5486
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_ITALY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x35

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5487
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_SPAIN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x42

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5488
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_UK:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x43

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5489
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_NETHERLAND:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x44

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5490
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_IRELAND:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x45

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5491
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_PORTUGAL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x46

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5492
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_GREECE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x47

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5493
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_HUNGARY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x48

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5494
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_CROATIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x9f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5495
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_ROMANIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xae

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5496
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xbf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5497
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_CZ:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x71

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5498
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->PROXIMUS:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x38

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5499
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->H3G:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x39

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5500
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->METEOR_IRELAND:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x3e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5501
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_GERMANY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x41

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5502
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->PLAY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x4f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5503
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE_SWITZERLAND:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x59

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5504
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE_POLAND:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x5c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5505
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE_SPAIN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x5d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5506
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE_ROMANIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x5e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5507
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE_SLOVAKIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x70

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5508
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE_MOLDOVA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xbb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5509
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE_MOROCCO:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xaf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5510
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE_SENEGAL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xb0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5511
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE_BELGIUM:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xf3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5512
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x62

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5513
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MTS_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x63

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5514
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MEGAFON_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x87

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5515
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE_PL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x69

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5516
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KPN_NED:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x6a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5517
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DIGI_HUNGARY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x93

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5518
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE_HUNGARY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x6b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5519
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE_ROMANIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xa2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5520
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE_NED:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x6c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5521
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE_GREECE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x6d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5522
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->H3G_AT:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x72

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5523
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEMACH_SVN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x73

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5524
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->BOG:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x74

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5525
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->PTR:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x7f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5526
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE_CROATIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x75

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5527
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE_SLOVAKIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x76

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5528
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_CZ:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x77

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5529
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELIA_EE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x78

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5530
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SUNRISE_CH:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x79

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5531
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ZEB:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x7d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5532
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->BEELINE_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x94

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5533
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SBERBANK_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x95

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5534
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VELCOM_BY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x9b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5535
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TANGO_LUXEMBOURG:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x9c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5536
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->UPC_CH:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xa7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5537
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->BTOP:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xa9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5538
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE_AUSTRIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xab

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5539
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xb1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5540
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MAGTICOM_GE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xb2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5541
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->EE_ESN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xb4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5542
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_SLOVAKIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xb9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5543
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_SPAIN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xc0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5544
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->WIND_GREECE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xca

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5545
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->WINDTRE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xc6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5546
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SKY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xc7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5547
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VIRGIN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xcc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5548
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->GAMMA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xcd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5549
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SMARTY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xce

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5550
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SUPERDRUG:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xcf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5551
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->PLUS_POLAND:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xdd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5552
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE_MK:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xe9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5553
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOBILE_ME:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xea

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5554
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xeb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5555
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MEO_PORTUGAL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xec

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5556
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->FREE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xf2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5557
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->LYCA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xf5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5560
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELE2_SWE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x26

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5561
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELIA_SWE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x27

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5562
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELIA_NORWAY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x6f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5563
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->H3G_SE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x3c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5564
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->H3G_DK:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x7a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5565
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELIA_FINLAND:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xa8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5566
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ICENET_NORWAY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xc5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5569
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VIVA_KUWAIT:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x2b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5570
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VIVA_BAHRAIN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x97

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5571
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->OOREDOO_KUWAIT:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x8b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5572
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->OOREDOO_QATAR:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xd2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5573
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ETISALAT_UAE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x2e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5574
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODACOM_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x37

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5575
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CELLC_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x4b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5576
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_TURKEY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x4d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5577
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->AVEA_TURKEY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x4e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5578
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TURKCELL_TURKEY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x4c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5579
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MAROC_MOROCCO:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x6e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5580
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MCCI_IRAN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x84

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5581
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ZAIN_KSA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x8d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5582
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->STC_KSA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x9e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5583
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELIA_DK:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x96

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5584
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ZAIN_KUWAIT:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x8e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5585
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MTN_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xb3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5586
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MTN_IRAN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xba

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5587
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MTN_GHANA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xbe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5588
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->BATELCO_BAHRAIN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xc4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5589
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ETISALAT_EG:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xcb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5592
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x36

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5593
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DLOG:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x5a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5594
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_INDIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x66

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5595
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->AIRTEL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x8c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5596
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->IDEA_INDIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xa1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5597
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->BSNL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xc9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5600
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->GRAMEENPHONE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xc8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5603
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x3a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5604
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x3d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5605
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->OPTUS:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x4a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5606
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_NEWZEALAND:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xb5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5609
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->AIS:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x3b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5610
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->STARHUB:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x3f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5611
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MOBILEONE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x40

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5612
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->YTL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x49

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5613
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DIGI:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x67

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5614
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SMARTFREN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x50

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5615
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELKOMSEL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x80

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5616
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x51

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5617
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DTAC:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x57

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5618
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SMART_CAMBODIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x68

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5619
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->GLOBE_PH:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x7b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5620
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VIETTEL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x86

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5621
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->UMOBILE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xa0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5622
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TPG_SG:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xb6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5625
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_EG:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xe7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5628
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->NTEL_NIGERIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xa3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5631
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->JTL_KENYA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x98

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5632
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SAFARICOM_KENYA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x9d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5635
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CABLE_PANAMA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x53

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5636
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MOVISTAR_COLOMBIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x54

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5637
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MOVISTAR_PERU:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x55

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5638
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->AVANTEL_COLOMBIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x56

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5639
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MOVISTAR_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x58

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5640
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VIVO_BRAZIL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x5b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5641
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_PERU:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x5f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5642
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ENTEL_PERU:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x60

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5643
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x64

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5644
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TIGO_GUATEMALA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x65

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5645
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TIM_BRAZIL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x7e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5646
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x83

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5647
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_BRAZIL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x85

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5648
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MOVISTAR_CHILE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x88

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5649
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ENTEL_BOLIVIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x8a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5650
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MOVISTAR_URUGUAY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x8f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5651
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT_MEXICO:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x91

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5652
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MOVISTAR_ECUADOR:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x92

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5653
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ALIV_BAHAMAS:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x99

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5654
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->PERSONAL_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x9a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5655
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ALTAN_MEXICO:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xaa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5656
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->AIRBUS_MEXICO:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xd3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5657
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_COLOMBIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xa4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5658
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TIGO_PANAMA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xac

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5659
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MOVISTAR_MEXICO:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xb7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5660
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_CHILE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xad

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5661
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->WOM_CHILE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xb8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5662
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_URUGUAY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xbc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5663
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ENTEL_CHILE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xbd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5664
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TIGO_COLOMBIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xc3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5665
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TIGO_BOLIVIA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xd0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5666
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_DOMINICAN:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xd1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5667
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_PARAGUAY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xd4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5668
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->OI_BRAZIL:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xd5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5669
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE_DOMINICANA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xd6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5670
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_ECUADOR:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xe0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5671
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_GUATEMALA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xe1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5672
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_PANAMA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xe2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5673
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_COSTARICA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xe3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5674
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_HONDURAS:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xe4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5675
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_ELSALVADOR:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xe5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5676
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_NICARAGUA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xe6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5677
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_PUERTO:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xe8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5678
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CABLE_JAMAICA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xee

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5679
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CABLE_BARBADOS:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xef

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5680
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->UTS_CURACAO:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xfc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5681
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TIGO_HONDURAS:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xfd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5682
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->PERSONAL_PARAGUAY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xfe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5683
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TIGO_PARAGUAY:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5684
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TIGO_NICARAGUA:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x100

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5685
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TIGO_ELSALVADOR:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x101

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5686
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VTR_CHILE:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x102

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5690
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->GENERIC_IR92:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0xda

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5691
    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 423
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 370
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRequestList:Ljava/util/List;

    .line 372
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    .line 374
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaRegisterResponseRawSip:Ljava/util/Map;

    .line 398
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mIshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 399
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mVshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 412
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mHandle:I

    .line 417
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSipHistory:Ljava/util/List;

    .line 418
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mStackDumpData:Ljava/util/List;

    .line 419
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sNextSerial:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 424
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mCallStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 425
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mNewIncomingCallRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 426
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mModifyCallRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 427
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mModifyVideoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 428
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mVideoEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 429
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mConferenceUpdateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 430
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mNewIncomingSmsRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 431
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSmsRpAckRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 432
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mReferReceivedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 433
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mReferStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 434
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mImRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 435
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mImdnRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 436
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSlmRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 437
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mPresenceRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 438
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mXdmRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 439
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mOptionsRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 440
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDialogEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 441
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDialogSubscribeStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 442
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mCdpnInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 443
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDedicatedBearerEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 444
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRrcConnectionEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 445
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mEcholocateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 446
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRawSipRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 447
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSSEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 448
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDtmfRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 449
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRtpLossRateNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 450
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mEucrRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 451
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mXqMtripRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 452
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mTextRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 453
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSIPMSGRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 454
    return-void
.end method

.method private static ImsLogC(ILjava/lang/String;Z)V
    .locals 0
    .param p0, "logClass"    # I
    .param p1, "description"    # Ljava/lang/String;
    .param p2, "flush"    # Z

    .line 4535
    invoke-static {p0, p1, p2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;Z)V

    .line 4536
    return-void
.end method

.method private acquireWakeLock(J)V
    .locals 1
    .param p1, "timeout"    # J

    .line 4539
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mMiscListener:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;

    if-eqz v0, :cond_0

    .line 4540
    invoke-interface {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;->onAcquireWakelock(J)V

    .line 4542
    :cond_0
    return-void
.end method

.method private addMediaParameters(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;)I
    .locals 34
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "ua"    # Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    .line 1012
    move-object/from16 v0, p1

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getCallProfile()Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    move-result-object v1

    .line 1013
    .local v1, "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    iget-object v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->audioCodec:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 1014
    .local v2, "audioCodec":I
    iget-object v3, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->amrMode:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 1015
    .local v3, "amrMode":I
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->amrWbMode:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 1016
    .local v4, "amrWbMode":I
    iget v5, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->audioAs:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 1017
    .local v5, "audioAs":I
    iget v6, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->audioRs:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v6

    .line 1018
    .local v6, "audioRs":I
    iget v7, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->audioRr:I

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v7

    .line 1019
    .local v7, "audioRr":I
    iget-object v8, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->videoCodec:Ljava/lang/String;

    invoke-virtual {v0, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 1020
    .local v8, "videoCodec":I
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->displayFormat:Ljava/lang/String;

    invoke-virtual {v0, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 1021
    .local v9, "displayFormat":I
    iget-object v10, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->packetizationMode:Ljava/lang/String;

    invoke-virtual {v0, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 1022
    .local v10, "packetizationMode":I
    iget-object v11, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsDiscontinuousTransmission:Ljava/lang/String;

    invoke-virtual {v0, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 1023
    .local v11, "evsDiscontinuousTransmission":I
    iget-object v12, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsDtxRecv:Ljava/lang/String;

    invoke-virtual {v0, v12}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 1024
    .local v12, "evsDtxRecv":I
    iget-object v13, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsHeaderFull:Ljava/lang/String;

    invoke-virtual {v0, v13}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 1025
    .local v13, "evsHeaderFull":I
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsModeSwitch:Ljava/lang/String;

    invoke-virtual {v0, v14}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 1026
    .local v14, "evsModeSwitch":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsChannelSend:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1027
    .local v15, "evsChannelSend":I
    move/from16 v16, v15

    .end local v15    # "evsChannelSend":I
    .local v16, "evsChannelSend":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsChannelRecv:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1028
    .local v15, "evsChannelRecv":I
    move/from16 v17, v15

    .end local v15    # "evsChannelRecv":I
    .local v17, "evsChannelRecv":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsChannelAwareReceive:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1029
    .local v15, "evsChannelAwareReceive":I
    move/from16 v18, v15

    .end local v15    # "evsChannelAwareReceive":I
    .local v18, "evsChannelAwareReceive":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsCodecModeRequest:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1030
    .local v15, "evsCodecModeRequest":I
    move/from16 v19, v15

    .end local v15    # "evsCodecModeRequest":I
    .local v19, "evsCodecModeRequest":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsBitRateSend:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1031
    .local v15, "evsBitRateSend":I
    move/from16 v20, v15

    .end local v15    # "evsBitRateSend":I
    .local v20, "evsBitRateSend":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsBitRateReceive:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1032
    .local v15, "evsBitRateReceive":I
    move/from16 v21, v15

    .end local v15    # "evsBitRateReceive":I
    .local v21, "evsBitRateReceive":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsBandwidthSend:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1033
    .local v15, "evsBandwidthSend":I
    move/from16 v22, v15

    .end local v15    # "evsBandwidthSend":I
    .local v22, "evsBandwidthSend":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsBandwidthReceive:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1034
    .local v15, "evsBandwidthReceive":I
    move/from16 v23, v15

    .end local v15    # "evsBandwidthReceive":I
    .local v23, "evsBandwidthReceive":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsDefaultBandwidth:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1035
    .local v15, "evsDefaultBandwidth":I
    move/from16 v24, v15

    .end local v15    # "evsDefaultBandwidth":I
    .local v24, "evsDefaultBandwidth":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsDefaultBitrate:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1036
    .local v15, "evsDefaultBitrate":I
    move/from16 v25, v15

    .end local v15    # "evsDefaultBitrate":I
    .local v25, "evsDefaultBitrate":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->displayFormatHevc:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1037
    .local v15, "displayFormatHevc":I
    move/from16 v26, v15

    .end local v15    # "displayFormatHevc":I
    .local v26, "displayFormatHevc":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsBitRateSendExt:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1038
    .local v15, "evsBitRateSendExt":I
    move/from16 v27, v15

    .end local v15    # "evsBitRateSendExt":I
    .local v27, "evsBitRateSendExt":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsBitRateReceiveExt:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1039
    .local v15, "evsBitRateReceiveExt":I
    move/from16 v28, v15

    .end local v15    # "evsBitRateReceiveExt":I
    .local v28, "evsBitRateReceiveExt":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsBandwidthSendExt:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1040
    .local v15, "evsBandwidthSendExt":I
    move/from16 v29, v15

    .end local v15    # "evsBandwidthSendExt":I
    .local v29, "evsBandwidthSendExt":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsBandwidthReceiveExt:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1041
    .local v15, "evsBandwidthReceiveExt":I
    move/from16 v30, v15

    .end local v15    # "evsBandwidthReceiveExt":I
    .local v30, "evsBandwidthReceiveExt":I
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsLimitedCodec:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1043
    .local v15, "evsLimitedCodec":I
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->startMediaConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1044
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAudioCodec(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1045
    move/from16 v31, v2

    .end local v2    # "audioCodec":I
    .local v31, "audioCodec":I
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->audioPort:I

    move/from16 v32, v14

    move/from16 v33, v15

    .end local v14    # "evsModeSwitch":I
    .end local v15    # "evsLimitedCodec":I
    .local v32, "evsModeSwitch":I
    .local v33, "evsLimitedCodec":I
    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAudioPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1046
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->amrOaPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAmrPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1047
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->amrPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAmrbePayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1048
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->amrWbOaPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAmrWbPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1049
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->amrWbPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAmrbeWbPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1050
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->amrOpenPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAmrOpenPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1051
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->dtmfPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addDtmfPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1052
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->dtmfWbPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addDtmfWbPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1053
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->amrOaMaxRed:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAmrMaxRed(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1054
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->amrBeMaxRed:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAmrbeMaxRed(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1055
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->amrOaWbMaxRed:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAmrWbMaxRed(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1056
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->amrBeWbMaxRed:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAmrbeWbMaxRed(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1057
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsMaxRed:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsMaxRed(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1058
    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAmrMode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1059
    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAmrWbMode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1060
    invoke-static {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAudioAs(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1061
    invoke-static {v0, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAudioRs(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1062
    invoke-static {v0, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAudioRr(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1063
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->pTime:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addPTime(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1064
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->maxPTime:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addMaxTime(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1065
    invoke-static {v0, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addVideoCodec(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1066
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->videoPort:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addVideoPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1067
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->frameRate:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addFrameRate(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1068
    invoke-static {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addDisplayFormat(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1069
    invoke-static {v0, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addPacketizationMode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1070
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->h264VgaPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addH264VgaPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1071
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->h264VgaLPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addH264VgalPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1072
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->h264QvgaPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addH264QvgaPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1073
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->h264QvgaLPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addH264QvgalPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1074
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->h264CifPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addH264CifPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1075
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->h264CifLPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addH264CiflPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1076
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->videoAs:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addVideoAs(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1077
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->videoRs:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addVideoRs(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1078
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->videoRr:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addVideoRr(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1079
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->textAs:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addTextAs(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1080
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->textRs:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addTextRs(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1081
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->textRr:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addTextRr(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1082
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->audioAvpf:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAudioAvpf(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1083
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->audioSrtp:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAudioSrtp(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1084
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->videoAvpf:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addVideoAvpf(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1085
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->videoSrtp:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addVideoSrtp(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1086
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->textAvpf:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addTextAvpf(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1087
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->textSrtp:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addTextSrtp(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1088
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->videoCapabilities:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addVideoCapabilities(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1089
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->enableScr:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEnableScr(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1090
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->rtpTimeout:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addRtpTimeout(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1091
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->rtcpTimeout:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addRtcpTimeout(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1092
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->h263QcifPayloadType:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addH263QcifPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1093
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->audioRtcpXr:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addAudioRtcpXr(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1094
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->videoRtcpXr:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addVideoRtcpXr(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1095
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->dtmfMode:I

    int-to-long v14, v2

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addDtmfMode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1096
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->enableEvsCodec:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEnableEvsCodec(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1097
    invoke-static {v0, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsDiscontinuousTransmission(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1098
    invoke-static {v0, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsDtxRecv(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1099
    invoke-static {v0, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsHeaderFull(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1100
    move/from16 v2, v32

    .end local v32    # "evsModeSwitch":I
    .local v2, "evsModeSwitch":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsModeSwitch(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1101
    move/from16 v14, v16

    .end local v16    # "evsChannelSend":I
    .local v14, "evsChannelSend":I
    invoke-static {v0, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsChannelSend(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1102
    move/from16 v15, v17

    .end local v17    # "evsChannelRecv":I
    .local v15, "evsChannelRecv":I
    invoke-static {v0, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsChannelRecv(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1103
    move/from16 v2, v18

    .end local v18    # "evsChannelAwareReceive":I
    .local v2, "evsChannelAwareReceive":I
    .restart local v32    # "evsModeSwitch":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsChannelAwareReceive(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1104
    move/from16 v2, v19

    .end local v19    # "evsCodecModeRequest":I
    .local v2, "evsCodecModeRequest":I
    .restart local v18    # "evsChannelAwareReceive":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsCodecModeRequest(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1105
    move/from16 v2, v20

    .end local v20    # "evsBitRateSend":I
    .local v2, "evsBitRateSend":I
    .restart local v19    # "evsCodecModeRequest":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsBitRateSend(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1106
    move/from16 v2, v21

    .end local v21    # "evsBitRateReceive":I
    .local v2, "evsBitRateReceive":I
    .restart local v20    # "evsBitRateSend":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsBitRateReceive(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1107
    move/from16 v2, v22

    .end local v22    # "evsBandwidthSend":I
    .local v2, "evsBandwidthSend":I
    .restart local v21    # "evsBitRateReceive":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsBandwidthSend(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1108
    move/from16 v2, v23

    .end local v23    # "evsBandwidthReceive":I
    .local v2, "evsBandwidthReceive":I
    .restart local v22    # "evsBandwidthSend":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsBandwidthReceive(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1109
    nop

    .end local v2    # "evsBandwidthReceive":I
    .restart local v23    # "evsBandwidthReceive":I
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsPayload:I

    move/from16 v16, v3

    .end local v3    # "amrMode":I
    .local v16, "amrMode":I
    int-to-long v2, v2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1110
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evs2ndPayload:I

    int-to-long v2, v2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvs2ndPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1111
    move/from16 v2, v24

    .end local v24    # "evsDefaultBandwidth":I
    .local v2, "evsDefaultBandwidth":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsDefaultBandwidth(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1112
    move/from16 v3, v25

    .end local v25    # "evsDefaultBitrate":I
    .local v3, "evsDefaultBitrate":I
    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsDefaultBitrate(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1113
    nop

    .end local v2    # "evsDefaultBandwidth":I
    .restart local v24    # "evsDefaultBandwidth":I
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->enableRtcpOnActiveCall:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEnableRtcpOnActiveCall(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1114
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->enableAvSync:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEnableAvSync(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1115
    move/from16 v2, v26

    .end local v26    # "displayFormatHevc":I
    .local v2, "displayFormatHevc":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addDisplayFormatHevc(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1116
    nop

    .end local v2    # "displayFormatHevc":I
    .restart local v26    # "displayFormatHevc":I
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->h264720pPayloadType:I

    .end local v3    # "evsDefaultBitrate":I
    .restart local v25    # "evsDefaultBitrate":I
    int-to-long v2, v2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addH264720pPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1117
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->h264720pLPayloadType:I

    int-to-long v2, v2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addH264720plPayload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1118
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->ignoreRtcpTimeoutOnHoldCall:Z

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addIgnoreRtcpTimeoutOnHoldCall(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1119
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->evsPayloadExt:I

    int-to-long v2, v2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsPayloadExt(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1120
    move/from16 v2, v27

    .end local v27    # "evsBitRateSendExt":I
    .local v2, "evsBitRateSendExt":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsBitRateSendExt(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1121
    move/from16 v3, v28

    .end local v28    # "evsBitRateReceiveExt":I
    .local v3, "evsBitRateReceiveExt":I
    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsBitRateReceiveExt(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1122
    move/from16 v2, v29

    .end local v29    # "evsBandwidthSendExt":I
    .local v2, "evsBandwidthSendExt":I
    .restart local v27    # "evsBitRateSendExt":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsBandwidthSendExt(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1123
    move/from16 v2, v30

    .end local v30    # "evsBandwidthReceiveExt":I
    .local v2, "evsBandwidthReceiveExt":I
    .restart local v29    # "evsBandwidthSendExt":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsBandwidthReceiveExt(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1124
    move/from16 v2, v33

    .end local v33    # "evsLimitedCodec":I
    .local v2, "evsLimitedCodec":I
    .restart local v30    # "evsBandwidthReceiveExt":I
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addEvsLimitedCodec(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1125
    nop

    .end local v2    # "evsLimitedCodec":I
    .restart local v33    # "evsLimitedCodec":I
    iget v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;->h265Hd720PayloadType:I

    move-object/from16 v17, v1

    .end local v1    # "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    .local v17, "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    int-to-long v1, v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->addH265Hd720Payload(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1127
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->endMediaConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    return v1
.end method

.method private addUaCreationReq(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;)I
    .locals 42
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "ua"    # Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    .line 756
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->addMediaParameters(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;)I

    move-result v3

    .line 758
    .local v3, "mediaOffest":I
    iget-object v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->iface:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 759
    .local v4, "interface_nw":I
    iget-object v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->pdn:Ljava/lang/String;

    invoke-virtual {v1, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 760
    .local v5, "pdn":I
    iget-object v6, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->impi:Ljava/lang/String;

    invoke-virtual {v1, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v6

    .line 761
    .local v6, "impi":I
    iget-object v7, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->impu:Ljava/lang/String;

    invoke-virtual {v1, v7}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v7

    .line 762
    .local v7, "impu":I
    iget-object v8, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->domain:Ljava/lang/String;

    invoke-virtual {v1, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 763
    .local v8, "domain":I
    iget-object v9, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->transtype:Ljava/lang/String;

    invoke-virtual {v1, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 764
    .local v9, "transtype":I
    const-string v10, ""

    invoke-virtual {v1, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 765
    .local v11, "encr_alg":I
    invoke-virtual {v1, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 766
    .local v10, "auth_alg":I
    iget-object v12, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->registeralgo:Ljava/lang/String;

    invoke-virtual {v1, v12}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 767
    .local v12, "registeralgo":I
    iget-object v13, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->impu:Ljava/lang/String;

    invoke-virtual {v1, v13}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 768
    .local v13, "prefid":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getRemoteuritype()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v14

    invoke-virtual {v14}, Lcom/sec/ims/util/ImsUri$UriType;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 769
    .local v14, "uritype":I
    iget-object v15, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->userAgent:Ljava/lang/String;

    invoke-virtual {v1, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 770
    .local v15, "userAgent":I
    move/from16 v16, v3

    .end local v3    # "mediaOffest":I
    .local v16, "mediaOffest":I
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->instanceId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 771
    .local v3, "instanceId":I
    move/from16 v17, v3

    .end local v3    # "instanceId":I
    .local v17, "instanceId":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getCurPani()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 772
    .local v3, "curpani":I
    move/from16 v18, v3

    .end local v3    # "curpani":I
    .local v18, "curpani":I
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->msrpTransType:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 773
    .local v3, "msrpTransType":I
    move/from16 v19, v3

    .end local v3    # "msrpTransType":I
    .local v19, "msrpTransType":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getRcsProfile()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 774
    .local v3, "rcsprofile":I
    move/from16 v20, v3

    .end local v3    # "rcsprofile":I
    .local v20, "rcsprofile":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getPrivacyHeaderRestricted()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 775
    .local v3, "privacyHederRestricted":I
    move/from16 v21, v3

    .end local v3    # "privacyHederRestricted":I
    .local v21, "privacyHederRestricted":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getLastPaniHeader()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 776
    .local v3, "lastPaniHeader":I
    move/from16 v22, v3

    .end local v3    # "lastPaniHeader":I
    .local v22, "lastPaniHeader":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSelectTransportAfterTcpReset()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 778
    .local v3, "selectTransportAfterTcpReset":I
    const/16 v23, -0x1

    .line 779
    .local v23, "hostname":I
    move/from16 v24, v3

    .end local v3    # "selectTransportAfterTcpReset":I
    .local v24, "selectTransportAfterTcpReset":I
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->hostname:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 780
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->hostname:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v23

    move/from16 v3, v23

    goto :goto_0

    .line 779
    :cond_0
    move/from16 v3, v23

    .line 783
    .end local v23    # "hostname":I
    .local v3, "hostname":I
    :goto_0
    const/16 v23, -0x1

    .line 784
    .local v23, "sessionRefresher":I
    move/from16 v25, v3

    .end local v3    # "hostname":I
    .local v25, "hostname":I
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->sessionRefresher:Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 785
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->sessionRefresher:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v23

    move/from16 v3, v23

    goto :goto_1

    .line 784
    :cond_1
    move/from16 v3, v23

    .line 788
    .end local v23    # "sessionRefresher":I
    .local v3, "sessionRefresher":I
    :goto_1
    const/16 v23, -0x1

    .line 789
    .local v23, "authalg":I
    const/16 v26, -0x1

    .line 790
    .local v26, "encralg":I
    move/from16 v27, v3

    .end local v3    # "sessionRefresher":I
    .local v27, "sessionRefresher":I
    iget-boolean v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isipsec:Z

    if-eqz v3, :cond_2

    .line 791
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->authalg:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v23

    .line 792
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->encralg:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v26

    move/from16 v3, v23

    move/from16 v28, v26

    goto :goto_2

    .line 790
    :cond_2
    move/from16 v3, v23

    move/from16 v28, v26

    .line 795
    .end local v23    # "authalg":I
    .end local v26    # "encralg":I
    .local v3, "authalg":I
    .local v28, "encralg":I
    :goto_2
    const/16 v23, -0x1

    .line 796
    .local v23, "password":I
    move/from16 v26, v3

    .end local v3    # "authalg":I
    .local v26, "authalg":I
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->password:Ljava/lang/String;

    if-eqz v3, :cond_3

    .line 797
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->password:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v23

    move/from16 v3, v23

    goto :goto_3

    .line 796
    :cond_3
    move/from16 v3, v23

    .line 800
    .end local v23    # "password":I
    .local v3, "password":I
    :goto_3
    const/16 v23, -0x1

    .line 801
    .local v23, "displayName":I
    move/from16 v29, v3

    .end local v3    # "password":I
    .local v29, "password":I
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->displayName:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 802
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->displayName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v23

    move/from16 v3, v23

    goto :goto_4

    .line 801
    :cond_4
    move/from16 v3, v23

    .line 805
    .end local v23    # "displayName":I
    .local v3, "displayName":I
    :goto_4
    const/16 v23, -0x1

    .line 806
    .local v23, "uuid":I
    move/from16 v30, v3

    .end local v3    # "displayName":I
    .local v30, "displayName":I
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->uuid:Ljava/lang/String;

    if-eqz v3, :cond_5

    .line 807
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->uuid:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v23

    move/from16 v3, v23

    goto :goto_5

    .line 806
    :cond_5
    move/from16 v3, v23

    .line 810
    .end local v23    # "uuid":I
    .local v3, "uuid":I
    :goto_5
    const/16 v23, -0x1

    .line 811
    .local v23, "contactDisplayName":I
    move/from16 v31, v3

    .end local v3    # "uuid":I
    .local v31, "uuid":I
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->contactDisplayName:Ljava/lang/String;

    if-eqz v3, :cond_6

    .line 812
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->contactDisplayName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v23

    move/from16 v3, v23

    goto :goto_6

    .line 811
    :cond_6
    move/from16 v3, v23

    .line 815
    .end local v23    # "contactDisplayName":I
    .local v3, "contactDisplayName":I
    :goto_6
    const/16 v23, -0x1

    .line 816
    .local v23, "realm":I
    move/from16 v32, v3

    .end local v3    # "contactDisplayName":I
    .local v32, "contactDisplayName":I
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->realm:Ljava/lang/String;

    if-eqz v3, :cond_7

    .line 817
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->realm:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v23

    move/from16 v3, v23

    goto :goto_7

    .line 816
    :cond_7
    move/from16 v3, v23

    .line 820
    .end local v23    # "realm":I
    .local v3, "realm":I
    :goto_7
    const/16 v23, -0x1

    .line 821
    .local v23, "imMsgTech":I
    move/from16 v33, v3

    .end local v3    # "realm":I
    .local v33, "realm":I
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->imMsgTech:Ljava/lang/String;

    if-eqz v3, :cond_8

    .line 822
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->imMsgTech:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v23

    move/from16 v3, v23

    goto :goto_8

    .line 821
    :cond_8
    move/from16 v3, v23

    .line 825
    .end local v23    # "imMsgTech":I
    .local v3, "imMsgTech":I
    :goto_8
    const/16 v23, -0x1

    .line 826
    .local v23, "serviceListOffSet":I
    move/from16 v34, v3

    .end local v3    # "imMsgTech":I
    .local v34, "imMsgTech":I
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->serviceList:Ljava/util/Set;

    if-eqz v3, :cond_9

    .line 827
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->serviceList:Ljava/util/Set;

    move/from16 v35, v15

    .end local v15    # "userAgent":I
    .local v35, "userAgent":I
    iget-object v15, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->serviceList:Ljava/util/Set;

    invoke-interface {v15}, Ljava/util/Set;->size()I

    move-result v15

    invoke-direct {v0, v1, v3, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getStringOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I

    move-result-object v3

    .line 828
    .local v3, "serviceList":[I
    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->createServiceListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v23

    move/from16 v3, v23

    goto :goto_9

    .line 826
    .end local v3    # "serviceList":[I
    .end local v35    # "userAgent":I
    .restart local v15    # "userAgent":I
    :cond_9
    move/from16 v35, v15

    .end local v15    # "userAgent":I
    .restart local v35    # "userAgent":I
    move/from16 v3, v23

    .line 831
    .end local v23    # "serviceListOffSet":I
    .local v3, "serviceListOffSet":I
    :goto_9
    const/4 v15, -0x1

    .line 832
    .local v15, "featureTagList":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getOwnCapabilities()Lcom/sec/ims/options/Capabilities;

    move-result-object v23

    if-eqz v23, :cond_b

    .line 833
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getOwnCapabilities()Lcom/sec/ims/options/Capabilities;

    move-result-object v23

    move/from16 v36, v14

    move/from16 v37, v15

    .end local v14    # "uritype":I
    .end local v15    # "featureTagList":I
    .local v36, "uritype":I
    .local v37, "featureTagList":I
    invoke-virtual/range {v23 .. v23}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v14

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateFeatureTag(J)Ljava/util/List;

    move-result-object v14

    .line 834
    .local v14, "featureList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v15

    new-array v15, v15, [I

    .line 835
    .local v15, "featuretags":[I
    const/16 v23, 0x0

    .line 836
    .local v23, "i":I
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v38

    :goto_a
    invoke-interface/range {v38 .. v38}, Ljava/util/Iterator;->hasNext()Z

    move-result v39

    if-eqz v39, :cond_a

    invoke-interface/range {v38 .. v38}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v39

    check-cast v39, Ljava/lang/Integer;

    .line 837
    .local v39, "featureTag":Ljava/lang/Integer;
    add-int/lit8 v40, v23, 0x1

    .end local v23    # "i":I
    .local v40, "i":I
    invoke-virtual/range {v39 .. v39}, Ljava/lang/Integer;->intValue()I

    move-result v41

    aput v41, v15, v23

    .line 838
    .end local v39    # "featureTag":Ljava/lang/Integer;
    move/from16 v23, v40

    goto :goto_a

    .line 839
    .end local v40    # "i":I
    .restart local v23    # "i":I
    :cond_a
    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->createFeatureTagListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v37

    move/from16 v14, v37

    goto :goto_b

    .line 832
    .end local v23    # "i":I
    .end local v36    # "uritype":I
    .end local v37    # "featureTagList":I
    .local v14, "uritype":I
    .local v15, "featureTagList":I
    :cond_b
    move/from16 v36, v14

    move/from16 v37, v15

    .end local v14    # "uritype":I
    .end local v15    # "featureTagList":I
    .restart local v36    # "uritype":I
    .restart local v37    # "featureTagList":I
    move/from16 v14, v37

    .line 842
    .end local v37    # "featureTagList":I
    .local v14, "featureTagList":I
    :goto_b
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->startRequestUACreation(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 843
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getProfileId()I

    move-result v15

    move/from16 v23, v14

    .end local v14    # "featureTagList":I
    .local v23, "featureTagList":I
    int-to-long v14, v15

    invoke-static {v1, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addProfileId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 844
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addInterfaceNw(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 845
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getNetId()J

    move-result-wide v14

    invoke-static {v1, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addNetId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 846
    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addPdn(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 847
    invoke-static {v1, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addImpi(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 848
    invoke-static {v1, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addImpu(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 849
    invoke-static {v1, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addDomain(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 850
    iget-boolean v14, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->issipoutbound:Z

    invoke-static {v1, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSipOutbound(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 851
    iget v14, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->qparam:I

    int-to-long v14, v14

    invoke-static {v1, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addQParam(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 852
    invoke-static {v1, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTransType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 853
    iget-boolean v14, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isEmergencyProfile:Z

    invoke-static {v1, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsEmergencySupport(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 854
    iget-boolean v14, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isipsec:Z

    invoke-static {v1, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsIpsec(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 855
    invoke-static {v1, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addEncrAlg(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 856
    invoke-static {v1, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addAuthAlg(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 857
    invoke-static {v1, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRegisterAlgo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 858
    invoke-static {v1, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addPrefId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 859
    move/from16 v14, v36

    .end local v36    # "uritype":I
    .local v14, "uritype":I
    invoke-static {v1, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRemoteUriType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 860
    iget-boolean v15, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isPrecondEnabled:Z

    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsPrecondEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 861
    iget-boolean v15, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isPrecondInitialSendrecv:Z

    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsPrecondInitialSendrecv(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 862
    iget-boolean v15, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mIsWifiPreConditionEnabled:Z

    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addWifiPreConditionEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 863
    iget-boolean v15, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mUseCompactHeader:Z

    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSipCompactHeader(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 864
    iget v15, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->sessionExpires:I

    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSessionExpires(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 865
    iget v15, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->minSe:I

    move/from16 v36, v4

    move/from16 v37, v5

    .end local v4    # "interface_nw":I
    .end local v5    # "pdn":I
    .local v36, "interface_nw":I
    .local v37, "pdn":I
    int-to-long v4, v15

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMinse(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 866
    move/from16 v4, v35

    .end local v35    # "userAgent":I
    .local v4, "userAgent":I
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUserAgent(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 867
    move/from16 v5, v17

    .end local v17    # "instanceId":I
    .local v5, "instanceId":I
    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addInstanceId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 868
    iget-boolean v15, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isSoftphoneEnabled:Z

    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSoftphoneEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 869
    iget-boolean v15, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isCdmalessEnabled:Z

    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsCdmalessEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 870
    iget v15, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->ringbackTimer:I

    .end local v4    # "userAgent":I
    .end local v5    # "instanceId":I
    .restart local v17    # "instanceId":I
    .restart local v35    # "userAgent":I
    int-to-long v4, v15

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRingbackTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 871
    iget v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->ringingTimer:I

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRingingTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 872
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimer1()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimer1(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 873
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimer2()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimer2(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 874
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimer4()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimer4(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 875
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerA()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerA(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 876
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerD()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerD(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 877
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerB()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerB(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 878
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerC()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerC(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 879
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerE()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerE(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 880
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerF()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerF(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 881
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerG()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerG(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 882
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerH()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerH(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 883
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerI()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerI(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 884
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerJ()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerJ(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 885
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerK()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerK(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 886
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTimerTS()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerTs(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 887
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getMssSize()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMssSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 888
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSipMobility()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSipMobility(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 889
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getIsEnableGruu()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsEnableGruu(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 890
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getIsEnableSessionId()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsEnableSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 891
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getAudioEngineType()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addAudioEngineType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 892
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTextMode()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTextMode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 893
    move/from16 v4, v18

    .end local v18    # "curpani":I
    .local v4, "curpani":I
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addCurPani(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 894
    iget-boolean v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isVceConfigEnabled:Z

    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsVceConfigEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 895
    iget-boolean v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isGcfConfigEnabled:Z

    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsGcfConfigEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 896
    iget-boolean v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isNsdsServiceEnabled:Z

    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsNsdsServiceEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 897
    iget-boolean v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isMsrpBearerUsed:Z

    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsMsrpBearerUsed(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 898
    iget v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->subscriberTimer:I

    .end local v4    # "curpani":I
    .restart local v18    # "curpani":I
    int-to-long v4, v5

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSubscriberTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 899
    iget-boolean v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isSubscribeReg:Z

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSubscribeReg(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 900
    iget-boolean v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->useKeepAlive:Z

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUseKeepAlive(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 901
    iget v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->selfPort:I

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSelfPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 902
    iget v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->scmVersion:I

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addScmVersion(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 903
    move/from16 v4, v19

    .end local v19    # "msrpTransType":I
    .local v4, "msrpTransType":I
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMsrpTransType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 904
    iget-boolean v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isFullCodecOfferRequired:Z

    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsFullCodecOfferRequired(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 905
    iget-boolean v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isRcsTelephonyFeatureTagRequired:Z

    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsRcsTelephonyFeatureTagRequired(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 906
    iget-boolean v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isXqEnabled:Z

    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsXqEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 907
    move/from16 v5, v20

    .end local v20    # "rcsprofile":I
    .local v5, "rcsprofile":I
    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRcsProfile(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 908
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getIsTransportNeeded()Z

    move-result v15

    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addNeedTransportInContact(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 909
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getRat()I

    move-result v15

    .end local v4    # "msrpTransType":I
    .end local v5    # "rcsprofile":I
    .restart local v19    # "msrpTransType":I
    .restart local v20    # "rcsprofile":I
    int-to-long v4, v15

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRat(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 910
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getDbrTimer()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addDbrTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 911
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getIsTcpGracefulShutdownEnabled()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsTcpGracefulShutdownEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 912
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTcpRstUacErrorcode()I

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTcpRstUacErrorcode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 913
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTcpRstUasErrorcode()I

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTcpRstUasErrorcode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 914
    move/from16 v4, v21

    .end local v21    # "privacyHederRestricted":I
    .local v4, "privacyHederRestricted":I
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addPrivacyHeaderRestricted(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 915
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getUsePemHeader()Z

    move-result v5

    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUsePemHeader(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 916
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getPhoneId()I

    move-result v5

    .end local v4    # "privacyHederRestricted":I
    .restart local v21    # "privacyHederRestricted":I
    int-to-long v4, v5

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 917
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSupportEct()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportEct(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 918
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getEarlyMediaRtpTimeoutTimer()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addEarlyMediaRtpTimeoutTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 919
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getAddHistinfo()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addAddHistinfo(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 920
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSupportedGeolocationPhase()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportedGeolocationPhase(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 921
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getUseProvisionalResponse100rel()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUseProvisionalResponse100rel(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 922
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getUse183OnProgressIncoming()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUse183OnProgressIncoming(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 923
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getUseQ850causeOn480()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUseQ850causeOn480(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 924
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSupport183ForIr92v9Precondition()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupport183ForIr92v9Precondition(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 925
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSupportLtePreferred()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportLtePreferred(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 926
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSupportUpgradePrecondition()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportUpgradePrecondition(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 927
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSupportReplaceMerge()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportReplaceMerge(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 928
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isServerHeaderEnabled()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsServerHeaderEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 929
    iget-boolean v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportAccessType:Z

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportAccessType(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 930
    move/from16 v4, v22

    .end local v22    # "lastPaniHeader":I
    .local v4, "lastPaniHeader":I
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addLastPaniHeader(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 931
    move/from16 v5, v24

    .end local v24    # "selectTransportAfterTcpReset":I
    .local v5, "selectTransportAfterTcpReset":I
    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSelectTransportAfterTcpReset(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 932
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSrvccVersion()I

    move-result v15

    .end local v4    # "lastPaniHeader":I
    .end local v5    # "selectTransportAfterTcpReset":I
    .restart local v22    # "lastPaniHeader":I
    .restart local v24    # "selectTransportAfterTcpReset":I
    int-to-long v4, v15

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSrvccVersion(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 933
    iget-boolean v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportSubscribeDialogEvent:Z

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportSubscribeDialogEvent(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 934
    iget-boolean v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isSimMobility:Z

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSimMobility(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 935
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getMdecType()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMdecType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 936
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getRetryInviteOnTcpReset()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRetryInviteOnTcpReset(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 937
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getEnableVerstat()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addEnableVerstat(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 938
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getRegRetryBaseTime()I

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRegRetryBaseTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 939
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getRegRetryMaxTime()I

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRegRetryMaxTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 940
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSupportDualRcs()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportDualRcs(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 941
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getIsSameOperatorOnTls()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSameOperatorOnTls(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 942
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getIsPttSupported()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsPttSupported(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 943
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getTryReregisterFromKeepalive()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTryReregisterFromKeepalive(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 944
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSslType()I

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSslType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 945
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getSupport199ProvisionalResponse()Z

    move-result v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupport199ProvisionalResponse(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 947
    const/4 v4, -0x1

    move/from16 v5, v25

    .end local v25    # "hostname":I
    .local v5, "hostname":I
    if-eq v5, v4, :cond_c

    .line 948
    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addHostname(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 951
    :cond_c
    move/from16 v15, v27

    .end local v27    # "sessionRefresher":I
    .local v15, "sessionRefresher":I
    if-eq v15, v4, :cond_d

    .line 952
    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSessionRefresher(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 955
    :cond_d
    iget-boolean v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isipsec:Z

    if-eqz v4, :cond_f

    .line 956
    iget-boolean v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isipsec:Z

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsIpsec(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 957
    move/from16 v4, v26

    move/from16 v26, v5

    const/4 v5, -0x1

    .end local v5    # "hostname":I
    .local v4, "authalg":I
    .local v26, "hostname":I
    if-eq v4, v5, :cond_e

    .line 958
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addAuthAlg(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 961
    :cond_e
    move/from16 v27, v4

    move/from16 v4, v28

    .end local v28    # "encralg":I
    .local v4, "encralg":I
    .local v27, "authalg":I
    if-eq v4, v5, :cond_10

    .line 962
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addEncrAlg(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_c

    .line 955
    .end local v4    # "encralg":I
    .end local v27    # "authalg":I
    .restart local v5    # "hostname":I
    .local v26, "authalg":I
    .restart local v28    # "encralg":I
    :cond_f
    move/from16 v27, v26

    move/from16 v4, v28

    move/from16 v26, v5

    const/4 v5, -0x1

    .line 966
    .end local v5    # "hostname":I
    .end local v28    # "encralg":I
    .restart local v4    # "encralg":I
    .local v26, "hostname":I
    .restart local v27    # "authalg":I
    :cond_10
    :goto_c
    move/from16 v28, v4

    move/from16 v4, v29

    .end local v29    # "password":I
    .local v4, "password":I
    .restart local v28    # "encralg":I
    if-eq v4, v5, :cond_11

    .line 967
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addPassword(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 970
    :cond_11
    iget-object v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mno:Lcom/sec/internal/ims/util/Mno;

    if-eqz v5, :cond_13

    .line 971
    iget-object v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mno:Lcom/sec/internal/ims/util/Mno;

    invoke-direct {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMno(Lcom/sec/internal/ims/util/Mno;)I

    move-result v5

    .line 972
    .local v5, "mno":I
    if-eqz v5, :cond_12

    .line 973
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v29, v4

    .end local v4    # "password":I
    .restart local v29    # "password":I
    const-string/jumbo v4, "translateMno: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "StackIF"

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 974
    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMno(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_d

    .line 972
    .end local v29    # "password":I
    .restart local v4    # "password":I
    :cond_12
    move/from16 v29, v4

    .end local v4    # "password":I
    .restart local v29    # "password":I
    goto :goto_d

    .line 970
    .end local v5    # "mno":I
    .end local v29    # "password":I
    .restart local v4    # "password":I
    :cond_13
    move/from16 v29, v4

    .line 978
    .end local v4    # "password":I
    .restart local v29    # "password":I
    :goto_d
    move/from16 v2, v30

    const/4 v4, -0x1

    .end local v30    # "displayName":I
    .local v2, "displayName":I
    if-eq v2, v4, :cond_14

    .line 979
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addDisplayName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 982
    :cond_14
    move/from16 v5, v31

    .end local v31    # "uuid":I
    .local v5, "uuid":I
    if-eq v5, v4, :cond_15

    .line 983
    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUuid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 986
    :cond_15
    move/from16 v30, v2

    move/from16 v2, v32

    .end local v32    # "contactDisplayName":I
    .local v2, "contactDisplayName":I
    .restart local v30    # "displayName":I
    if-eq v2, v4, :cond_16

    .line 987
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addContactDisplayName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 990
    :cond_16
    move/from16 v32, v2

    move/from16 v2, v33

    .end local v33    # "realm":I
    .local v2, "realm":I
    .restart local v32    # "contactDisplayName":I
    if-eq v2, v4, :cond_17

    .line 991
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRealm(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 994
    :cond_17
    move/from16 v33, v2

    move/from16 v2, v34

    .end local v34    # "imMsgTech":I
    .local v2, "imMsgTech":I
    .restart local v33    # "realm":I
    if-eq v2, v4, :cond_18

    .line 995
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addImMsgTech(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 998
    :cond_18
    if-eq v3, v4, :cond_19

    .line 999
    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addServiceList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1002
    :cond_19
    move/from16 v34, v2

    move/from16 v2, v23

    .end local v23    # "featureTagList":I
    .local v2, "featureTagList":I
    .restart local v34    # "imMsgTech":I
    if-eq v2, v4, :cond_1a

    .line 1003
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addFeatureTagList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1006
    :cond_1a
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateConfigDualIms(Ljava/lang/String;)I

    move-result v4

    move/from16 v25, v2

    move/from16 v23, v3

    .end local v2    # "featureTagList":I
    .end local v3    # "serviceListOffSet":I
    .local v23, "serviceListOffSet":I
    .local v25, "featureTagList":I
    int-to-long v2, v4

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addConfigDualIms(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1007
    move/from16 v2, v16

    .end local v16    # "mediaOffest":I
    .local v2, "mediaOffest":I
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMediaConfig(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1008
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->endRequestUACreation(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    return v3
.end method

.method private akaAuthInfoReq(Lcom/google/flatbuffers/FlatBufferBuilder;JILjava/lang/String;)I
    .locals 3
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "handle"    # J
    .param p4, "recvMng"    # I
    .param p5, "resp"    # Ljava/lang/String;

    .line 699
    invoke-virtual {p1, p5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 701
    .local v0, "akaRespOffset":I
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateAkaResp;->startRequestUpdateAkaResp(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 702
    invoke-static {p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateAkaResp;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 703
    int-to-long v1, p4

    invoke-static {p1, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateAkaResp;->addRecvMng(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 704
    invoke-static {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateAkaResp;->addAkaResp(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 705
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateAkaResp;->endRequestUpdateAkaResp(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    return v1
.end method

.method public static checkLogEnable()Z
    .locals 1

    .line 5715
    sget-boolean v0, Lcom/sec/ims/extensions/Extensions$Build;->IS_DEBUGGABLE:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isOtpAuthorized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private createDeviceTuplesOffset(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/ims/presence/DeviceTuple;)I
    .locals 10
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "deviceTuple"    # Lcom/sec/ims/presence/DeviceTuple;

    .line 1793
    const-string v0, "StackIF"

    const-string v1, "createDevicetupleoffset enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1794
    const/4 v0, -0x1

    .line 1795
    .local v0, "deviceCapsOffset":I
    const/4 v1, -0x1

    .line 1796
    .local v1, "descriptionsOffset":I
    const/4 v2, -0x1

    .line 1797
    .local v2, "notesOffset":I
    const/4 v3, -0x1

    .line 1798
    .local v3, "deviceTuplesOffset":I
    const/4 v4, 0x0

    .line 1800
    .local v4, "index":I
    iget-object v5, p2, Lcom/sec/ims/presence/DeviceTuple;->mDeviceCapabilities:Ljava/util/List;

    if-eqz v5, :cond_1

    .line 1801
    iget-object v5, p2, Lcom/sec/ims/presence/DeviceTuple;->mDeviceCapabilities:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [I

    .line 1803
    .local v5, "deviceCapsOffsets":[I
    iget-object v6, p2, Lcom/sec/ims/presence/DeviceTuple;->mDeviceCapabilities:Ljava/util/List;

    .line 1804
    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getDeviceCapabilityElements(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    .line 1803
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 1805
    .local v7, "cap":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    add-int/lit8 v8, v4, 0x1

    .end local v4    # "index":I
    .local v8, "index":I
    invoke-direct {p0, p1, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getElementBuilderDfs(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)I

    move-result v9

    aput v9, v5, v4

    .line 1806
    .end local v7    # "cap":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    move v4, v8

    goto :goto_0

    .line 1807
    .end local v8    # "index":I
    .restart local v4    # "index":I
    :cond_0
    nop

    .line 1809
    invoke-static {p1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/DeviceTuple;->createDeviceCapabilitiesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v0

    .line 1814
    .end local v5    # "deviceCapsOffsets":[I
    :cond_1
    iget-object v5, p2, Lcom/sec/ims/presence/DeviceTuple;->mDescriptions:Ljava/util/List;

    if-eqz v5, :cond_3

    .line 1815
    const/4 v4, 0x0

    .line 1816
    iget-object v5, p2, Lcom/sec/ims/presence/DeviceTuple;->mDescriptions:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [I

    .line 1817
    .local v5, "descriptions":[I
    iget-object v6, p2, Lcom/sec/ims/presence/DeviceTuple;->mDescriptions:Ljava/util/List;

    .line 1818
    const-string v7, "description"

    invoke-static {v7, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getTextElements(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    .line 1817
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 1820
    .local v7, "descr":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    add-int/lit8 v8, v4, 0x1

    .end local v4    # "index":I
    .restart local v8    # "index":I
    invoke-direct {p0, p1, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getElementBuilderDfs(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)I

    move-result v9

    aput v9, v5, v4

    .line 1821
    .end local v7    # "descr":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    move v4, v8

    goto :goto_1

    .line 1822
    .end local v8    # "index":I
    .restart local v4    # "index":I
    :cond_2
    nop

    .line 1824
    invoke-static {p1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/DeviceTuple;->createDescriptionsVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v1

    .line 1827
    .end local v5    # "descriptions":[I
    :cond_3
    iget-object v5, p2, Lcom/sec/ims/presence/DeviceTuple;->mNotes:Ljava/util/List;

    if-eqz v5, :cond_5

    .line 1828
    const/4 v4, 0x0

    .line 1829
    iget-object v5, p2, Lcom/sec/ims/presence/DeviceTuple;->mNotes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [I

    .line 1830
    .local v5, "notes":[I
    iget-object v6, p2, Lcom/sec/ims/presence/DeviceTuple;->mNotes:Ljava/util/List;

    .line 1831
    const-string v7, "note"

    invoke-static {v7, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getTextElements(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    .line 1830
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 1832
    .local v7, "note":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    add-int/lit8 v8, v4, 0x1

    .end local v4    # "index":I
    .restart local v8    # "index":I
    invoke-direct {p0, p1, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getElementBuilderDfs(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)I

    move-result v9

    aput v9, v5, v4

    .line 1833
    .end local v7    # "note":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    move v4, v8

    goto :goto_2

    .line 1834
    .end local v8    # "index":I
    .restart local v4    # "index":I
    :cond_4
    nop

    .line 1836
    invoke-static {p1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/DeviceTuple;->createNotesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v2

    .line 1840
    .end local v5    # "notes":[I
    :cond_5
    const/4 v5, -0x1

    .line 1841
    .local v5, "DeviceIdOffset":I
    iget-object v6, p2, Lcom/sec/ims/presence/DeviceTuple;->mDeviceId:Ljava/lang/String;

    if-eqz v6, :cond_6

    .line 1842
    iget-object v6, p2, Lcom/sec/ims/presence/DeviceTuple;->mDeviceId:Ljava/lang/String;

    invoke-virtual {p1, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 1845
    :cond_6
    const/4 v6, -0x1

    .line 1846
    .local v6, "TimestampOffset":I
    iget-object v7, p2, Lcom/sec/ims/presence/DeviceTuple;->mTimestamp:Ljava/lang/String;

    if-eqz v7, :cond_7

    .line 1847
    iget-object v7, p2, Lcom/sec/ims/presence/DeviceTuple;->mTimestamp:Ljava/lang/String;

    invoke-virtual {p1, v7}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v6

    .line 1850
    :cond_7
    nop

    .line 1851
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/DeviceTuple;->startDeviceTuple(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1853
    const/4 v7, -0x1

    if-eq v5, v7, :cond_8

    .line 1854
    nop

    .line 1855
    invoke-static {p1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/DeviceTuple;->addDeviceId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1858
    :cond_8
    if-eq v0, v7, :cond_9

    .line 1859
    nop

    .line 1860
    invoke-static {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/DeviceTuple;->addDeviceCapabilities(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1863
    :cond_9
    if-eq v1, v7, :cond_a

    .line 1864
    nop

    .line 1865
    invoke-static {p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/DeviceTuple;->addDescriptions(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1868
    :cond_a
    if-eq v2, v7, :cond_b

    .line 1869
    nop

    .line 1870
    invoke-static {p1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/DeviceTuple;->addNotes(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1873
    :cond_b
    if-eq v6, v7, :cond_c

    .line 1874
    nop

    .line 1875
    invoke-static {p1, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/DeviceTuple;->addTimestamp(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1878
    :cond_c
    nop

    .line 1880
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/DeviceTuple;->endDeviceTuple(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 1882
    return v3
.end method

.method private createPersonTuplesOffset(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/ims/presence/PersonTuple;)I
    .locals 9
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "personTuple"    # Lcom/sec/ims/presence/PersonTuple;

    .line 2006
    const-string v0, "StackIF"

    const-string v1, "createPersonTupleOffset enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2007
    const/4 v0, -0x1

    .line 2008
    .local v0, "personTuplesOffset":I
    const/4 v1, 0x0

    .line 2010
    .local v1, "index":I
    iget-object v2, p2, Lcom/sec/ims/presence/PersonTuple;->mNotes:Ljava/util/List;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p2, Lcom/sec/ims/presence/PersonTuple;->mNotes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    .line 2011
    .local v2, "notesLength":I
    :goto_0
    const/4 v3, -0x1

    .line 2012
    .local v3, "notesOffset":I
    if-lez v2, :cond_2

    .line 2013
    new-array v4, v2, [I

    .line 2014
    .local v4, "noteOffset":[I
    iget-object v5, p2, Lcom/sec/ims/presence/PersonTuple;->mNotes:Ljava/util/List;

    .line 2015
    const-string v6, "note"

    invoke-static {v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getTextElements(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    .line 2014
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 2016
    .local v6, "note":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    add-int/lit8 v7, v1, 0x1

    .end local v1    # "index":I
    .local v7, "index":I
    invoke-direct {p0, p1, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getElementBuilderDfs(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)I

    move-result v8

    aput v8, v4, v1

    .line 2017
    .end local v6    # "note":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    move v1, v7

    goto :goto_1

    .line 2018
    .end local v7    # "index":I
    .restart local v1    # "index":I
    :cond_1
    invoke-static {p1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->createNotesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v3

    .line 2021
    .end local v4    # "noteOffset":[I
    :cond_2
    const/4 v4, -0x1

    .line 2022
    .local v4, "TimestampOffset":I
    iget-object v5, p2, Lcom/sec/ims/presence/PersonTuple;->mTimestamp:Ljava/lang/String;

    if-eqz v5, :cond_3

    .line 2023
    iget-object v5, p2, Lcom/sec/ims/presence/PersonTuple;->mTimestamp:Ljava/lang/String;

    invoke-virtual {p1, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 2026
    :cond_3
    const/4 v5, -0x1

    .line 2027
    .local v5, "StatusIconOffset":I
    iget-object v6, p2, Lcom/sec/ims/presence/PersonTuple;->mStatusIcon:Ljava/lang/String;

    if-eqz v6, :cond_4

    .line 2028
    iget-object v6, p2, Lcom/sec/ims/presence/PersonTuple;->mStatusIcon:Ljava/lang/String;

    invoke-virtual {p1, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 2031
    :cond_4
    nop

    .line 2032
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PersonTuple;->startPersonTuple(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2035
    const/4 v6, -0x1

    if-eq v4, v6, :cond_5

    .line 2036
    nop

    .line 2037
    invoke-static {p1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PersonTuple;->addTimestamp(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2041
    :cond_5
    if-eq v5, v6, :cond_6

    .line 2042
    nop

    .line 2043
    invoke-static {p1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PersonTuple;->addStatusIcon(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2047
    :cond_6
    if-eq v3, v6, :cond_7

    .line 2048
    nop

    .line 2049
    invoke-static {p1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PersonTuple;->addNotes(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2054
    :cond_7
    nop

    .line 2055
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PersonTuple;->endPersonTuple(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 2058
    return v0
.end method

.method private createServiceTuplesOffset(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/ims/presence/ServiceTuple;)I
    .locals 12
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "serviceTuple"    # Lcom/sec/ims/presence/ServiceTuple;

    .line 1887
    const-string v0, "StackIF"

    const-string v1, "createServiceTupleOffset enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1888
    const/4 v1, -0x1

    .line 1889
    .local v1, "serviceTuplesOffset":I
    const/4 v2, -0x1

    .line 1890
    .local v2, "mediaCapsOffset":I
    const/4 v3, 0x0

    .line 1913
    .local v3, "index":I
    iget-object v4, p2, Lcom/sec/ims/presence/ServiceTuple;->mediaCapabilities:Ljava/util/List;

    if-eqz v4, :cond_1

    .line 1914
    iget-wide v4, p2, Lcom/sec/ims/presence/ServiceTuple;->feature:J

    .line 1915
    invoke-static {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getMediaCapabilityElements(J)Ljava/util/List;

    move-result-object v4

    .line 1916
    .local v4, "capList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;>;"
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [I

    .line 1917
    .local v5, "mediaCapsOffsets":[I
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 1918
    .local v7, "cap":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    add-int/lit8 v8, v3, 0x1

    .end local v3    # "index":I
    .local v8, "index":I
    invoke-direct {p0, p1, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getElementBuilderDfs(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)I

    move-result v9

    aput v9, v5, v3

    .line 1919
    .end local v7    # "cap":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    move v3, v8

    goto :goto_0

    .line 1920
    .end local v8    # "index":I
    .restart local v3    # "index":I
    :cond_0
    nop

    .line 1922
    invoke-static {p1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple;->createMediaCapabilitiesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v2

    .line 1926
    .end local v4    # "capList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;>;"
    .end local v5    # "mediaCapsOffsets":[I
    :cond_1
    const/4 v4, -0x1

    .line 1927
    .local v4, "serviceIdOffset":I
    iget-object v5, p2, Lcom/sec/ims/presence/ServiceTuple;->serviceId:Ljava/lang/String;

    if-eqz v5, :cond_2

    .line 1928
    iget-object v5, p2, Lcom/sec/ims/presence/ServiceTuple;->serviceId:Ljava/lang/String;

    invoke-virtual {p1, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 1931
    :cond_2
    const/4 v5, -0x1

    .line 1932
    .local v5, "tupleIdOffset":I
    iget-object v6, p2, Lcom/sec/ims/presence/ServiceTuple;->tupleId:Ljava/lang/String;

    if-eqz v6, :cond_3

    .line 1933
    iget-object v6, p2, Lcom/sec/ims/presence/ServiceTuple;->tupleId:Ljava/lang/String;

    invoke-virtual {p1, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 1936
    :cond_3
    const/4 v6, -0x1

    .line 1937
    .local v6, "versionOffset":I
    iget-object v7, p2, Lcom/sec/ims/presence/ServiceTuple;->version:Ljava/lang/String;

    if-eqz v7, :cond_4

    .line 1938
    iget-object v7, p2, Lcom/sec/ims/presence/ServiceTuple;->version:Ljava/lang/String;

    invoke-virtual {p1, v7}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v6

    .line 1941
    :cond_4
    const/4 v7, -0x1

    .line 1942
    .local v7, "descriptionOffset":I
    iget-object v8, p2, Lcom/sec/ims/presence/ServiceTuple;->description:Ljava/lang/String;

    if-eqz v8, :cond_5

    .line 1943
    iget-object v8, p2, Lcom/sec/ims/presence/ServiceTuple;->description:Ljava/lang/String;

    invoke-virtual {p1, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v7

    .line 1946
    :cond_5
    const/4 v8, -0x1

    .line 1947
    .local v8, "basicStatusOffset":I
    const/4 v9, -0x1

    .line 1948
    .local v9, "statusOffset":I
    iget-object v10, p2, Lcom/sec/ims/presence/ServiceTuple;->basicStatus:Ljava/lang/String;

    if-eqz v10, :cond_6

    .line 1949
    iget-object v10, p2, Lcom/sec/ims/presence/ServiceTuple;->basicStatus:Ljava/lang/String;

    invoke-virtual {p1, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 1950
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple_/Status;->startStatus(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1951
    invoke-static {p1, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple_/Status;->addBasic(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1952
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple_/Status;->endStatus(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v9

    .line 1955
    :cond_6
    nop

    .line 1956
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple;->startServiceTuple(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1958
    const/4 v10, -0x1

    if-eq v4, v10, :cond_7

    .line 1959
    nop

    .line 1960
    invoke-static {p1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple;->addServiceId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1964
    :cond_7
    if-eq v5, v10, :cond_8

    .line 1965
    nop

    .line 1966
    invoke-static {p1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple;->addTupleId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1970
    :cond_8
    if-eq v6, v10, :cond_9

    .line 1971
    nop

    .line 1972
    invoke-static {p1, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple;->addVersion(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1976
    :cond_9
    if-eq v7, v10, :cond_a

    .line 1977
    nop

    .line 1978
    invoke-static {p1, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple;->addDescription(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1981
    :cond_a
    if-eq v9, v10, :cond_c

    .line 1982
    nop

    .line 1983
    invoke-static {p1, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple;->addStatus(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1991
    if-eq v2, v10, :cond_b

    .line 1992
    nop

    .line 1993
    invoke-static {p1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple;->addMediaCapabilities(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1997
    :cond_b
    nop

    .line 1999
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ServiceTuple;->endServiceTuple(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 2002
    .end local v1    # "serviceTuplesOffset":I
    .local v0, "serviceTuplesOffset":I
    return v0

    .line 1986
    .end local v0    # "serviceTuplesOffset":I
    .restart local v1    # "serviceTuplesOffset":I
    :cond_c
    const-string/jumbo v11, "requestPublish: service tuple status (either basic or other status) is required"

    invoke-static {v0, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1989
    return v10
.end method

.method private deleteUaReq(Lcom/google/flatbuffers/FlatBufferBuilder;J)I
    .locals 1
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "handle"    # J

    .line 686
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUADeletion;->startRequestUADeletion(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 687
    invoke-static {p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUADeletion;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 688
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUADeletion;->endRequestUADeletion(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    return v0
.end method

.method private findAndRemoveRequest(I)Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;
    .locals 4
    .param p1, "tid"    # I

    .line 4494
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRequestList:Ljava/util/List;

    monitor-enter v0

    .line 4495
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRequestList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 4497
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;>;"
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 4498
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;

    .line 4500
    .local v2, "ir":Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;
    iget v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;->mTid:I

    if-ne v3, p1, :cond_0

    .line 4501
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 4502
    monitor-exit v0

    return-object v2

    .line 4505
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;>;"
    .end local v2    # "ir":Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;
    :cond_1
    monitor-exit v0

    .line 4507
    const/4 v0, 0x0

    return-object v0

    .line 4505
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private getElementBuilderDfs(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)I
    .locals 16
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "element"    # Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 2281
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v2, -0x1

    .line 2282
    .local v2, "childElementOffset":I
    const/4 v3, 0x0

    .line 2283
    .local v3, "index":I
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 2284
    .local v4, "childElementsLength":I
    if-lez v4, :cond_1

    .line 2285
    new-array v5, v4, [I

    .line 2287
    .local v5, "attributeOffsets":[I
    iget-object v6, v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 2288
    .local v7, "childElement":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    add-int/lit8 v8, v3, 0x1

    move-object/from16 v9, p0

    .end local v3    # "index":I
    .local v8, "index":I
    invoke-direct {v9, v0, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getElementBuilderDfs(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)I

    move-result v10

    aput v10, v5, v3

    .line 2289
    .end local v7    # "childElement":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    move v3, v8

    goto :goto_0

    .line 2290
    .end local v8    # "index":I
    .restart local v3    # "index":I
    :cond_0
    move-object/from16 v9, p0

    invoke-static {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element;->createElementsVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v2

    goto :goto_1

    .line 2284
    .end local v5    # "attributeOffsets":[I
    :cond_1
    move-object/from16 v9, p0

    .line 2293
    :goto_1
    iget-object v5, v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mAttributes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    .line 2294
    .local v5, "attrLength":I
    const/4 v6, -0x1

    .line 2295
    .local v6, "attrOffset":I
    const/4 v7, -0x1

    .line 2296
    .local v7, "AtrNamespaceOffset":I
    const/4 v8, -0x1

    .line 2297
    .local v8, "AtrNameOffset":I
    const/4 v10, -0x1

    .line 2298
    .local v10, "AtrValueOffset":I
    if-lez v5, :cond_9

    .line 2299
    iget-object v12, v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mAttributes:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    new-array v12, v12, [I

    .line 2300
    .local v12, "attributeOffsets":[I
    const/4 v3, 0x0

    .line 2301
    iget-object v13, v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mAttributes:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;

    .line 2302
    .local v14, "attr":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;
    const/4 v7, -0x1

    .line 2303
    iget-object v15, v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mNamespace:Ljava/lang/String;

    if-eqz v15, :cond_2

    .line 2304
    iget-object v15, v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mNamespace:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v7

    .line 2307
    :cond_2
    const/4 v8, -0x1

    .line 2308
    iget-object v15, v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mName:Ljava/lang/String;

    if-eqz v15, :cond_3

    .line 2309
    iget-object v15, v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mName:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 2312
    :cond_3
    const/4 v10, -0x1

    .line 2313
    iget-object v15, v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mValue:Ljava/lang/String;

    if-eqz v15, :cond_4

    .line 2314
    iget-object v15, v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mValue:Ljava/lang/String;

    invoke-virtual {v0, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 2317
    :cond_4
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "element attr: ns: "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mNamespace:Ljava/lang/String;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " name: "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mName:Ljava/lang/String;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " val: "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v14, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mValue:Ljava/lang/String;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v15, "StackIF"

    invoke-static {v15, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2320
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element_/Attribute;->startAttribute(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2322
    const/4 v11, -0x1

    if-eq v7, v11, :cond_5

    .line 2323
    invoke-static {v0, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element_/Attribute;->addNameSpace(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2326
    :cond_5
    if-eq v8, v11, :cond_6

    .line 2327
    invoke-static {v0, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element_/Attribute;->addName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2330
    :cond_6
    if-eq v10, v11, :cond_7

    .line 2331
    invoke-static {v0, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element_/Attribute;->addValue(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2334
    :cond_7
    add-int/lit8 v11, v3, 0x1

    .end local v3    # "index":I
    .local v11, "index":I
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element_/Attribute;->endAttribute(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v15

    aput v15, v12, v3

    .line 2335
    .end local v14    # "attr":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;
    move v3, v11

    goto :goto_2

    .line 2336
    .end local v11    # "index":I
    .restart local v3    # "index":I
    :cond_8
    invoke-static {v0, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element;->createAttributesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v6

    .line 2338
    .end local v12    # "attributeOffsets":[I
    :cond_9
    const/4 v11, -0x1

    .line 2339
    .local v11, "EleNamespaceOffset":I
    const/4 v12, -0x1

    .line 2340
    .local v12, "EleNameOffset":I
    const/4 v13, -0x1

    .line 2342
    .local v13, "EleValueOffset":I
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mNamespace:Ljava/lang/String;

    if-eqz v14, :cond_a

    .line 2343
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mNamespace:Ljava/lang/String;

    invoke-virtual {v0, v14}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 2345
    :cond_a
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mName:Ljava/lang/String;

    if-eqz v14, :cond_b

    .line 2346
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mName:Ljava/lang/String;

    invoke-virtual {v0, v14}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 2348
    :cond_b
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    if-eqz v14, :cond_c

    .line 2349
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    invoke-virtual {v0, v14}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 2351
    :cond_c
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element;->startElement(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2353
    const/4 v14, -0x1

    if-eq v11, v14, :cond_d

    .line 2354
    invoke-static {v0, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element;->addNameSpace(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2356
    :cond_d
    if-eq v12, v14, :cond_e

    .line 2357
    invoke-static {v0, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element;->addName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2359
    :cond_e
    if-eq v13, v14, :cond_f

    .line 2360
    invoke-static {v0, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element;->addValue(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2362
    :cond_f
    if-eq v6, v14, :cond_10

    .line 2363
    invoke-static {v0, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element;->addAttributes(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2365
    :cond_10
    if-eq v2, v14, :cond_11

    .line 2366
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element;->addElements(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2369
    :cond_11
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Element;->endElement(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v14

    return v14
.end method

.method public static declared-synchronized getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;
    .locals 3

    const-class v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    monitor-enter v0

    .line 467
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sInstance:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    if-nez v1, :cond_1

    .line 468
    const-class v1, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 469
    :try_start_1
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sInstance:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    if-nez v2, :cond_0

    .line 470
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;-><init>()V

    sput-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sInstance:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    .line 471
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sInstance:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->init()V

    .line 473
    :cond_0
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v2

    .line 475
    :cond_1
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sInstance:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-object v1

    .line 466
    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private getStringOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I
    .locals 6
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/flatbuffers/FlatBufferBuilder;",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;I)[I"
        }
    .end annotation

    .line 746
    .local p2, "stringList":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    new-array v0, p3, [I

    .line 747
    .local v0, "stringArray":[I
    const/4 v1, 0x0

    .line 748
    .local v1, "i":I
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 749
    .local v3, "service":Ljava/lang/String;
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "i":I
    .local v4, "i":I
    invoke-virtual {p1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    aput v5, v0, v1

    .line 750
    .end local v3    # "service":Ljava/lang/String;
    move v1, v4

    goto :goto_0

    .line 751
    .end local v4    # "i":I
    .restart local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private hidePrivateInfoFromSipMsg(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "sipMsg"    # Ljava/lang/String;

    .line 4628
    invoke-static {}, Lcom/sec/internal/ims/util/os/Debug;->isProductShip()I

    move-result v0

    if-nez v0, :cond_0

    .line 4629
    return-object p1

    .line 4632
    :cond_0
    move-object v0, p1

    .line 4635
    .local v0, "message":Ljava/lang/String;
    const-string/jumbo v1, "sip:[#*0-9+-]*[0-9+-]+"

    const-string/jumbo v2, "sip:xxxxxxxxxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4637
    const-string/jumbo v1, "tel:[#*0-9+-]*[0-9+-]+"

    const-string/jumbo v2, "tel:xxxxxxxxxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4639
    const-string v1, "imei:+[0-9+-]+"

    const-string v2, "imei:xxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4641
    const-string/jumbo v1, "username=\"+[^\"]+"

    const-string/jumbo v2, "username=xxxxxxxxxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4643
    const-string v1, "P-Access-Network-Info:+[^\n]+"

    const-string v2, "P-Access-Network-Info: xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4646
    const-string v1, "o=+[0-9:+-]+"

    const-string v2, "o=xxxxxxxxxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4648
    const-string v1, "\"+[0-9+-]+\""

    const-string v2, "\"xxxxxxxxxxxxxxx\""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4650
    const-string/jumbo v1, "target>+.+</.*target"

    const-string/jumbo v2, "target>xxxxxxxxxxxxxxx</target"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4652
    const-string v1, "From: +[#*0-9+-]*[0-9+-]+"

    const-string v2, "From: xxxxxxxxxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4654
    const-string v1, "To: +[#*0-9+-]*[0-9+-]+"

    const-string v2, "To: xxxxxxxxxxxxxxx"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4656
    return-object v0
.end method

.method private imeiReq(ILcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/String;)I
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p3, "imei"    # Ljava/lang/String;

    .line 4102
    invoke-virtual {p2, p3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 4103
    .local v0, "imeioffset":I
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RegiConfig;->startRegiConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4104
    invoke-static {p2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RegiConfig;->addImei(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4105
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RegiConfig;->endRegiConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4106
    .local v1, "regiOffset":I
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->startRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4107
    const/4 v2, 0x1

    invoke-static {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfigType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4108
    invoke-static {p2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfig(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4109
    int-to-long v2, p1

    invoke-static {p2, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4110
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->endRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    return v2
.end method

.method private init()V
    .locals 1

    .line 457
    const/high16 v0, 0x80000

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mBuffer:[B

    .line 460
    :try_start_0
    const-string/jumbo v0, "sec-ims"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    .line 463
    goto :goto_0

    .line 461
    :catch_0
    move-exception v0

    .line 462
    .local v0, "e":Ljava/lang/UnsatisfiedLinkError;
    invoke-virtual {v0}, Ljava/lang/UnsatisfiedLinkError;->printStackTrace()V

    .line 464
    .end local v0    # "e":Ljava/lang/UnsatisfiedLinkError;
    :goto_0
    return-void
.end method

.method private native initStack(Ljava/lang/Object;)V
.end method

.method private networkSuspendReq(Lcom/google/flatbuffers/FlatBufferBuilder;JZ)I
    .locals 1
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "handle"    # J
    .param p4, "state"    # Z

    .line 692
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestNetworkSuspended;->startRequestNetworkSuspended(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 693
    invoke-static {p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestNetworkSuspended;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 694
    invoke-static {p1, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestNetworkSuspended;->addState(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 695
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestNetworkSuspended;->endRequestNetworkSuspended(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    return v0
.end method

.method private planiTimeReq(Lcom/google/flatbuffers/FlatBufferBuilder;JJ)I
    .locals 1
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "handle"    # J
    .param p4, "time"    # J

    .line 739
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateTimeInPlani;->startRequestUpdateTimeInPlani(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 740
    invoke-static {p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateTimeInPlani;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 741
    invoke-static {p1, p4, p5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateTimeInPlani;->addTime(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 742
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateTimeInPlani;->endRequestUpdateTimeInPlani(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    return v0
.end method

.method private preferredImpuReq(Lcom/google/flatbuffers/FlatBufferBuilder;JLjava/lang/String;)I
    .locals 2
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "handle"    # J
    .param p4, "impu"    # Ljava/lang/String;

    .line 709
    invoke-virtual {p1, p4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 710
    .local v0, "mpuOffset":I
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSetPreferredImpu;->startRequestSetPreferredImpu(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 711
    invoke-static {p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSetPreferredImpu;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 712
    invoke-static {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSetPreferredImpu;->addImpu(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 713
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSetPreferredImpu;->endRequestSetPreferredImpu(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    return v1
.end method

.method private prepareComposerData(Landroid/os/Bundle;Lcom/google/flatbuffers/FlatBufferBuilder;)I
    .locals 16
    .param p1, "composerData"    # Landroid/os/Bundle;
    .param p2, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;

    .line 2457
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v2, -0x1

    .line 2458
    .local v2, "resultOffset":I
    if-eqz v0, :cond_e

    invoke-virtual/range {p1 .. p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e

    .line 2459
    const/4 v3, -0x1

    .local v3, "subOffset":I
    const/4 v4, -0x1

    .local v4, "imageOffset":I
    const/4 v5, -0x1

    .local v5, "latiOffset":I
    const/4 v6, -0x1

    .line 2460
    .local v6, "longOffset":I
    const/4 v7, -0x1

    .line 2461
    .local v7, "radOffset":I
    invoke-virtual/range {p1 .. p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "importance"

    if-eqz v9, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 2462
    .local v9, "key":Ljava/lang/String;
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    .line 2463
    invoke-virtual {v0, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 2464
    .local v10, "val":Ljava/lang/String;
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_6

    .line 2465
    invoke-virtual {v1, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 2466
    .local v12, "offset":I
    invoke-virtual {v9}, Ljava/lang/String;->hashCode()I

    move-result v13

    const/4 v15, 0x3

    const/4 v11, 0x2

    const/4 v14, 0x1

    sparse-switch v13, :sswitch_data_0

    :cond_0
    goto :goto_1

    :sswitch_0
    const-string v13, "longitude"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    const/4 v13, 0x4

    goto :goto_2

    :sswitch_1
    const-string v13, "image"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    const/4 v13, 0x0

    goto :goto_2

    :sswitch_2
    const-string/jumbo v13, "radius"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    move v13, v11

    goto :goto_2

    :sswitch_3
    const-string v13, "latitude"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    move v13, v15

    goto :goto_2

    :sswitch_4
    const-string/jumbo v13, "subject"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    move v13, v14

    goto :goto_2

    :goto_1
    const/4 v13, -0x1

    :goto_2
    if-eqz v13, :cond_5

    if-eq v13, v14, :cond_4

    if-eq v13, v11, :cond_3

    if-eq v13, v15, :cond_2

    const/4 v11, 0x4

    if-eq v13, v11, :cond_1

    goto :goto_3

    .line 2480
    :cond_1
    move v6, v12

    goto :goto_3

    .line 2477
    :cond_2
    move v5, v12

    .line 2478
    goto :goto_3

    .line 2474
    :cond_3
    move v7, v12

    .line 2475
    goto :goto_3

    .line 2471
    :cond_4
    move v3, v12

    .line 2472
    goto :goto_3

    .line 2468
    :cond_5
    move v4, v12

    .line 2485
    .end local v9    # "key":Ljava/lang/String;
    .end local v10    # "val":Ljava/lang/String;
    .end local v12    # "offset":I
    :cond_6
    :goto_3
    goto :goto_0

    .line 2486
    :cond_7
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->startComposerData(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2487
    const/4 v8, -0x1

    if-eq v4, v8, :cond_8

    .line 2488
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->addImage(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2491
    :cond_8
    if-eq v3, v8, :cond_9

    .line 2492
    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->addSubject(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2495
    :cond_9
    if-eq v5, v8, :cond_a

    .line 2496
    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->addLatitude(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2499
    :cond_a
    if-eq v6, v8, :cond_b

    .line 2500
    invoke-static {v1, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->addLongitude(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2503
    :cond_b
    if-eq v7, v8, :cond_c

    .line 2504
    invoke-static {v1, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->addRadius(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2507
    :cond_c
    invoke-virtual {v0, v10}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_d

    .line 2508
    nop

    .line 2509
    invoke-virtual {v0, v10}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    .line 2508
    invoke-static {v1, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->addImportance(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 2512
    :cond_d
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->endComposerData(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2515
    .end local v3    # "subOffset":I
    .end local v4    # "imageOffset":I
    .end local v5    # "latiOffset":I
    .end local v6    # "longOffset":I
    .end local v7    # "radOffset":I
    :cond_e
    return v2

    :sswitch_data_0
    .sparse-switch
        -0x6f55aad4 -> :sswitch_4
        -0x55d45394 -> :sswitch_3
        -0x37f1936e -> :sswitch_2
        0x5faa95b -> :sswitch_1
        0x83009af -> :sswitch_0
    .end sparse-switch
.end method

.method private native processCommandBuffer([BI)V
.end method

.method private static declared-synchronized processMessage([BI)V
    .locals 10
    .param p0, "buffer"    # [B
    .param p1, "len"    # I

    const-class v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    monitor-enter v0

    .line 4513
    :try_start_0
    new-array v1, p1, [B

    .line 4515
    .local v1, "msg":[B
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 4516
    const/4 v2, 0x0

    :try_start_1
    invoke-static {p0, v2, v1, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4517
    nop

    .line 4518
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 4519
    .local v2, "byteBuffer":Ljava/nio/ByteBuffer;
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;->getRootAsImsBuffer(Ljava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;

    move-result-object v3

    .line 4520
    .local v3, "imsBuffer":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;->trid()J

    move-result-wide v4

    .line 4521
    .local v4, "tid":J
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;->msgType()B

    move-result v6

    .line 4522
    .local v6, "messageType":I
    const-string v7, "StackIF"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "processMessage "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4523
    const/4 v7, 0x3

    if-ne v6, v7, :cond_0

    .line 4524
    const-string v7, "StackIF"

    const-string v8, "Processing Notify"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4525
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v7

    new-instance v8, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    invoke-direct {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;-><init>()V

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;->msg(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    invoke-direct {v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->processNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    goto :goto_0

    .line 4526
    :cond_0
    const/4 v7, 0x2

    if-ne v6, v7, :cond_1

    .line 4527
    const-string v7, "StackIF"

    const-string v8, "Processing Response"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4528
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v7

    long-to-int v8, v4

    new-instance v9, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;

    invoke-direct {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;-><init>()V

    invoke-virtual {v3, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;->msg(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;

    invoke-direct {v7, v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->processResponse(ILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;)V

    .line 4531
    .end local v2    # "byteBuffer":Ljava/nio/ByteBuffer;
    .end local v3    # "imsBuffer":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;
    .end local v4    # "tid":J
    .end local v6    # "messageType":I
    :cond_1
    :goto_0
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 4532
    monitor-exit v0

    return-void

    .line 4531
    :catchall_0
    move-exception v2

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 4512
    .end local v1    # "msg":[B
    .end local p0    # "buffer":[B
    .end local p1    # "len":I
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private processNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 31
    .param p1, "noti"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 4660
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notifyid()I

    move-result v2

    .line 4662
    .local v2, "id":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[UNSL]< "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SECIMSJ"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4664
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "processNotify: id "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "StackIF"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4666
    const/4 v3, -0x1

    .line 4667
    .local v3, "handle":I
    const-string/jumbo v5, "processNotify: msg not found."

    const/4 v6, 0x1

    const/16 v7, 0x2711

    if-ne v2, v7, :cond_6

    .line 4668
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v7

    if-ne v7, v6, :cond_5

    .line 4670
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;

    .line 4671
    .local v5, "rs":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->handle()J

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 4673
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 4674
    .local v7, "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->serviceListLength()I

    move-result v9

    if-ge v8, v9, :cond_0

    .line 4675
    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->serviceList(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4674
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 4678
    .end local v8    # "i":I
    :cond_0
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 4679
    .local v8, "impuList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_1
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->impuListLength()I

    move-result v10

    if-ge v9, v10, :cond_1

    .line 4680
    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->impuList(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v8, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4679
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 4682
    .end local v9    # "i":I
    :cond_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "RegistrationStatus - handle "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " serviceList "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " code "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4685
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->respCode()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " reason "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4686
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->respReason()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " ecmpMode "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4687
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->ecmpMode()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 4682
    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4689
    new-instance v4, Lcom/sec/ims/util/SipError;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->respCode()I

    move-result v9

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->respReason()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v4, v9, v10}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    .line 4690
    .local v4, "error":Lcom/sec/ims/util/SipError;
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    move-object v15, v9

    check-cast v15, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 4691
    .local v15, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    if-eqz v15, :cond_3

    .line 4692
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->regiType()I

    move-result v14

    .line 4693
    .local v14, "type":I
    if-nez v14, :cond_2

    .line 4694
    nop

    .line 4696
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->retryAfter()I

    move-result v6

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->ecmpMode()I

    move-result v16

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaRegisterResponseRawSip:Ljava/util/Map;

    .line 4697
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v17, v9

    check-cast v17, Ljava/lang/String;

    .line 4694
    move-object v9, v15

    move v10, v3

    move-object v11, v7

    move-object v12, v8

    move-object v13, v4

    move-object/from16 v18, v7

    move v7, v14

    .end local v14    # "type":I
    .local v7, "type":I
    .local v18, "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move v14, v6

    move-object v6, v15

    .end local v15    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    .local v6, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    move/from16 v15, v16

    move-object/from16 v16, v17

    invoke-virtual/range {v9 .. v16}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onRegistered(ILjava/util/List;Ljava/util/List;Lcom/sec/ims/util/SipError;IILjava/lang/String;)V

    goto :goto_2

    .line 4698
    .end local v6    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    .end local v18    # "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v7, "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v14    # "type":I
    .restart local v15    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    :cond_2
    move-object/from16 v18, v7

    move v7, v14

    move-object v9, v15

    .end local v14    # "type":I
    .end local v15    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    .local v7, "type":I
    .local v9, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    .restart local v18    # "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-ne v7, v6, :cond_4

    .line 4699
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaRegisterResponseRawSip:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v6, v10}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4700
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->retryAfter()I

    move-result v6

    invoke-virtual {v9, v3, v4, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onDeregistered(ILcom/sec/ims/util/SipError;I)V

    goto :goto_2

    .line 4691
    .end local v9    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    .end local v18    # "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v7, "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v15    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    :cond_3
    move-object/from16 v18, v7

    move-object v9, v15

    .line 4703
    .end local v4    # "error":Lcom/sec/ims/util/SipError;
    .end local v5    # "rs":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;
    .end local v7    # "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "impuList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v15    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    :cond_4
    :goto_2
    goto/16 :goto_19

    .line 4704
    :cond_5
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_19

    .line 4706
    :cond_6
    const/16 v7, 0x2729

    const-string v8, "Handle: "

    if-ne v2, v7, :cond_8

    .line 4707
    const-string/jumbo v5, "receive registered impu"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4708
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v5

    const/4 v6, 0x4

    if-ne v5, v6, :cond_61

    .line 4709
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationImpu;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationImpu;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationImpu;

    .line 4710
    .local v5, "regImpu":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationImpu;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationImpu;->handle()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 4711
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationImpu;->impu()Ljava/lang/String;

    move-result-object v6

    .line 4712
    .local v6, "impu":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " - impu: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4713
    invoke-static {v6}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 4712
    invoke-static {v4, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4714
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 4715
    .local v4, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    if-eqz v4, :cond_7

    .line 4716
    invoke-virtual {v4, v3, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onRegImpuNotification(ILjava/lang/String;)V

    .line 4718
    .end local v4    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    .end local v5    # "regImpu":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationImpu;
    .end local v6    # "impu":Ljava/lang/String;
    :cond_7
    goto/16 :goto_19

    .line 4719
    :cond_8
    const/16 v7, 0x271d

    if-ne v2, v7, :cond_a

    .line 4720
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_61

    .line 4721
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SubscribeStatus;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SubscribeStatus;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SubscribeStatus;

    .line 4722
    .local v4, "ss":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SubscribeStatus;
    new-instance v5, Lcom/sec/ims/util/SipError;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SubscribeStatus;->respCode()J

    move-result-wide v6

    long-to-int v6, v6

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SubscribeStatus;->respReason()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    .line 4723
    .local v5, "error":Lcom/sec/ims/util/SipError;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SubscribeStatus;->handle()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 4724
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 4725
    .local v6, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    if-eqz v6, :cond_9

    .line 4726
    invoke-virtual {v6, v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onSubscribed(ILcom/sec/ims/util/SipError;)V

    .line 4728
    .end local v4    # "ss":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SubscribeStatus;
    .end local v5    # "error":Lcom/sec/ims/util/SipError;
    .end local v6    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    :cond_9
    goto/16 :goto_19

    .line 4729
    :cond_a
    const/16 v7, 0x2717

    if-ne v2, v7, :cond_c

    .line 4731
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v5

    const/16 v6, 0x9

    if-ne v5, v6, :cond_61

    .line 4732
    const-string v5, "RegiInfoChanged"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4733
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;

    .line 4734
    .local v4, "ri":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;->handle()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 4735
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 4736
    .local v5, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    if-eqz v5, :cond_b

    .line 4737
    invoke-virtual {v5, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onRegInfoNotification(ILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;)V

    .line 4739
    .end local v4    # "ri":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegInfoChanged;
    .end local v5    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    :cond_b
    goto/16 :goto_19

    .line 4741
    :cond_c
    const/16 v7, 0x2712

    const/4 v9, 0x2

    if-ne v2, v7, :cond_f

    .line 4742
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v6

    if-ne v6, v9, :cond_e

    .line 4743
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationAuth;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationAuth;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationAuth;

    .line 4744
    .local v5, "ra":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationAuth;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationAuth;->handle()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 4745
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "RegistrationAuth - handle "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " nonce "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4746
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationAuth;->nonce()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 4745
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4748
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 4749
    .restart local v6    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    if-eqz v6, :cond_d

    .line 4750
    const-string v7, "calling onISIMAuthRequested."

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4751
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationAuth;->nonce()Ljava/lang/String;

    move-result-object v4

    .line 4752
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationAuth;->recvMng()J

    move-result-wide v7

    long-to-int v7, v7

    .line 4751
    invoke-virtual {v6, v3, v4, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onISIMAuthRequested(ILjava/lang/String;I)V

    goto :goto_3

    .line 4754
    :cond_d
    const-string v7, " mUaListener not found."

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4756
    .end local v5    # "ra":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationAuth;
    .end local v6    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    :goto_3
    goto/16 :goto_19

    .line 4757
    :cond_e
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_19

    .line 4759
    :cond_f
    const/16 v7, 0x2714

    if-ne v2, v7, :cond_10

    .line 4760
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v5

    const/4 v6, 0x6

    if-ne v5, v6, :cond_61

    .line 4761
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;

    .line 4762
    .local v5, "cs":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->handle()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 4763
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CallStatus - handle "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " session "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4765
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->session()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " status "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->state()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 4763
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4767
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mCallStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4768
    .end local v5    # "cs":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;
    goto/16 :goto_19

    .line 4769
    :cond_10
    const/16 v7, 0x2715

    if-ne v2, v7, :cond_11

    .line 4770
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    const/4 v5, 0x7

    if-ne v4, v5, :cond_61

    .line 4771
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;

    .line 4773
    .local v4, "nc":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mNewIncomingCallRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4774
    .end local v4    # "nc":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;
    goto/16 :goto_19

    .line 4775
    :cond_11
    const/16 v7, 0x271e

    if-ne v2, v7, :cond_12

    .line 4776
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    const/16 v5, 0xf

    if-ne v4, v5, :cond_61

    .line 4777
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyVideoData;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyVideoData;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyVideoData;

    .line 4779
    .local v4, "modVideoData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyVideoData;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mModifyVideoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4780
    .end local v4    # "modVideoData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyVideoData;
    goto/16 :goto_19

    .line 4781
    :cond_12
    const/16 v7, 0x271f

    if-ne v2, v7, :cond_13

    .line 4782
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    const/16 v5, 0x10

    if-ne v4, v5, :cond_61

    .line 4783
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;

    .line 4785
    .local v4, "videoEvent":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mVideoEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4786
    .end local v4    # "videoEvent":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;
    goto/16 :goto_19

    .line 4787
    :cond_13
    const/16 v7, 0x2716

    if-ne v2, v7, :cond_17

    .line 4788
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v5

    const/16 v6, 0x8

    if-ne v5, v6, :cond_61

    .line 4789
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;

    .line 4790
    .local v5, "cc":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;
    if-nez v5, :cond_14

    .line 4791
    const-string v6, "cc is null"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4792
    return-void

    .line 4795
    :cond_14
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ConfCallChanged: session "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4796
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->session()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " event "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4797
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->event()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " participants "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4798
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->participantsLength()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 4795
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4799
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->participantsLength()I

    move-result v6

    new-array v6, v6, [Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;

    .line 4800
    .local v6, "participants":[Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_4
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->participantsLength()I

    move-result v8

    if-ge v7, v8, :cond_15

    .line 4801
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->participants(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;

    move-result-object v8

    aput-object v8, v6, v7

    .line 4800
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 4804
    .end local v7    # "i":I
    :cond_15
    array-length v7, v6

    const/4 v10, 0x0

    :goto_5
    if-ge v10, v7, :cond_16

    aget-object v8, v6, v10

    .line 4805
    .local v8, "participant":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "   "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->uri()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " : "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4806
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->status()I

    move-result v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 4805
    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4804
    .end local v8    # "participant":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;
    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    .line 4809
    :cond_16
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mConferenceUpdateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4810
    .end local v5    # "cc":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;
    .end local v6    # "participants":[Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;
    goto/16 :goto_19

    .line 4811
    :cond_17
    const/16 v7, 0x2718

    if-ne v2, v7, :cond_18

    .line 4812
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferReceived;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferReceived;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferReceived;

    .line 4814
    .local v5, "rr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferReceived;
    const-string v6, "ReferReceived:"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4816
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mReferReceivedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4817
    .end local v5    # "rr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferReceived;
    goto/16 :goto_19

    :cond_18
    const/16 v7, 0x2719

    if-ne v2, v7, :cond_1a

    .line 4818
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;

    .line 4819
    .local v5, "rs":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;
    if-nez v5, :cond_19

    .line 4820
    const-string/jumbo v6, "rs is null"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4821
    return-void

    .line 4824
    :cond_19
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ReferStatus: session="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4825
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;->session()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " resp="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;->statusCode()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 4824
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4827
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mReferStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4828
    .end local v5    # "rs":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;
    goto/16 :goto_19

    :cond_1a
    const/16 v7, 0x271b

    if-ne v2, v7, :cond_1c

    .line 4829
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v5

    const/16 v6, 0xd

    if-ne v5, v6, :cond_61

    .line 4830
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;

    .line 4831
    .local v5, "modCallData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;
    if-nez v5, :cond_1b

    .line 4832
    const-string v6, "modCallData is null"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4833
    return-void

    .line 4836
    :cond_1b
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ModifyCall - session: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;->session()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ", oldCallType: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4837
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;->oldType()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ", newCallType: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4838
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;->newType()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 4836
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4840
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mModifyCallRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4841
    .end local v5    # "modCallData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;
    goto/16 :goto_19

    .line 4842
    :cond_1c
    const/16 v7, 0x271a

    if-ne v2, v7, :cond_20

    .line 4843
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v6

    const/16 v7, 0xc

    if-ne v6, v7, :cond_1f

    .line 4844
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/UpdateRouteTable;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/UpdateRouteTable;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/UpdateRouteTable;

    .line 4845
    .local v5, "ur":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/UpdateRouteTable;
    if-nez v5, :cond_1d

    .line 4846
    const-string/jumbo v6, "ur is null"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4847
    return-void

    .line 4850
    :cond_1d
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/UpdateRouteTable;->handle()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 4851
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "UpdateRouteTable - handle "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " op "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4852
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/UpdateRouteTable;->operation()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " addr "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/UpdateRouteTable;->address()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 4851
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4854
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 4855
    .local v6, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    if-eqz v6, :cond_1e

    .line 4856
    const-string v7, "calling UpdateRouteTable."

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4857
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/UpdateRouteTable;->operation()I

    move-result v4

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/UpdateRouteTable;->address()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v3, v4, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onUpdateRouteTableRequested(IILjava/lang/String;)V

    .line 4859
    .end local v5    # "ur":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/UpdateRouteTable;
    .end local v6    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    :cond_1e
    goto/16 :goto_19

    .line 4860
    :cond_1f
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_19

    .line 4862
    :cond_20
    const/16 v7, 0x2727

    if-ne v2, v7, :cond_22

    .line 4863
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v5

    if-ne v5, v6, :cond_61

    .line 4864
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;

    .line 4865
    .local v5, "rs":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->handle()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 4866
    const-string v6, "calling onUpdate Pani"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4867
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 4869
    .local v4, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    if-eqz v4, :cond_21

    .line 4870
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onUpdatePani()V

    .line 4872
    .end local v4    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    .end local v5    # "rs":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;
    :cond_21
    goto/16 :goto_19

    .line 4873
    :cond_22
    const/16 v7, 0x272a

    const-string v11, "]"

    if-ne v2, v7, :cond_24

    .line 4874
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    if-ne v4, v6, :cond_61

    .line 4875
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;

    .line 4876
    .local v4, "rs":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->handle()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 4877
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "StackIF["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;->handle()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "calling onRefreshRegNotification"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4878
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 4880
    .local v5, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    if-eqz v5, :cond_23

    .line 4881
    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onRefreshRegNotification(I)V

    .line 4883
    .end local v4    # "rs":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RegistrationStatus;
    .end local v5    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    :cond_23
    goto/16 :goto_19

    .line 4884
    :cond_24
    const/16 v7, 0x4e29

    if-ne v2, v7, :cond_25

    .line 4885
    const-string v5, "Echolocate Notify receive"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4886
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    const/16 v5, 0x37

    if-ne v4, v5, :cond_61

    .line 4887
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EcholocateMsg;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EcholocateMsg;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EcholocateMsg;

    .line 4888
    .local v4, "em":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EcholocateMsg;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mEcholocateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4889
    .end local v4    # "em":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EcholocateMsg;
    goto/16 :goto_19

    .line 4890
    :cond_25
    const/16 v7, 0x4e24

    if-ne v2, v7, :cond_26

    .line 4891
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReceiveSmsNotification;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReceiveSmsNotification;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReceiveSmsNotification;

    .line 4893
    .local v5, "ns":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReceiveSmsNotification;
    const-string v6, "ReceiveSmsNotification: "

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4895
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mNewIncomingSmsRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4896
    .end local v5    # "ns":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReceiveSmsNotification;
    goto/16 :goto_19

    :cond_26
    const/16 v7, 0x4e23

    if-ne v2, v7, :cond_27

    .line 4897
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SmsRpAckNotification;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SmsRpAckNotification;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SmsRpAckNotification;

    .line 4899
    .local v5, "ra":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SmsRpAckNotification;
    const-string v6, "SmsRpAckNotification: "

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4901
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSmsRpAckRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4902
    .end local v5    # "ra":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SmsRpAckNotification;
    goto/16 :goto_19

    :cond_27
    const/16 v7, 0x2713

    const-string v12, "MM/dd/yyyy HH:mm:ss.SSS"

    if-ne v2, v7, :cond_33

    .line 4903
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    const/16 v5, 0x36

    if-ne v4, v5, :cond_61

    .line 4904
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;

    .line 4905
    .local v4, "sip":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;
    new-instance v5, Ljava/text/SimpleDateFormat;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v5, v12, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 4906
    .local v5, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    .line 4908
    .local v7, "timestamp":Ljava/lang/String;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;->origin()I

    move-result v8

    if-nez v8, :cond_28

    .line 4909
    return-void

    .line 4912
    :cond_28
    const-string v8, ""

    .line 4913
    .local v8, "message":Ljava/lang/String;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;->sipMessage()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_29

    .line 4914
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;->sipMessage()Ljava/lang/String;

    move-result-object v8

    .line 4917
    :cond_29
    const-string v9, ""

    .line 4919
    .local v9, "method":Ljava/lang/String;
    const-string v12, "\r\n"

    invoke-virtual {v8, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    .line 4921
    .local v15, "lines":[Ljava/lang/String;
    array-length v12, v15

    move-object v13, v9

    const/4 v9, 0x0

    .end local v9    # "method":Ljava/lang/String;
    .local v13, "method":Ljava/lang/String;
    :goto_6
    if-ge v9, v12, :cond_2c

    aget-object v14, v15, v9

    .line 4922
    .local v14, "line":Ljava/lang/String;
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_2a

    .line 4923
    move-object v13, v14

    .line 4926
    :cond_2a
    invoke-virtual {v14}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    const-string v6, "cseq"

    invoke-virtual {v10, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2b

    .line 4927
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " ["

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "]\n"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 4928
    goto :goto_7

    .line 4921
    .end local v14    # "line":Ljava/lang/String;
    :cond_2b
    add-int/lit8 v9, v9, 0x1

    const/4 v6, 0x1

    goto :goto_6

    .line 4932
    :cond_2c
    :goto_7
    invoke-direct {v0, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->hidePrivateInfoFromSipMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 4933
    .end local v13    # "method":Ljava/lang/String;
    .local v6, "method":Ljava/lang/String;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;->phoneId()J

    move-result-wide v9

    long-to-int v9, v9

    .line 4934
    .local v9, "phoneId":I
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;->direction()I

    move-result v10

    const-string v14, "SIPMSG["

    if-nez v10, :cond_2d

    .line 4935
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[-->] "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v10, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 4937
    :cond_2d
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[<--] "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v10, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4938
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRawSipRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v10, v8}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4939
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v12, "register"

    invoke-virtual {v10, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2e

    const-string v10, "200"

    invoke-virtual {v6, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2e

    .line 4941
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaRegisterResponseRawSip:Ljava/util/Map;

    iget v12, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mHandle:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v10, v12, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4945
    :cond_2e
    :goto_8
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getImsDiagMonitor()Lcom/sec/internal/ims/imsservice/imslogger/ImsDiagnosticMonitorNotificationManager;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v10, 0x0

    .line 4947
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;->direction()I

    move-result v16

    .line 4948
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;->hexContents()Ljava/lang/String;

    move-result-object v21

    .line 4945
    const-string v19, ""

    const-string v20, ""

    move-object/from16 v23, v14

    move-object v14, v8

    move-object/from16 v24, v15

    .end local v15    # "lines":[Ljava/lang/String;
    .local v24, "lines":[Ljava/lang/String;
    move v15, v10

    move/from16 v17, v9

    move-object/from16 v18, v7

    invoke-virtual/range {v12 .. v21}, Lcom/sec/internal/ims/imsservice/imslogger/ImsDiagnosticMonitorNotificationManager;->onIndication(ILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4951
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isEngMode()Z

    move-result v10

    if-nez v10, :cond_31

    invoke-static {}, Lcom/sec/internal/ims/util/os/Debug;->isProductShip()I

    move-result v10

    if-nez v10, :cond_2f

    goto :goto_a

    .line 4956
    :cond_2f
    new-instance v10, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;

    .line 4957
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;->direction()I

    move-result v11

    const/4 v12, 0x1

    if-ne v11, v12, :cond_30

    const/16 v16, 0x1

    goto :goto_9

    :cond_30
    const/16 v16, 0x0

    :goto_9
    const/16 v17, 0x0

    const-string v13, ""

    move-object v12, v10

    move-object v14, v6

    move-object v15, v7

    invoke-direct/range {v12 .. v17}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/imsservice/handler/secims/StackIF$1;)V

    .line 4956
    invoke-direct {v0, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->recordSipHistory(Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;)V

    goto :goto_c

    .line 4952
    :cond_31
    :goto_a
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v12, v23

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4953
    new-instance v10, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;

    .line 4954
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;->direction()I

    move-result v11

    const/4 v13, 0x1

    if-ne v11, v13, :cond_32

    move/from16 v16, v13

    goto :goto_b

    :cond_32
    const/16 v16, 0x0

    :goto_b
    const/16 v17, 0x0

    move-object v12, v10

    move-object v13, v8

    move-object v14, v6

    move-object v15, v7

    invoke-direct/range {v12 .. v17}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/imsservice/handler/secims/StackIF$1;)V

    .line 4953
    invoke-direct {v0, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->recordSipHistory(Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;)V

    .line 4960
    :goto_c
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSIPMSGRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v10, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4961
    .end local v4    # "sip":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;
    .end local v5    # "sdf":Ljava/text/SimpleDateFormat;
    .end local v6    # "method":Ljava/lang/String;
    .end local v7    # "timestamp":Ljava/lang/String;
    .end local v8    # "message":Ljava/lang/String;
    .end local v9    # "phoneId":I
    .end local v24    # "lines":[Ljava/lang/String;
    goto/16 :goto_19

    .line 4962
    :cond_33
    move v13, v6

    const/16 v6, 0x2722

    if-ne v2, v6, :cond_35

    .line 4963
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XCapMessage;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XCapMessage;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XCapMessage;

    .line 4964
    .local v4, "xcap":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XCapMessage;
    new-instance v5, Ljava/text/SimpleDateFormat;

    .line 4965
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-direct {v5, v12, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 4966
    .restart local v5    # "sdf":Ljava/text/SimpleDateFormat;
    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    .line 4968
    .local v6, "timestamp":Ljava/lang/String;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XCapMessage;->xcapMessage()Ljava/lang/String;

    move-result-object v7

    .line 4970
    .local v7, "message":Ljava/lang/String;
    invoke-direct {v0, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->hidePrivateInfoFromSipMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 4972
    .end local v7    # "message":Ljava/lang/String;
    .local v14, "message":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getImsDiagMonitor()Lcom/sec/internal/ims/imsservice/imslogger/ImsDiagnosticMonitorNotificationManager;

    move-result-object v22

    const/16 v23, 0x1

    const/16 v25, 0x64

    .line 4974
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XCapMessage;->direction()I

    move-result v26

    .line 4972
    const-string v28, ""

    const-string v29, ""

    const-string v30, ""

    move-object/from16 v24, v14

    move-object/from16 v27, v6

    invoke-virtual/range {v22 .. v30}, Lcom/sec/internal/ims/imsservice/imslogger/ImsDiagnosticMonitorNotificationManager;->onIndication(ILjava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4976
    new-instance v15, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;

    .line 4977
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XCapMessage;->direction()I

    move-result v7

    if-eqz v7, :cond_34

    move v11, v13

    goto :goto_d

    :cond_34
    const/4 v11, 0x0

    :goto_d
    const/4 v12, 0x0

    const-string v9, ""

    move-object v7, v15

    move-object v8, v14

    move-object v10, v6

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/imsservice/handler/secims/StackIF$1;)V

    .line 4976
    invoke-direct {v0, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->recordSipHistory(Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;)V

    .line 4978
    .end local v4    # "xcap":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XCapMessage;
    .end local v5    # "sdf":Ljava/text/SimpleDateFormat;
    .end local v6    # "timestamp":Ljava/lang/String;
    .end local v14    # "message":Ljava/lang/String;
    goto/16 :goto_19

    :cond_35
    const/16 v6, 0x2723

    if-ne v2, v6, :cond_36

    .line 4979
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SSGetGbaKey;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SSGetGbaKey;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SSGetGbaKey;

    .line 4980
    .local v4, "gbaData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SSGetGbaKey;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSSEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 4981
    .end local v4    # "gbaData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SSGetGbaKey;
    goto/16 :goto_19

    :cond_36
    const/16 v6, 0x4e21

    if-ne v2, v6, :cond_39

    .line 4982
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v6

    const/16 v7, 0x47

    if-ne v6, v7, :cond_38

    .line 4983
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/AlarmWakeUp;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/AlarmWakeUp;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/AlarmWakeUp;

    .line 4984
    .local v4, "alarm":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/AlarmWakeUp;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/AlarmWakeUp;->id()J

    move-result-wide v5

    long-to-int v5, v5

    .line 4985
    .local v5, "alarmId":I
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/AlarmWakeUp;->delay()J

    move-result-wide v6

    long-to-int v6, v6

    .line 4986
    .local v6, "delay":I
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mMiscListener:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;

    if-eqz v7, :cond_37

    .line 4987
    invoke-interface {v7, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;->onAlarmRequested(II)V

    .line 4989
    .end local v4    # "alarm":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/AlarmWakeUp;
    .end local v5    # "alarmId":I
    .end local v6    # "delay":I
    :cond_37
    goto/16 :goto_19

    .line 4990
    :cond_38
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_19

    .line 4992
    :cond_39
    const/16 v6, 0x4e22

    if-ne v2, v6, :cond_3c

    .line 4993
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v6

    const/16 v7, 0x48

    if-ne v6, v7, :cond_3b

    .line 4994
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CancelAlarm;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CancelAlarm;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CancelAlarm;

    .line 4995
    .local v4, "alarm":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CancelAlarm;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CancelAlarm;->id()J

    move-result-wide v5

    long-to-int v5, v5

    .line 4996
    .restart local v5    # "alarmId":I
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mMiscListener:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;

    if-eqz v6, :cond_3a

    .line 4997
    invoke-interface {v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;->onAlarmCancelled(I)V

    .line 4999
    .end local v4    # "alarm":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CancelAlarm;
    .end local v5    # "alarmId":I
    :cond_3a
    goto/16 :goto_19

    .line 5000
    :cond_3b
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_19

    .line 5002
    :cond_3c
    const/16 v5, 0x2afc

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2afa

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2afd

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2aff

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2afb

    if-eq v2, v5, :cond_60

    const/16 v5, 0x4a38

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2b00

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2ee1

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2ee4

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2ee5

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2ee3

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2ee2

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2af9

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2b01

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2b02

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2b03

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2b04

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2b05

    if-eq v2, v5, :cond_60

    const/16 v5, 0x2b06

    if-eq v2, v5, :cond_60

    const/16 v5, 0x4e2e

    if-eq v2, v5, :cond_60

    const/16 v5, 0x4e2d

    if-eq v2, v5, :cond_60

    const/16 v5, 0x4e2c

    if-ne v2, v5, :cond_3d

    goto/16 :goto_18

    .line 5030
    :cond_3d
    const/16 v5, 0x2afe

    if-eq v2, v5, :cond_5f

    const/16 v5, 0x2b07

    if-ne v2, v5, :cond_3e

    goto/16 :goto_17

    .line 5033
    :cond_3e
    const/16 v5, 0x4650

    if-eq v2, v5, :cond_5e

    const/16 v5, 0x4651

    if-eq v2, v5, :cond_5e

    const/16 v5, 0x4653

    if-eq v2, v5, :cond_5e

    const/16 v5, 0x4652

    if-eq v2, v5, :cond_5e

    const/16 v5, 0x4654

    if-eq v2, v5, :cond_5e

    const/16 v5, 0x4655

    if-ne v2, v5, :cond_3f

    goto/16 :goto_16

    .line 5040
    :cond_3f
    const/16 v5, 0x32c9

    if-eq v2, v5, :cond_5d

    const/16 v5, 0x32ca

    if-eq v2, v5, :cond_5d

    const/16 v5, 0x32cb

    if-eq v2, v5, :cond_5d

    const/16 v5, 0x32cc

    if-ne v2, v5, :cond_40

    goto/16 :goto_15

    .line 5045
    :cond_40
    const/16 v5, 0x36b1

    if-eq v2, v5, :cond_5c

    const/16 v5, 0x36b2

    if-eq v2, v5, :cond_5c

    const/16 v5, 0x36b3

    if-eq v2, v5, :cond_5c

    const/16 v5, 0x36b4

    if-eq v2, v5, :cond_5c

    const/16 v5, 0x36b5

    if-ne v2, v5, :cond_41

    goto/16 :goto_14

    .line 5051
    :cond_41
    const/16 v5, 0x3a99

    if-ne v2, v5, :cond_42

    .line 5052
    const-string/jumbo v5, "received NOTIFY_OPTIONS_RECEIVED"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5053
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mOptionsRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    goto/16 :goto_19

    .line 5054
    :cond_42
    const/16 v5, 0x4e25

    if-ne v2, v5, :cond_43

    .line 5055
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogEvent;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogEvent;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogEvent;

    .line 5056
    .local v4, "de":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogEvent;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDialogEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 5057
    .end local v4    # "de":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogEvent;
    goto/16 :goto_19

    :cond_43
    const/16 v5, 0x4e28

    if-ne v2, v5, :cond_44

    .line 5058
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogSubscribeStatus;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogSubscribeStatus;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogSubscribeStatus;

    .line 5059
    .local v4, "dss":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogSubscribeStatus;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDialogSubscribeStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 5060
    .end local v4    # "dss":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogSubscribeStatus;
    goto/16 :goto_19

    :cond_44
    const/16 v5, 0x4e26

    if-ne v2, v5, :cond_45

    .line 5061
    const-string/jumbo v5, "received NOTIFY_X509_CERT_VERIFY_REQUEST"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5062
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/X509CertVerifyRequest;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/X509CertVerifyRequest;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/X509CertVerifyRequest;

    .line 5064
    .local v4, "request":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/X509CertVerifyRequest;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 5066
    .local v5, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onX509CertVerifyRequested(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/X509CertVerifyRequest;)V

    .line 5067
    .end local v4    # "request":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/X509CertVerifyRequest;
    .end local v5    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    goto/16 :goto_19

    :cond_45
    const/16 v5, 0x271c

    if-ne v2, v5, :cond_46

    .line 5068
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CdpnInfo;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CdpnInfo;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CdpnInfo;

    .line 5069
    .local v4, "info":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CdpnInfo;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CdpnInfo;->calledPartyNumber()Ljava/lang/String;

    move-result-object v5

    .line 5070
    .local v5, "calledPartyNumber":Ljava/lang/String;
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mCdpnInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 5071
    .end local v4    # "info":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CdpnInfo;
    .end local v5    # "calledPartyNumber":Ljava/lang/String;
    goto/16 :goto_19

    :cond_46
    const/16 v5, 0x4e27

    if-ne v2, v5, :cond_4a

    .line 5072
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DnsResponse;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DnsResponse;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DnsResponse;

    .line 5073
    .local v4, "dnsResp":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DnsResponse;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DnsResponse;->handle()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 5074
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_e
    if-ge v5, v9, :cond_49

    .line 5075
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 5076
    .local v6, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 5077
    .local v7, "ipaddrList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v8, 0x0

    .local v8, "k":I
    :goto_f
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DnsResponse;->ipAddrListLength()I

    move-result v10

    if-ge v8, v10, :cond_47

    .line 5078
    invoke-virtual {v4, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DnsResponse;->ipAddrList(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5077
    add-int/lit8 v8, v8, 0x1

    goto :goto_f

    .line 5080
    .end local v8    # "k":I
    :cond_47
    if-eqz v6, :cond_48

    .line 5081
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DnsResponse;->hostname()Ljava/lang/String;

    move-result-object v8

    .line 5082
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DnsResponse;->port()J

    move-result-wide v10

    long-to-int v10, v10

    .line 5081
    invoke-virtual {v6, v8, v7, v10, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onDnsResponse(Ljava/lang/String;Ljava/util/List;II)V

    .line 5074
    .end local v6    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    .end local v7    # "ipaddrList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_48
    add-int/lit8 v5, v5, 0x1

    goto :goto_e

    .line 5085
    .end local v4    # "dnsResp":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DnsResponse;
    .end local v5    # "i":I
    :cond_49
    goto/16 :goto_19

    :cond_4a
    const/16 v5, 0x3e81

    if-eq v2, v5, :cond_5b

    const/16 v5, 0x3e82

    if-eq v2, v5, :cond_5b

    const/16 v5, 0x3e83

    if-eq v2, v5, :cond_5b

    const/16 v5, 0x3e84

    if-ne v2, v5, :cond_4b

    goto/16 :goto_13

    .line 5090
    :cond_4b
    const/16 v5, 0x4269

    if-eq v2, v5, :cond_5a

    const/16 v5, 0x426a

    if-eq v2, v5, :cond_5a

    const/16 v5, 0x426b

    if-ne v2, v5, :cond_4c

    goto/16 :goto_12

    .line 5094
    :cond_4c
    const/16 v5, 0x2720

    if-ne v2, v5, :cond_4d

    .line 5095
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    const/16 v5, 0x11

    if-ne v4, v5, :cond_61

    .line 5096
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DedicatedBearerEvent;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DedicatedBearerEvent;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DedicatedBearerEvent;

    .line 5097
    .local v4, "dbrEvent":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DedicatedBearerEvent;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDedicatedBearerEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 5098
    .end local v4    # "dbrEvent":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DedicatedBearerEvent;
    goto/16 :goto_19

    .line 5099
    :cond_4d
    const/16 v5, 0x2721

    if-ne v2, v5, :cond_4e

    .line 5100
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    const/16 v5, 0x12

    if-ne v4, v5, :cond_61

    .line 5101
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcConnectionEvent;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcConnectionEvent;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcConnectionEvent;

    .line 5102
    .local v4, "rrcEvent":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcConnectionEvent;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRrcConnectionEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 5103
    .end local v4    # "rrcEvent":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcConnectionEvent;
    goto/16 :goto_19

    .line 5104
    :cond_4e
    const/16 v5, 0x2726

    if-ne v2, v5, :cond_4f

    .line 5105
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    const/16 v5, 0x14

    if-ne v4, v5, :cond_61

    .line 5106
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RtpLossRateNoti;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RtpLossRateNoti;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RtpLossRateNoti;

    .line 5107
    .local v4, "rtploss":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RtpLossRateNoti;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRtpLossRateNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 5108
    .end local v4    # "rtploss":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RtpLossRateNoti;
    goto/16 :goto_19

    .line 5109
    :cond_4f
    const/16 v5, 0x4e2a

    if-ne v2, v5, :cond_51

    .line 5110
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    const/16 v5, 0x4d

    if-ne v4, v5, :cond_61

    .line 5111
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DumpMessage;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DumpMessage;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DumpMessage;

    .line 5112
    .local v4, "dumpMsg":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DumpMessage;
    const/16 v5, 0x64

    .line 5113
    .local v5, "DUMP_SIZE":I
    new-instance v6, Ljava/text/SimpleDateFormat;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v6, v12, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 5115
    .local v6, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v7, Lcom/sec/internal/ims/imsservice/handler/secims/DumpRequest;

    .line 5116
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DumpMessage;->tag()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DumpMessage;->value()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/util/Date;

    invoke-direct {v10}, Ljava/util/Date;-><init>()V

    invoke-virtual {v6, v10}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v7, v8, v9, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/DumpRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 5119
    .local v7, "dump":Lcom/sec/internal/ims/imsservice/handler/secims/DumpRequest;
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSipHistory:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-lt v8, v5, :cond_50

    .line 5120
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSipHistory:Ljava/util/List;

    const/4 v9, 0x0

    invoke-interface {v8, v9}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 5122
    :cond_50
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mStackDumpData:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5123
    .end local v4    # "dumpMsg":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DumpMessage;
    .end local v5    # "DUMP_SIZE":I
    .end local v6    # "sdf":Ljava/text/SimpleDateFormat;
    .end local v7    # "dump":Lcom/sec/internal/ims/imsservice/handler/secims/DumpRequest;
    goto/16 :goto_19

    .line 5124
    :cond_51
    const/16 v5, 0x2725

    if-ne v2, v5, :cond_52

    .line 5125
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v5

    const/16 v6, 0x13

    if-ne v5, v6, :cond_61

    .line 5126
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;

    .line 5127
    .local v5, "dtmfInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "DTMF Event: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5128
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;->event()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " Volume: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;->volume()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " Duration: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5129
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;->duration()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " Endbit: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5130
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;->endbit()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 5127
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5131
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDtmfRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 5132
    .end local v5    # "dtmfInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;
    goto/16 :goto_19

    .line 5133
    :cond_52
    const/16 v5, 0x272e

    if-eq v2, v5, :cond_59

    const/16 v5, 0x272f

    if-eq v2, v5, :cond_59

    const/16 v5, 0x2730

    if-eq v2, v5, :cond_59

    const/16 v5, 0x2731

    if-eq v2, v5, :cond_59

    const/16 v5, 0x2732

    if-ne v2, v5, :cond_53

    goto/16 :goto_11

    .line 5139
    :cond_53
    const/16 v5, 0x4e2b

    if-ne v2, v5, :cond_54

    .line 5140
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v4

    const/16 v5, 0x4e

    if-ne v4, v5, :cond_61

    .line 5141
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XqMessage;

    invoke-direct {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XqMessage;-><init>()V

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XqMessage;

    .line 5142
    .local v4, "xqMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XqMessage;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mXqMtripRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 5143
    .end local v4    # "xqMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XqMessage;
    goto/16 :goto_19

    .line 5144
    :cond_54
    const/16 v5, 0x2728

    if-ne v2, v5, :cond_55

    .line 5145
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v5

    const/16 v6, 0x15

    if-ne v5, v6, :cond_61

    .line 5146
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/TextDataEvent;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/TextDataEvent;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/TextDataEvent;

    .line 5147
    .local v5, "textInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/TextDataEvent;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " Text: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/TextDataEvent;->text()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " len: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5148
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/TextDataEvent;->len()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 5147
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5149
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mTextRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 5150
    .end local v5    # "textInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/TextDataEvent;
    goto/16 :goto_19

    .line 5151
    :cond_55
    const/16 v5, 0x272c

    if-ne v2, v5, :cond_57

    .line 5152
    const-string/jumbo v5, "receive contact activated"

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 5153
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactActivated;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactActivated;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactActivated;

    .line 5154
    .local v5, "ca":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactActivated;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactActivated;->handle()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 5155
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 5156
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 5157
    .local v4, "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    if-eqz v4, :cond_56

    .line 5158
    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onContactActivated(I)V

    .line 5160
    .end local v4    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    .end local v5    # "ca":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactActivated;
    :cond_56
    goto/16 :goto_19

    :cond_57
    const/16 v5, 0x272d

    if-ne v2, v5, :cond_56

    .line 5161
    const-string/jumbo v5, "receive contact uri in reg-event"

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 5162
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactUriInfo;

    invoke-direct {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactUriInfo;-><init>()V

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactUriInfo;

    .line 5163
    .local v5, "cu":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactUriInfo;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactUriInfo;->handle()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v3

    .line 5165
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 5166
    .local v6, "contactUriList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_10
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactUriInfo;->uriListLength()I

    move-result v9

    if-ge v7, v9, :cond_58

    .line 5167
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactUriInfo;->uriList(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5166
    add-int/lit8 v7, v7, 0x1

    goto :goto_10

    .line 5170
    .end local v7    # "i":I
    :cond_58
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " uri size:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5171
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " uri_list:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 5170
    invoke-static {v4, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 5172
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 5173
    .restart local v4    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    if-eqz v4, :cond_61

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    if-lez v7, :cond_61

    .line 5174
    invoke-virtual {v4, v3, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;->onRegEventContactUriNotification(ILjava/util/List;)V

    goto :goto_19

    .line 5138
    .end local v4    # "listener":Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;
    .end local v5    # "cu":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ContactUriInfo;
    .end local v6    # "contactUriList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_59
    :goto_11
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mEucrRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    goto :goto_19

    .line 5093
    :cond_5a
    :goto_12
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mVshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    goto :goto_19

    .line 5089
    :cond_5b
    :goto_13
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mIshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    goto :goto_19

    .line 5050
    :cond_5c
    :goto_14
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mXdmRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    goto :goto_19

    .line 5044
    :cond_5d
    :goto_15
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mPresenceRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    goto :goto_19

    .line 5039
    :cond_5e
    :goto_16
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSlmRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    goto :goto_19

    .line 5032
    :cond_5f
    :goto_17
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mImdnRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    goto :goto_19

    .line 5028
    :cond_60
    :goto_18
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "processNotify: IM/FT notify received "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5029
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mImRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 5177
    :cond_61
    :goto_19
    return-void
.end method

.method private processResponse(ILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;)V
    .locals 7
    .param p1, "transactionId"    # I
    .param p2, "res"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;

    .line 4551
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resid()I

    move-result v0

    .line 4552
    .local v0, "reqId":I
    const/4 v1, 0x0

    .line 4554
    .local v1, "ret":Ljava/lang/Object;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->serialString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "< "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SECIMSJ"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4556
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "processResponse: reqId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "StackIF"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4559
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_1

    .line 4560
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    .line 4561
    .local v2, "gr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;
    move-object v1, v2

    .line 4562
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->handle()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v4

    .line 4564
    .local v4, "handle":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "processResponse: handle "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4565
    if-nez v4, :cond_0

    const/4 v6, -0x1

    goto :goto_0

    :cond_0
    move v6, v4

    :goto_0
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " result "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4566
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->result()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " reason "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4567
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->reason()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 4564
    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4569
    .end local v2    # "gr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;
    .end local v4    # "handle":I
    goto/16 :goto_1

    :cond_1
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    .line 4570
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 4571
    .local v2, "cr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;
    move-object v1, v2

    .line 4572
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "processCallResponse: handle "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4573
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->handle()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getHandle(J)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 4572
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4574
    .end local v2    # "cr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;
    goto/16 :goto_1

    :cond_2
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/4 v4, 0x4

    if-ne v2, v4, :cond_3

    .line 4575
    const-string/jumbo v2, "processSendSmsResp:"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4576
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSmsResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSmsResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto/16 :goto_1

    .line 4577
    :cond_3
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/4 v4, 0x5

    if-ne v2, v4, :cond_4

    .line 4578
    const-string/jumbo v2, "processStartSessionResp:"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4579
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto/16 :goto_1

    .line 4580
    :cond_4
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/4 v4, 0x6

    if-ne v2, v4, :cond_5

    .line 4581
    const-string/jumbo v2, "processCloseSessionResp:"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4582
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto/16 :goto_1

    .line 4583
    :cond_5
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/4 v4, 0x7

    if-ne v2, v4, :cond_6

    .line 4584
    const-string/jumbo v2, "processStartMediaResp:"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4585
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartMediaResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartMediaResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto/16 :goto_1

    .line 4586
    :cond_6
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/16 v4, 0x8

    if-ne v2, v4, :cond_7

    .line 4587
    const-string/jumbo v2, "processSendImMessageResp:"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4588
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto/16 :goto_1

    .line 4589
    :cond_7
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/16 v4, 0x9

    if-ne v2, v4, :cond_8

    .line 4590
    const-string/jumbo v2, "processSendImNotiResp:"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4591
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImNotiResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImNotiResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto/16 :goto_1

    .line 4592
    :cond_8
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/16 v4, 0xb

    if-ne v2, v4, :cond_9

    .line 4593
    const-string/jumbo v2, "processSendSlmResponse:"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4594
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto/16 :goto_1

    .line 4595
    :cond_9
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/16 v4, 0xd

    if-ne v2, v4, :cond_a

    .line 4596
    const-string/jumbo v2, "processXdmGeneralResponse"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4597
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/XdmGeneralResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/XdmGeneralResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto/16 :goto_1

    .line 4598
    :cond_a
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/16 v4, 0xe

    if-ne v2, v4, :cond_b

    .line 4599
    const-string/jumbo v2, "processCshGeneralResponse"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4600
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto/16 :goto_1

    .line 4601
    :cond_b
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/16 v4, 0xa

    if-ne v2, v4, :cond_c

    .line 4602
    const-string/jumbo v2, "processUpdateParticipantsResp"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4603
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto :goto_1

    .line 4604
    :cond_c
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/16 v4, 0xc

    if-ne v2, v4, :cond_d

    .line 4605
    const-string/jumbo v2, "processSendMessageRevokeInternalResp"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4606
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendMessageRevokeInternalResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendMessageRevokeInternalResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto :goto_1

    .line 4607
    :cond_d
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/16 v4, 0xf

    if-ne v2, v4, :cond_e

    .line 4608
    const-string/jumbo v2, "processSendEucResponseResponse"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4609
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendEucResponseResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendEucResponseResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    goto :goto_1

    .line 4610
    :cond_e
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->respType()B

    move-result v2

    const/16 v4, 0x10

    if-ne v2, v4, :cond_10

    .line 4611
    const-string/jumbo v2, "processSipdialogGeneralResp"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4612
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SipdialogGeneralResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SipdialogGeneralResponse;-><init>()V

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response;->resp(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SipdialogGeneralResponse;

    .line 4613
    .local v2, "resp":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SipdialogGeneralResponse;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SipdialogGeneralResponse;->success()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SipdialogGeneralResponse;->sipmessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_f

    .line 4614
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SipdialogGeneralResponse;->sipmessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 4616
    :cond_f
    const/4 v1, 0x0

    .line 4620
    .end local v2    # "resp":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SipdialogGeneralResponse;
    :cond_10
    :goto_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->findAndRemoveRequest(I)Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;

    move-result-object v2

    .line 4621
    .local v2, "ir":Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;
    if-eqz v2, :cond_11

    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;->mResult:Landroid/os/Message;

    if-eqz v3, :cond_11

    .line 4622
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;->mResult:Landroid/os/Message;

    const/4 v4, 0x0

    invoke-static {v3, v1, v4}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 4623
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;->mResult:Landroid/os/Message;

    invoke-virtual {v3}, Landroid/os/Message;->sendToTarget()V

    .line 4625
    :cond_11
    return-void
.end method

.method private ratReq(Lcom/google/flatbuffers/FlatBufferBuilder;JJ)I
    .locals 1
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "handle"    # J
    .param p4, "network"    # J

    .line 732
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateRat;->startRequestUpdateRat(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 733
    invoke-static {p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateRat;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 734
    invoke-static {p1, p4, p5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateRat;->addRat(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 735
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateRat;->endRequestUpdateRat(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    return v0
.end method

.method private recordSipHistory(Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;)V
    .locals 3
    .param p1, "sipDebugMessage"    # Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;

    .line 5739
    const/16 v0, 0x64

    .line 5742
    .local v0, "HISTORY_SIZE":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSipHistory:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x64

    if-lt v1, v2, :cond_0

    .line 5743
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSipHistory:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 5746
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSipHistory:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5747
    return-void
.end method

.method private registrationReq(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/String;IILjava/util/List;Ljava/util/List;Lcom/sec/ims/options/Capabilities;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)I
    .locals 19
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "pcscfAddr"    # Ljava/lang/String;
    .param p3, "pcscfPort"    # I
    .param p4, "regExpires"    # I
    .param p7, "ownCap"    # Lcom/sec/ims/options/Capabilities;
    .param p9, "accessToken"    # Ljava/lang/String;
    .param p10, "authServerUrl"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/flatbuffers/FlatBufferBuilder;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/sec/ims/options/Capabilities;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 1200
    .local p5, "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p6, "impuList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p8, "thirdPartyFeatureTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move-object/from16 v6, p10

    const/4 v7, -0x1

    .line 1201
    .local v7, "pcscsfOffSet":I
    if-eqz p2, :cond_0

    .line 1202
    invoke-virtual/range {p1 .. p2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 1203
    .local v8, "pcscfAddrOffset":I
    const/4 v9, 0x1

    new-array v9, v9, [I

    .line 1204
    .local v9, "pcscfOffSetList":[I
    const/4 v10, 0x0

    aput v8, v9, v10

    .line 1205
    invoke-static {v1, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->createPcscfAddrListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v7

    .line 1208
    .end local v8    # "pcscfAddrOffset":I
    .end local v9    # "pcscfOffSetList":[I
    :cond_0
    const/4 v8, -0x1

    .line 1209
    .local v8, "serviceListOffSet":I
    if-eqz v2, :cond_1

    .line 1210
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v9

    invoke-direct {v0, v1, v2, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getStringOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I

    move-result-object v9

    .line 1211
    .local v9, "serviceListOffsets":[I
    invoke-static {v1, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->createServiceListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v8

    .line 1214
    .end local v9    # "serviceListOffsets":[I
    :cond_1
    const/4 v9, -0x1

    .line 1215
    .local v9, "impuListOffSet":I
    if-eqz v3, :cond_2

    .line 1216
    invoke-interface/range {p6 .. p6}, Ljava/util/List;->size()I

    move-result v10

    invoke-direct {v0, v1, v3, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getStringOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I

    move-result-object v10

    .line 1217
    .local v10, "impuListOffsets":[I
    invoke-static {v1, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->createImpuListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v9

    .line 1220
    .end local v10    # "impuListOffsets":[I
    :cond_2
    const/4 v10, -0x1

    .line 1221
    .local v10, "tParyFetrTagOffSet":I
    if-eqz v4, :cond_3

    .line 1222
    invoke-interface/range {p8 .. p8}, Ljava/util/List;->size()I

    move-result v11

    invoke-direct {v0, v1, v4, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getStringOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I

    move-result-object v11

    .line 1223
    .local v11, "tPrtyFetrTagOffsets":[I
    invoke-static {v1, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->createThirdpartyFeatureListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v10

    .line 1226
    .end local v11    # "tPrtyFetrTagOffsets":[I
    :cond_3
    const/4 v11, -0x1

    .line 1227
    .local v11, "accessTokenOffst":I
    if-eqz v5, :cond_4

    .line 1228
    invoke-virtual {v1, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 1231
    :cond_4
    const/4 v12, -0x1

    .line 1232
    .local v12, "featureTagOffSet":I
    if-eqz p7, :cond_6

    .line 1233
    invoke-virtual/range {p7 .. p7}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v13

    invoke-direct {v0, v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateFeatureTag(J)Ljava/util/List;

    move-result-object v13

    .line 1234
    .local v13, "featureList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v14

    new-array v14, v14, [I

    .line 1235
    .local v14, "featuretags":[I
    const/4 v15, 0x0

    .line 1236
    .local v15, "i":I
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_5

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Integer;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v17

    .line 1237
    .local v17, "featureTag":I
    add-int/lit8 v18, v15, 0x1

    .end local v15    # "i":I
    .local v18, "i":I
    aput v17, v14, v15

    .line 1238
    .end local v17    # "featureTag":I
    move/from16 v15, v18

    goto :goto_0

    .line 1239
    .end local v18    # "i":I
    .restart local v15    # "i":I
    :cond_5
    invoke-static {v1, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->createFeatureTagListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v12

    .line 1242
    .end local v13    # "featureList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v14    # "featuretags":[I
    .end local v15    # "i":I
    :cond_6
    const/4 v13, -0x1

    .line 1243
    .local v13, "authServerUrlOffst":I
    if-eqz v6, :cond_7

    .line 1244
    invoke-virtual {v1, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 1248
    :cond_7
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->startRequestRegistration(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1249
    iget v14, v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mHandle:I

    int-to-long v14, v14

    invoke-static {v1, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1250
    move/from16 v14, p4

    int-to-long v2, v14

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addRegExp(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1252
    const/4 v2, -0x1

    if-eq v12, v2, :cond_8

    .line 1253
    invoke-static {v1, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addFeatureTagList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1256
    :cond_8
    if-eq v7, v2, :cond_9

    .line 1257
    invoke-static {v1, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addPcscfAddrList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1260
    :cond_9
    if-eq v8, v2, :cond_a

    .line 1261
    invoke-static {v1, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addServiceList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1264
    :cond_a
    if-eq v9, v2, :cond_b

    .line 1265
    invoke-static {v1, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addImpuList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1268
    :cond_b
    if-eqz v4, :cond_c

    .line 1269
    invoke-static {v1, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addThirdpartyFeatureList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1272
    :cond_c
    if-eqz v5, :cond_d

    .line 1273
    invoke-static {v1, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addAccessToken(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1276
    :cond_d
    if-eqz v6, :cond_e

    .line 1277
    invoke-static {v1, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addAuthServerUrl(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1279
    :cond_e
    move/from16 v2, p3

    int-to-long v3, v2

    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addPcscfPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1280
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->endRequestRegistration(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    return v3
.end method

.method private releaseWakeLock()V
    .locals 1

    .line 4545
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mMiscListener:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;

    if-eqz v0, :cond_0

    .line 4546
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;->onReleaseWakelock()V

    .line 4548
    :cond_0
    return-void
.end method

.method private requestCapabilityExchange(Lcom/google/flatbuffers/FlatBufferBuilder;JLjava/lang/String;JLjava/lang/String;)I
    .locals 19
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "handle"    # J
    .param p4, "uri"    # Ljava/lang/String;
    .param p5, "myFeatures"    # J
    .param p7, "extFeature"    # Ljava/lang/String;

    .line 2244
    move-object/from16 v0, p1

    move-wide/from16 v1, p5

    move-object/from16 v3, p7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "requestCapabilityExchange: uri: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " handle: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v5, p2

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, "extension iari "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v7, "StackIF"

    invoke-static {v7, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2246
    move-object/from16 v4, p4

    invoke-virtual {v0, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 2249
    .local v8, "uriOffset":I
    const/4 v9, -0x1

    .line 2250
    .local v9, "myFeaturesOffset":I
    const/4 v10, 0x0

    .line 2251
    .local v10, "i":I
    invoke-virtual {v0, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 2252
    .local v11, "extFeatureOffset":I
    sget v12, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v12, v12

    cmp-long v12, v1, v12

    if-eqz v12, :cond_1

    .line 2253
    move-object/from16 v12, p0

    invoke-direct {v12, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateFeatureTag(J)Ljava/util/List;

    move-result-object v13

    .line 2254
    .local v13, "featureList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v14

    if-lez v14, :cond_2

    .line 2255
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v14

    new-array v14, v14, [I

    .line 2256
    .local v14, "featuretags":[I
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_0
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_0

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Integer;

    .line 2257
    .local v16, "featureTag":Ljava/lang/Integer;
    add-int/lit8 v17, v10, 0x1

    .end local v10    # "i":I
    .local v17, "i":I
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v18

    aput v18, v14, v10

    .line 2258
    .end local v16    # "featureTag":Ljava/lang/Integer;
    move/from16 v10, v17

    goto :goto_0

    .line 2259
    .end local v17    # "i":I
    .restart local v10    # "i":I
    :cond_0
    invoke-static {v0, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsCapExchange;->createMyFeaturesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v9

    goto :goto_1

    .line 2252
    .end local v13    # "featureList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v14    # "featuretags":[I
    :cond_1
    move-object/from16 v12, p0

    .line 2263
    :cond_2
    :goto_1
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsCapExchange;->startRequestOptionsCapExchange(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2264
    invoke-static/range {p1 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsCapExchange;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2265
    invoke-static {v0, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsCapExchange;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2266
    invoke-static {v0, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsCapExchange;->addExtFeature(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2267
    const/4 v13, -0x1

    if-eq v9, v13, :cond_3

    .line 2268
    invoke-static {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsCapExchange;->addMyFeatures(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2270
    :cond_3
    const-string/jumbo v13, "requestCapabilityExchange request built"

    invoke-static {v7, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2271
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsCapExchange;->endRequestOptionsCapExchange(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v7

    return v7
.end method

.method private requestSubscribe(ILjava/util/List;ZZLjava/lang/String;ZILandroid/os/Message;)V
    .locals 16
    .param p1, "handle"    # I
    .param p3, "isAnonymousFetch"    # Z
    .param p4, "isListSubscribe"    # Z
    .param p5, "subscriptionId"    # Ljava/lang/String;
    .param p6, "isGzipEnabled"    # Z
    .param p7, "expiry"    # I
    .param p8, "result"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;ZZ",
            "Ljava/lang/String;",
            "ZI",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 2390
    .local p2, "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v0, p5

    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2391
    .local v1, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v2, 0x0

    .line 2392
    .local v2, "uriListOffset":I
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    .line 2393
    .local v3, "urisSize":I
    if-lez v3, :cond_1

    .line 2394
    new-array v4, v3, [I

    .line 2395
    .local v4, "uriOffsets":[I
    const/4 v5, 0x0

    .line 2396
    .local v5, "index":I
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/util/ImsUri;

    .line 2397
    .local v7, "uri":Lcom/sec/ims/util/ImsUri;
    add-int/lit8 v8, v5, 0x1

    .end local v5    # "index":I
    .local v8, "index":I
    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    aput v9, v4, v5

    .line 2398
    .end local v7    # "uri":Lcom/sec/ims/util/ImsUri;
    move v5, v8

    goto :goto_0

    .line 2399
    .end local v8    # "index":I
    .restart local v5    # "index":I
    :cond_0
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceSubscribe;->createUriVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v2

    .line 2402
    .end local v4    # "uriOffsets":[I
    .end local v5    # "index":I
    :cond_1
    const/4 v4, -0x1

    .line 2403
    .local v4, "subscriptionIdOffset":I
    if-eqz v0, :cond_2

    .line 2404
    invoke-virtual {v1, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 2407
    :cond_2
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceSubscribe;->startRequestPresenceSubscribe(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2408
    move/from16 v5, p1

    int-to-long v6, v5

    invoke-static {v1, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceSubscribe;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2409
    move/from16 v6, p3

    invoke-static {v1, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceSubscribe;->addIsAnonymous(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 2410
    move/from16 v7, p4

    invoke-static {v1, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceSubscribe;->addIsListSubscribe(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 2412
    const/4 v8, -0x1

    if-eq v4, v8, :cond_3

    .line 2413
    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceSubscribe;->addSubscriptionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2416
    :cond_3
    move/from16 v8, p6

    invoke-static {v1, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceSubscribe;->addGzipEnable(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 2418
    if-lez v3, :cond_4

    .line 2419
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceSubscribe;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2422
    :cond_4
    move/from16 v9, p7

    int-to-long v10, v9

    invoke-static {v1, v10, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceSubscribe;->addExpires(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2424
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceSubscribe;->endRequestPresenceSubscribe(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v10

    .line 2425
    .local v10, "requestPresenceSubscribe":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2426
    const/16 v11, 0x2c7

    invoke-static {v1, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2427
    const/16 v11, 0x40

    invoke-static {v1, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2428
    invoke-static {v1, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2429
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v11

    .line 2430
    .local v11, "requestOffSet":I
    move-object/from16 v12, p0

    move-object/from16 v13, p8

    invoke-direct {v12, v1, v11, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2432
    const-string v14, "StackIF"

    const-string/jumbo v15, "requestSubscribe: sent"

    invoke-static {v14, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2433
    return-void
.end method

.method private send(Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;)V
    .locals 5
    .param p1, "ir"    # Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;

    .line 674
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRequestList:Ljava/util/List;

    monitor-enter v0

    .line 675
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRequestList:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 676
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 678
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mBuffer:[B

    monitor-enter v1

    .line 679
    :try_start_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;->getReqBuffer()Lcom/google/flatbuffers/FlatBufferBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->sizedByteArray()[B

    move-result-object v0

    .line 680
    .local v0, "buffer":[B
    const-string v2, "SECIMSJ"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;->mTid:I

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->serialString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    array-length v2, v0

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->processCommandBuffer([BI)V

    .line 682
    .end local v0    # "buffer":[B
    monitor-exit v1

    .line 683
    return-void

    .line 682
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 676
    :catchall_1
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method private sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V
    .locals 3
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "requestOffSet"    # I
    .param p3, "result"    # Landroid/os/Message;

    .line 1132
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;->startImsBuffer(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1133
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sNextSerial:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    .line 1135
    .local v0, "trId":I
    int-to-long v1, v0

    invoke-static {p1, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;->addTrid(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1137
    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;->addMsgType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1140
    invoke-static {p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;->addMsg(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1143
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImsBuffer;->endImsBuffer(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 1146
    .local v1, "orc":I
    invoke-virtual {p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->finish(I)V

    .line 1148
    invoke-static {p1, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;->obtain(Lcom/google/flatbuffers/FlatBufferBuilder;Landroid/os/Message;)Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;

    move-result-object v2

    .line 1149
    .local v2, "ir":Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;
    iput v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;->mTid:I

    .line 1150
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->send(Lcom/sec/internal/ims/imsservice/handler/secims/ImsRequest;)V

    .line 1151
    return-void
.end method

.method private serialString(I)Ljava/lang/String;
    .locals 7
    .param p1, "serial"    # I

    .line 5181
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 5184
    .local v0, "sb":Ljava/lang/StringBuilder;
    int-to-long v1, p1

    const-wide/32 v3, -0x80000000

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2710

    rem-long/2addr v1, v3

    .line 5186
    .local v1, "adjustedSerial":J
    int-to-long v5, p1

    rem-long/2addr v5, v3

    .line 5189
    .end local v1    # "adjustedSerial":J
    .local v5, "adjustedSerial":J
    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    .line 5192
    .local v1, "sn":Ljava/lang/String;
    const/16 v2, 0x5b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 5193
    const/4 v2, 0x0

    .local v2, "i":I
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    .local v3, "s":I
    :goto_0
    rsub-int/lit8 v4, v3, 0x4

    if-ge v2, v4, :cond_0

    .line 5194
    const/16 v4, 0x30

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 5193
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 5197
    .end local v2    # "i":I
    .end local v3    # "s":I
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5198
    const/16 v2, 0x5d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 5199
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private translateConfigDualIms(Ljava/lang/String;)I
    .locals 3
    .param p1, "config"    # Ljava/lang/String;

    .line 5402
    const/4 v0, 0x0

    .line 5403
    .local v0, "result":I
    const-string v1, "DSDS_SI_DDS"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 5404
    const/4 v0, 0x1

    goto :goto_0

    .line 5405
    :cond_0
    const-string v1, "DSDS_DI"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5406
    const/4 v0, 0x3

    goto :goto_0

    .line 5407
    :cond_1
    const-string v1, "DSDA_DI"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 5408
    const/4 v0, 0x4

    .line 5410
    :cond_2
    :goto_0
    return v0
.end method

.method private translateExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/util/HashMap;)Ljava/util/List;
    .locals 7
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/flatbuffers/FlatBufferBuilder;",
            "Ljava/util/HashMap<",
            "**>;)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 5227
    .local p2, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<**>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5228
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-virtual {p2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 5229
    .local v1, "e":Ljava/util/Iterator;, "Ljava/util/Iterator<*>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 5230
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 5231
    .local v2, "key":Ljava/lang/String;
    invoke-virtual {p1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 5232
    .local v3, "keyOffset":I
    invoke-virtual {p2, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 5233
    .local v4, "valueOffset":I
    invoke-static {p1, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader_/Pair;->createPair(Lcom/google/flatbuffers/FlatBufferBuilder;II)I

    move-result v5

    .line 5234
    .local v5, "pairOffset":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5235
    .end local v2    # "key":Ljava/lang/String;
    .end local v3    # "keyOffset":I
    .end local v4    # "valueOffset":I
    .end local v5    # "pairOffset":I
    goto :goto_0

    .line 5236
    :cond_0
    return-object v0
.end method

.method private translateFeatureTag(J)Ljava/util/List;
    .locals 6
    .param p1, "feature"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 5241
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5242
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "feature Tag"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "StackIF"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5243
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5244
    const-string v1, "feature Tag MMTEL"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5245
    const/16 v1, 0x9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5247
    :cond_0
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL_VIDEO:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5248
    const-string v1, "feature Tag MMTEL Video"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5249
    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5251
    :cond_1
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL_CALL_COMPOSER:J

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 5252
    const-string v1, "feature Tag MMTEL Call-composer"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5253
    const/16 v1, 0x34

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5255
    :cond_2
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_IPCALL:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 5256
    const-string v1, "feature Tag IPCALL"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5257
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5259
    :cond_3
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_IPCALL_VIDEO:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 5260
    const-string v1, "feature Tag IPCALL VIDEO"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5261
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5263
    :cond_4
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_IPCALL_VIDEO_ONLY:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 5264
    const-string v1, "feature Tag IPCALL Video Only"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5265
    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5267
    :cond_5
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_PRESENCE_DISCOVERY:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 5268
    const-string v1, "feature Tag PRESENCE_DISCOVERY"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5269
    const/16 v1, 0x13

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5271
    :cond_6
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    const/16 v3, 0x14

    if-eqz v1, :cond_7

    .line 5272
    const-string v1, "feature Tag CHAT"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5273
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5275
    :cond_7
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_SIMPLE_IM:I

    int-to-long v4, v1

    invoke-static {p1, p2, v4, v5}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 5276
    const-string v1, "feature Tag SESSION_MODE_MSG"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5277
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5279
    :cond_8
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_SF_GROUP_CHAT:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 5280
    const-string v1, "feature Tag SF_GROUP_CHAT"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5281
    const/16 v1, 0x15

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5283
    :cond_9
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 5284
    const-string v1, "feature Tag FT"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5285
    const/16 v1, 0x16

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5287
    :cond_a
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 5288
    const-string v1, "feature Tag FT_HTTP"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5289
    const/16 v1, 0x19

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5291
    :cond_b
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP_EXTRA:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 5292
    const-string v1, "feature Tag FT_HTTP_EXTRA"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5293
    const/16 v1, 0x21

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5295
    :cond_c
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_STORE:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 5296
    const-string v1, "feature Tag FT_STORE"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5297
    const/16 v1, 0x18

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5299
    :cond_d
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_THUMBNAIL:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 5300
    const-string v1, "feature Tag FT_THUMBNAIL"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5301
    const/16 v1, 0x17

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5303
    :cond_e
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 5304
    const-string v1, "feature Tag ISH"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5305
    const/16 v1, 0x12

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5307
    :cond_f
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 5308
    const-string v1, "feature Tag VSH"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5309
    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5311
    :cond_10
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH_OUTSIDE_CALL:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 5312
    const-string v1, "feature Tag VSH_OUTSIDE_CALL"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5313
    const/16 v1, 0x1a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5315
    :cond_11
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_INTEGRATED_MSG:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 5316
    const-string v1, "feature Tag INTEGRATED_MSG"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5317
    const/16 v1, 0x1b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5319
    :cond_12
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_STANDALONE_MSG:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 5320
    const-string v1, "feature Tag STANDALONE_MSG"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5321
    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5323
    :cond_13
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_SOCIAL_PRESENCE:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 5324
    const-string v1, "feature Tag SOCIAL_PRESENCE"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5325
    const/16 v1, 0x1c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5327
    :cond_14
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_GEOLOCATION_PUSH:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 5328
    const-string v1, "feature Tag GEOLOCATION_PUSH"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5329
    const/16 v1, 0x1f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5331
    :cond_15
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_GEOLOCATION_PULL:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 5332
    const-string v1, "feature Tag GEOLOCATION_PULL"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5333
    const/16 v1, 0x1d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5335
    :cond_16
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_GEOLOCATION_PULL_FT:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 5336
    const-string v1, "feature Tag GEOLOCATION_PULL_FT"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5337
    const/16 v1, 0x1e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5339
    :cond_17
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_CALL_COMPOSER:J

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 5340
    const-string v1, "feature Tag CALL_COMPOSER"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5341
    const/16 v1, 0xe

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5343
    :cond_18
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_MAP:J

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 5344
    const-string v1, "feature Tag SHARED_MAP"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5345
    const/16 v1, 0xf

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5347
    :cond_19
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_SKETCH:J

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 5348
    const-string v1, "feature Tag SHARED_SKETCH"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5349
    const/16 v1, 0x11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5351
    :cond_1a
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_POST_CALL:J

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 5352
    const-string v1, "feature Tag POST_CALL"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5353
    const/16 v1, 0x10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5355
    :cond_1b
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_STICKER:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 5356
    const-string v1, "feature Tag STICKER"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5357
    const/16 v1, 0x25

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5359
    :cond_1c
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_VIA_SMS:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 5360
    const-string v1, "feature Tag FT_VIA_SMS"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5361
    const/16 v1, 0x26

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5363
    :cond_1d
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_GEO_VIA_SMS:I

    int-to-long v3, v1

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 5364
    const-string v1, "feature Tag GEO_VIA_SMS"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5365
    const/16 v1, 0x27

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5367
    :cond_1e
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_PUBLIC_MSG:J

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 5368
    const-string v1, "feature Tag PUBLIC_MSG"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5369
    const/16 v1, 0x2a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5371
    :cond_1f
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_LAST_SEEN_ACTIVE:J

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 5372
    const-string v1, "feature Tag LAST_SEEN_ACTIVE"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5373
    const/16 v1, 0x2b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5375
    :cond_20
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_COMMUNICATION:J

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 5376
    const-string v1, "feature Tag CHATBOT_COMMUNiCATION"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5377
    const/16 v1, 0x2c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5379
    :cond_21
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_STANDALONE_MSG:J

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 5380
    const-string v1, "feature Tag CHATBOT_STANDALONE_MSG"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5381
    const/16 v1, 0x2d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5383
    :cond_22
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_EXTENDED_MSG:J

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 5384
    const-string v1, "feature Tag EXTENDED_BOT_MSG"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5385
    const/16 v1, 0x2e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5387
    :cond_23
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_ROLE:J

    invoke-static {p1, p2, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 5388
    const-string v1, "feature Tag CHATBOT_ROLE"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5389
    const/16 v1, 0x33

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5391
    :cond_24
    return-object v0
.end method

.method private translateMno(Lcom/sec/internal/ims/util/Mno;)I
    .locals 3
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 5694
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateMnoMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 5696
    .local v0, "stackMno":Ljava/lang/Integer;
    if-nez v0, :cond_0

    .line 5697
    const-string v1, "StackIF"

    const-string v2, "not added translate Mno Map"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5698
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 5701
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1
.end method

.method private updatePaniReq(Lcom/google/flatbuffers/FlatBufferBuilder;JLjava/util/List;)I
    .locals 4
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p2, "handle"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/flatbuffers/FlatBufferBuilder;",
            "J",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 717
    .local p4, "panis":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    invoke-interface {p4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 718
    .local v0, "paniOffset":I
    const/4 v1, -0x1

    .line 719
    .local v1, "lastPaniOffset":I
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    .line 720
    invoke-interface {p4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {p1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 722
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdatePani;->startRequestUpdatePani(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 723
    invoke-static {p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdatePani;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 724
    invoke-static {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdatePani;->addPani(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 725
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 726
    invoke-static {p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdatePani;->addLastPani(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 728
    :cond_1
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdatePani;->endRequestUpdatePani(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    return v2
.end method


# virtual methods
.method public acceptCallTransfer(IIZILjava/lang/String;Landroid/os/Message;)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "accept"    # Z
    .param p4, "status"    # I
    .param p5, "reason"    # Ljava/lang/String;
    .param p6, "result"    # Landroid/os/Message;

    .line 3595
    const-string v0, "StackIF"

    const-string v1, "acceptTransferCall:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3598
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3600
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 3601
    .local v1, "reasonOffset":I
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 3602
    invoke-virtual {v0, p5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 3605
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptTransferCall;->startRequestAcceptTransferCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3606
    int-to-long v2, p2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptTransferCall;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3607
    int-to-long v2, p1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptTransferCall;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3608
    invoke-static {v0, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptTransferCall;->addAccept(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 3610
    if-lez p4, :cond_2

    .line 3611
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 3612
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptTransferCall;->addReasonPhrase(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3614
    :cond_1
    int-to-long v2, p4

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptTransferCall;->addStatusCode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3617
    :cond_2
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptTransferCall;->endRequestAcceptTransferCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3620
    .local v2, "acceptCallTransferOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3621
    const/16 v3, 0xd5

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3622
    const/16 v3, 0x14

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3623
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3624
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 3626
    .local v3, "requestOffSet":I
    invoke-direct {p0, v0, v3, p6}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3627
    return-void
.end method

.method public answerCall(IIILjava/lang/String;)V
    .locals 5
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "callType"    # I
    .param p4, "cmcCallTime"    # Ljava/lang/String;

    .line 2863
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "answerCall: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " cmcCallTime "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2866
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2868
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 2869
    .local v1, "cmcCallTimeOffset":I
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 2870
    invoke-virtual {v0, p4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 2873
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptCall;->startRequestAcceptCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2874
    int-to-long v2, p2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptCall;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2875
    invoke-static {v0, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptCall;->addCallType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2877
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 2878
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptCall;->addCmcCallTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2881
    :cond_1
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptCall;->endRequestAcceptCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2882
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2883
    const/16 v3, 0xcd

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2884
    const/16 v3, 0x10

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2885
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2887
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2889
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2890
    return-void
.end method

.method public cancelTransferCall(IILandroid/os/Message;)V
    .locals 3
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "result"    # Landroid/os/Message;

    .line 3442
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3444
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelTransferCall;->startRequestCancelTransferCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3445
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelTransferCall;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3446
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelTransferCall;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3447
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelTransferCall;->endRequestCancelTransferCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3449
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3450
    const/16 v2, 0xe3

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3451
    const/16 v2, 0x1d

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3452
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3454
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3456
    .local v2, "requestOffSet":I
    invoke-direct {p0, v0, v2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3457
    return-void
.end method

.method public conference(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/os/Message;)V
    .locals 20
    .param p1, "handle"    # I
    .param p2, "confuri"    # Ljava/lang/String;
    .param p3, "callType"    # I
    .param p4, "eventSubscribe"    # Ljava/lang/String;
    .param p5, "dialogType"    # Ljava/lang/String;
    .param p6, "participants"    # [Ljava/lang/String;
    .param p7, "origUri"    # Ljava/lang/String;
    .param p8, "referUriType"    # Ljava/lang/String;
    .param p9, "removeReferUriType"    # Ljava/lang/String;
    .param p10, "referUriAsserted"    # Ljava/lang/String;
    .param p11, "useAnonymousUpdate"    # Ljava/lang/String;
    .param p12, "supportPrematureEnd"    # Z
    .param p13, "result"    # Landroid/os/Message;

    .line 3158
    move/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move-object/from16 v7, p9

    move-object/from16 v8, p10

    move-object/from16 v9, p11

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "conference: handle "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " confUri "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " subscribe "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " dialogType "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " origUri "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3160
    invoke-static/range {p7 .. p7}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " useAnonymousUpdate "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 3158
    const-string v11, "StackIF"

    invoke-static {v11, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3161
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "participants: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p6 .. p6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3164
    new-instance v10, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v11, 0x0

    invoke-direct {v10, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3166
    .local v10, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v11, -0x1

    .line 3167
    .local v11, "confUriOffset":I
    if-eqz v1, :cond_0

    .line 3168
    invoke-virtual {v10, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 3171
    :cond_0
    const/4 v12, -0x1

    .line 3172
    .local v12, "eventSubscribeOffset":I
    if-eqz v2, :cond_1

    .line 3173
    invoke-virtual {v10, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 3176
    :cond_1
    const/4 v13, -0x1

    .line 3177
    .local v13, "dialogTypeOffset":I
    if-eqz v3, :cond_2

    .line 3178
    invoke-virtual {v10, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 3181
    :cond_2
    const/4 v14, -0x1

    .line 3182
    .local v14, "origUriOffset":I
    if-eqz v5, :cond_3

    .line 3183
    invoke-virtual {v10, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 3186
    :cond_3
    const/4 v15, -0x1

    .line 3187
    .local v15, "referUriTypeOffset":I
    if-eqz v6, :cond_4

    .line 3188
    invoke-virtual {v10, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 3191
    :cond_4
    const/16 v16, -0x1

    .line 3192
    .local v16, "removeReferUriTypeOffset":I
    if-eqz v7, :cond_5

    .line 3193
    invoke-virtual {v10, v7}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v1, v16

    goto :goto_0

    .line 3192
    :cond_5
    move/from16 v1, v16

    .line 3196
    .end local v16    # "removeReferUriTypeOffset":I
    .local v1, "removeReferUriTypeOffset":I
    :goto_0
    const/16 v16, -0x1

    .line 3197
    .local v16, "referUriAssertedOffset":I
    if-eqz v8, :cond_6

    .line 3198
    invoke-virtual {v10, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v2, v16

    goto :goto_1

    .line 3197
    :cond_6
    move/from16 v2, v16

    .line 3201
    .end local v16    # "referUriAssertedOffset":I
    .local v2, "referUriAssertedOffset":I
    :goto_1
    const/16 v16, -0x1

    .line 3202
    .local v16, "useAnonymousUpdateOffset":I
    if-eqz v9, :cond_7

    .line 3203
    invoke-virtual {v10, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v3, v16

    goto :goto_2

    .line 3202
    :cond_7
    move/from16 v3, v16

    .line 3206
    .end local v16    # "useAnonymousUpdateOffset":I
    .local v3, "useAnonymousUpdateOffset":I
    :goto_2
    array-length v5, v4

    .line 3207
    .local v5, "lenOfParticipants":I
    new-array v6, v5, [I

    .line 3208
    .local v6, "participantOffsetArray":[I
    const/16 v16, 0x0

    move/from16 v7, v16

    .local v7, "i":I
    :goto_3
    if-ge v7, v5, :cond_8

    .line 3209
    move/from16 v16, v5

    .end local v5    # "lenOfParticipants":I
    .local v16, "lenOfParticipants":I
    aget-object v5, v4, v7

    invoke-virtual {v10, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    aput v5, v6, v7

    .line 3208
    add-int/lit8 v7, v7, 0x1

    move/from16 v5, v16

    goto :goto_3

    .end local v16    # "lenOfParticipants":I
    .restart local v5    # "lenOfParticipants":I
    :cond_8
    move/from16 v16, v5

    .line 3212
    .end local v5    # "lenOfParticipants":I
    .end local v7    # "i":I
    .restart local v16    # "lenOfParticipants":I
    invoke-static {v10, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->createParticipantsVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v5

    .line 3214
    .local v5, "participantsOffset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->startRequestMakeConfCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3216
    const/4 v7, -0x1

    if-eq v3, v7, :cond_9

    .line 3217
    invoke-static {v10, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addUseAnonymousUpdate(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3220
    :cond_9
    if-eq v2, v7, :cond_a

    .line 3221
    invoke-static {v10, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addReferuriAsserted(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3224
    :cond_a
    if-eq v15, v7, :cond_b

    .line 3225
    invoke-static {v10, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addReferuriType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3228
    :cond_b
    if-eq v1, v7, :cond_c

    .line 3229
    invoke-static {v10, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addRemoveReferuriType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3232
    :cond_c
    if-eq v14, v7, :cond_d

    .line 3233
    invoke-static {v10, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addOrigUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3236
    :cond_d
    invoke-static {v10, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3238
    if-eq v13, v7, :cond_e

    .line 3239
    invoke-static {v10, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addDialogType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3242
    :cond_e
    if-eq v12, v7, :cond_f

    .line 3243
    invoke-static {v10, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addEventSubscribe(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3246
    :cond_f
    const/4 v7, 0x1

    invoke-static {v10, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addConfType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3247
    move/from16 v7, p3

    invoke-static {v10, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addCallType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3248
    move/from16 v18, v1

    move/from16 v1, p12

    .end local v1    # "removeReferUriTypeOffset":I
    .local v18, "removeReferUriTypeOffset":I
    invoke-static {v10, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addSupportPrematureEnd(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 3250
    const/4 v1, -0x1

    if-eq v11, v1, :cond_10

    .line 3251
    invoke-static {v10, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addConfuri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3254
    :cond_10
    move/from16 v17, v2

    .end local v2    # "referUriAssertedOffset":I
    .local v17, "referUriAssertedOffset":I
    int-to-long v1, v0

    invoke-static {v10, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3255
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->endRequestMakeConfCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3257
    .local v1, "makeConfCallOffset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3258
    const/16 v2, 0xd1

    invoke-static {v10, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3259
    const/16 v2, 0x1e

    invoke-static {v10, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3260
    invoke-static {v10, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3262
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3264
    .local v2, "requestOffSet":I
    move-object/from16 v0, p0

    move/from16 v19, v1

    move-object/from16 v1, p13

    .end local v1    # "makeConfCallOffset":I
    .local v19, "makeConfCallOffset":I
    invoke-direct {v0, v10, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3265
    return-void
.end method

.method public configCall(IZZZ)V
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "ttySessionRequired"    # Z
    .param p3, "rttSessionRequired"    # Z
    .param p4, "automode"    # Z

    .line 3896
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "configCall: ttySessionRequired "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " rttSessionRequired "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " automode "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3899
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3901
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/CallConfig;->startCallConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3902
    invoke-static {v0, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/CallConfig;->addTtySessionRequired(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 3903
    invoke-static {v0, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/CallConfig;->addAutomaticMode(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 3904
    invoke-static {v0, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/CallConfig;->addRttSessionRequired(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 3905
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/CallConfig;->endCallConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3907
    .local v1, "configOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->startRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3908
    const/4 v2, 0x3

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfigType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3909
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfig(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3910
    int-to-long v2, p1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3912
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->endRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3914
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3915
    const/16 v3, 0x65

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3916
    const/4 v3, 0x1

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3917
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3919
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 3920
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3921
    return-void
.end method

.method public configRCS(IIILjava/lang/String;ZLjava/lang/String;ZLjava/lang/String;IZZ)V
    .locals 17
    .param p1, "phoneId"    # I
    .param p2, "ftchunksize"    # I
    .param p3, "ishchunksize"    # I
    .param p4, "confUri"    # Ljava/lang/String;
    .param p5, "isMsrpCema"    # Z
    .param p6, "donwloadsPath"    # Ljava/lang/String;
    .param p7, "isConfSubscribeEnabled"    # Z
    .param p8, "exploderUri"    # Ljava/lang/String;
    .param p9, "pagerModeLimit"    # I
    .param p10, "useMsrpDiscardPort"    # Z
    .param p11, "isAggrImdnSupported"    # Z

    .line 3992
    move/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p5

    move-object/from16 v4, p6

    move/from16 v5, p7

    move-object/from16 v6, p8

    move/from16 v7, p9

    move/from16 v8, p10

    move/from16 v9, p11

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "configRCS: chunksize = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " / "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", confuri = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3993
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", is msrp cema = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, ", downloads path = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", conf.subscribe enabled = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, ", exploderUri = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", pagerModeLimit = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", useMsrpDiscardPort = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, ", aggr.imdn supported = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 3992
    const-string v11, "StackIF"

    invoke-static {v11, v0, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4003
    new-instance v10, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v11, 0x0

    invoke-direct {v10, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4005
    .local v10, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    move-object/from16 v11, p4

    invoke-virtual {v10, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 4006
    .local v12, "uriOffset":I
    invoke-virtual {v10, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 4007
    .local v13, "pathOffset":I
    invoke-virtual {v10, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 4008
    .local v14, "exUriOffset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->startRcsConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4009
    int-to-long v8, v1

    invoke-static {v10, v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addRcsFtChunkSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4010
    int-to-long v8, v2

    invoke-static {v10, v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addRcsIshChunkSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4011
    invoke-static {v10, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addConfUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4012
    invoke-static {v10, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addIsMsrpCema(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 4013
    invoke-static {v10, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addDownloadsPath(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4014
    invoke-static {v10, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addIsConfSubscribeEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 4015
    invoke-static {v10, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addExploderUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4016
    int-to-long v8, v7

    invoke-static {v10, v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addPagerModeSizeLimit(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4017
    move/from16 v8, p10

    invoke-static {v10, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addUseMsrpDiscardPort(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 4018
    move/from16 v9, p11

    invoke-static {v10, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addIsAggrImdnSupported(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 4019
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->endRcsConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v15

    .line 4021
    .local v15, "configOffset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->startRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4022
    const/4 v1, 0x4

    invoke-static {v10, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfigType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4023
    invoke-static {v10, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfig(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4024
    int-to-long v1, v0

    invoke-static {v10, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4025
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->endRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4027
    .local v1, "reqOffset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4028
    const/16 v2, 0x65

    invoke-static {v10, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4029
    const/4 v2, 0x1

    invoke-static {v10, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4030
    invoke-static {v10, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4032
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4033
    .local v2, "requestOffSet":I
    const/4 v0, 0x0

    move/from16 v16, v1

    move-object/from16 v1, p0

    .end local v1    # "reqOffset":I
    .local v16, "reqOffset":I
    invoke-direct {v1, v10, v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4034
    return-void
.end method

.method public configRCSOff(ILjava/lang/String;)V
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "suspenduser"    # Ljava/lang/String;

    .line 3964
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "configRCS: suspenduser = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3966
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3968
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v0, p2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 3969
    .local v1, "userOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->startRcsConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3970
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addSuspendUser(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3971
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->endRcsConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3973
    .local v2, "configOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->startRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3974
    const/4 v3, 0x4

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfigType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3975
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfig(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3976
    int-to-long v3, p1

    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3977
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->endRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 3979
    .local v3, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3980
    const/16 v4, 0x65

    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3981
    const/4 v4, 0x1

    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3982
    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3984
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 3985
    .local v4, "requestOffSet":I
    const/4 v5, 0x0

    invoke-direct {p0, v0, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3986
    return-void
.end method

.method public configRegistration(ILjava/lang/String;)V
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "imei"    # Ljava/lang/String;

    .line 4114
    if-nez p2, :cond_0

    .line 4115
    const-string v0, "StackIF"

    const-string v1, "configRegistration: no imei"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 4116
    return-void

    .line 4120
    :cond_0
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4122
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-direct {p0, p1, v0, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->imeiReq(ILcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/String;)I

    move-result v1

    .line 4124
    .local v1, "regioffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4125
    const/16 v2, 0x65

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4127
    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4128
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4130
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4132
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4133
    return-void
.end method

.method public configSrvcc(II)V
    .locals 4
    .param p1, "phone_id"    # I
    .param p2, "version"    # I

    .line 3924
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "StackIF["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "configSrvcc():  mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3926
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3928
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateSrvccVersion;->startRequestUpdateSrvccVersion(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3929
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateSrvccVersion;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3930
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateSrvccVersion;->addVersion(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3931
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateSrvccVersion;->endRequestUpdateSrvccVersion(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3934
    .local v1, "setSrvccVersion":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3935
    const/16 v2, 0x71

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3936
    const/16 v2, 0xa

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3937
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3938
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3940
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3941
    return-void
.end method

.method public createUA(Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;Landroid/os/Message;)V
    .locals 3
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;
    .param p2, "result"    # Landroid/os/Message;

    .line 1157
    const-string v0, "StackIF"

    const-string v1, "createUA:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1159
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1161
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->addUaCreationReq(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;)I

    move-result v1

    .line 1163
    .local v1, "uaCreation":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1164
    const/16 v2, 0x66

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1166
    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1167
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1169
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1171
    .local v2, "requestOffSet":I
    invoke-direct {p0, v0, v2, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1172
    return-void
.end method

.method public deleteTcpClientSocket(I)V
    .locals 4
    .param p1, "handle"    # I

    .line 2795
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deleteTcpClientSocket: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2797
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2799
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDeleteTcpClientSocket;->startRequestDeleteTcpClientSocket(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2800
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDeleteTcpClientSocket;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2801
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDeleteTcpClientSocket;->endRequestDeleteTcpClientSocket(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2802
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2803
    const/16 v2, 0x514

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2804
    const/16 v2, 0x8

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2805
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2807
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2809
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2810
    return-void
.end method

.method public deleteUA(ILandroid/os/Message;)V
    .locals 3
    .param p1, "handle"    # I
    .param p2, "result"    # Landroid/os/Message;

    .line 1178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deleteUA: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1181
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1183
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    int-to-long v1, p1

    invoke-direct {p0, v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->deleteUaReq(Lcom/google/flatbuffers/FlatBufferBuilder;J)I

    move-result v1

    .line 1185
    .local v1, "uaDeletion":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1186
    const/16 v2, 0x67

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1188
    const/4 v2, 0x3

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1189
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1191
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1193
    .local v2, "requestOffSet":I
    invoke-direct {p0, v0, v2, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1194
    return-void
.end method

.method public deregister(IZLandroid/os/Message;)V
    .locals 3
    .param p1, "handle"    # I
    .param p2, "local"    # Z
    .param p3, "result"    # Landroid/os/Message;

    .line 2710
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deregister: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2713
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2714
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->startRequestRegistration(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2715
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2716
    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addPcscfPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2717
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addRegExp(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2718
    xor-int/lit8 v1, p2, 0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->addIsExplicitDeregi(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 2719
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRegistration;->endRequestRegistration(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2721
    .local v1, "regReqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2722
    const/16 v2, 0x68

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2723
    const/4 v2, 0x4

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2724
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2726
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2728
    .local v2, "requestOffSet":I
    invoke-direct {p0, v0, v2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2729
    return-void
.end method

.method public dump()V
    .locals 5

    .line 5750
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->checkLogEnable()Z

    move-result v0

    const-string v1, "StackIF"

    if-eqz v0, :cond_1

    .line 5751
    const/4 v0, 0x0

    const-string v2, "Dump of IMS Stack:"

    invoke-static {v1, v2, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 5752
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 5753
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mStackDumpData:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/DumpRequest;

    .line 5754
    .local v3, "dump":Lcom/sec/internal/ims/imsservice/handler/secims/DumpRequest;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/DumpRequest;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 5755
    .end local v3    # "dump":Lcom/sec/internal/ims/imsservice/handler/secims/DumpRequest;
    goto :goto_0

    .line 5756
    :cond_0
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 5759
    :cond_1
    const-string v0, "Dump of IMS SIP messages history:"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 5760
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 5761
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSipHistory:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;

    .line 5762
    .local v2, "sip":Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 5763
    .end local v2    # "sip":Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;
    goto :goto_1

    .line 5764
    :cond_2
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 5765
    return-void
.end method

.method public endCall(IILcom/sec/internal/ims/util/SipReason;Landroid/os/Message;)V
    .locals 8
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "reason"    # Lcom/sec/internal/ims/util/SipReason;
    .param p4, "result"    # Landroid/os/Message;

    .line 2813
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "endCall: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " reason "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2816
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2818
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 2819
    .local v1, "endReasonOffset":I
    const/4 v2, -0x1

    if-eqz p3, :cond_4

    .line 2821
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getProtocol()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 2822
    .local v3, "protoOffset":I
    const/4 v4, -0x1

    .line 2823
    .local v4, "textOffset":I
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getText()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 2824
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 2826
    :cond_0
    const/4 v5, -0x1

    .line 2827
    .local v5, "extOffset":I
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getExtensions()[Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 2828
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getExtensions()[Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 2829
    .local v6, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    invoke-direct {p0, v0, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getStringOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I

    move-result-object v7

    .line 2830
    .local v7, "extList":[I
    invoke-static {v0, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall_/EndReason;->createExtensionVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v5

    .line 2833
    .end local v6    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "extList":[I
    :cond_1
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall_/EndReason;->startEndReason(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2834
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->isLocalRelease()Z

    move-result v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall_/EndReason;->addIsLocalRelease(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 2835
    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall_/EndReason;->addProtocol(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2836
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getCause()I

    move-result v6

    int-to-long v6, v6

    invoke-static {v0, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall_/EndReason;->addCause(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2837
    if-eq v4, v2, :cond_2

    .line 2838
    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall_/EndReason;->addText(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2840
    :cond_2
    if-eq v5, v2, :cond_3

    .line 2841
    invoke-static {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall_/EndReason;->addExtension(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2843
    :cond_3
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall_/EndReason;->endEndReason(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2846
    .end local v3    # "protoOffset":I
    .end local v4    # "textOffset":I
    .end local v5    # "extOffset":I
    :cond_4
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall;->startRequestEndCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2847
    int-to-long v3, p2

    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2848
    if-eq v1, v2, :cond_5

    .line 2849
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall;->addEndReason(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2851
    :cond_5
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEndCall;->endRequestEndCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2852
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2853
    const/16 v3, 0xca

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2854
    const/16 v3, 0xe

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2855
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2857
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2859
    .local v3, "requestOffSet":I
    invoke-direct {p0, v0, v3, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2860
    return-void
.end method

.method public extendToConfCall(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 24
    .param p1, "handle"    # I
    .param p2, "confuri"    # Ljava/lang/String;
    .param p3, "callType"    # I
    .param p4, "eventSubscribe"    # Ljava/lang/String;
    .param p5, "dialogType"    # Ljava/lang/String;
    .param p6, "participants"    # [Ljava/lang/String;
    .param p7, "sessId"    # I
    .param p8, "origUri"    # Ljava/lang/String;
    .param p9, "referUriType"    # Ljava/lang/String;
    .param p10, "removeReferUriType"    # Ljava/lang/String;
    .param p11, "referUriAsserted"    # Ljava/lang/String;
    .param p12, "useAnonymousUpdate"    # Ljava/lang/String;
    .param p13, "supportPrematureEnd"    # Z

    .line 3274
    move/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move/from16 v5, p7

    move-object/from16 v6, p8

    move-object/from16 v7, p9

    move-object/from16 v8, p10

    move-object/from16 v9, p11

    move-object/from16 v10, p12

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "extendToConfCall: handle "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " confUri "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " subscribe "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " dialogType "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " currSession "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "StackIF"

    invoke-static {v12, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3277
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "participants: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p6 .. p6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3280
    new-instance v11, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v12, 0x0

    invoke-direct {v11, v12}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3282
    .local v11, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v13, -0x1

    .line 3283
    .local v13, "confUriOffset":I
    if-eqz v1, :cond_0

    .line 3284
    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 3287
    :cond_0
    const/4 v14, -0x1

    .line 3288
    .local v14, "eventSubscribeOffset":I
    if-eqz v2, :cond_1

    .line 3289
    invoke-virtual {v11, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 3292
    :cond_1
    const/4 v15, -0x1

    .line 3293
    .local v15, "dialogTypeOffset":I
    if-eqz v3, :cond_2

    .line 3294
    invoke-virtual {v11, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 3297
    :cond_2
    const/16 v16, -0x1

    .line 3298
    .local v16, "origUriOffset":I
    if-eqz v6, :cond_3

    .line 3299
    invoke-virtual {v11, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v17, v16

    goto :goto_0

    .line 3298
    :cond_3
    move/from16 v17, v16

    .line 3302
    .end local v16    # "origUriOffset":I
    .local v17, "origUriOffset":I
    :goto_0
    const/16 v16, -0x1

    .line 3303
    .local v16, "referUriTypeOffset":I
    if-eqz v7, :cond_4

    .line 3304
    invoke-virtual {v11, v7}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v18, v16

    goto :goto_1

    .line 3303
    :cond_4
    move/from16 v18, v16

    .line 3307
    .end local v16    # "referUriTypeOffset":I
    .local v18, "referUriTypeOffset":I
    :goto_1
    const/16 v16, -0x1

    .line 3308
    .local v16, "removeReferUriTypeOffset":I
    if-eqz v8, :cond_5

    .line 3309
    invoke-virtual {v11, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v19, v16

    goto :goto_2

    .line 3308
    :cond_5
    move/from16 v19, v16

    .line 3312
    .end local v16    # "removeReferUriTypeOffset":I
    .local v19, "removeReferUriTypeOffset":I
    :goto_2
    const/16 v16, -0x1

    .line 3313
    .local v16, "referUriAssertedOffset":I
    if-eqz v9, :cond_6

    .line 3314
    invoke-virtual {v11, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v20, v16

    goto :goto_3

    .line 3313
    :cond_6
    move/from16 v20, v16

    .line 3317
    .end local v16    # "referUriAssertedOffset":I
    .local v20, "referUriAssertedOffset":I
    :goto_3
    const/16 v16, -0x1

    .line 3318
    .local v16, "useAnonymousUpdateOffset":I
    if-eqz v10, :cond_7

    .line 3319
    invoke-virtual {v11, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v21, v16

    goto :goto_4

    .line 3318
    :cond_7
    move/from16 v21, v16

    .line 3322
    .end local v16    # "useAnonymousUpdateOffset":I
    .local v21, "useAnonymousUpdateOffset":I
    :goto_4
    array-length v12, v4

    .line 3323
    .local v12, "lenOfParticipants":I
    new-array v1, v12, [I

    .line 3324
    .local v1, "participantOffsetArray":[I
    const/16 v22, 0x0

    move/from16 v2, v22

    .local v2, "i":I
    :goto_5
    if-ge v2, v12, :cond_8

    .line 3325
    aget-object v3, v4, v2

    invoke-virtual {v11, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    aput v3, v1, v2

    .line 3324
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v3, p5

    goto :goto_5

    .line 3328
    .end local v2    # "i":I
    :cond_8
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->createParticipantsVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v2

    .line 3330
    .local v2, "participantsOffset":I
    const/4 v3, 0x1

    move-object/from16 v22, v1

    .end local v1    # "participantOffsetArray":[I
    .local v22, "participantOffsetArray":[I
    new-array v1, v3, [I

    const/16 v16, 0x0

    aput v5, v1, v16

    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->createSessionIdVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v1

    .line 3334
    .local v1, "sessionIdOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->startRequestMakeConfCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3336
    const/4 v3, -0x1

    move/from16 v4, v21

    .end local v21    # "useAnonymousUpdateOffset":I
    .local v4, "useAnonymousUpdateOffset":I
    if-eq v4, v3, :cond_9

    .line 3337
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addUseAnonymousUpdate(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3340
    :cond_9
    move/from16 v21, v4

    move/from16 v4, v20

    .end local v20    # "referUriAssertedOffset":I
    .local v4, "referUriAssertedOffset":I
    .restart local v21    # "useAnonymousUpdateOffset":I
    if-eq v4, v3, :cond_a

    .line 3341
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addReferuriAsserted(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3344
    :cond_a
    move/from16 v20, v4

    move/from16 v4, v18

    .end local v18    # "referUriTypeOffset":I
    .local v4, "referUriTypeOffset":I
    .restart local v20    # "referUriAssertedOffset":I
    if-eq v4, v3, :cond_b

    .line 3345
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addReferuriType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3348
    :cond_b
    move/from16 v18, v4

    move/from16 v4, v19

    .end local v19    # "removeReferUriTypeOffset":I
    .local v4, "removeReferUriTypeOffset":I
    .restart local v18    # "referUriTypeOffset":I
    if-eq v4, v3, :cond_c

    .line 3349
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addRemoveReferuriType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3352
    :cond_c
    move/from16 v19, v4

    move/from16 v4, v17

    .end local v17    # "origUriOffset":I
    .local v4, "origUriOffset":I
    .restart local v19    # "removeReferUriTypeOffset":I
    if-eq v4, v3, :cond_d

    .line 3353
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addOrigUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3356
    :cond_d
    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3357
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3359
    if-eq v15, v3, :cond_e

    .line 3360
    invoke-static {v11, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addDialogType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3363
    :cond_e
    if-eq v14, v3, :cond_f

    .line 3364
    invoke-static {v11, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addEventSubscribe(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3367
    :cond_f
    const/4 v3, 0x1

    invoke-static {v11, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addConfType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3368
    move/from16 v3, p3

    invoke-static {v11, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addCallType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3369
    move/from16 v16, v1

    move/from16 v1, p13

    .end local v1    # "sessionIdOffset":I
    .local v16, "sessionIdOffset":I
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addSupportPrematureEnd(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 3371
    const/4 v1, -0x1

    if-eq v13, v1, :cond_10

    .line 3372
    invoke-static {v11, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addConfuri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3375
    :cond_10
    move/from16 v17, v2

    .end local v2    # "participantsOffset":I
    .local v17, "participantsOffset":I
    int-to-long v1, v0

    invoke-static {v11, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3376
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->endRequestMakeConfCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3378
    .local v1, "makeConfCallOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3379
    const/16 v2, 0xde

    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3380
    const/16 v2, 0x1e

    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3381
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3383
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3385
    .local v2, "requestOffSet":I
    const/4 v0, 0x0

    move/from16 v23, v1

    move-object/from16 v1, p0

    .end local v1    # "makeConfCallOffset":I
    .local v23, "makeConfCallOffset":I
    invoke-direct {v1, v11, v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3386
    return-void
.end method

.method public handleCmcCsfb(II)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I

    .line 3878
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3880
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHandleCmcCsfb;->startRequestHandleCmcCsfb(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3881
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHandleCmcCsfb;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3882
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHandleCmcCsfb;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3883
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHandleCmcCsfb;->endRequestHandleCmcCsfb(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3885
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3886
    const/16 v2, 0xee

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3887
    const/16 v2, 0x58

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3888
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3890
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3892
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3893
    return-void
.end method

.method public handleDtmf(IIIIILandroid/os/Message;)V
    .locals 3
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "code"    # I
    .param p4, "mode"    # I
    .param p5, "operation"    # I
    .param p6, "result"    # Landroid/os/Message;

    .line 3630
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleDtmf: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " code "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mode "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " operation "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3633
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3635
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHandleDtmf;->startRequestHandleDtmf(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3636
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHandleDtmf;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3637
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHandleDtmf;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3638
    int-to-long v1, p3

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHandleDtmf;->addCode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3639
    int-to-long v1, p4

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHandleDtmf;->addMode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3640
    int-to-long v1, p5

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHandleDtmf;->addOperation(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3641
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHandleDtmf;->endRequestHandleDtmf(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3643
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3644
    const/16 v2, 0xcf

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3645
    const/16 v2, 0x5c

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3646
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3648
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3650
    .local v2, "requestOffSet":I
    invoke-direct {p0, v0, v2, p6}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3651
    return-void
.end method

.method public holdCall(IILandroid/os/Message;)V
    .locals 3
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "result"    # Landroid/os/Message;

    .line 2893
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "holdCall: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2895
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2897
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHoldCall;->startRequestHoldCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2898
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHoldCall;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2899
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHoldCall;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2900
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHoldCall;->endRequestHoldCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2902
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2903
    const/16 v2, 0xcb

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2904
    const/16 v2, 0x11

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2905
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2907
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2909
    .local v2, "requestOffSet":I
    invoke-direct {p0, v0, v2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2910
    return-void
.end method

.method public holdVideo(IILandroid/os/Message;)V
    .locals 3
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "result"    # Landroid/os/Message;

    .line 2935
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "holdVideo: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2937
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2939
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHoldVideo;->startRequestHoldVideo(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2940
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHoldVideo;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2941
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHoldVideo;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2942
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHoldVideo;->endRequestHoldVideo(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2944
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2945
    const/16 v2, 0xdb

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2946
    const/16 v2, 0x19

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2947
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2949
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2951
    .local v2, "requestOffSet":I
    invoke-direct {p0, v0, v2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2952
    return-void
.end method

.method public initMediaJni(Ljava/lang/Object;)V
    .locals 0
    .param p1, "mediaJni"    # Ljava/lang/Object;

    .line 479
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->initStack(Ljava/lang/Object;)V

    .line 480
    return-void
.end method

.method public makeCall(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;ZLjava/util/List;ILandroid/os/Bundle;Landroid/os/Message;)V
    .locals 26
    .param p1, "handle"    # I
    .param p2, "destUri"    # Ljava/lang/String;
    .param p3, "origUri"    # Ljava/lang/String;
    .param p4, "type"    # I
    .param p5, "dispName"    # Ljava/lang/String;
    .param p6, "dialedNumber"    # Ljava/lang/String;
    .param p7, "ecscf"    # Ljava/lang/String;
    .param p8, "port"    # I
    .param p9, "ac"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    .param p10, "cli"    # Ljava/lang/String;
    .param p11, "pEmergencyInfoOfAtt"    # Ljava/lang/String;
    .param p13, "alertInfo"    # Ljava/lang/String;
    .param p14, "isLteEpsOnlyAttached"    # Z
    .param p16, "mdecBoundSessionId"    # I
    .param p17, "composerData"    # Landroid/os/Bundle;
    .param p18, "result"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Landroid/os/Bundle;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 2524
    .local p12, "additionalSipHeaders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .local p15, "p2p":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p10

    move-object/from16 v9, p11

    move-object/from16 v10, p12

    move-object/from16 v11, p13

    move/from16 v12, p14

    move-object/from16 v13, p15

    move/from16 v14, p16

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "makeCall: handle "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " destUri "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2525
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " origUri "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2526
    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " type "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " dispName "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " ecscf "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " cli "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " PEmergencyInfoOfAtt "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " alertInfo "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " isLteEpsOnlyAttached "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " p2p "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2531
    if-eqz v13, :cond_0

    invoke-virtual/range {p15 .. p15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_0
    const-string v6, "null"

    :goto_0
    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " mdecBoundSessionId "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2524
    const-string v15, "StackIF"

    invoke-static {v15, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2534
    new-instance v6, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v14, 0x0

    invoke-direct {v6, v14}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2536
    .local v6, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/16 v16, -0x1

    .line 2537
    .local v16, "origUriOffset":I
    if-eqz v3, :cond_1

    .line 2538
    invoke-virtual {v6, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v17, v16

    goto :goto_1

    .line 2537
    :cond_1
    move/from16 v17, v16

    .line 2541
    .end local v16    # "origUriOffset":I
    .local v17, "origUriOffset":I
    :goto_1
    const/16 v16, -0x1

    .line 2542
    .local v16, "destUriOffset":I
    if-eqz v2, :cond_2

    .line 2543
    invoke-virtual {v6, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v18, v16

    goto :goto_2

    .line 2542
    :cond_2
    move/from16 v18, v16

    .line 2546
    .end local v16    # "destUriOffset":I
    .local v18, "destUriOffset":I
    :goto_2
    const/16 v16, -0x1

    .line 2547
    .local v16, "acoffset":I
    if-eqz p9, :cond_7

    .line 2549
    const/16 v20, -0x1

    .line 2550
    .local v20, "mimeOffset":I
    invoke-virtual/range {p9 .. p9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->mimeType()Ljava/lang/String;

    move-result-object v21

    if-eqz v21, :cond_3

    .line 2551
    invoke-virtual/range {p9 .. p9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->mimeType()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v20

    move/from16 v14, v20

    goto :goto_3

    .line 2550
    :cond_3
    move/from16 v14, v20

    .line 2554
    .end local v20    # "mimeOffset":I
    .local v14, "mimeOffset":I
    :goto_3
    const/16 v20, -0x1

    .line 2555
    .local v20, "xmlStringOffset":I
    invoke-virtual/range {p9 .. p9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->contents()Ljava/lang/String;

    move-result-object v22

    if-eqz v22, :cond_4

    .line 2556
    invoke-virtual/range {p9 .. p9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->contents()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v20

    move/from16 v2, v20

    goto :goto_4

    .line 2555
    :cond_4
    move/from16 v2, v20

    .line 2559
    .end local v20    # "xmlStringOffset":I
    .local v2, "xmlStringOffset":I
    :goto_4
    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->startAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2560
    const/4 v3, -0x1

    if-eq v14, v3, :cond_5

    .line 2561
    invoke-static {v6, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->addMimeType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2564
    :cond_5
    if-eq v2, v3, :cond_6

    .line 2565
    invoke-static {v6, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->addContents(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2567
    :cond_6
    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->endAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    move/from16 v2, v16

    goto :goto_5

    .line 2547
    .end local v2    # "xmlStringOffset":I
    .end local v14    # "mimeOffset":I
    :cond_7
    move/from16 v2, v16

    .line 2569
    .end local v16    # "acoffset":I
    .local v2, "acoffset":I
    :goto_5
    move-object/from16 v3, p17

    invoke-direct {v0, v3, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->prepareComposerData(Landroid/os/Bundle;Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v14

    .line 2570
    .local v14, "composerOffset":I
    const/16 v16, -0x1

    .line 2571
    .local v16, "pairOffset":I
    if-eqz v10, :cond_9

    .line 2572
    const-string v3, "additional header present"

    invoke-static {v15, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2573
    invoke-direct {v0, v6, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/util/HashMap;)Ljava/util/List;

    move-result-object v3

    .line 2574
    .local v3, "pairList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 2575
    .local v0, "pairOffsetArr":[I
    const/16 v20, 0x0

    .line 2576
    .local v20, "i":I
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_6
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_8

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Ljava/lang/Integer;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Integer;->intValue()I

    move-result v23

    .line 2577
    .local v23, "pair":I
    add-int/lit8 v24, v20, 0x1

    .end local v20    # "i":I
    .local v24, "i":I
    aput v23, v0, v20

    .line 2578
    .end local v23    # "pair":I
    move/from16 v20, v24

    goto :goto_6

    .line 2579
    .end local v24    # "i":I
    .restart local v20    # "i":I
    :cond_8
    invoke-static {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->createPairVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v16

    move/from16 v0, v16

    goto :goto_7

    .line 2571
    .end local v0    # "pairOffsetArr":[I
    .end local v3    # "pairList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v20    # "i":I
    :cond_9
    move/from16 v0, v16

    .line 2581
    .end local v16    # "pairOffset":I
    .local v0, "pairOffset":I
    :goto_7
    const/4 v3, -0x1

    .line 2582
    .local v3, "siphdrOffset":I
    if-eqz v10, :cond_a

    .line 2583
    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->startExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2584
    invoke-static {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->addPair(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2585
    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->endExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2588
    :cond_a
    const/16 v16, -0x1

    .line 2589
    .local v16, "ecscfOffset":I
    move/from16 v20, v0

    .end local v0    # "pairOffset":I
    .local v20, "pairOffset":I
    const/4 v0, 0x1

    if-eqz v7, :cond_b

    .line 2590
    invoke-virtual {v6, v7}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v22

    .line 2591
    .local v22, "ecscfAddrOffset":I
    new-array v7, v0, [I

    .line 2592
    .local v7, "ecscfOffSetList":[I
    const/16 v19, 0x0

    aput v22, v7, v19

    .line 2593
    invoke-static {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->createEcscfListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v16

    move/from16 v7, v16

    goto :goto_8

    .line 2589
    .end local v7    # "ecscfOffSetList":[I
    .end local v22    # "ecscfAddrOffset":I
    :cond_b
    move/from16 v7, v16

    .line 2596
    .end local v16    # "ecscfOffset":I
    .local v7, "ecscfOffset":I
    :goto_8
    const/16 v16, -0x1

    .line 2597
    .local v16, "cliOffset":I
    if-eqz v8, :cond_c

    .line 2598
    invoke-virtual {v6, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v25, v16

    goto :goto_9

    .line 2597
    :cond_c
    move/from16 v25, v16

    .line 2601
    .end local v16    # "cliOffset":I
    .local v25, "cliOffset":I
    :goto_9
    const/16 v16, -0x1

    .line 2602
    .local v16, "dispNameOffset":I
    if-eqz v5, :cond_e

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v22

    if-lez v22, :cond_e

    .line 2603
    const-string v0, "<PhotoRing>"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 2604
    const-string v0, "PhotoRing is set"

    invoke-static {v15, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2605
    invoke-virtual {v6, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    .line 2606
    const/4 v0, 0x0

    move-object v5, v0

    move/from16 v0, v16

    .end local p5    # "dispName":Ljava/lang/String;
    .local v0, "dispName":Ljava/lang/String;
    goto :goto_a

    .line 2608
    .end local v0    # "dispName":Ljava/lang/String;
    .restart local p5    # "dispName":Ljava/lang/String;
    :cond_d
    invoke-virtual {v6, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v0, v16

    goto :goto_a

    .line 2612
    :cond_e
    move/from16 v0, v16

    .end local v16    # "dispNameOffset":I
    .end local p5    # "dispName":Ljava/lang/String;
    .local v0, "dispNameOffset":I
    .local v5, "dispName":Ljava/lang/String;
    :goto_a
    const/16 v16, -0x1

    .line 2613
    .local v16, "alertInfoOffset":I
    if-eqz v11, :cond_f

    invoke-virtual/range {p13 .. p13}, Ljava/lang/String;->length()I

    move-result v23

    if-lez v23, :cond_f

    .line 2614
    invoke-virtual {v6, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move-object/from16 p5, v5

    move/from16 v5, v16

    goto :goto_b

    .line 2617
    :cond_f
    move-object/from16 p5, v5

    move/from16 v5, v16

    .end local v16    # "alertInfoOffset":I
    .local v5, "alertInfoOffset":I
    .restart local p5    # "dispName":Ljava/lang/String;
    :goto_b
    const/16 v16, -0x1

    .line 2618
    .local v16, "dialedNumberOffset":I
    move-object/from16 v8, p6

    if-eqz v8, :cond_10

    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v23

    if-lez v23, :cond_10

    .line 2619
    invoke-virtual {v6, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v8, v16

    goto :goto_c

    .line 2622
    :cond_10
    move/from16 v8, v16

    .end local v16    # "dialedNumberOffset":I
    .local v8, "dialedNumberOffset":I
    :goto_c
    const/16 v16, -0x1

    .line 2623
    .local v16, "pEmergencyInfoOfAttOffset":I
    if-eqz v9, :cond_11

    invoke-virtual/range {p11 .. p11}, Ljava/lang/String;->length()I

    move-result v23

    if-lez v23, :cond_11

    .line 2624
    invoke-virtual {v6, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v9, v16

    goto :goto_d

    .line 2627
    :cond_11
    move/from16 v9, v16

    .end local v16    # "pEmergencyInfoOfAttOffset":I
    .local v9, "pEmergencyInfoOfAttOffset":I
    :goto_d
    const/16 v16, -0x1

    .line 2628
    .local v16, "p2pListOffset":I
    if-eqz v13, :cond_13

    invoke-interface/range {p15 .. p15}, Ljava/util/List;->size()I

    move-result v23

    if-lez v23, :cond_13

    .line 2629
    invoke-interface/range {p15 .. p15}, Ljava/util/List;->size()I

    move-result v10

    new-array v10, v10, [I

    .line 2630
    .local v10, "p2pArr":[I
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v23, v14

    .end local v14    # "composerOffset":I
    .local v23, "composerOffset":I
    const-string/jumbo v14, "p2p.size():"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p15 .. p15}, Ljava/util/List;->size()I

    move-result v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v15, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2631
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_e
    array-length v14, v10

    if-ge v11, v14, :cond_12

    .line 2632
    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-virtual {v6, v14}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    aput v14, v10, v11

    .line 2631
    add-int/lit8 v11, v11, 0x1

    goto :goto_e

    .line 2634
    .end local v11    # "i":I
    :cond_12
    invoke-static {v6, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->createP2pListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v16

    move/from16 v10, v16

    goto :goto_f

    .line 2628
    .end local v10    # "p2pArr":[I
    .end local v23    # "composerOffset":I
    .restart local v14    # "composerOffset":I
    :cond_13
    move/from16 v23, v14

    .line 2637
    .end local v14    # "composerOffset":I
    .restart local v23    # "composerOffset":I
    move/from16 v10, v16

    .end local v16    # "p2pListOffset":I
    .local v10, "p2pListOffset":I
    :goto_f
    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->startRequestMakeCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2638
    int-to-long v14, v1

    invoke-static {v6, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2640
    move/from16 v11, v18

    const/4 v14, -0x1

    .end local v18    # "destUriOffset":I
    .local v11, "destUriOffset":I
    if-eq v11, v14, :cond_14

    .line 2641
    invoke-static {v6, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addPeeruri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2644
    :cond_14
    invoke-static {v6, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addCallType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2645
    const/4 v14, 0x1

    invoke-static {v6, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addMode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2646
    invoke-static {v6, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addCodec(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2647
    const/4 v14, 0x0

    invoke-static {v6, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addDirection(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2648
    invoke-static {v6, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addIsLteEpsOnlyAttached(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 2650
    move/from16 v14, v17

    const/4 v15, -0x1

    .end local v17    # "origUriOffset":I
    .local v14, "origUriOffset":I
    if-eq v14, v15, :cond_15

    .line 2651
    invoke-static {v6, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addOrigUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2654
    :cond_15
    if-eq v2, v15, :cond_16

    .line 2655
    invoke-static {v6, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2658
    :cond_16
    if-eq v7, v15, :cond_17

    .line 2659
    invoke-static {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addEcscfList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2662
    :cond_17
    move/from16 v15, p8

    invoke-static {v6, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addEcscfPort(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2664
    move/from16 v16, v2

    move/from16 v1, v25

    const/4 v2, -0x1

    .end local v2    # "acoffset":I
    .end local v25    # "cliOffset":I
    .local v1, "cliOffset":I
    .local v16, "acoffset":I
    if-eq v1, v2, :cond_18

    .line 2665
    invoke-static {v6, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addCli(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2668
    :cond_18
    if-eq v0, v2, :cond_19

    .line 2669
    invoke-static {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addDispName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2672
    :cond_19
    if-eq v5, v2, :cond_1a

    .line 2673
    invoke-static {v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addAlertInfo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2676
    :cond_1a
    move/from16 v2, p16

    invoke-static {v6, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addMdecBoundSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2677
    move/from16 v17, v0

    const/4 v0, -0x1

    .end local v0    # "dispNameOffset":I
    .local v17, "dispNameOffset":I
    if-eq v10, v0, :cond_1b

    .line 2678
    invoke-static {v6, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addP2pList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2681
    :cond_1b
    if-eq v8, v0, :cond_1c

    .line 2682
    invoke-static {v6, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addDialedNumber(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2685
    :cond_1c
    if-eq v9, v0, :cond_1d

    .line 2686
    invoke-static {v6, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addPEmergencyInfoOfAtt(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2689
    :cond_1d
    if-eq v3, v0, :cond_1e

    .line 2690
    invoke-static {v6, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addAdditionalSipHeaders(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2692
    :cond_1e
    move/from16 v18, v1

    move/from16 v1, v23

    .end local v23    # "composerOffset":I
    .local v1, "composerOffset":I
    .local v18, "cliOffset":I
    if-eq v1, v0, :cond_1f

    .line 2693
    invoke-static {v6, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->addComposerData(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2695
    :cond_1f
    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeCall;->endRequestMakeCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 2696
    .local v0, "callReq":I
    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2697
    move/from16 v23, v1

    .end local v1    # "composerOffset":I
    .restart local v23    # "composerOffset":I
    const/16 v1, 0xc9

    invoke-static {v6, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2698
    const/16 v1, 0xd

    invoke-static {v6, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2699
    invoke-static {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2701
    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2703
    .local v1, "requestOffSet":I
    move-object/from16 v2, p18

    move/from16 v19, v0

    move-object/from16 v0, p0

    .end local v0    # "callReq":I
    .local v19, "callReq":I
    invoke-direct {v0, v6, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2704
    return-void
.end method

.method public mergeCall(IIILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/HashMap;Landroid/os/Message;)V
    .locals 30
    .param p1, "handle"    # I
    .param p2, "sessionId1"    # I
    .param p3, "sessionId2"    # I
    .param p4, "confUri"    # Ljava/lang/String;
    .param p5, "callType"    # I
    .param p6, "eventSubscribe"    # Ljava/lang/String;
    .param p7, "dialogType"    # Ljava/lang/String;
    .param p8, "origUri"    # Ljava/lang/String;
    .param p9, "referUriType"    # Ljava/lang/String;
    .param p10, "removeReferUriType"    # Ljava/lang/String;
    .param p11, "referUriAsserted"    # Ljava/lang/String;
    .param p12, "useAnonymousUpdate"    # Ljava/lang/String;
    .param p13, "supportPrematureEnd"    # Z
    .param p15, "result"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 3022
    .local p14, "extraHeaders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p14

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "mergeCall: handle "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " session1 "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " session2 "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " confUri "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3024
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " callType "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " eventSubscribe "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " dialogType "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " origUri "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3026
    invoke-static/range {p8 .. p8}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " referUriType "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " removeReferUriType "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " referUseAsserted "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " useAnonymousUpdate "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 3022
    const-string v15, "StackIF"

    invoke-static {v15, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3032
    new-instance v14, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v15, 0x0

    invoke-direct {v14, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3034
    .local v14, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/16 v16, -0x1

    .line 3035
    .local v16, "confUriOffset":I
    if-eqz v4, :cond_0

    .line 3036
    invoke-virtual {v14, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v17, v16

    goto :goto_0

    .line 3035
    :cond_0
    move/from16 v17, v16

    .line 3039
    .end local v16    # "confUriOffset":I
    .local v17, "confUriOffset":I
    :goto_0
    const/16 v16, -0x1

    .line 3040
    .local v16, "eventSubscribeOffset":I
    if-eqz v6, :cond_1

    .line 3041
    invoke-virtual {v14, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v18, v16

    goto :goto_1

    .line 3040
    :cond_1
    move/from16 v18, v16

    .line 3044
    .end local v16    # "eventSubscribeOffset":I
    .local v18, "eventSubscribeOffset":I
    :goto_1
    const/16 v16, -0x1

    .line 3045
    .local v16, "dialogTypeOffset":I
    if-eqz v7, :cond_2

    .line 3046
    invoke-virtual {v14, v7}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v19, v16

    goto :goto_2

    .line 3045
    :cond_2
    move/from16 v19, v16

    .line 3049
    .end local v16    # "dialogTypeOffset":I
    .local v19, "dialogTypeOffset":I
    :goto_2
    const/16 v16, -0x1

    .line 3050
    .local v16, "origUriOffset":I
    if-eqz v8, :cond_3

    .line 3051
    invoke-virtual {v14, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v20, v16

    goto :goto_3

    .line 3050
    :cond_3
    move/from16 v20, v16

    .line 3054
    .end local v16    # "origUriOffset":I
    .local v20, "origUriOffset":I
    :goto_3
    const/16 v16, -0x1

    .line 3055
    .local v16, "referUriTypeOffset":I
    if-eqz v9, :cond_4

    .line 3056
    invoke-virtual {v14, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v21, v16

    goto :goto_4

    .line 3055
    :cond_4
    move/from16 v21, v16

    .line 3059
    .end local v16    # "referUriTypeOffset":I
    .local v21, "referUriTypeOffset":I
    :goto_4
    const/16 v16, -0x1

    .line 3060
    .local v16, "removeReferUriTypeOffset":I
    if-eqz v10, :cond_5

    .line 3061
    invoke-virtual {v14, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v22, v16

    goto :goto_5

    .line 3060
    :cond_5
    move/from16 v22, v16

    .line 3064
    .end local v16    # "removeReferUriTypeOffset":I
    .local v22, "removeReferUriTypeOffset":I
    :goto_5
    const/16 v16, -0x1

    .line 3065
    .local v16, "referUriAssertedOffset":I
    if-eqz v11, :cond_6

    .line 3066
    invoke-virtual {v14, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v23, v16

    goto :goto_6

    .line 3065
    :cond_6
    move/from16 v23, v16

    .line 3069
    .end local v16    # "referUriAssertedOffset":I
    .local v23, "referUriAssertedOffset":I
    :goto_6
    const/16 v16, -0x1

    .line 3070
    .local v16, "useAnonymousUpdateOffset":I
    if-eqz v12, :cond_7

    .line 3071
    invoke-virtual {v14, v12}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v24, v16

    goto :goto_7

    .line 3070
    :cond_7
    move/from16 v24, v16

    .line 3075
    .end local v16    # "useAnonymousUpdateOffset":I
    .local v24, "useAnonymousUpdateOffset":I
    :goto_7
    const/4 v4, 0x2

    new-array v4, v4, [I

    aput v3, v4, v15

    const/16 v16, 0x1

    aput v2, v4, v16

    invoke-static {v14, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->createSessionIdVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v4

    .line 3080
    .local v4, "sessionIdOffset":I
    const/16 v16, -0x1

    .line 3081
    .local v16, "pairOffset":I
    if-eqz v13, :cond_9

    .line 3082
    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/util/HashMap;)Ljava/util/List;

    move-result-object v25

    .line 3083
    .local v25, "pairList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->size()I

    move-result v15

    new-array v15, v15, [I

    .line 3084
    .local v15, "pairOffsetArr":[I
    const/16 v26, 0x0

    .line 3085
    .local v26, "i":I
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v27

    :goto_8
    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->hasNext()Z

    move-result v28

    if-eqz v28, :cond_8

    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v28

    check-cast v28, Ljava/lang/Integer;

    invoke-virtual/range {v28 .. v28}, Ljava/lang/Integer;->intValue()I

    move-result v28

    .line 3086
    .local v28, "pair":I
    add-int/lit8 v29, v26, 0x1

    .end local v26    # "i":I
    .local v29, "i":I
    aput v28, v15, v26

    .line 3087
    .end local v28    # "pair":I
    move/from16 v26, v29

    goto :goto_8

    .line 3088
    .end local v29    # "i":I
    .restart local v26    # "i":I
    :cond_8
    invoke-static {v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->createPairVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v16

    move/from16 v15, v16

    goto :goto_9

    .line 3081
    .end local v15    # "pairOffsetArr":[I
    .end local v25    # "pairList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v26    # "i":I
    :cond_9
    move/from16 v15, v16

    .line 3091
    .end local v16    # "pairOffset":I
    .local v15, "pairOffset":I
    :goto_9
    const/16 v16, -0x1

    .line 3092
    .local v16, "extraHeaderOffset":I
    if-eqz v13, :cond_a

    .line 3093
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->startExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3094
    invoke-static {v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->addPair(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3095
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->endExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    move/from16 v2, v16

    goto :goto_a

    .line 3092
    :cond_a
    move/from16 v2, v16

    .line 3098
    .end local v16    # "extraHeaderOffset":I
    .local v2, "extraHeaderOffset":I
    :goto_a
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->startRequestMakeConfCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3099
    const/4 v3, -0x1

    if-eq v2, v3, :cond_b

    .line 3100
    invoke-static {v14, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addExtraHeaders(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3103
    :cond_b
    move/from16 v16, v2

    move/from16 v2, v24

    .end local v24    # "useAnonymousUpdateOffset":I
    .local v2, "useAnonymousUpdateOffset":I
    .restart local v16    # "extraHeaderOffset":I
    if-eq v2, v3, :cond_c

    .line 3104
    invoke-static {v14, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addUseAnonymousUpdate(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3107
    :cond_c
    move/from16 v24, v2

    move/from16 v2, v23

    .end local v23    # "referUriAssertedOffset":I
    .local v2, "referUriAssertedOffset":I
    .restart local v24    # "useAnonymousUpdateOffset":I
    if-eq v2, v3, :cond_d

    .line 3108
    invoke-static {v14, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addReferuriAsserted(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3111
    :cond_d
    move/from16 v23, v2

    move/from16 v2, v21

    .end local v21    # "referUriTypeOffset":I
    .local v2, "referUriTypeOffset":I
    .restart local v23    # "referUriAssertedOffset":I
    if-eq v2, v3, :cond_e

    .line 3112
    invoke-static {v14, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addReferuriType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3115
    :cond_e
    move/from16 v21, v2

    move/from16 v2, v22

    .end local v22    # "removeReferUriTypeOffset":I
    .local v2, "removeReferUriTypeOffset":I
    .restart local v21    # "referUriTypeOffset":I
    if-eq v2, v3, :cond_f

    .line 3116
    invoke-static {v14, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addRemoveReferuriType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3119
    :cond_f
    move/from16 v22, v2

    move/from16 v2, v20

    .end local v20    # "origUriOffset":I
    .local v2, "origUriOffset":I
    .restart local v22    # "removeReferUriTypeOffset":I
    if-eq v2, v3, :cond_10

    .line 3120
    invoke-static {v14, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addOrigUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3123
    :cond_10
    invoke-static {v14, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3125
    move/from16 v20, v2

    move/from16 v2, v19

    .end local v19    # "dialogTypeOffset":I
    .local v2, "dialogTypeOffset":I
    .restart local v20    # "origUriOffset":I
    if-eq v2, v3, :cond_11

    .line 3126
    invoke-static {v14, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addDialogType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3129
    :cond_11
    move/from16 v19, v2

    move/from16 v2, v18

    .end local v18    # "eventSubscribeOffset":I
    .local v2, "eventSubscribeOffset":I
    .restart local v19    # "dialogTypeOffset":I
    if-eq v2, v3, :cond_12

    .line 3130
    invoke-static {v14, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addEventSubscribe(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3133
    :cond_12
    const/4 v3, 0x0

    invoke-static {v14, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addConfType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3134
    invoke-static {v14, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addCallType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3135
    move/from16 v3, p13

    invoke-static {v14, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addSupportPrematureEnd(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 3137
    move/from16 v25, v2

    move/from16 v2, v17

    const/4 v3, -0x1

    .end local v17    # "confUriOffset":I
    .local v2, "confUriOffset":I
    .local v25, "eventSubscribeOffset":I
    if-eq v2, v3, :cond_13

    .line 3138
    invoke-static {v14, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addConfuri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3141
    :cond_13
    move/from16 v17, v2

    .end local v2    # "confUriOffset":I
    .restart local v17    # "confUriOffset":I
    int-to-long v2, v1

    invoke-static {v14, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3142
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestMakeConfCall;->endRequestMakeConfCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3144
    .local v2, "makeConfCallOffset":I
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3145
    const/16 v3, 0xd1

    invoke-static {v14, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3146
    const/16 v3, 0x1e

    invoke-static {v14, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3147
    invoke-static {v14, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3149
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 3151
    .local v3, "requestOffSet":I
    move-object/from16 v1, p15

    invoke-direct {v0, v14, v3, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3152
    return-void
.end method

.method public modifyCallType(IIII)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "oldType"    # I
    .param p4, "newType"    # I

    .line 3677
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "modifyCallType(): sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", oldType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", newType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3680
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3682
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestModifyCallType;->startRequestModifyCallType(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3683
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestModifyCallType;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3684
    invoke-static {v0, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestModifyCallType;->addOldType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3685
    invoke-static {v0, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestModifyCallType;->addNewType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3686
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestModifyCallType;->endRequestModifyCallType(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3688
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3689
    const/16 v2, 0xd8

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3690
    const/16 v2, 0x16

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3691
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3693
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3695
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3696
    return-void
.end method

.method public modifyVideoQuality(IIII)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "oldQual"    # I
    .param p4, "newQual"    # I

    .line 3699
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "modifyVideoQuality(): sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", oldQual "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", newQual "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3702
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3704
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestModifyVideoQuality;->startRequestModifyVideoQuality(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3705
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestModifyVideoQuality;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3706
    invoke-static {v0, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestModifyVideoQuality;->addOldQual(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3707
    invoke-static {v0, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestModifyVideoQuality;->addNewQual(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3708
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestModifyVideoQuality;->endRequestModifyVideoQuality(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3710
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3711
    const/16 v2, 0xe9

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3712
    const/16 v2, 0x25

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3713
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3715
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3717
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3718
    return-void
.end method

.method public networkSuspended(IZ)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "state"    # Z

    .line 1318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "register: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1321
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1323
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    int-to-long v1, p1

    invoke-direct {p0, v0, v1, v2, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->networkSuspendReq(Lcom/google/flatbuffers/FlatBufferBuilder;JZ)I

    move-result v1

    .line 1325
    .local v1, "nwkSuspended":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1326
    const/16 v2, 0x6c

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1328
    const/4 v2, 0x7

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1329
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1331
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1333
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1334
    return-void
.end method

.method public openSipDialog(Z)V
    .locals 4
    .param p1, "isRequired"    # Z

    .line 1663
    const-string v0, "StackIF"

    const-string/jumbo v1, "openSipDialog"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1666
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1668
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOpenSipDialog;->startRequestOpenSipDialog(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1669
    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOpenSipDialog;->addIsRequired(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1670
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOpenSipDialog;->endRequestOpenSipDialog(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 1673
    .local v1, "openSipDialogOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1674
    const/16 v2, 0x4b1

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1675
    const/16 v2, 0x65

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1676
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1677
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1679
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1680
    return-void
.end method

.method public progressIncomingCall(IILjava/util/HashMap;Landroid/os/Message;)V
    .locals 9
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p4, "result"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 2757
    .local p3, "headers":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "progressIncomingCall: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2760
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2761
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v2, -0x1

    .line 2762
    .local v2, "pairOffset":I
    if-eqz p3, :cond_1

    .line 2763
    invoke-direct {p0, v0, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/util/HashMap;)Ljava/util/List;

    move-result-object v3

    .line 2764
    .local v3, "pairList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [I

    .line 2765
    .local v4, "pairOffsetArr":[I
    const/4 v5, 0x0

    .line 2766
    .local v5, "i":I
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 2767
    .local v7, "pair":I
    add-int/lit8 v8, v5, 0x1

    .end local v5    # "i":I
    .local v8, "i":I
    aput v7, v4, v5

    .line 2768
    .end local v7    # "pair":I
    move v5, v8

    goto :goto_0

    .line 2769
    .end local v8    # "i":I
    .restart local v5    # "i":I
    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Adding extra headers "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2770
    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->createPairVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v2

    .line 2772
    .end local v3    # "pairList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v4    # "pairOffsetArr":[I
    .end local v5    # "i":I
    :cond_1
    const/4 v1, -0x1

    .line 2773
    .local v1, "extraHeaderOffset":I
    if-eqz p3, :cond_2

    .line 2774
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->startExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2775
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->addPair(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2776
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->endExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2778
    :cond_2
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestProgressIncomingCall;->startRequestProgressIncomingCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2779
    int-to-long v3, p2

    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestProgressIncomingCall;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2780
    const/4 v3, -0x1

    if-eq v1, v3, :cond_3

    .line 2781
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestProgressIncomingCall;->addExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2783
    :cond_3
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestProgressIncomingCall;->endRequestProgressIncomingCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2784
    .local v3, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2785
    const/16 v4, 0xda

    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2786
    const/16 v4, 0x18

    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2787
    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2789
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 2791
    .local v4, "requestOffSet":I
    invoke-direct {p0, v0, v4, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2792
    return-void
.end method

.method public publishDialog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/os/Message;)V
    .locals 6
    .param p1, "handle"    # I
    .param p2, "origUri"    # Ljava/lang/String;
    .param p3, "dispName"    # Ljava/lang/String;
    .param p4, "xmlBody"    # Ljava/lang/String;
    .param p5, "expireTime"    # I
    .param p6, "result"    # Landroid/os/Message;

    .line 3550
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3552
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 3553
    .local v1, "dispNameOffset":I
    if-eqz p3, :cond_0

    .line 3554
    invoke-virtual {v0, p3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 3557
    :cond_0
    const/4 v2, -0x1

    .line 3558
    .local v2, "origUriOffset":I
    if-eqz p2, :cond_1

    .line 3559
    invoke-virtual {v0, p2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 3562
    :cond_1
    const/4 v3, -0x1

    .line 3563
    .local v3, "xmlBodyOffset":I
    if-eqz p4, :cond_2

    .line 3564
    invoke-virtual {v0, p4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 3567
    :cond_2
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPublishDialog;->startRequestPublishDialog(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3568
    int-to-long v4, p1

    invoke-static {v0, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPublishDialog;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3570
    const/4 v4, -0x1

    if-eq v1, v4, :cond_3

    .line 3571
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPublishDialog;->addDispName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3574
    :cond_3
    if-eq v2, v4, :cond_4

    .line 3575
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPublishDialog;->addOrigUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3578
    :cond_4
    if-eq v3, v4, :cond_5

    .line 3579
    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPublishDialog;->addXmlBody(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3582
    :cond_5
    invoke-static {v0, p5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPublishDialog;->addExpireTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3584
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPublishDialog;->endRequestPublishDialog(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 3585
    .local v4, "requestPublisgDialog":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3586
    const/16 v5, 0xe4

    invoke-static {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3587
    const/16 v5, 0x20

    invoke-static {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3588
    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3589
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 3590
    .local v5, "requestOffSet":I
    invoke-direct {p0, v0, v5, p6}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3591
    return-void
.end method

.method public pullingCall(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/Dialog;Landroid/os/Message;)V
    .locals 16
    .param p1, "handle"    # I
    .param p2, "pullingUri"    # Ljava/lang/String;
    .param p3, "targetUri"    # Ljava/lang/String;
    .param p4, "origUri"    # Ljava/lang/String;
    .param p5, "targetDialog"    # Lcom/sec/ims/Dialog;
    .param p6, "result"    # Landroid/os/Message;

    .line 3462
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    new-instance v3, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3464
    .local v3, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v4, -0x1

    .line 3465
    .local v4, "pullingUriOffset":I
    if-eqz v0, :cond_0

    .line 3466
    invoke-virtual {v3, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 3469
    :cond_0
    const/4 v5, -0x1

    .line 3470
    .local v5, "targetUriOffset":I
    if-eqz v1, :cond_1

    .line 3471
    invoke-virtual {v3, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 3474
    :cond_1
    const/4 v6, -0x1

    .line 3475
    .local v6, "origUriOffset":I
    if-eqz v2, :cond_2

    .line 3476
    invoke-virtual {v3, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v6

    .line 3479
    :cond_2
    const/4 v7, -0x1

    .line 3480
    .local v7, "mdmnExtNumberOffset":I
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getMdmnExtNumber()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_3

    .line 3481
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getMdmnExtNumber()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v7

    .line 3484
    :cond_3
    const/4 v8, -0x1

    .line 3485
    .local v8, "callIdOffset":I
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getSipCallId()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_4

    .line 3486
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getSipCallId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 3489
    :cond_4
    const/4 v9, -0x1

    .line 3490
    .local v9, "RemoteTagOffset":I
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getSipRemoteTag()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_5

    .line 3491
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getSipRemoteTag()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 3494
    :cond_5
    const/4 v10, -0x1

    .line 3495
    .local v10, "LocalTagOffset":I
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getSipLocalTag()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_6

    .line 3496
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getSipLocalTag()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 3499
    :cond_6
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->startRequestPullingCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3501
    const/4 v11, -0x1

    if-eq v7, v11, :cond_7

    .line 3502
    invoke-static {v3, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addMdmnExtNumber(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3505
    :cond_7
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getVideoDirection()I

    move-result v12

    int-to-long v12, v12

    invoke-static {v3, v12, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addVideoDirection(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3506
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getAudioDirection()I

    move-result v12

    int-to-long v12, v12

    invoke-static {v3, v12, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addAudioDirection(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3507
    const/4 v12, 0x1

    invoke-static {v3, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addCodec(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3508
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getCallType()I

    move-result v12

    invoke-static {v3, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addCallType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3510
    if-eq v9, v11, :cond_8

    .line 3511
    invoke-static {v3, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addRemoteTag(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3514
    :cond_8
    if-eq v10, v11, :cond_9

    .line 3515
    invoke-static {v3, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addLocalTag(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3518
    :cond_9
    if-eq v8, v11, :cond_a

    .line 3519
    invoke-static {v3, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addCallId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3522
    :cond_a
    if-eq v6, v11, :cond_b

    .line 3523
    invoke-static {v3, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addOrigUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3526
    :cond_b
    if-eq v5, v11, :cond_c

    .line 3527
    invoke-static {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addTargetUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3530
    :cond_c
    if-eq v4, v11, :cond_d

    .line 3531
    invoke-static {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addPullingUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3534
    :cond_d
    move/from16 v11, p1

    int-to-long v12, v11

    invoke-static {v3, v12, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3535
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->isVideoPortZero()Z

    move-result v12

    invoke-static {v3, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->addIsVideoPortZero(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 3536
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPullingCall;->endRequestPullingCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v12

    .line 3539
    .local v12, "pullingCallOffset":I
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3540
    const/16 v13, 0xe0

    invoke-static {v3, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3541
    const/16 v13, 0x1c

    invoke-static {v3, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3542
    invoke-static {v3, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3543
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v13

    .line 3545
    .local v13, "requestOffSet":I
    move-object/from16 v14, p0

    move-object/from16 v15, p6

    invoke-direct {v14, v3, v13, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3546
    return-void
.end method

.method public register(ILjava/lang/String;IILjava/util/List;Ljava/util/List;Lcom/sec/ims/options/Capabilities;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    .locals 17
    .param p1, "handle"    # I
    .param p2, "pcscfAddr"    # Ljava/lang/String;
    .param p3, "pcscfPort"    # I
    .param p4, "regExpires"    # I
    .param p7, "ownCap"    # Lcom/sec/ims/options/Capabilities;
    .param p9, "accessToken"    # Ljava/lang/String;
    .param p10, "authServerUrl"    # Ljava/lang/String;
    .param p11, "result"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/sec/ims/options/Capabilities;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 1289
    .local p5, "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p6, "impuList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p8, "thirdPartyFeatureTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v11, p0

    move/from16 v12, p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "register: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " pcscfAddr "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v13, p2

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " port "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v14, p3

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " service "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v15, p5

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1292
    iput v12, v11, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mHandle:I

    .line 1295
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v10, v0

    .line 1297
    .local v10, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    move-object/from16 v0, p0

    move-object v1, v10

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v16, v10

    .end local v10    # "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    .local v16, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    move-object/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registrationReq(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/String;IILjava/util/List;Ljava/util/List;Lcom/sec/ims/options/Capabilities;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1300
    .local v0, "registerReq":I
    invoke-static/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1301
    const/16 v1, 0x68

    move-object/from16 v2, v16

    .end local v16    # "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    .local v2, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1303
    const/4 v1, 0x4

    invoke-static {v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1306
    invoke-static {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1309
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 1311
    .local v1, "requestOffSet":I
    move-object/from16 v3, p11

    invoke-direct {v11, v2, v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1312
    return-void
.end method

.method public registerCallStatusEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 503
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerCallStatusEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mCallStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 506
    return-void
.end method

.method public registerCdpnInfoEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 605
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerCdpnInfoEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 607
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mCdpnInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 608
    return-void
.end method

.method public registerConferenceUpdateEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 545
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerConferenceUpdateEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 547
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mConferenceUpdateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 548
    return-void
.end method

.method public registerDedicatedBearerEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 619
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerDedicatedBearerEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDedicatedBearerEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 622
    return-void
.end method

.method public registerDialogEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 595
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerDialogEvent: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 596
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDialogEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 597
    return-void
.end method

.method public registerDialogSubscribeStatus(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 600
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerDialogSubscribeStatus: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDialogSubscribeStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 602
    return-void
.end method

.method public registerDtmfEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 509
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mDtmfRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 510
    return-void
.end method

.method public registerEcholocateEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 630
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerEcholocateEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 632
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mEcholocateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 633
    return-void
.end method

.method public registerEucrEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 651
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerEucrEvent"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mEucrRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 653
    return-void
.end method

.method public registerForRrcConnectionEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 625
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerForRrcConnectionEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRrcConnectionEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 627
    return-void
.end method

.method public registerImHandler(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 573
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mImRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 574
    return-void
.end method

.method public registerImdnHandler(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 577
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mImdnRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 578
    return-void
.end method

.method public registerIshEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 611
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mIshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 612
    return-void
.end method

.method public registerMiscListener(Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;

    .line 665
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mMiscListener:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;

    .line 666
    return-void
.end method

.method public registerModifyCallEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 527
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerModifyCallEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 529
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mModifyCallRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 530
    return-void
.end method

.method public registerModifyVideoEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 533
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerModifyVideoEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mModifyVideoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 536
    return-void
.end method

.method public registerNewIncomingCallEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 521
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerNewIncomingCallEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mNewIncomingCallRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 524
    return-void
.end method

.method public registerNewIncomingSmsEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 551
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerNewIncomingSmsEvent: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mNewIncomingSmsRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 554
    return-void
.end method

.method public registerOptionsHandler(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 590
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerOptionsHandler: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mOptionsRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 592
    return-void
.end method

.method public registerPresenceEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 585
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerPresenceEvent: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mPresenceRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 587
    return-void
.end method

.method public registerRawSipEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 636
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerRawSipEvent: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRawSipRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 638
    return-void
.end method

.method public registerReferReceivedEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 563
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerReferReceivedEvent: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mReferReceivedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 566
    return-void
.end method

.method public registerReferStatusEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 569
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mReferStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 570
    return-void
.end method

.method public registerRtpLossRateNoti(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 646
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerRtpLossRate : "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mRtpLossRateNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 648
    return-void
.end method

.method public registerSIPMSGEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 517
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSIPMSGRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 518
    return-void
.end method

.method public registerSSEventRegistrants(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 641
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerRawSipEvent: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 642
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSSEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 643
    return-void
.end method

.method public registerSlmHandler(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 581
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSlmRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 582
    return-void
.end method

.method public registerSmsRpAckEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 557
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerSmsRpAckEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mSmsRpAckRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 560
    return-void
.end method

.method public registerTextEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 513
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mTextRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 514
    return-void
.end method

.method public registerUaListener(ILcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;)V
    .locals 2
    .param p1, "handle"    # I
    .param p2, "listener"    # Lcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;

    .line 493
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "registerUaListener Handle : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 495
    return-void
.end method

.method public registerVideoEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 539
    const-string v0, "StackIF"

    const-string/jumbo v1, "registerVideoEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mVideoEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 542
    return-void
.end method

.method public registerVshEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 615
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mVshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 616
    return-void
.end method

.method public registerXqMtrip(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 656
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mXqMtripRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 657
    return-void
.end method

.method public rejectCall(IILcom/sec/ims/util/SipError;Landroid/os/Message;)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "response"    # Lcom/sec/ims/util/SipError;
    .param p4, "result"    # Landroid/os/Message;

    .line 2732
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "rejectCall: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " response "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2736
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2738
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {p3}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 2739
    .local v1, "respOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectCall;->startRequestRejectCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2740
    int-to-long v2, p2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectCall;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2741
    invoke-virtual {p3}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectCall;->addStatusCode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2742
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectCall;->addReasonPhrase(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2743
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectCall;->endRequestRejectCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2745
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2746
    const/16 v3, 0xd6

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2747
    const/16 v3, 0x15

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2748
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2750
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2752
    .local v3, "requestOffSet":I
    invoke-direct {p0, v0, v3, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2753
    return-void
.end method

.method public rejectModifyCallType(III)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "reason"    # I

    .line 3755
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "rejectModifyCallType(): sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reason"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3757
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3759
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectModifyCallType;->startRequestRejectModifyCallType(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3760
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectModifyCallType;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3761
    invoke-static {v0, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectModifyCallType;->addReason(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3762
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectModifyCallType;->endRequestRejectModifyCallType(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3764
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3765
    const/16 v2, 0xdd

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3766
    const/16 v2, 0x1b

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3767
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3769
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3771
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3772
    return-void
.end method

.method public replyModifyCallType(IIIIILjava/lang/String;)V
    .locals 5
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "reqType"    # I
    .param p4, "curType"    # I
    .param p5, "repType"    # I
    .param p6, "cmcCallTime"    # Ljava/lang/String;

    .line 3722
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "replyModifyCallType(): sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reqType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", curType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", repType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", cmcCallTime "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3726
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3728
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 3729
    .local v1, "cmcCallTimeOffset":I
    if-eqz p6, :cond_0

    .line 3730
    invoke-virtual {v0, p6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 3733
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReplyModifyCallType;->startRequestReplyModifyCallType(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3734
    int-to-long v2, p2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReplyModifyCallType;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3735
    invoke-static {v0, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReplyModifyCallType;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3736
    invoke-static {v0, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReplyModifyCallType;->addCurType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3737
    invoke-static {v0, p5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReplyModifyCallType;->addRepType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3739
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 3740
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReplyModifyCallType;->addCmcCallTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3742
    :cond_1
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReplyModifyCallType;->endRequestReplyModifyCallType(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3744
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3745
    const/16 v3, 0xd9

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3746
    const/16 v3, 0x17

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3747
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3749
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 3751
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3752
    return-void
.end method

.method public requestOptionsReqCapabilityExchange(ILjava/lang/String;JLjava/lang/String;)V
    .locals 12
    .param p1, "handle"    # I
    .param p2, "uri"    # Ljava/lang/String;
    .param p3, "myFeatures"    # J
    .param p5, "extFeature"    # Ljava/lang/String;

    .line 2157
    move v0, p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestOptionsReqCapabilityExchange: uri: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2158
    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " handle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2157
    const-string v2, "StackIF"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2160
    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2161
    .local v1, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    int-to-long v6, v0

    move-object v4, p0

    move-object v5, v1

    move-object v8, p2

    move-wide v9, p3

    move-object/from16 v11, p5

    invoke-direct/range {v4 .. v11}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->requestCapabilityExchange(Lcom/google/flatbuffers/FlatBufferBuilder;JLjava/lang/String;JLjava/lang/String;)I

    move-result v3

    .line 2163
    .local v3, "capexReq":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2164
    const/16 v4, 0x2ef

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2165
    const/16 v4, 0x4b

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2166
    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2167
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 2168
    .local v4, "requestOffSet":I
    const/4 v5, 0x0

    move-object v6, p0

    invoke-direct {p0, v1, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2170
    const-string/jumbo v5, "requestOptionsReqCapabilityExchange: sent"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2171
    return-void
.end method

.method public requestOptionsReqSendCmcCheckMsg(ILjava/lang/String;)V
    .locals 6
    .param p1, "handle"    # I
    .param p2, "uri"    # Ljava/lang/String;

    .line 2174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "requestOptionsReqSendCmcCheckMsg: uri: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2175
    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " handle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2174
    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2177
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2178
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v0, p2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 2179
    .local v2, "uriOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendCmcCheckMsg;->startRequestOptionsSendCmcCheckMsg(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2180
    int-to-long v3, p1

    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendCmcCheckMsg;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2181
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendCmcCheckMsg;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2183
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendCmcCheckMsg;->endRequestOptionsSendCmcCheckMsg(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2184
    .local v3, "capexReq":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2185
    const/16 v4, 0x2f1

    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2186
    const/16 v4, 0x4c

    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2187
    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2188
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 2190
    .local v4, "requestOffSet":I
    const/4 v5, 0x0

    invoke-direct {p0, v0, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2191
    const-string/jumbo v5, "requestOptionsReqSendCmcCheckMsg: sent"

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2192
    return-void
.end method

.method public requestPublish(ILcom/sec/ims/presence/PresenceInfo;Landroid/os/Message;)V
    .locals 17
    .param p1, "handle"    # I
    .param p2, "presenceInfo"    # Lcom/sec/ims/presence/PresenceInfo;
    .param p3, "result"    # Landroid/os/Message;

    .line 2062
    move-object/from16 v0, p0

    const-string v1, "StackIF"

    const-string/jumbo v2, "request publish enter"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2063
    new-instance v2, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2064
    .local v2, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v3, 0x0

    .line 2066
    .local v3, "index":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/presence/PresenceInfo;->getDeviceList()Ljava/util/List;

    move-result-object v4

    .line 2067
    .local v4, "deviceList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/presence/DeviceTuple;>;"
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/presence/PresenceInfo;->getServiceList()Ljava/util/List;

    move-result-object v5

    .line 2068
    .local v5, "serviceList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/presence/ServiceTuple;>;"
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/presence/PresenceInfo;->getPersonList()Ljava/util/List;

    move-result-object v6

    .line 2072
    .local v6, "personList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/presence/PersonTuple;>;"
    const/4 v7, -0x1

    .line 2073
    .local v7, "deviceTupleOffset":I
    const/4 v8, -0x1

    .line 2074
    .local v8, "serviceTupleOffset":I
    const/4 v9, -0x1

    .line 2077
    .local v9, "personTupleOffset":I
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    if-lez v10, :cond_1

    .line 2078
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    new-array v10, v10, [I

    .line 2079
    .local v10, "personTuples":[I
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_0

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/sec/ims/presence/PersonTuple;

    .line 2080
    .local v12, "personTuple":Lcom/sec/ims/presence/PersonTuple;
    add-int/lit8 v13, v3, 0x1

    .end local v3    # "index":I
    .local v13, "index":I
    invoke-direct {v0, v2, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->createPersonTuplesOffset(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/ims/presence/PersonTuple;)I

    move-result v14

    aput v14, v10, v3

    .line 2081
    .end local v12    # "personTuple":Lcom/sec/ims/presence/PersonTuple;
    move v3, v13

    goto :goto_0

    .line 2082
    .end local v13    # "index":I
    .restart local v3    # "index":I
    :cond_0
    invoke-static {v2, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->createPersonTuplesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v9

    .line 2084
    .end local v10    # "personTuples":[I
    :cond_1
    const/4 v3, 0x0

    .line 2085
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v10

    if-lez v10, :cond_3

    .line 2086
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v10

    new-array v10, v10, [I

    .line 2087
    .local v10, "deviceTuples":[I
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/sec/ims/presence/DeviceTuple;

    .line 2088
    .local v12, "deviceTuple":Lcom/sec/ims/presence/DeviceTuple;
    add-int/lit8 v13, v3, 0x1

    .end local v3    # "index":I
    .restart local v13    # "index":I
    invoke-direct {v0, v2, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->createDeviceTuplesOffset(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/ims/presence/DeviceTuple;)I

    move-result v14

    aput v14, v10, v3

    .line 2089
    .end local v12    # "deviceTuple":Lcom/sec/ims/presence/DeviceTuple;
    move v3, v13

    goto :goto_1

    .line 2090
    .end local v13    # "index":I
    .restart local v3    # "index":I
    :cond_2
    invoke-static {v2, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->createDeviceTuplesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v7

    .line 2093
    .end local v10    # "deviceTuples":[I
    :cond_3
    const/4 v3, 0x0

    .line 2094
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-lez v10, :cond_5

    .line 2095
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    new-array v10, v10, [I

    .line 2096
    .local v10, "serviceTuples":[I
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/sec/ims/presence/ServiceTuple;

    .line 2097
    .local v12, "serviceTuple":Lcom/sec/ims/presence/ServiceTuple;
    add-int/lit8 v13, v3, 0x1

    .end local v3    # "index":I
    .restart local v13    # "index":I
    invoke-direct {v0, v2, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->createServiceTuplesOffset(Lcom/google/flatbuffers/FlatBufferBuilder;Lcom/sec/ims/presence/ServiceTuple;)I

    move-result v14

    aput v14, v10, v3

    .line 2098
    .end local v12    # "serviceTuple":Lcom/sec/ims/presence/ServiceTuple;
    move v3, v13

    goto :goto_2

    .line 2099
    .end local v13    # "index":I
    .restart local v3    # "index":I
    :cond_4
    invoke-static {v2, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->createServiceTuplesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v8

    .line 2103
    .end local v10    # "serviceTuples":[I
    :cond_5
    const/4 v10, -0x1

    .line 2104
    .local v10, "ETagOffset":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/presence/PresenceInfo;->getEtag()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_6

    .line 2105
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/presence/PresenceInfo;->getEtag()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 2108
    :cond_6
    const/4 v11, -0x1

    .line 2109
    .local v11, "UriOffset":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_7

    .line 2110
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 2113
    :cond_7
    const/4 v12, -0x1

    .line 2114
    .local v12, "TimestampOffset":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/presence/PresenceInfo;->getTimestamp()J

    move-result-wide v13

    const-wide/16 v15, 0x0

    cmp-long v13, v13, v15

    if-lez v13, :cond_8

    .line 2115
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, ""

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/presence/PresenceInfo;->getTimestamp()J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 2118
    :cond_8
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->startRequestPresencePublish(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2119
    const/4 v13, -0x1

    if-ne v8, v13, :cond_9

    .line 2120
    return-void

    .line 2122
    :cond_9
    invoke-static {v2, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->addServiceTuples(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2124
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/presence/PresenceInfo;->getEtag()Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_a

    .line 2125
    invoke-static {v2, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->addETag(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2127
    :cond_a
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/presence/PresenceInfo;->getExpireTime()J

    move-result-wide v14

    invoke-static {v2, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->addExpireTime(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2128
    if-eq v12, v13, :cond_b

    .line 2129
    invoke-static {v2, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->addTimestamp(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2131
    :cond_b
    if-eq v9, v13, :cond_c

    .line 2132
    invoke-static {v2, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->addPersonTuples(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2134
    :cond_c
    if-eq v7, v13, :cond_d

    .line 2135
    invoke-static {v2, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->addDeviceTuples(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2138
    :cond_d
    if-eq v11, v13, :cond_e

    .line 2139
    invoke-static {v2, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2141
    :cond_e
    move/from16 v13, p1

    int-to-long v14, v13

    invoke-static {v2, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2143
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresencePublish;->endRequestPresencePublish(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v14

    .line 2144
    .local v14, "requestPresencePublish":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2145
    const/16 v15, 0x2bd

    invoke-static {v2, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2146
    const/16 v15, 0x3e

    invoke-static {v2, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2147
    invoke-static {v2, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2148
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v15

    .line 2149
    .local v15, "requestOffSet":I
    move/from16 v16, v3

    move-object/from16 v3, p3

    .end local v3    # "index":I
    .local v16, "index":I
    invoke-direct {v0, v2, v15, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2151
    const-string/jumbo v0, "requestPublish: sent"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2152
    return-void
.end method

.method public requestSubscribe(ILcom/sec/ims/util/ImsUri;ZLjava/lang/String;Landroid/os/Message;)V
    .locals 10
    .param p1, "handle"    # I
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "isAnonymousFetch"    # Z
    .param p4, "subscriptionId"    # Ljava/lang/String;
    .param p5, "result"    # Landroid/os/Message;

    .line 2374
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2375
    .local v0, "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2376
    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    move v2, p1

    move-object v3, v0

    move v4, p3

    move-object v6, p4

    move-object v9, p5

    invoke-direct/range {v1 .. v9}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->requestSubscribe(ILjava/util/List;ZZLjava/lang/String;ZILandroid/os/Message;)V

    .line 2378
    return-void
.end method

.method public requestSubscribeList(ILjava/util/List;ZLjava/lang/String;ZILandroid/os/Message;)V
    .locals 9
    .param p1, "handle"    # I
    .param p3, "isAnonymousFetch"    # Z
    .param p4, "subscriptionId"    # Ljava/lang/String;
    .param p5, "isGzipEnabled"    # Z
    .param p6, "expiry"    # I
    .param p7, "result"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;Z",
            "Ljava/lang/String;",
            "ZI",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 2383
    .local p2, "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    const/4 v4, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->requestSubscribe(ILjava/util/List;ZZLjava/lang/String;ZILandroid/os/Message;)V

    .line 2385
    return-void
.end method

.method public requestUnpublish(I)V
    .locals 5
    .param p1, "handle"    # I

    .line 2436
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2437
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceUnpublish;->startRequestPresenceUnpublish(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2438
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceUnpublish;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2439
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestPresenceUnpublish;->endRequestPresenceUnpublish(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2440
    .local v1, "requestPresenceUnpublish":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2441
    const/16 v2, 0x2be

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2442
    const/16 v2, 0x3f

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2443
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2444
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2445
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2447
    const-string v3, "StackIF"

    const-string/jumbo v4, "requestUnpublish: sent"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2448
    return-void
.end method

.method public requestUpdateFeatureTag(IJ)V
    .locals 7
    .param p1, "handle"    # I
    .param p2, "features"    # J

    .line 1764
    const-string v0, "StackIF"

    const-string/jumbo v1, "requestUpdateFeatureTag"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1767
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1769
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-direct {p0, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateFeatureTag(J)Ljava/util/List;

    move-result-object v1

    .line 1770
    .local v1, "featureTagList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    .line 1771
    .local v2, "featureTagArray":[I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v2

    if-ge v3, v4, :cond_0

    .line 1772
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v2, v3

    .line 1771
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1775
    .end local v3    # "i":I
    :cond_0
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateFeatureTag;->createFeatureTagListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v3

    .line 1777
    .local v3, "featureTagListOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateFeatureTag;->startRequestUpdateFeatureTag(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1778
    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateFeatureTag;->addFeatureTagList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1779
    int-to-long v4, p1

    invoke-static {v0, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateFeatureTag;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1780
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateFeatureTag;->endRequestUpdateFeatureTag(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 1783
    .local v4, "requestUpdateFeatureTagOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1784
    const/16 v5, 0x6d

    invoke-static {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1785
    const/16 v5, 0xc

    invoke-static {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1786
    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1787
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 1789
    .local v5, "requestOffSet":I
    const/4 v6, 0x0

    invoke-direct {p0, v0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1790
    return-void
.end method

.method public resumeCall(IILandroid/os/Message;)V
    .locals 3
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "result"    # Landroid/os/Message;

    .line 2913
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "resumeCall: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2917
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2919
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestResumeCall;->startRequestResumeCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2920
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHoldCall;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2921
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestHoldCall;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2922
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestResumeCall;->endRequestResumeCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2924
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2925
    const/16 v2, 0xcc

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2926
    const/16 v2, 0x12

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2927
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2929
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2931
    .local v2, "requestOffSet":I
    invoke-direct {p0, v0, v2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2932
    return-void
.end method

.method public resumeVideo(IILandroid/os/Message;)V
    .locals 3
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "result"    # Landroid/os/Message;

    .line 2955
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "resumeVideo: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2958
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2960
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestResumeVideo;->startRequestResumeVideo(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2961
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestResumeVideo;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2962
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestResumeVideo;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2963
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestResumeVideo;->endRequestResumeVideo(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2965
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2966
    const/16 v2, 0xdc

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2967
    const/16 v2, 0x1a

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2968
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2970
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2972
    .local v2, "requestOffSet":I
    invoke-direct {p0, v0, v2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2973
    return-void
.end method

.method public send(ILcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;)V
    .locals 3
    .param p1, "uaHandle"    # I
    .param p2, "resipRequest"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;

    .line 670
    iget-object v0, p2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;->mRequest:Lcom/google/flatbuffers/FlatBufferBuilder;

    iget v1, p2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;->mOffset:I

    iget-object v2, p2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;->mCallback:Landroid/os/Message;

    invoke-direct {p0, v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 671
    return-void
.end method

.method public sendAlarmWakeUp(I)V
    .locals 4
    .param p1, "id"    # I

    .line 4336
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4338
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAlarmWakeUp;->startRequestAlarmWakeUp(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4339
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAlarmWakeUp;->addId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4340
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAlarmWakeUp;->endRequestAlarmWakeUp(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4342
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4343
    const/16 v2, 0x385

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4344
    const/16 v2, 0x69

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4345
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4347
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4349
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4350
    return-void
.end method

.method public sendAuthResponse(IILjava/lang/String;)V
    .locals 8
    .param p1, "handle"    # I
    .param p2, "tid"    # I
    .param p3, "response"    # Ljava/lang/String;

    .line 1340
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendAuthResponse: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " tid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " response "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1344
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1346
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    int-to-long v4, p1

    move-object v2, p0

    move-object v3, v0

    move v6, p2

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->akaAuthInfoReq(Lcom/google/flatbuffers/FlatBufferBuilder;JILjava/lang/String;)I

    move-result v1

    .line 1348
    .local v1, "akaAuthInfo":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1349
    const/16 v2, 0x69

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1351
    const/4 v2, 0x5

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1352
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1354
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1356
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1357
    return-void
.end method

.method public sendCapexResponse(ILjava/lang/String;JLjava/lang/String;ILandroid/os/Message;Ljava/lang/String;)I
    .locals 20
    .param p1, "handle"    # I
    .param p2, "uri"    # Ljava/lang/String;
    .param p3, "myFeatures"    # J
    .param p5, "txId"    # Ljava/lang/String;
    .param p6, "lastSeen"    # I
    .param p7, "result"    # Landroid/os/Message;
    .param p8, "extFeature"    # Ljava/lang/String;

    .line 2196
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v2, p3

    move-object/from16 v4, p5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "sendCapexResponse: handle "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "StackIF"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2197
    const/4 v5, -0x1

    if-nez v4, :cond_0

    .line 2198
    return v5

    .line 2200
    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "sendCapexResponse: uri "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v8, "transaction Id"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2201
    new-instance v7, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v8, 0x0

    invoke-direct {v7, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2202
    .local v7, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    move-object/from16 v9, p2

    invoke-virtual {v7, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 2203
    .local v10, "uriOffset":I
    invoke-virtual {v7, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 2204
    .local v11, "txIdOffset":I
    move-object/from16 v12, p8

    invoke-virtual {v7, v12}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 2207
    .local v13, "extFeatureOffset":I
    const/4 v14, -0x1

    .line 2208
    .local v14, "myFeaturesOffset":I
    const/4 v15, 0x0

    .line 2210
    .local v15, "i":I
    sget v8, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    move-object/from16 v16, v6

    int-to-long v5, v8

    cmp-long v5, v2, v5

    if-eqz v5, :cond_2

    .line 2211
    invoke-direct {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateFeatureTag(J)Ljava/util/List;

    move-result-object v5

    .line 2212
    .local v5, "featureList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_2

    .line 2213
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    new-array v6, v6, [I

    .line 2214
    .local v6, "featuretags":[I
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Integer;

    .line 2215
    .local v17, "featureTag":Ljava/lang/Integer;
    add-int/lit8 v18, v15, 0x1

    .end local v15    # "i":I
    .local v18, "i":I
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v19

    aput v19, v6, v15

    .line 2216
    .end local v17    # "featureTag":Ljava/lang/Integer;
    move/from16 v15, v18

    goto :goto_0

    .line 2217
    .end local v18    # "i":I
    .restart local v15    # "i":I
    :cond_1
    invoke-static {v7, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendResponse;->createMyFeaturesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v14

    .line 2221
    .end local v5    # "featureList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v6    # "featuretags":[I
    :cond_2
    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendResponse;->startRequestOptionsSendResponse(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2222
    int-to-long v5, v1

    invoke-static {v7, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendResponse;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2223
    invoke-static {v7, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendResponse;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2224
    move/from16 v5, p6

    invoke-static {v7, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendResponse;->addLastSeen(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2225
    const/4 v6, -0x1

    if-eq v14, v6, :cond_3

    .line 2226
    invoke-static {v7, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendResponse;->addMyFeatures(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2228
    :cond_3
    invoke-static {v7, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendResponse;->addTxId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2229
    invoke-static {v7, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendResponse;->addExtFeature(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2230
    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestOptionsSendResponse;->endRequestOptionsSendResponse(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v6

    .line 2231
    .local v6, "requestOptionsSendResponseOffset":I
    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2232
    const/16 v8, 0x2f0

    invoke-static {v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2233
    const/16 v8, 0x4a

    invoke-static {v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2234
    invoke-static {v7, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2235
    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v8

    .line 2236
    .local v8, "requestOffSet":I
    move-object/from16 v1, p7

    invoke-direct {v0, v7, v8, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2237
    const-string/jumbo v0, "sendCapexResponse: sent"

    move-object/from16 v1, v16

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2239
    const/4 v0, 0x0

    return v0
.end method

.method public sendDnsQuery(ILjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JI)V
    .locals 17
    .param p1, "handle"    # I
    .param p2, "intf"    # Ljava/lang/String;
    .param p3, "hostname"    # Ljava/lang/String;
    .param p5, "type"    # Ljava/lang/String;
    .param p6, "transport"    # Ljava/lang/String;
    .param p7, "family"    # Ljava/lang/String;
    .param p8, "netId"    # J
    .param p10, "forceToIpv4"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "JI)V"
        }
    .end annotation

    .line 1686
    .local p4, "dnsServers":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move/from16 v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move/from16 v6, p10

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dnsQueryByNaptr: hostnames "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " dnsservers"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " type "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " transport "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " family "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " handle "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " forceToIpv4 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "StackIF"

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1691
    new-instance v7, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v8, 0x0

    invoke-direct {v7, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1693
    .local v7, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v8, -0x1

    .line 1694
    .local v8, "familyOffset":I
    invoke-static/range {p7 .. p7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_0

    .line 1695
    invoke-virtual {v7, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 1698
    :cond_0
    const/4 v9, -0x1

    .line 1699
    .local v9, "transportOffset":I
    invoke-static/range {p6 .. p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_1

    .line 1700
    invoke-virtual {v7, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 1703
    :cond_1
    const/4 v10, -0x1

    .line 1704
    .local v10, "typeOffset":I
    invoke-static/range {p5 .. p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_2

    .line 1705
    invoke-virtual {v7, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 1708
    :cond_2
    const/4 v11, -0x1

    .line 1709
    .local v11, "hostnameOffset":I
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_3

    .line 1710
    invoke-virtual {v7, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 1713
    :cond_3
    const/4 v12, -0x1

    .line 1714
    .local v12, "interface_nwOffset":I
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_4

    .line 1715
    move-object/from16 v13, p2

    invoke-virtual {v7, v13}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    goto :goto_0

    .line 1714
    :cond_4
    move-object/from16 v13, p2

    .line 1718
    :goto_0
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v14

    new-array v14, v14, [I

    .line 1719
    .local v14, "dnsServerArr":[I
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_1
    array-length v1, v14

    if-ge v15, v1, :cond_5

    .line 1720
    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v7, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    aput v1, v14, v15

    .line 1719
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p3

    goto :goto_1

    .line 1723
    .end local v15    # "i":I
    :cond_5
    invoke-static {v7, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->createDnsServerListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v1

    .line 1725
    .local v1, "dnsServerListOffset":I
    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->startRequestDnsQuery(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1726
    const/4 v15, -0x1

    if-eq v8, v15, :cond_6

    .line 1727
    invoke-static {v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->addFamily(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1730
    :cond_6
    if-eq v9, v15, :cond_7

    .line 1731
    invoke-static {v7, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->addTransport(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1734
    :cond_7
    if-eq v10, v15, :cond_8

    .line 1735
    invoke-static {v7, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->addType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1738
    :cond_8
    invoke-static {v7, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->addDnsServerList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1740
    if-eq v11, v15, :cond_9

    .line 1741
    invoke-static {v7, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->addHostname(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1744
    :cond_9
    if-eq v12, v15, :cond_a

    .line 1745
    invoke-static {v7, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->addInterfaceNw(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1748
    :cond_a
    move v15, v1

    .end local v1    # "dnsServerListOffset":I
    .local v15, "dnsServerListOffset":I
    int-to-long v1, v0

    invoke-static {v7, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1749
    move-wide/from16 v1, p8

    invoke-static {v7, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->addNetId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1750
    int-to-long v0, v6

    invoke-static {v7, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->addForceToIpv4(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1751
    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestDnsQuery;->endRequestDnsQuery(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 1754
    .local v0, "sendDnsQueryOffset":I
    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1755
    const/16 v1, 0x6a

    invoke-static {v7, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1756
    const/16 v1, 0x45

    invoke-static {v7, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1757
    invoke-static {v7, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1758
    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 1760
    .local v1, "requestOffSet":I
    const/4 v2, 0x0

    move/from16 v16, v0

    move-object/from16 v0, p0

    .end local v0    # "sendDnsQueryOffset":I
    .local v16, "sendDnsQueryOffset":I
    invoke-direct {v0, v7, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1761
    return-void
.end method

.method public sendInfo(IIIILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;Landroid/os/Message;)V
    .locals 6
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "callType"    # I
    .param p4, "ussdType"    # I
    .param p5, "ac"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    .param p6, "result"    # Landroid/os/Message;

    .line 3808
    const-string v0, "StackIF"

    const-string/jumbo v1, "sendInfo"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3811
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3813
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 3814
    .local v1, "acOffset":I
    const/4 v2, -0x1

    if-eqz p5, :cond_4

    .line 3816
    const/4 v3, -0x1

    .line 3817
    .local v3, "mimeOffset":I
    invoke-virtual {p5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->mimeType()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 3818
    invoke-virtual {p5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->mimeType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 3821
    :cond_0
    const/4 v4, -0x1

    .line 3822
    .local v4, "xmlStringOffset":I
    invoke-virtual {p5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->contents()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 3823
    invoke-virtual {p5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->contents()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 3826
    :cond_1
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->startAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3827
    if-eq v3, v2, :cond_2

    .line 3828
    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->addMimeType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3830
    :cond_2
    if-eq v4, v2, :cond_3

    .line 3831
    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->addContents(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3833
    :cond_3
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->endAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3836
    .end local v3    # "mimeOffset":I
    .end local v4    # "xmlStringOffset":I
    :cond_4
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendInfo;->startRequestSendInfo(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3838
    if-eq v1, v2, :cond_5

    .line 3839
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendInfo;->addAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3842
    :cond_5
    int-to-long v2, p4

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendInfo;->addUssdType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3843
    invoke-static {v0, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendInfo;->addCallType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3844
    int-to-long v2, p2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendInfo;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3845
    int-to-long v2, p1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendInfo;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3846
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendInfo;->endRequestSendInfo(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3849
    .local v2, "sendInfoOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3850
    const/16 v3, 0xe5

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3851
    const/16 v3, 0x47

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3852
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3853
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 3855
    .local v3, "requestOffSet":I
    invoke-direct {p0, v0, v3, p6}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3856
    return-void
.end method

.method public sendMediaEvent(IIII)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "target"    # I
    .param p3, "event"    # I
    .param p4, "eventType"    # I

    .line 4381
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendMediaEvent(): target "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4384
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4386
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMediaEvent;->startRequestSendMediaEvent(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4387
    int-to-long v1, p4

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMediaEvent;->addEventType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4388
    int-to-long v1, p3

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMediaEvent;->addEvent(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4389
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMediaEvent;->addTarget(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4390
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMediaEvent;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4391
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMediaEvent;->endRequestSendMediaEvent(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4394
    .local v1, "sendMediaEventOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4395
    const/4 v2, 0x1

    if-ne p4, v2, :cond_1

    if-eqz p2, :cond_0

    if-ne p2, v2, :cond_1

    .line 4396
    :cond_0
    const/16 v2, 0xec

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_0

    .line 4398
    :cond_1
    const/16 v2, 0xe6

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4400
    :goto_0
    const/16 v2, 0x48

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4401
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4402
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4404
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4405
    return-void
.end method

.method public sendNtpTimeOffset(J)V
    .locals 4
    .param p1, "ntpTimeOffset"    # J

    .line 5787
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendNtpTimeOffset : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5788
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 5790
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestNtpTimeOffset;->startRequestNtpTimeOffset(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 5791
    invoke-static {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestNtpTimeOffset;->addOffset(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 5792
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestNtpTimeOffset;->endRequestNtpTimeOffset(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 5794
    .local v1, "sendNtpTimeOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 5795
    const/16 v2, 0x389

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 5796
    const/16 v2, 0x6c

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 5797
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 5798
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 5800
    .local v2, "requestOffset":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 5801
    return-void
.end method

.method public sendRelayEvent(II)V
    .locals 4
    .param p1, "streamId"    # I
    .param p2, "event"    # I

    .line 4408
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendRelayEvent(): stream "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4411
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4413
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendRelayEvent;->startRequestSendRelayEvent(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4414
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendRelayEvent;->addStreamId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4415
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendRelayEvent;->addEvent(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4416
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendRelayEvent;->endRequestSendRelayEvent(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4419
    .local v1, "sendRelayEventOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4420
    const/16 v2, 0xed

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4421
    const/16 v2, 0x49

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4422
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4423
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4425
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4426
    return-void
.end method

.method public sendRtpStatsToStack(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;)V
    .locals 4
    .param p1, "rtpStats"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    .line 4469
    const-string v0, "StackIF"

    const-string/jumbo v1, "sendRtpStatsToStack()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4472
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4474
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRtpStatsToStack;->startRequestRtpStatsToStack(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4475
    iget v1, p1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mDirection:I

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRtpStatsToStack;->addDirection(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4476
    iget v1, p1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mMeasuredPeriod:I

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRtpStatsToStack;->addMeasuredperiod(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4477
    iget v1, p1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mJitter:I

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRtpStatsToStack;->addJitter(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4478
    iget v1, p1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mDelay:I

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRtpStatsToStack;->addDelay(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4479
    iget v1, p1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mLossData:I

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRtpStatsToStack;->addLossrate(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4480
    iget v1, p1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mChannelId:I

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRtpStatsToStack;->addChannelid(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4481
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRtpStatsToStack;->endRequestRtpStatsToStack(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4484
    .local v1, "sendRtpStatsToStackOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4485
    const/16 v2, 0x388

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4486
    const/16 v2, 0x63

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4487
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4488
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4490
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4491
    return-void
.end method

.method public sendSip(ILjava/lang/String;Landroid/os/Message;)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "msg"    # Ljava/lang/String;
    .param p3, "result"    # Landroid/os/Message;

    .line 1635
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendSip: sipMessage: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1638
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1640
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 1641
    .local v1, "msgOffset":I
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1642
    invoke-virtual {v0, p2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 1645
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendSip;->startRequestSendSip(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1646
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 1647
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendSip;->addSipMessage(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1649
    :cond_1
    int-to-long v2, p1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendSip;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1650
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendSip;->endRequestSendSip(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1653
    .local v2, "sendSipOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1654
    const/16 v3, 0x4b0

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1655
    const/16 v3, 0x64

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1656
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1657
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 1659
    .local v3, "requestOffSet":I
    invoke-direct {p0, v0, v3, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1660
    return-void
.end method

.method public sendSms(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Landroid/os/Message;)V
    .locals 16
    .param p1, "handle"    # I
    .param p2, "scaUri"    # Ljava/lang/String;
    .param p3, "localUri"    # Ljava/lang/String;
    .param p4, "hexStr"    # Ljava/lang/String;
    .param p5, "contentType"    # Ljava/lang/String;
    .param p6, "subContentType"    # Ljava/lang/String;
    .param p7, "isDeliveryReport"    # Z
    .param p8, "callId"    # Ljava/lang/String;
    .param p9, "result"    # Landroid/os/Message;

    .line 4249
    move-object/from16 v0, p8

    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4250
    .local v1, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    move-object/from16 v2, p2

    invoke-virtual {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 4251
    .local v3, "smscOffset":I
    move-object/from16 v4, p3

    invoke-virtual {v1, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 4252
    .local v5, "localUriOffeset":I
    move-object/from16 v6, p4

    invoke-virtual {v1, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v7

    .line 4253
    .local v7, "bodyOffset":I
    move-object/from16 v8, p5

    invoke-virtual {v1, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 4254
    .local v9, "typeOffset":I
    move-object/from16 v10, p6

    invoke-virtual {v1, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 4255
    .local v11, "subTypeOffset":I
    const/4 v12, -0x1

    .line 4256
    .local v12, "callIdOffset":I
    if-eqz v0, :cond_0

    .line 4257
    invoke-virtual {v1, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 4260
    :cond_0
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMsg;->startRequestSendMsg(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4261
    move/from16 v13, p1

    int-to-long v14, v13

    invoke-static {v1, v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMsg;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4262
    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMsg;->addSmsc(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4263
    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMsg;->addLocalUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4264
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v14

    div-int/lit8 v14, v14, 0x2

    invoke-static {v1, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMsg;->addContentLen(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4265
    invoke-static {v1, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMsg;->addContentBody(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4266
    invoke-static {v1, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMsg;->addContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4267
    invoke-static {v1, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMsg;->addContentSubType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4268
    const/4 v14, -0x1

    if-eq v12, v14, :cond_1

    .line 4269
    invoke-static {v1, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMsg;->addInReplyTo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4271
    :cond_1
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMsg;->endRequestSendMsg(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v14

    .line 4273
    .local v14, "reqOffset":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4274
    const/16 v15, 0x191

    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4275
    const/16 v15, 0x21

    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4276
    invoke-static {v1, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4278
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v15

    .line 4280
    .local v15, "requestOffSet":I
    move-object/from16 v0, p0

    move-object/from16 v2, p9

    invoke-direct {v0, v1, v15, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4281
    return-void
.end method

.method public sendSmsResponse(ILjava/lang/String;I)V
    .locals 5
    .param p1, "handle"    # I
    .param p2, "callId"    # Ljava/lang/String;
    .param p3, "status"    # I

    .line 4310
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4311
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 4312
    .local v1, "callIdOffset":I
    if-eqz p2, :cond_0

    .line 4313
    invoke-virtual {v0, p2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 4316
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReceiveSmsResp;->startRequestReceiveSmsResp(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4317
    int-to-long v2, p1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReceiveSmsResp;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4318
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 4319
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReceiveSmsResp;->addCallId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4321
    :cond_1
    int-to-long v2, p3

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReceiveSmsResp;->addStatus(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4322
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReceiveSmsResp;->endRequestReceiveSmsResp(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4324
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4325
    const/16 v3, 0x193

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4326
    const/16 v3, 0x23

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4327
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4329
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 4331
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4332
    return-void
.end method

.method public sendSmsRpAckResponse(ILjava/lang/String;)V
    .locals 5
    .param p1, "handle"    # I
    .param p2, "callId"    # Ljava/lang/String;

    .line 4285
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4286
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 4287
    .local v1, "callIdOffset":I
    if-eqz p2, :cond_0

    .line 4288
    invoke-virtual {v0, p2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 4291
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendRpAckResp;->startRequestSendRpAckResp(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4292
    int-to-long v2, p1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendRpAckResp;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4293
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 4294
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendRpAckResp;->addCallId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4296
    :cond_1
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendRpAckResp;->endRequestSendRpAckResp(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4298
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4299
    const/16 v3, 0x192

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4300
    const/16 v3, 0x22

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4301
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4303
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 4305
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4306
    return-void
.end method

.method public sendText(IILjava/lang/String;I)V
    .locals 5
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "text"    # Ljava/lang/String;
    .param p4, "len"    # I

    .line 3654
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendText: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ,text "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "len "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3656
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3658
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v0, p3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 3659
    .local v1, "textOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendText;->startRequestSendText(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3660
    int-to-long v2, p1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendText;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3661
    int-to-long v2, p2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendText;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3662
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendText;->addText(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3663
    int-to-long v2, p4

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendText;->addLen(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3664
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendText;->endRequestSendText(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3666
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3667
    const/16 v3, 0xea

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3668
    const/16 v3, 0x5d

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3669
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3671
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 3673
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3674
    return-void
.end method

.method public sendX509CertVerifyResponse(ZLjava/lang/String;)V
    .locals 5
    .param p1, "result"    # Z
    .param p2, "reason"    # Ljava/lang/String;

    .line 4353
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendX509CertVerifyResponse(): result "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", reason "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4356
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4358
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 4359
    .local v1, "reasonOffset":I
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 4360
    invoke-virtual {v0, p2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 4363
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestX509CertVerifyResult;->startRequestX509CertVerifyResult(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4364
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 4365
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestX509CertVerifyResult;->addReason(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4367
    :cond_1
    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestX509CertVerifyResult;->addResult(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 4368
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestX509CertVerifyResult;->endRequestX509CertVerifyResult(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4371
    .local v2, "sendX509CertVerifyResponseOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4372
    const/16 v3, 0x386

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4373
    const/16 v3, 0x6a

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4374
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4375
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 4377
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4378
    return-void
.end method

.method public setPreferredImpu(ILjava/lang/String;)V
    .locals 5
    .param p1, "handle"    # I
    .param p2, "impu"    # Ljava/lang/String;

    .line 1360
    const-string v0, ""

    .line 1362
    .local v0, "impuLog":Ljava/lang/String;
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->hidePrivateInfoFromSipMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1364
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setPreferredImpu: handle "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " impu "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "StackIF"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1367
    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1369
    .local v1, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    int-to-long v2, p1

    invoke-direct {p0, v1, v2, v3, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->preferredImpuReq(Lcom/google/flatbuffers/FlatBufferBuilder;JLjava/lang/String;)I

    move-result v2

    .line 1371
    .local v2, "impuOffset":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1372
    const/16 v3, 0x6b

    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1374
    const/4 v3, 0x6

    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1375
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1377
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 1379
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1380
    return-void
.end method

.method public setSilentLogEnabled(Z)V
    .locals 4
    .param p1, "onoff"    # Z

    .line 5768
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setSilentLogEnabled: onoff "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5770
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 5772
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSilentLogEnabled;->startRequestSilentLogEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 5773
    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSilentLogEnabled;->addOnoff(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 5774
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSilentLogEnabled;->endRequestSilentLogEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 5777
    .local v1, "setSilentLogEnabledOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 5778
    const/16 v2, 0x387

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 5779
    const/16 v2, 0x6b

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 5780
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 5781
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 5783
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 5784
    return-void
.end method

.method public setTextMode(II)V
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "mode"    # I

    .line 4449
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setTextMode(): mode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4451
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4453
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSetTextMode;->startRequestSetTextMode(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4454
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSetTextMode;->addTextMode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4455
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSetTextMode;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4456
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSetTextMode;->endRequestSetTextMode(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4459
    .local v1, "setTextModeOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4460
    const/16 v2, 0x70

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4461
    const/16 v2, 0x9

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4462
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4463
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4465
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4466
    return-void
.end method

.method public startCamera(III)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "cameraId"    # I

    .line 2976
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startCamera: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", cameraId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2979
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2981
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartCamera;->startRequestStartCamera(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2982
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartCamera;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2983
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartCamera;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2984
    int-to-long v1, p3

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartCamera;->addCamera(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2985
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartCamera;->endRequestStartCamera(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2987
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2988
    const/16 v2, 0xdf

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2989
    const/16 v2, 0x42

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2990
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2992
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 2994
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2995
    return-void
.end method

.method public startLocalRingBackTone(IIIILandroid/os/Message;)V
    .locals 3
    .param p1, "handle"    # I
    .param p2, "streamType"    # I
    .param p3, "volume"    # I
    .param p4, "toneType"    # I
    .param p5, "result"    # Landroid/os/Message;

    .line 4157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startLocalRingBackTone: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4159
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4161
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartLocalRingBackTone;->startRequestStartLocalRingBackTone(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4162
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartLocalRingBackTone;->addStreamType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4163
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartLocalRingBackTone;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4164
    int-to-long v1, p3

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartLocalRingBackTone;->addVolume(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4165
    int-to-long v1, p4

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartLocalRingBackTone;->addToneType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4166
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartLocalRingBackTone;->endRequestStartLocalRingBackTone(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4168
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4169
    const/16 v2, 0xe7

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4170
    const/16 v2, 0x66

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4171
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4173
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4175
    .local v2, "requestOffSet":I
    invoke-direct {p0, v0, v2, p5}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4176
    return-void
.end method

.method public startRecord(IILjava/lang/String;)V
    .locals 5
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "filePath"    # Ljava/lang/String;

    .line 4199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startRecord: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4202
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4204
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 4205
    .local v1, "filePathOffset":I
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 4206
    invoke-virtual {v0, p3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 4209
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartRecord;->startRequestStartRecord(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4210
    int-to-long v2, p1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartRecord;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4211
    int-to-long v2, p2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartRecord;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4212
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartRecord;->addFilepath(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4213
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartRecord;->endRequestStartRecord(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4215
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4216
    const/16 v3, 0xef

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4217
    const/16 v3, 0x6d

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4218
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4220
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 4222
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4223
    return-void
.end method

.method public startVideoEarlyMedia(II)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I

    .line 3860
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3862
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartVideoEarlymedia;->startRequestStartVideoEarlymedia(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3863
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartVideoEarlymedia;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3864
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartVideoEarlymedia;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3865
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartVideoEarlymedia;->endRequestStartVideoEarlymedia(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3867
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3868
    const/16 v2, 0xeb

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3869
    const/16 v2, 0x57

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3870
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3872
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3874
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3875
    return-void
.end method

.method public stopCamera(I)V
    .locals 4
    .param p1, "handle"    # I

    .line 2998
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "stopCamera: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3001
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3003
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStopCamera;->startRequestStopCamera(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3004
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStopCamera;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3005
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStopCamera;->endRequestStopCamera(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3007
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3008
    const/16 v2, 0xe2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3009
    const/16 v2, 0x43

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3010
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3012
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3014
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3015
    return-void
.end method

.method public stopLocalRingBackTone(I)V
    .locals 4
    .param p1, "handle"    # I

    .line 4179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "stopLocalRingBackTone: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4182
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4184
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStopLocalRingBackTone;->startRequestStopLocalRingBackTone(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4185
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStopLocalRingBackTone;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4186
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStopLocalRingBackTone;->endRequestStopLocalRingBackTone(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4188
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4189
    const/16 v2, 0xe8

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4190
    const/16 v2, 0x67

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4191
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4193
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4195
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4196
    return-void
.end method

.method public stopRecord(II)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I

    .line 4225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "stopRecord: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4228
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4230
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStopRecord;->startRequestStopRecord(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4231
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStopRecord;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4232
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStopRecord;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4233
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStopRecord;->endRequestStopRecord(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4235
    .local v1, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4236
    const/16 v2, 0xf0

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4237
    const/16 v2, 0x6e

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4238
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4240
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4242
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4243
    return-void
.end method

.method public transferCall(IILjava/lang/String;ILandroid/os/Message;)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "sessionId"    # I
    .param p3, "targetUri"    # Ljava/lang/String;
    .param p4, "replacingSessionId"    # I
    .param p5, "result"    # Landroid/os/Message;

    .line 3417
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3419
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v0, p3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 3420
    .local v1, "uriOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestTransferCall;->startRequestTransferCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3421
    int-to-long v2, p1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestTransferCall;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3422
    int-to-long v2, p2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestTransferCall;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3423
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestTransferCall;->addTargetUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3425
    if-lez p4, :cond_0

    .line 3426
    int-to-long v2, p4

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestTransferCall;->addReplacingSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3428
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestTransferCall;->endRequestTransferCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3430
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3431
    const/16 v3, 0xd4

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3432
    const/16 v3, 0x13

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3433
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3435
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 3437
    .local v3, "requestOffSet":I
    invoke-direct {p0, v0, v3, p5}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3438
    return-void
.end method

.method public unRegisterUaListener(I)V
    .locals 2
    .param p1, "handle"    # I

    .line 498
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "unRegisterUaListener Handle : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->mUaListenerList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 500
    return-void
.end method

.method public updateAudioInterface(ILjava/lang/String;Landroid/os/Message;)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "mode"    # Ljava/lang/String;
    .param p3, "result"    # Landroid/os/Message;

    .line 4136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateAudioInterface: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mode "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4138
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4140
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v0, p2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 4141
    .local v1, "modeOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateAudioInterface;->startRequestUpdateAudioInterface(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4142
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateAudioInterface;->addMode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4143
    int-to-long v2, p1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateAudioInterface;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4144
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateAudioInterface;->endRequestUpdateAudioInterface(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4146
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4147
    const/16 v3, 0xe1

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4148
    const/16 v3, 0x46

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4149
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4151
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 4153
    .local v3, "requestOffSet":I
    invoke-direct {p0, v0, v3, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4154
    return-void
.end method

.method public updateCall(IIIIILjava/lang/String;)V
    .locals 5
    .param p1, "mHandle"    # I
    .param p2, "sessionId"    # I
    .param p3, "action"    # I
    .param p4, "codecType"    # I
    .param p5, "cause"    # I
    .param p6, "reasonText"    # Ljava/lang/String;

    .line 3777
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3779
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v1, -0x1

    .line 3780
    .local v1, "reasonOffset":I
    invoke-static {p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 3781
    invoke-virtual {v0, p6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 3784
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCall;->startRequestUpdateCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3786
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 3787
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCall;->addReasonText(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3790
    :cond_1
    int-to-long v2, p5

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCall;->addCause(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3791
    invoke-static {v0, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCall;->addCodecType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3792
    invoke-static {v0, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCall;->addAction(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3793
    int-to-long v2, p2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCall;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3794
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCall;->endRequestUpdateCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3797
    .local v2, "updateCallOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3798
    const/16 v3, 0xce

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3799
    const/16 v3, 0xf

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3800
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3801
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 3803
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3804
    return-void
.end method

.method public updateConfCall(IIIILjava/lang/String;)V
    .locals 5
    .param p1, "handle"    # I
    .param p2, "session"    # I
    .param p3, "cmd"    # I
    .param p4, "participantId"    # I
    .param p5, "participant"    # Ljava/lang/String;

    .line 3390
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateConfCall: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " confSession "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " updateCmd "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " participantID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3394
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3396
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v0, p5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 3397
    .local v1, "parOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateConfCall;->startRequestUpdateConfCall(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3398
    int-to-long v2, p2

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateConfCall;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3399
    int-to-long v2, p3

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateConfCall;->addCmd(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3400
    int-to-long v2, p4

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateConfCall;->addParticipantId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3401
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateConfCall;->addParticipant(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3402
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateConfCall;->endRequestUpdateConfCall(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3404
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3405
    const/16 v3, 0xd7

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3406
    const/16 v3, 0x1f

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3407
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3409
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 3411
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3412
    return-void
.end method

.method public updateGeolocation(ILcom/sec/internal/ims/gls/LocationInfo;)V
    .locals 22
    .param p1, "handle"    # I
    .param p2, "geolocation"    # Lcom/sec/internal/ims/gls/LocationInfo;

    .line 1440
    move/from16 v0, p1

    move-object/from16 v1, p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "StackIF"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1443
    new-instance v2, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1445
    .local v2, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v3, -0x1

    .line 1446
    .local v3, "latitudeOffset":I
    iget-object v4, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mLatitude:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1447
    iget-object v4, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mLatitude:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 1450
    :cond_0
    const/4 v4, -0x1

    .line 1451
    .local v4, "longitudeOffset":I
    iget-object v5, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mLongitude:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1452
    iget-object v5, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mLongitude:Ljava/lang/String;

    invoke-virtual {v2, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 1455
    :cond_1
    const/4 v5, -0x1

    .line 1456
    .local v5, "altitudeOffset":I
    iget-object v6, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mAltitude:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 1457
    iget-object v6, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mAltitude:Ljava/lang/String;

    invoke-virtual {v2, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 1460
    :cond_2
    const/4 v6, -0x1

    .line 1461
    .local v6, "accuracyOffset":I
    iget-object v7, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mAccuracy:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 1462
    iget-object v7, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mAccuracy:Ljava/lang/String;

    invoke-virtual {v2, v7}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v6

    .line 1465
    :cond_3
    const/4 v7, -0x1

    .line 1466
    .local v7, "providertypeOffset":I
    iget-object v8, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mProviderType:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_4

    .line 1467
    iget-object v8, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mProviderType:Ljava/lang/String;

    invoke-virtual {v2, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v7

    .line 1470
    :cond_4
    const/4 v8, -0x1

    .line 1471
    .local v8, "retentionexpiresOffset":I
    iget-object v9, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mRetentionExpires:Ljava/lang/String;

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_5

    .line 1472
    iget-object v9, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mRetentionExpires:Ljava/lang/String;

    invoke-virtual {v2, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 1475
    :cond_5
    const/4 v9, -0x1

    .line 1476
    .local v9, "srsnameOffset":I
    iget-object v10, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mSRSName:Ljava/lang/String;

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_6

    .line 1477
    iget-object v10, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mSRSName:Ljava/lang/String;

    invoke-virtual {v2, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 1480
    :cond_6
    const/4 v10, -0x1

    .line 1481
    .local v10, "radiusuomOffset":I
    iget-object v11, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mRadiusUOM:Ljava/lang/String;

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_7

    .line 1482
    iget-object v11, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mRadiusUOM:Ljava/lang/String;

    invoke-virtual {v2, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 1485
    :cond_7
    const/4 v11, -0x1

    .line 1486
    .local v11, "osOffset":I
    iget-object v12, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mOS:Ljava/lang/String;

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_8

    .line 1487
    iget-object v12, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mOS:Ljava/lang/String;

    invoke-virtual {v2, v12}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 1490
    :cond_8
    const/4 v12, -0x1

    .line 1491
    .local v12, "deviceidOffset":I
    iget-object v13, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mDeviceId:Ljava/lang/String;

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_9

    .line 1492
    iget-object v13, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v2, v13}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 1495
    :cond_9
    const/4 v13, -0x1

    .line 1496
    .local v13, "countryOffset":I
    iget-object v14, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_a

    .line 1497
    iget-object v14, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    invoke-virtual {v2, v14}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 1500
    :cond_a
    const/4 v14, -0x1

    .line 1501
    .local v14, "a1Offset":I
    iget-object v15, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mA1:Ljava/lang/String;

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_b

    .line 1502
    iget-object v15, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mA1:Ljava/lang/String;

    invoke-virtual {v2, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 1505
    :cond_b
    const/4 v15, -0x1

    .line 1506
    .local v15, "a3Offset":I
    move/from16 v16, v15

    .end local v15    # "a3Offset":I
    .local v16, "a3Offset":I
    iget-object v15, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mA3:Ljava/lang/String;

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_c

    .line 1507
    iget-object v15, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mA3:Ljava/lang/String;

    invoke-virtual {v2, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .end local v16    # "a3Offset":I
    .restart local v15    # "a3Offset":I
    goto :goto_0

    .line 1506
    .end local v15    # "a3Offset":I
    .restart local v16    # "a3Offset":I
    :cond_c
    move/from16 v15, v16

    .line 1510
    .end local v16    # "a3Offset":I
    .restart local v15    # "a3Offset":I
    :goto_0
    const/16 v16, -0x1

    .line 1511
    .local v16, "a6Offset":I
    iget-object v0, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mA6:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 1512
    iget-object v0, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mA6:Ljava/lang/String;

    invoke-virtual {v2, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v0, v16

    goto :goto_1

    .line 1511
    :cond_d
    move/from16 v0, v16

    .line 1515
    .end local v16    # "a6Offset":I
    .local v0, "a6Offset":I
    :goto_1
    const/16 v16, -0x1

    .line 1516
    .local v16, "hnoOffset":I
    move/from16 v17, v3

    .end local v3    # "latitudeOffset":I
    .local v17, "latitudeOffset":I
    iget-object v3, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mHNO:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 1517
    iget-object v3, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mHNO:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v3, v16

    goto :goto_2

    .line 1516
    :cond_e
    move/from16 v3, v16

    .line 1520
    .end local v16    # "hnoOffset":I
    .local v3, "hnoOffset":I
    :goto_2
    const/16 v16, -0x1

    .line 1521
    .local v16, "pcOffset":I
    move/from16 v18, v4

    .end local v4    # "longitudeOffset":I
    .local v18, "longitudeOffset":I
    iget-object v4, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mPC:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_f

    .line 1522
    iget-object v4, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mPC:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v4, v16

    goto :goto_3

    .line 1521
    :cond_f
    move/from16 v4, v16

    .line 1525
    .end local v16    # "pcOffset":I
    .local v4, "pcOffset":I
    :goto_3
    const/16 v16, -0x1

    .line 1526
    .local v16, "locationtimeOffset":I
    move/from16 v19, v5

    .end local v5    # "altitudeOffset":I
    .local v19, "altitudeOffset":I
    iget-object v5, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mLocationTime:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_10

    .line 1527
    iget-object v5, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mLocationTime:Ljava/lang/String;

    invoke-virtual {v2, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v5, v16

    goto :goto_4

    .line 1526
    :cond_10
    move/from16 v5, v16

    .line 1530
    .end local v16    # "locationtimeOffset":I
    .local v5, "locationtimeOffset":I
    :goto_4
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->startRequestUpdateGeolocation(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1532
    const/4 v1, -0x1

    if-eq v5, v1, :cond_11

    .line 1533
    invoke-static {v2, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addLocationtime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1536
    :cond_11
    if-eq v4, v1, :cond_12

    .line 1537
    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addPc(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1540
    :cond_12
    if-eq v3, v1, :cond_13

    .line 1541
    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addHno(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1544
    :cond_13
    if-eq v0, v1, :cond_14

    .line 1545
    invoke-static {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addA6(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1548
    :cond_14
    if-eq v15, v1, :cond_15

    .line 1549
    invoke-static {v2, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addA3(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1552
    :cond_15
    if-eq v14, v1, :cond_16

    .line 1553
    invoke-static {v2, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addA1(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1556
    :cond_16
    if-eq v13, v1, :cond_17

    .line 1557
    invoke-static {v2, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addCountry(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1560
    :cond_17
    if-eq v12, v1, :cond_18

    .line 1561
    invoke-static {v2, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addDeviceid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1564
    :cond_18
    if-eq v11, v1, :cond_19

    .line 1565
    invoke-static {v2, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addOs(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1568
    :cond_19
    if-eq v10, v1, :cond_1a

    .line 1569
    invoke-static {v2, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addRadiusuom(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1572
    :cond_1a
    if-eq v9, v1, :cond_1b

    .line 1573
    invoke-static {v2, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addSrsname(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1576
    :cond_1b
    if-eq v8, v1, :cond_1c

    .line 1577
    invoke-static {v2, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addRetentionexpires(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1580
    :cond_1c
    if-eq v7, v1, :cond_1d

    .line 1581
    invoke-static {v2, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addProvidertype(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1584
    :cond_1d
    if-eq v6, v1, :cond_1e

    .line 1585
    invoke-static {v2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addAccuracy(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1588
    :cond_1e
    move/from16 v16, v0

    move/from16 v0, v19

    .end local v19    # "altitudeOffset":I
    .local v0, "altitudeOffset":I
    .local v16, "a6Offset":I
    if-eq v0, v1, :cond_1f

    .line 1589
    invoke-static {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addAltitude(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1592
    :cond_1f
    move/from16 v19, v0

    move/from16 v0, v18

    .end local v18    # "longitudeOffset":I
    .local v0, "longitudeOffset":I
    .restart local v19    # "altitudeOffset":I
    if-eq v0, v1, :cond_20

    .line 1593
    invoke-static {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addLongitude(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1596
    :cond_20
    move/from16 v18, v0

    move/from16 v0, v17

    .end local v17    # "latitudeOffset":I
    .local v0, "latitudeOffset":I
    .restart local v18    # "longitudeOffset":I
    if-eq v0, v1, :cond_21

    .line 1597
    invoke-static {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addLatitude(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1600
    :cond_21
    move/from16 v1, p1

    move/from16 v17, v3

    move/from16 v20, v4

    .end local v3    # "hnoOffset":I
    .end local v4    # "pcOffset":I
    .local v17, "hnoOffset":I
    .local v20, "pcOffset":I
    int-to-long v3, v1

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1601
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateGeolocation;->endRequestUpdateGeolocation(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 1604
    .local v3, "updateGeoLocationOffset":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1605
    const/16 v4, 0x259

    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1606
    const/16 v4, 0x56

    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1607
    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1608
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 1610
    .local v4, "requestOffSet":I
    move/from16 v21, v0

    .end local v0    # "latitudeOffset":I
    .local v21, "latitudeOffset":I
    const/4 v0, 0x0

    move-object/from16 v1, p0

    invoke-direct {v1, v2, v4, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1611
    return-void
.end method

.method public updatePani(ILjava/util/List;)V
    .locals 4
    .param p1, "handle"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1383
    .local p2, "panis":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updatePani: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " pani: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1386
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1388
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    int-to-long v1, p1

    invoke-direct {p0, v0, v1, v2, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->updatePaniReq(Lcom/google/flatbuffers/FlatBufferBuilder;JLjava/util/List;)I

    move-result v1

    .line 1390
    .local v1, "paniOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1391
    const/16 v2, 0x258

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1393
    const/16 v2, 0x44

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1394
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1396
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1398
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1399
    return-void
.end method

.method public updateRat(II)V
    .locals 8
    .param p1, "handle"    # I
    .param p2, "network"    # I

    .line 1421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateRat: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " network: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1424
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1426
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    int-to-long v4, p1

    int-to-long v6, p2

    move-object v2, p0

    move-object v3, v0

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->ratReq(Lcom/google/flatbuffers/FlatBufferBuilder;JJ)I

    move-result v1

    .line 1428
    .local v1, "ratOffSet":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1429
    const/16 v2, 0x25a

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1431
    const/16 v2, 0x4d

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1432
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1434
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1436
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1437
    return-void
.end method

.method public updateScreenOnOff(II)V
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "on"    # I

    .line 4037
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateScreenOnOff: on "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4039
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4041
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/ScreenConfig;->startScreenConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4042
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/ScreenConfig;->addOn(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4043
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/ScreenConfig;->endScreenConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4045
    .local v1, "configOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->startRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4046
    const/4 v2, 0x6

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfigType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4047
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfig(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4048
    int-to-long v2, p1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4049
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->endRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4051
    .local v2, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4052
    const/16 v3, 0x65

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4053
    const/4 v3, 0x1

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4054
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4056
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 4057
    .local v3, "requestOffSet":I
    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4058
    return-void
.end method

.method public updateServiceVersion(ILjava/util/HashMap;)V
    .locals 10
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 4061
    .local p2, "svMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "StackIF["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateServiceVersion:phoneId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4063
    invoke-virtual {p2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 4064
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4065
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 4068
    :cond_0
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4070
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-direct {p0, v0, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->translateExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/util/HashMap;)Ljava/util/List;

    move-result-object v1

    .line 4071
    .local v1, "pairList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    .line 4072
    .local v2, "pairOffsetArr":[I
    const/4 v3, 0x0

    .line 4073
    .local v3, "i":I
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 4074
    .local v5, "pair":I
    add-int/lit8 v6, v3, 0x1

    .end local v3    # "i":I
    .local v6, "i":I
    aput v5, v2, v3

    .line 4075
    .end local v5    # "pair":I
    move v3, v6

    goto :goto_1

    .line 4076
    .end local v6    # "i":I
    .restart local v3    # "i":I
    :cond_1
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->createPairVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v4

    .line 4078
    .local v4, "pairOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->startExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4079
    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->addPair(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4080
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ExtraHeader;->endExtraHeader(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 4082
    .local v5, "extraHeaderOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/ServiceVersionConfig;->startServiceVersionConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4083
    invoke-static {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/ServiceVersionConfig;->addExtraHeaders(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4084
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/ServiceVersionConfig;->endServiceVersionConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v6

    .line 4086
    .local v6, "svOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->startRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4087
    const/4 v7, 0x5

    invoke-static {v0, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfigType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4088
    int-to-long v7, p1

    invoke-static {v0, v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4089
    invoke-static {v0, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->addConfig(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4090
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig;->endRequestUpdateCommonConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v7

    .line 4092
    .local v7, "reqOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4093
    const/16 v8, 0x65

    invoke-static {v0, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4094
    const/4 v8, 0x1

    invoke-static {v0, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4095
    invoke-static {v0, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4097
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v8

    .line 4098
    .local v8, "requestOffSet":I
    const/4 v9, 0x0

    invoke-direct {p0, v0, v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4099
    return-void
.end method

.method public updateSimInfo(II)V
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "simInfo"    # I

    .line 4429
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateSimInfo(): simInfo: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4431
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 4433
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateSimInfo;->startRequestUpdateSimInfo(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4434
    int-to-long v1, p2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateSimInfo;->addSimInfo(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4435
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateSimInfo;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 4436
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateSimInfo;->endRequestUpdateSimInfo(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 4439
    .local v1, "updateSimInfoOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 4440
    const/16 v2, 0x6f

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4441
    const/16 v2, 0x68

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 4442
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 4443
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 4445
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 4446
    return-void
.end method

.method public updateTimeInPlani(IJ)V
    .locals 8
    .param p1, "handle"    # I
    .param p2, "time"    # J

    .line 1402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateTimeInPlani: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " time: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1405
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1407
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    int-to-long v4, p1

    move-object v2, p0

    move-object v3, v0

    move-wide v6, p2

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->planiTimeReq(Lcom/google/flatbuffers/FlatBufferBuilder;JJ)I

    move-result v1

    .line 1409
    .local v1, "planiTimeOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1410
    const/16 v2, 0x25b

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1412
    const/16 v2, 0x4e

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1413
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1415
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1417
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1418
    return-void
.end method

.method public updateVceConfig(IZ)V
    .locals 4
    .param p1, "handle"    # I
    .param p2, "config"    # Z

    .line 1614
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateVceConfig: handle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", vceEnabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StackIF"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1617
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1619
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateVceConfig;->startRequestUpdateVceConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1620
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateVceConfig;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1621
    invoke-static {v0, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateVceConfig;->addVceConfig(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1622
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateVceConfig;->endRequestUpdateVceConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 1625
    .local v1, "UpdateVceConfigOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1626
    const/16 v2, 0x6e

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1627
    const/16 v2, 0x61

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1628
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1629
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1631
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 1632
    return-void
.end method

.method public updateXqEnable(IZ)V
    .locals 4
    .param p1, "phone_id"    # I
    .param p2, "enable"    # Z

    .line 3944
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "StackIF["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateXqEnable():  enable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3946
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 3948
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateXqEnable;->startRequestUpdateXqEnable(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3949
    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateXqEnable;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3950
    invoke-static {v0, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateXqEnable;->addEnable(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 3951
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateXqEnable;->endRequestUpdateXqEnable(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3954
    .local v1, "offsetXqEanble":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3955
    const/16 v2, 0x72

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3956
    const/16 v2, 0xb

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3957
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3958
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 3960
    .local v2, "requestOffSet":I
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRequest(Lcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 3961
    return-void
.end method
