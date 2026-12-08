.class public Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;
.super Ljava/lang/Object;
.source "ATTWfcEntitlementOperation.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;

    .line 16
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;->LOG_TAG:Ljava/lang/String;

    .line 15
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getInitialOperation(II)I
    .locals 2
    .param p0, "deviceEventType"    # I
    .param p1, "responseCode"    # I

    .line 45
    const/4 v0, -0x1

    .line 46
    .local v0, "operation":I
    const/4 v1, 0x3

    if-eq p0, v1, :cond_6

    const/4 v1, 0x5

    if-eq p0, v1, :cond_5

    const/4 v1, 0x7

    if-eq p0, v1, :cond_4

    const/16 v1, 0x13

    if-eq p0, v1, :cond_3

    const/16 v1, 0xb

    if-eq p0, v1, :cond_2

    const/16 v1, 0xc

    if-eq p0, v1, :cond_4

    const/16 v1, 0xe

    if-eq p0, v1, :cond_1

    const/16 v1, 0xf

    if-eq p0, v1, :cond_0

    .line 73
    const/4 v0, 0x2

    goto :goto_0

    .line 51
    :cond_0
    const/16 v0, 0xb

    .line 52
    goto :goto_0

    .line 48
    :cond_1
    const/16 v0, 0xa

    .line 49
    goto :goto_0

    .line 60
    :cond_2
    const/4 v0, 0x1

    .line 61
    goto :goto_0

    .line 70
    :cond_3
    const/16 v0, 0xf

    .line 71
    goto :goto_0

    .line 65
    :cond_4
    const/16 v1, 0x3e8

    if-ne p1, v1, :cond_7

    .line 66
    const/4 v0, 0x2

    goto :goto_0

    .line 57
    :cond_5
    const/4 v0, 0x3

    .line 58
    goto :goto_0

    .line 54
    :cond_6
    const/4 v0, 0x5

    .line 55
    nop

    .line 76
    :cond_7
    :goto_0
    return v0
.end method

.method private static getNextOperation(Landroid/content/Context;IIIZZLjava/lang/String;)I
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "prevNsdsBaseOperation"    # I
    .param p2, "deviceEventType"    # I
    .param p3, "responseCode"    # I
    .param p4, "locAndTcStatus"    # Z
    .param p5, "onSvcProv"    # Z
    .param p6, "e911AidExp"    # Ljava/lang/String;

    .line 81
    const/4 v0, -0x1

    .line 82
    .local v0, "operation":I
    const/4 v1, 0x2

    if-eq p1, v1, :cond_3

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    const/4 v1, 0x4

    if-eq p1, v1, :cond_1

    const/16 v1, 0x10

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 88
    :cond_0
    invoke-static {p2, p3, p4, p5}, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;->getOperationAfterLocAndTcCheckforAutoOn(IIZZ)I

    move-result v0

    .line 90
    goto :goto_0

    .line 92
    :cond_1
    invoke-static {p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;->getOperationAfterPushTokenRegistration(II)I

    move-result v0

    .line 93
    goto :goto_0

    .line 84
    :cond_2
    invoke-static {p2, p3, p4, p5}, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;->getOperationAfterLocAndTcCheck(IIZZ)I

    move-result v0

    .line 86
    goto :goto_0

    .line 95
    :cond_3
    invoke-static {p0, p2, p3, p6, p5}, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;->getOperationAfterEntitlementCheck(Landroid/content/Context;IILjava/lang/String;Z)I

    move-result v0

    .line 96
    nop

    .line 100
    :goto_0
    return v0
.end method

.method public static getOperation(Landroid/content/Context;IIILandroid/os/Bundle;)I
    .locals 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "deviceEventType"    # I
    .param p2, "prevNsdsBaseOperation"    # I
    .param p3, "responseCode"    # I
    .param p4, "dataMap"    # Landroid/os/Bundle;

    .line 21
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getOperation: eventType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " prevOp "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    const/4 v0, 0x0

    .line 25
    .local v0, "locAndTcStatus":Z
    const/4 v1, 0x0

    .line 26
    .local v1, "onSvcProv":Z
    const/4 v2, 0x0

    .line 28
    .local v2, "e911AidExp":Ljava/lang/String;
    if-eqz p4, :cond_0

    .line 29
    const-string v3, "loc_and_tc_status"

    invoke-virtual {p4, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 30
    const-string/jumbo v3, "svc_prov_status"

    invoke-virtual {p4, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 31
    const-string v3, "e911_aid_exp"

    invoke-virtual {p4, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 34
    :cond_0
    const/4 v10, -0x1

    .line 35
    .local v10, "operation":I
    const/4 v3, -0x1

    if-ne p2, v3, :cond_1

    .line 36
    invoke-static {p1, p3}, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;->getInitialOperation(II)I

    move-result v3

    .end local v10    # "operation":I
    .local v3, "operation":I
    goto :goto_0

    .line 38
    .end local v3    # "operation":I
    .restart local v10    # "operation":I
    :cond_1
    move-object v3, p0

    move v4, p2

    move v5, p1

    move v6, p3

    move v7, v0

    move v8, v1

    move-object v9, v2

    invoke-static/range {v3 .. v9}, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;->getNextOperation(Landroid/content/Context;IIIZZLjava/lang/String;)I

    move-result v3

    .line 41
    .end local v10    # "operation":I
    .restart local v3    # "operation":I
    :goto_0
    return v3
.end method

.method private static getOperationAfterEntitlementCheck(Landroid/content/Context;IILjava/lang/String;Z)I
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "deviceEventType"    # I
    .param p2, "responseCode"    # I
    .param p3, "e911AidExp"    # Ljava/lang/String;
    .param p4, "onSvcProv"    # Z

    .line 105
    const/4 v0, -0x1

    .line 106
    .local v0, "operation":I
    const/16 v1, 0x418

    const/16 v2, 0x3e8

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 148
    :pswitch_1
    if-ne p2, v2, :cond_4

    .line 149
    const/4 v0, 0x3

    goto :goto_0

    .line 143
    :pswitch_2
    if-ne p2, v2, :cond_4

    .line 144
    const/4 v0, 0x3

    goto :goto_0

    .line 124
    :pswitch_3
    if-ne p2, v2, :cond_0

    .line 125
    const/4 v0, 0x4

    goto :goto_0

    .line 127
    :cond_0
    const/4 v0, 0x5

    .line 129
    goto :goto_0

    .line 131
    :pswitch_4
    if-eq p2, v2, :cond_1

    if-ne p2, v1, :cond_4

    .line 133
    :cond_1
    const/4 v0, 0x4

    goto :goto_0

    .line 108
    :pswitch_5
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[ATT_AutoOn] getOperationAfterEntitlementCheck responseCode: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",onSvcProv:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    if-ne p2, v2, :cond_2

    .line 111
    invoke-static {p3}, Lcom/sec/internal/ims/entitlement/util/E911AidValidator;->validate(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 112
    const/4 v0, 0x3

    goto :goto_0

    .line 113
    :cond_2
    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/sec/internal/ims/entitlement/util/EntCscFeatureDetector;->checkWFCAutoOnEnabled(Landroid/content/Context;I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 114
    if-ne p2, v1, :cond_3

    .line 115
    if-nez p4, :cond_4

    .line 116
    const/16 v0, 0x13

    goto :goto_0

    .line 118
    :cond_3
    const/16 v1, 0x427

    if-ne p2, v1, :cond_4

    .line 119
    const/16 v0, 0x13

    .line 155
    :cond_4
    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method private static getOperationAfterLocAndTcCheck(IIZZ)I
    .locals 3
    .param p0, "deviceEventType"    # I
    .param p1, "responseCode"    # I
    .param p2, "locAndTcStatus"    # Z
    .param p3, "onSvcProv"    # Z

    .line 169
    const/4 v0, -0x1

    .line 170
    .local v0, "operation":I
    const/4 v1, 0x2

    const/16 v2, 0x3e8

    if-eq p0, v1, :cond_1

    const/4 v1, 0x5

    if-eq p0, v1, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    if-ne p1, v2, :cond_3

    .line 180
    const/16 v0, 0xd

    goto :goto_0

    .line 172
    :cond_1
    if-ne p1, v2, :cond_3

    .line 173
    if-eqz p2, :cond_2

    if-eqz p3, :cond_3

    .line 174
    :cond_2
    const/16 v0, 0x8

    .line 186
    :cond_3
    :goto_0
    return v0
.end method

.method private static getOperationAfterLocAndTcCheckforAutoOn(IIZZ)I
    .locals 5
    .param p0, "deviceEventType"    # I
    .param p1, "responseCode"    # I
    .param p2, "locAndTcStatus"    # Z
    .param p3, "onSvcProv"    # Z

    .line 191
    const/4 v0, -0x1

    .line 192
    .local v0, "operation":I
    const/4 v1, 0x2

    if-eq p0, v1, :cond_0

    goto :goto_0

    .line 194
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[ATT_AutoOn] getOperationAfterLocAndTcCheckforAutoOn responseCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",onSvcProv:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    const/16 v1, 0x3e8

    if-eq p1, v1, :cond_4

    .line 197
    const/16 v1, 0x418

    if-ne p1, v1, :cond_1

    if-eqz p3, :cond_2

    :cond_1
    const/16 v1, 0x427

    if-ne p1, v1, :cond_3

    .line 199
    :cond_2
    const/16 v0, 0x12

    .line 201
    :cond_3
    const/16 v0, 0x11

    goto :goto_0

    .line 203
    :cond_4
    if-nez p2, :cond_5

    .line 204
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/strategy/operation/ATTWfcEntitlementOperation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",locAndTcStatus:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    :cond_5
    :goto_0
    return v0
.end method

.method private static getOperationAfterPushTokenRegistration(II)I
    .locals 2
    .param p0, "deviceEventType"    # I
    .param p1, "responseCode"    # I

    .line 159
    const/4 v0, -0x1

    .line 160
    .local v0, "operation":I
    const/16 v1, 0x3e8

    if-ne p1, v1, :cond_0

    const/4 v1, 0x2

    if-ne p0, v1, :cond_0

    .line 162
    const/4 v0, 0x3

    .line 164
    :cond_0
    return v0
.end method
