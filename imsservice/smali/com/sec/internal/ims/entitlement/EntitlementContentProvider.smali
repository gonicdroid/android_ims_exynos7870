.class public Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;
.super Landroid/content/ContentProvider;
.source "EntitlementContentProvider.java"


# static fields
.field private static final AKA_TOKEN:Ljava/lang/String; = "aka_token"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final OPEN_VOWIFI_WEB_SHEET:I = 0x4

.field private static final PROVIDER_NAME:Ljava/lang/String; = "com.samsung.ims.entitlement.provider"

.field private static final RETRIEVE_AKA_TOKEN:I = 0x1

.field private static final RETRIEVE_GET_VOWIFI_POPUP_MESSAGE:I = 0x3

.field private static final RETRIEVE_VOWIFI_ACTIVATION_MODE:I = 0x2

.field private static final SLOT_ID:Ljava/lang/String; = "slot"

.field private static final VOWIFI_ACTIVATION_MODE:Ljava/lang/String; = "vowifi_activation_mode"

.field private static final VOWIFI_POPUP_MESSAGE:Ljava/lang/String; = "vowifi_popup_message"

.field private static final VOWIFI_WEB_SHEET:Ljava/lang/String; = "vowifi_web_sheet"

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 30
    const-class v0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    .line 34
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    .line 48
    sget-object v0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v1, "com.samsung.ims.entitlement.provider"

    const-string v2, "aka_token"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 49
    sget-object v0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "vowifi_activation_mode"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 50
    sget-object v0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "vowifi_popup_message"

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 51
    sget-object v0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "vowifi_web_sheet"

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 52
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 32
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    return-void
.end method

.method private activateSimDevice(I)V
    .locals 6
    .param p1, "slotId"    # I

    .line 107
    sget-object v0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    const-string v1, "activateSimDevice()"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigServer(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 110
    .local v0, "entitlementServer":Ljava/lang/String;
    const-string v1, "Nsds"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 111
    const-string v1, "Nsdsconfig"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 112
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 113
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_1

    .line 114
    sget-object v2, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "retrieve aka token for config"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 115
    new-instance v2, Landroid/content/Intent;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    const-class v4, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 116
    .local v2, "intent":Landroid/content/Intent;
    const-string v3, "com.sec.vsim.ericssonnsds.REFRESH_DEVICE_CONFIG"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 117
    const/16 v3, 0x13

    const-string v4, "device_event_type"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 119
    const-string v3, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 120
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 121
    .end local v2    # "intent":Landroid/content/Intent;
    goto :goto_0

    .line 122
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "retrieve aka token for nsds"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 123
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt;->AUTHORITY_URI:Landroid/net/Uri;

    const-string/jumbo v3, "retrieve_aka_token"

    invoke-static {v2, v3}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 125
    .local v2, "trans_uri":Landroid/net/Uri;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    const/4 v5, 0x0

    invoke-virtual {v3, v2, v4, v5, v5}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 128
    .end local v1    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v2    # "trans_uri":Landroid/net/Uri;
    :cond_2
    :goto_0
    return-void
.end method

.method private getAkaToken(I)Landroid/database/Cursor;
    .locals 5
    .param p1, "slotId"    # I

    .line 131
    const/4 v0, 0x0

    .line 132
    .local v0, "aka_token":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigServer(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 133
    .local v1, "entitlementServer":Ljava/lang/String;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->supportEntitlementSlot(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 134
    const-string v0, "NotSupported"

    goto :goto_3

    .line 136
    :cond_0
    const-string v2, "Nsds"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 137
    const-string v2, "Nsdsconfig"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 145
    :cond_1
    const-string v2, "hpe"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 146
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getAECModule()Lcom/sec/internal/ims/aec/AECModule;

    move-result-object v2

    .line 147
    .local v2, "aecModule":Lcom/sec/internal/ims/aec/AECModule;
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 148
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    if-eqz v2, :cond_2

    .line 149
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Lcom/sec/internal/ims/aec/AECModule;->isEntitlementRequired(ILjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 150
    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/aec/AECModule;->getAkaToken(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 152
    :cond_2
    const-string v0, "NotSupported"

    .line 154
    .end local v2    # "aecModule":Lcom/sec/internal/ims/aec/AECModule;
    .end local v3    # "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    goto :goto_3

    .line 155
    :cond_3
    const-string v0, "NotSupported"

    goto :goto_3

    .line 138
    :cond_4
    :goto_1
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    .line 139
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v2, :cond_5

    const-string v3, ""

    goto :goto_2

    :cond_5
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    .line 140
    .local v3, "imsi":Ljava/lang/String;
    :goto_2
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getAkaToken(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 141
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 142
    const-string v0, "InProgress"

    .line 143
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->activateSimDevice(I)V

    .line 145
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v3    # "imsi":Ljava/lang/String;
    :cond_6
    nop

    .line 159
    :goto_3
    sget-object v2, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAkaToken(): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 160
    new-instance v2, Landroid/database/MatrixCursor;

    const-string v3, "aka_token"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 161
    .local v2, "cursor":Landroid/database/MatrixCursor;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-virtual {v2, v3}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 162
    return-object v2
.end method

.method private getVoWiFiActivationMode(I)Landroid/database/Cursor;
    .locals 6
    .param p1, "slotId"    # I

    .line 166
    const-string v0, "CANNOT_BE_ACTIVATED"

    .line 167
    .local v0, "activationMode":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigServer(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 168
    .local v1, "entitlementServer":Ljava/lang/String;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->supportEntitlementSlot(I)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    .line 169
    const-string v2, "hpe"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 170
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getAECModule()Lcom/sec/internal/ims/aec/AECModule;

    move-result-object v2

    .line 171
    .local v2, "aecModule":Lcom/sec/internal/ims/aec/AECModule;
    if-eqz v2, :cond_4

    .line 172
    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/aec/AECModule;->getVoWiFiActivationMode(I)I

    move-result v4

    if-eqz v4, :cond_3

    if-eq v4, v3, :cond_2

    const/4 v5, 0x2

    if-eq v4, v5, :cond_1

    const/4 v5, 0x3

    if-eq v4, v5, :cond_0

    goto :goto_0

    .line 183
    :cond_0
    const-string v0, "CAN_BE_ACTIVATED"

    goto :goto_0

    .line 180
    :cond_1
    const-string v0, "WEB_VIEW"

    .line 181
    goto :goto_0

    .line 177
    :cond_2
    const-string v0, "IN_PROGRESS"

    .line 178
    goto :goto_0

    .line 174
    :cond_3
    const-string v0, "CANNOT_BE_ACTIVATED"

    .line 189
    .end local v2    # "aecModule":Lcom/sec/internal/ims/aec/AECModule;
    :cond_4
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getVoWiFiActivationMode(): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 190
    new-instance v2, Landroid/database/MatrixCursor;

    const-string/jumbo v4, "vowifi_activation_mode"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 191
    .local v2, "cursor":Landroid/database/MatrixCursor;
    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-virtual {v2, v3}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 192
    return-object v2
.end method

.method private getVoWiFiPopupMessage(I)Landroid/database/Cursor;
    .locals 5
    .param p1, "slotId"    # I

    .line 196
    const/4 v0, 0x0

    .line 197
    .local v0, "popupMessage":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigServer(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 198
    .local v1, "entitlementServer":Ljava/lang/String;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->supportEntitlementSlot(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 199
    const-string v2, "hpe"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 200
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getAECModule()Lcom/sec/internal/ims/aec/AECModule;

    move-result-object v2

    .line 201
    .local v2, "aecModule":Lcom/sec/internal/ims/aec/AECModule;
    if-eqz v2, :cond_0

    .line 202
    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/aec/AECModule;->getVoWiFiPopupMessage(I)Ljava/lang/String;

    move-result-object v0

    .line 206
    .end local v2    # "aecModule":Lcom/sec/internal/ims/aec/AECModule;
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getVoWiFiPopupMessage(): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 207
    new-instance v2, Landroid/database/MatrixCursor;

    const-string/jumbo v3, "vowifi_popup_message"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 208
    .local v2, "cursor":Landroid/database/MatrixCursor;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-virtual {v2, v3}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 209
    return-object v2
.end method

.method private openVoWiFiWebSheet(I)V
    .locals 4
    .param p1, "slotId"    # I

    .line 213
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigServer(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 214
    .local v0, "entitlementServer":Ljava/lang/String;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->supportEntitlementSlot(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 215
    const-string v1, "hpe"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 216
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getAECModule()Lcom/sec/internal/ims/aec/AECModule;

    move-result-object v1

    .line 217
    .local v1, "aecModule":Lcom/sec/internal/ims/aec/AECModule;
    if-eqz v1, :cond_0

    .line 218
    sget-object v2, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "openVoWiFiWebSheet()"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 219
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/aec/AECModule;->openVoWiFiWebSheet(I)V

    .line 222
    .end local v1    # "aecModule":Lcom/sec/internal/ims/aec/AECModule;
    :cond_0
    return-void
.end method

.method private supportEntitlementSlot(I)Z
    .locals 4
    .param p1, "slotId"    # I

    .line 225
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigServer(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 226
    .local v0, "entitlementServer":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 227
    sget-object v1, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "supportEntitlementSlot: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 228
    const/4 v1, 0x1

    return v1

    .line 230
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "supportEntitlementSlot : Not Support"

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 231
    const/4 v1, 0x0

    return v1
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 103
    const/4 v0, 0x0

    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;

    .line 93
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 98
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()Z
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->mContext:Landroid/content/Context;

    .line 57
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 5
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 62
    const-string/jumbo v0, "slot"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 63
    .local v0, "slotId":I
    sget-object v1, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "query uri:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 65
    const/4 v1, 0x0

    .line 66
    .local v1, "cursor":Landroid/database/Cursor;
    sget-object v2, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v2, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_3

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_1

    const/4 v3, 0x4

    if-eq v2, v3, :cond_0

    .line 80
    sget-object v2, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "None of the uri matches:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 77
    :cond_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->openVoWiFiWebSheet(I)V

    .line 78
    goto :goto_0

    .line 74
    :cond_1
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->getVoWiFiPopupMessage(I)Landroid/database/Cursor;

    move-result-object v1

    .line 75
    goto :goto_0

    .line 71
    :cond_2
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->getVoWiFiActivationMode(I)Landroid/database/Cursor;

    move-result-object v1

    .line 72
    goto :goto_0

    .line 68
    :cond_3
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/EntitlementContentProvider;->getAkaToken(I)Landroid/database/Cursor;

    move-result-object v1

    .line 69
    nop

    .line 83
    :goto_0
    return-object v1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 88
    const/4 v0, 0x0

    return v0
.end method
