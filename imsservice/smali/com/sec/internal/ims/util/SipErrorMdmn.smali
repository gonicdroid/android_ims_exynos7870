.class public Lcom/sec/internal/ims/util/SipErrorMdmn;
.super Lcom/sec/internal/ims/util/SipErrorBase;
.source "SipErrorMdmn.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/sec/internal/ims/util/SipErrorBase;-><init>()V

    return-void
.end method


# virtual methods
.method public getFromRejectReason(I)Lcom/sec/ims/util/SipError;
    .locals 1
    .param p1, "reason"    # I

    .line 19
    const/4 v0, 0x2

    if-eq p1, v0, :cond_6

    const/4 v0, 0x3

    if-eq p1, v0, :cond_5

    const/4 v0, 0x6

    if-eq p1, v0, :cond_4

    const/4 v0, 0x7

    if-eq p1, v0, :cond_3

    const/16 v0, 0x9

    if-eq p1, v0, :cond_2

    const/16 v0, 0xa

    if-eq p1, v0, :cond_4

    const/16 v0, 0xd

    if-eq p1, v0, :cond_1

    const/16 v0, 0xf

    if-eq p1, v0, :cond_0

    .line 36
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorMdmn;->DECLINE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 34
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorMdmn;->E911_NOT_ALLOWED_ON_SD:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 32
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorMdmn;->NOT_ACCEPTABLE_GLOBALLY:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 30
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorMdmn;->TEMPORARILY_UNAVAIABLE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 28
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorMdmn;->BUSY_HERE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 26
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorMdmn;->TEMPORARILY_UNAVAIABLE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 23
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorMdmn;->DECLINE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 21
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorMdmn;->BUSY_HERE:Lcom/sec/ims/util/SipError;

    return-object v0
.end method
