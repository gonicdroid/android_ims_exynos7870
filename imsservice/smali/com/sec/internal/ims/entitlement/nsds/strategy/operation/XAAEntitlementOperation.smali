.class public Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/XAAEntitlementOperation;
.super Ljava/lang/Object;
.source "XAAEntitlementOperation.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/XAAEntitlementOperation;

    .line 13
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/XAAEntitlementOperation;->LOG_TAG:Ljava/lang/String;

    .line 12
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getInitialOperation(II)I
    .locals 2
    .param p0, "deviceEventType"    # I
    .param p1, "responseCode"    # I

    .line 37
    const/4 v0, -0x1

    .line 38
    .local v0, "operation":I
    const/4 v1, 0x5

    if-eq p0, v1, :cond_3

    const/4 v1, 0x7

    if-eq p0, v1, :cond_2

    const/16 v1, 0x13

    if-eq p0, v1, :cond_1

    const/16 v1, 0xb

    if-eq p0, v1, :cond_0

    const/16 v1, 0xc

    if-eq p0, v1, :cond_2

    .line 56
    const/4 v0, 0x2

    goto :goto_0

    .line 43
    :cond_0
    const/4 v0, 0x1

    .line 44
    goto :goto_0

    .line 53
    :cond_1
    const/16 v0, 0xf

    .line 54
    goto :goto_0

    .line 48
    :cond_2
    const/16 v1, 0x3e8

    if-ne p1, v1, :cond_4

    .line 49
    const/4 v0, 0x2

    goto :goto_0

    .line 40
    :cond_3
    const/4 v0, 0x3

    .line 41
    nop

    .line 59
    :cond_4
    :goto_0
    return v0
.end method

.method private static getNextOperation(IIIZ)I
    .locals 2
    .param p0, "prevNsdsBaseOperation"    # I
    .param p1, "deviceEventType"    # I
    .param p2, "responseCode"    # I
    .param p3, "locAndTcStatus"    # Z

    .line 64
    const/4 v0, -0x1

    .line 65
    .local v0, "operation":I
    const/4 v1, 0x2

    if-eq p0, v1, :cond_1

    const/4 v1, 0x3

    if-eq p0, v1, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    invoke-static {p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/XAAEntitlementOperation;->getOperationAfterLocAndTcCheck(IIZ)I

    move-result v0

    .line 69
    goto :goto_0

    .line 71
    :cond_1
    const/16 v1, 0x3e8

    if-ne p2, v1, :cond_2

    .line 72
    const/4 v0, 0x3

    .line 78
    :cond_2
    :goto_0
    return v0
.end method

.method public static getOperation(IIILandroid/os/Bundle;)I
    .locals 3
    .param p0, "deviceEventType"    # I
    .param p1, "prevNsdsBaseOperation"    # I
    .param p2, "responseCode"    # I
    .param p3, "dataMap"    # Landroid/os/Bundle;

    .line 18
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/XAAEntitlementOperation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getOperation: eventType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " prevOp "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    const/4 v0, 0x0

    .line 22
    .local v0, "locAndTcStatus":Z
    if-eqz p3, :cond_0

    .line 23
    const-string v1, "loc_and_tc_status"

    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 26
    :cond_0
    const/4 v1, -0x1

    .line 27
    .local v1, "operation":I
    const/4 v2, -0x1

    if-ne p1, v2, :cond_1

    .line 28
    invoke-static {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/XAAEntitlementOperation;->getInitialOperation(II)I

    move-result v1

    goto :goto_0

    .line 30
    :cond_1
    invoke-static {p1, p0, p2, v0}, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/XAAEntitlementOperation;->getNextOperation(IIIZ)I

    move-result v1

    .line 33
    :goto_0
    return v1
.end method

.method private static getOperationAfterLocAndTcCheck(IIZ)I
    .locals 3
    .param p0, "deviceEventType"    # I
    .param p1, "responseCode"    # I
    .param p2, "locAndTcStatus"    # Z

    .line 83
    const/4 v0, -0x1

    .line 84
    .local v0, "operation":I
    const/4 v1, 0x2

    const/16 v2, 0x3e8

    if-eq p0, v1, :cond_1

    const/4 v1, 0x5

    if-eq p0, v1, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    if-ne p1, v2, :cond_2

    .line 94
    const/16 v0, 0xd

    goto :goto_0

    .line 86
    :cond_1
    if-ne p1, v2, :cond_2

    .line 87
    if-nez p2, :cond_2

    .line 88
    const/16 v0, 0x8

    .line 100
    :cond_2
    :goto_0
    return v0
.end method
