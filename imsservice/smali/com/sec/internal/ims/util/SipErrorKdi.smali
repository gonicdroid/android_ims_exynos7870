.class public Lcom/sec/internal/ims/util/SipErrorKdi;
.super Lcom/sec/internal/ims/util/SipErrorBase;
.source "SipErrorKdi.java"


# static fields
.field public static final MULTIPARTY_CALL_IS_ESTABLISHED:Lcom/sec/ims/util/SipError;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 18
    new-instance v0, Lcom/sec/ims/util/SipError;

    const/16 v1, 0x1e6

    const-string v2, "Already On Two Calls"

    invoke-direct {v0, v1, v2}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/util/SipErrorKdi;->MULTIPARTY_CALL_IS_ESTABLISHED:Lcom/sec/ims/util/SipError;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/sec/internal/ims/util/SipErrorBase;-><init>()V

    return-void
.end method


# virtual methods
.method public getFromRejectReason(I)Lcom/sec/ims/util/SipError;
    .locals 1
    .param p1, "reason"    # I

    .line 23
    const/4 v0, 0x2

    if-eq p1, v0, :cond_5

    const/4 v0, 0x3

    if-eq p1, v0, :cond_4

    const/4 v0, 0x6

    if-eq p1, v0, :cond_3

    const/4 v0, 0x7

    if-eq p1, v0, :cond_2

    const/16 v0, 0x9

    if-eq p1, v0, :cond_1

    const/16 v0, 0xa

    if-eq p1, v0, :cond_3

    const/16 v0, 0xd

    if-eq p1, v0, :cond_0

    .line 38
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorKdi;->DECLINE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 25
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorKdi;->SERVER_INTERNAL_ERROR:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 36
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorKdi;->TEMPORARILY_UNAVAIABLE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 34
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorKdi;->BUSY_HERE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 32
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorKdi;->TEMPORARILY_UNAVAIABLE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 29
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorKdi;->DECLINE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 27
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorKdi;->BUSY_HERE:Lcom/sec/ims/util/SipError;

    return-object v0
.end method
