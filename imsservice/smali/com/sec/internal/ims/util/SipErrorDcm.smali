.class public Lcom/sec/internal/ims/util/SipErrorDcm;
.super Lcom/sec/internal/ims/util/SipErrorBase;
.source "SipErrorDcm.java"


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
    if-gez p1, :cond_0

    .line 20
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorDcm;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 22
    :cond_0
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

    const/16 v0, 0xc

    if-eq p1, v0, :cond_4

    const/16 v0, 0xe

    if-eq p1, v0, :cond_4

    .line 37
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorDcm;->BUSY_HERE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 35
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorDcm;->TEMPORARILY_UNAVAIABLE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 33
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorDcm;->BUSY_HERE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 31
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorDcm;->TEMPORARILY_UNAVAIABLE:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 28
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorDcm;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    return-object v0

    .line 24
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorDcm;->BUSY_HERE:Lcom/sec/ims/util/SipError;

    return-object v0
.end method
