.class public Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/TmoJanskyOperation;
.super Ljava/lang/Object;
.source "TmoJanskyOperation.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/TmoJanskyOperation;

    .line 13
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/TmoJanskyOperation;->LOG_TAG:Ljava/lang/String;

    .line 12
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getOperation(IIILandroid/os/Bundle;)I
    .locals 6
    .param p0, "deviceEventType"    # I
    .param p1, "prevNsdsBaseOperation"    # I
    .param p2, "responseCode"    # I
    .param p3, "dataMap"    # Landroid/os/Bundle;

    .line 18
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/TmoJanskyOperation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getOperation: eventType-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " prevOp-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    const/4 v0, -0x1

    .line 22
    .local v0, "operation":I
    const/4 v1, -0x1

    if-ne p1, v1, :cond_3

    .line 23
    const/16 v1, 0x9

    if-eq p0, v1, :cond_2

    const/16 v1, 0xb

    if-eq p0, v1, :cond_1

    const/16 v1, 0x13

    if-eq p0, v1, :cond_0

    packed-switch p0, :pswitch_data_0

    .line 45
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/TmoJanskyOperation;->LOG_TAG:Ljava/lang/String;

    const-string v2, "None of the event type match when prev nsds operation is -1"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    goto :goto_1

    .line 39
    :pswitch_0
    const/16 v0, 0xc

    .line 40
    goto :goto_1

    .line 36
    :pswitch_1
    const/16 v0, 0xb

    .line 37
    goto :goto_1

    .line 33
    :pswitch_2
    const/16 v0, 0xa

    .line 34
    goto :goto_1

    .line 42
    :cond_0
    const/16 v0, 0xf

    .line 43
    goto :goto_1

    .line 25
    :cond_1
    const/4 v0, 0x1

    .line 26
    goto :goto_1

    .line 30
    :cond_2
    :pswitch_3
    const/16 v0, 0x9

    .line 31
    goto :goto_1

    .line 50
    :cond_3
    const/4 v1, 0x1

    const/16 v2, 0x3e8

    if-eq p1, v1, :cond_b

    const/4 v1, 0x3

    const/16 v3, 0x8

    const/4 v4, 0x6

    if-eq p1, v1, :cond_8

    if-eq p1, v4, :cond_7

    const/4 v1, 0x7

    if-eq p1, v1, :cond_6

    if-eq p1, v3, :cond_4

    .line 83
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/TmoJanskyOperation;->LOG_TAG:Ljava/lang/String;

    const-string v2, "None of the prevNsdsBaseOperatione match"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 69
    :cond_4
    if-ne p2, v2, :cond_5

    .line 70
    const/4 v0, 0x6

    .line 72
    :cond_5
    const/4 v0, 0x6

    .line 73
    goto :goto_1

    .line 80
    :cond_6
    const/4 v0, -0x1

    .line 81
    goto :goto_1

    .line 75
    :cond_7
    if-ne p2, v2, :cond_c

    .line 76
    const/4 v0, 0x7

    goto :goto_1

    .line 57
    :cond_8
    const/4 v1, 0x0

    .line 58
    .local v1, "locAndTcStatus":Z
    if-eqz p3, :cond_9

    .line 59
    nop

    .line 60
    const-string v5, "loc_and_tc_status"

    invoke-virtual {p3, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 62
    :cond_9
    if-ne p2, v2, :cond_c

    .line 63
    if-eqz v1, :cond_a

    .line 64
    move v3, v4

    goto :goto_0

    .line 65
    :cond_a
    nop

    :goto_0
    move v0, v3

    goto :goto_1

    .line 52
    .end local v1    # "locAndTcStatus":Z
    :cond_b
    if-ne p2, v2, :cond_c

    .line 53
    const/4 v0, 0x3

    .line 87
    :cond_c
    :goto_1
    return v0

    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
