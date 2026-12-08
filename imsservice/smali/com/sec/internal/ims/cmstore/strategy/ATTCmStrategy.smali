.class public Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;
.super Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy;
.source "ATTCmStrategy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTMessageContextValues;,
        Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTErrorNames;,
        Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;,
        Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;,
        Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTDispositionType;,
        Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTDispositionStatus;
    }
.end annotation


# static fields
.field public static final CMAS_MESSAGE_FLAG:Ljava/lang/String; = "#CMAS#"

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final ATT_API_VERSION:Ljava/lang/String;

.field private final ATT_STORE_NAME:Ljava/lang/String;

.field private mApiFailCount:I

.field private mControllerOfLastFailedAPI:Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;

.field private mLastFailedAPI:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 59
    const-class v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 71
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy;-><init>()V

    .line 61
    const-string/jumbo v0, "v1"

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->ATT_API_VERSION:Ljava/lang/String;

    .line 62
    const-string v0, "base"

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->ATT_STORE_NAME:Ljava/lang/String;

    .line 64
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    .line 66
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mLastFailedAPI:Ljava/lang/Class;

    .line 67
    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mControllerOfLastFailedAPI:Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;

    .line 72
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ATTCmStrategy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$CmStrategyType;->ATT:Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$CmStrategyType;

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStrategyType:Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$CmStrategyType;

    .line 74
    const-string v0, "https"

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mProtocol:Ljava/lang/String;

    .line 75
    const-string v0, "application/json"

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mContentType:Ljava/lang/String;

    .line 76
    sget-object v0, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;->JSON:Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mNotificationFormat:Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    .line 78
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->onOmaFlowInitStart()V

    .line 79
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->initSuccessfulCallFlowTranslator()V

    .line 80
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->initFailedCallFlowTranslator()V

    .line 81
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->onOmaFlowInitComplete()V

    .line 82
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->initStandardRetrySchedule()V

    .line 83
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->initMessageAttributeRegistration()V

    .line 84
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->initOmaRetryVariables()V

    .line 85
    return-void
.end method

.method private clearOmaRetryVariables()V
    .locals 2

    .line 1070
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "clear oma retry variables"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1071
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mLastFailedAPI:Ljava/lang/Class;

    .line 1072
    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mControllerOfLastFailedAPI:Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;

    .line 1073
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    .line 1074
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOmaRetryCounter(I)V

    .line 1075
    return-void
.end method

.method private increaseFailedCount(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;)V
    .locals 3
    .param p1, "api"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "controller"    # Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;

    .line 980
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mLastFailedAPI:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 981
    iget v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    .line 982
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "failed count increment 1, failed count: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 983
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOmaRetryCounter(I)V

    goto :goto_0

    .line 985
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mLastFailedAPI:Ljava/lang/Class;

    .line 986
    iput-object p2, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mControllerOfLastFailedAPI:Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;

    .line 987
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fail count keep same["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "], lastFailedAPI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mLastFailedAPI:Ljava/lang/Class;

    .line 988
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", currentFailedAPI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 989
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 987
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 991
    :goto_0
    return-void
.end method

.method private initFailedCallFlowTranslator()V
    .locals 0

    .line 411
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->initProvisionFailedCallFlowTranslator()V

    .line 412
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->initOMAFailedCallFlowTranslator()V

    .line 413
    return-void
.end method

.method private initMessageAttributeRegistration()V
    .locals 3

    .line 862
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    .line 864
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->date:Ljava/lang/String;

    const-string v2, "$DATE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 865
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->message_context:Ljava/lang/String;

    const-string v2, "$MESSAGE$CONTEXT"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 866
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->direction:Ljava/lang/String;

    const-string v2, "$DIRECTION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 867
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->from:Ljava/lang/String;

    const-string v2, "$FROM"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 868
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->to:Ljava/lang/String;

    const-string v2, "$TO"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 869
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->bcc:Ljava/lang/String;

    const-string v2, "$BCC"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 870
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->cc:Ljava/lang/String;

    const-string v2, "$CC"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 871
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->subject:Ljava/lang/String;

    const-string v2, "$SUBJECT"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 872
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->is_cpm_group:Ljava/lang/String;

    const-string v2, "$IS$CPM$GROUP"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 873
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->is_open_group:Ljava/lang/String;

    const-string v2, "$IS$OPEN$GROUP"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 874
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->textcontent:Ljava/lang/String;

    const-string v2, "$TEXT$CONTENT"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 875
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->contribution_id:Ljava/lang/String;

    const-string v2, "$CONTRIBUTION$ID"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 876
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->conversation_id:Ljava/lang/String;

    const-string v2, "$CONVERSATION$ID"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 877
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->inreplyto_contribution_Id:Ljava/lang/String;

    const-string v2, "$IN$REPLY$TO$CONTRIBUTION$ID"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 879
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->udh:Ljava/lang/String;

    const-string v2, "$UDH"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 880
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->call_disposition:Ljava/lang/String;

    const-string v2, "$CALL$DISPOSTITION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 881
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->call_duration:Ljava/lang/String;

    const-string v2, "$CALL$DURATION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 882
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->disposition_type:Ljava/lang/String;

    const-string v2, "$DISPOSITION$TYPE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 883
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->disposition_status:Ljava/lang/String;

    const-string v2, "$DISPOSITION$STATUS"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 884
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->disposition_original_message_iD:Ljava/lang/String;

    const-string v2, "$DISPOSITION$ORIGINAL$MESSAGEID"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 886
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->disposition_original_to:Ljava/lang/String;

    const-string v2, "$DISPOSITION$ORIGINAL$TO"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 888
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTAttributeNames;->multipartContentType:Ljava/lang/String;

    const-string v2, "$MULTIPARTCONTENTTYPE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 890
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    .line 891
    return-void
.end method

.method private initOMAFailedCallFlowTranslator()V
    .locals 5

    .line 778
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->initOmaFailureCommonFlow()V

    .line 779
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "init ATT OMA failure call flow"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 798
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;

    .line 800
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Landroid/os/Handler;

    .line 801
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x199

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CHECK_SUBSCRIPTION_AND_START_LONG_POLLING:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 802
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 798
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 804
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;

    .line 806
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Landroid/os/Handler;

    .line 807
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x12e

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CHECK_NOTIFICATION_CHANNEL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 808
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 804
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 816
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageGetIndividualNotificationChannelInfo;

    .line 818
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Landroid/os/Handler;

    .line 819
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x194

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CREATE_NOTIFICATION_CHANNEL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 820
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 816
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 822
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageGetActiveNotificationChannels;

    .line 824
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Landroid/os/Handler;

    .line 825
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CREATE_NOTIFICATION_CHANNEL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 826
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 822
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 831
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLargeDataPolling;

    .line 833
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Landroid/os/Handler;

    .line 834
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 835
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 831
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 837
    return-void
.end method

.method private initOMASuccessfulCallFlowTranslator()V
    .locals 6

    .line 357
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->initOmaSuccessCommonFlow()V

    .line 358
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "init ATT OMA success call flow"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;

    .line 379
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Landroid/os/Handler;

    .line 380
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc8

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CHECK_SUBSCRIPTION_AND_START_LONG_POLLING:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 381
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 377
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;

    .line 387
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Landroid/os/Handler;

    .line 388
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0xc9

    invoke-direct {v1, v5, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CHECK_SUBSCRIPTION_AND_START_LONG_POLLING:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 389
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 385
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageGetIndividualNotificationChannelInfo;

    .line 395
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Landroid/os/Handler;

    .line 396
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CHECK_SUBSCRIPTION_AND_START_LONG_POLLING:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 397
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 393
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 402
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageUpdateNotificationChannelLifeTime;

    .line 404
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Landroid/os/Handler;

    .line 405
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->UPDATE_SUBSCRIPTION_CHANNEL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 406
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 402
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    return-void
.end method

.method private initOmaRetryVariables()V
    .locals 3

    .line 251
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getOmaRetryCounter()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    .line 252
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OMA fail count is: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    return-void
.end method

.method private initProvisionFailedCallFlowTranslator()V
    .locals 22

    .line 416
    move-object/from16 v0, p0

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    const-string v2, "init provision error handling callflow"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->sErrorMsgsTranslator:Ljava/util/Map;

    .line 447
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->sErrorMsgsTranslator:Ljava/util/Map;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->sErrorMsgsTranslator:Ljava/util/Map;

    .line 449
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    .line 454
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 455
    .local v1, "errZcode":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    const-class v3, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqZCode;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    new-instance v9, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;

    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorType;->PROVISIONING:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorType;

    const/4 v3, 0x0

    invoke-direct {v9, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;-><init>(Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorType;I)V

    .line 466
    .local v9, "temp":Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v6, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_FORBIDDEN:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ZCODE_ERROR_201:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 468
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v7

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ZCODE_ERROR_201:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 469
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v8

    const-string v5, "201"

    move-object v4, v2

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 466
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 472
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v12, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CHK_PHONE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 475
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v13

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->AUTH_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 476
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v14

    const-string v11, "default_error_type"

    const/4 v15, 0x0

    move-object v10, v2

    invoke-direct/range {v10 .. v15}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 472
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 479
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v18, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_USE_HEADER_VALUE:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_AUTH_ZCODE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 481
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v19

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->AUTH_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 482
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v20

    const-string v17, "RetryAfterRule"

    const/16 v21, 0x0

    move-object/from16 v16, v2

    invoke-direct/range {v16 .. v21}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 479
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 487
    .end local v1    # "errZcode":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    .end local v9    # "temp":Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 488
    .local v1, "errToken":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    const-class v4, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqToken;

    .line 489
    invoke-interface {v2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 491
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v7, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_AUTH_ZCODE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 494
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v8

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->AUTH_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 495
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v9

    const-string v6, "default_error_type"

    const/4 v10, 0x0

    move-object v5, v2

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 491
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 497
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v13, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_USE_HEADER_VALUE:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_ATS_TOKEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 499
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v14

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->AUTH_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 500
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v15

    const-string v12, "RetryAfterRule"

    const/16 v16, 0x0

    move-object v11, v2

    invoke-direct/range {v11 .. v16}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 497
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 511
    .end local v1    # "errToken":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 512
    .local v1, "errReqCookie":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    const-class v4, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-interface {v2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 514
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v7, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 517
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v8

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->AUTH_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v9

    const-string v6, "default_error_type"

    move-object v5, v2

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 514
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 520
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v13, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_AUTH_ZCODE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 522
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v14

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->AUTH_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 523
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v15

    const-string v12, "201"

    move-object v11, v2

    invoke-direct/range {v11 .. v16}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 520
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 526
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v6, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_AUTH_ZCODE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 528
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v7

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->AUTH_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 529
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v8

    const-string v5, "202"

    const/4 v9, 0x0

    move-object v4, v2

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 526
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 531
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v12, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_USE_HEADER_VALUE:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 533
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v13

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->AUTH_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 534
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v14

    const-string v11, "RetryAfterRule"

    const/4 v15, 0x0

    move-object v10, v2

    invoke-direct/range {v10 .. v15}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 531
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 545
    .end local v1    # "errReqCookie":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 546
    .local v1, "errEligibility":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    const-class v4, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

    invoke-interface {v2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 554
    new-instance v10, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;

    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorType;->PROVISIONING_BLOCKED:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorType;

    invoke-direct {v10, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;-><init>(Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorType;I)V

    .line 556
    .local v10, "temp":Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;
    const/4 v2, -0x1

    .line 557
    .local v2, "TODO":I
    new-instance v11, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v6, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 559
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v7

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v8

    const-string v5, "CpsDefaultError"

    move-object v4, v11

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 557
    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 561
    new-instance v4, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v7, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_FORBIDDEN:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v5, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CPS_PROVISION_SHUTDOWN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 563
    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v9

    const-string v6, "CPS.SVC-1015"

    const/4 v8, -0x1

    move-object v5, v4

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 561
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 564
    new-instance v4, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v13, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_FORBIDDEN:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v5, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ACCOUNT_NOT_ELIGIBLE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 566
    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v15

    const-string v12, "not eligible"

    const/4 v14, -0x1

    move-object v11, v4

    move-object/from16 v16, v10

    invoke-direct/range {v11 .. v16}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 564
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 574
    new-instance v4, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v18, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_USE_HEADER_VALUE:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v5, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_ACCOUNT_ELIGIBILITY:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 576
    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v19

    sget-object v5, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 577
    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v20

    const-string v17, "RetryAfterRule"

    move-object/from16 v16, v4

    invoke-direct/range {v16 .. v21}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 574
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 582
    .end local v1    # "errEligibility":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    .end local v2    # "TODO":I
    .end local v10    # "temp":Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 583
    .local v1, "errCheckAccount":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    const-class v4, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccount;

    invoke-interface {v2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 592
    const/4 v2, -0x1

    .line 593
    .restart local v2    # "TODO":I
    new-instance v9, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;

    sget-object v4, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorType;->PROVISIONING_BLOCKED:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorType;

    invoke-direct {v9, v4, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;-><init>(Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorType;I)V

    .line 595
    .restart local v9    # "temp":Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v12, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 597
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v13

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v14

    const-string v11, "CpsDefaultError"

    const/4 v15, 0x0

    move-object v10, v3

    invoke-direct/range {v10 .. v15}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 595
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 598
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v6, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_FORBIDDEN:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CPS_PROVISION_SHUTDOWN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 600
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v8

    const-string v5, "CPS.SVC-1015"

    const/4 v7, -0x1

    move-object v4, v3

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 598
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 601
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v12, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 604
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v13

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v14

    const-string v11, "default_error_type"

    move-object v10, v3

    invoke-direct/range {v10 .. v15}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 601
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 606
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v18, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_USE_HEADER_VALUE:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SERVICE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 608
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v19

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 609
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v20

    const-string v17, "RetryAfterRule"

    move-object/from16 v16, v3

    invoke-direct/range {v16 .. v21}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 606
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 614
    .end local v1    # "errCheckAccount":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    .end local v2    # "TODO":I
    .end local v9    # "temp":Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 615
    .local v1, "errMsSession":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    const-class v3, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestHUIToken;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 617
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v6, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_ACCOUNT_ELIGIBILITY:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 620
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v7

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ACCESS_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 621
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v8

    const-string v5, "ENCOREESB.SECURITY-6014"

    const/4 v9, 0x0

    move-object v4, v2

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 617
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 623
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v12, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->LAST_RETRY_CREATE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 625
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v13

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ACCESS_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 626
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v14

    const-string v11, "Last_Retry_Create_Account"

    move-object v10, v2

    invoke-direct/range {v10 .. v15}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 623
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 628
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v5, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 630
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v6

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ACCESS_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v7

    const-string v4, "ERR_HUITOKEN_JSON"

    const/4 v8, 0x0

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 628
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 632
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v11, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 635
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v12

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ACCESS_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v13

    const-string v10, "default_error_type"

    const/4 v14, 0x0

    move-object v9, v2

    invoke-direct/range {v9 .. v14}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 632
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 637
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v5, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_USE_HEADER_VALUE:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_HUI_TOKEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 639
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v6

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ACCESS_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 640
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v7

    const-string v4, "RetryAfterRule"

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 637
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 646
    .end local v1    # "errMsSession":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 647
    .local v1, "errTC":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    const-class v3, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 658
    const/4 v2, -0x1

    .line 660
    .restart local v2    # "TODO":I
    new-instance v9, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v5, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 662
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v6

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 663
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v7

    const-string v4, "CpsDefaultError"

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 660
    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 664
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v12, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_FORBIDDEN:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CPS_PROVISION_SHUTDOWN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 666
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v13

    const-string v11, "CPS.SVC-1015"

    const/4 v14, -0x1

    move-object v10, v3

    invoke-direct/range {v10 .. v15}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 664
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 668
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v6, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_USE_HEADER_VALUE:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_GET_TC:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 670
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v7

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v8

    const-string v5, "RetryAfterRule"

    const/4 v9, 0x0

    move-object v4, v3

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 668
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 681
    .end local v1    # "errTC":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    .end local v2    # "TODO":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 682
    .local v1, "errCreateAccount":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    const-class v3, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestCreateAccount;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 685
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v6, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_GET_TC:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 686
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v7

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 687
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v8

    const-string v5, "CPS.SVC-1007"

    move-object v4, v2

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 685
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 689
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v12, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_GET_TC:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 690
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v13

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 691
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v14

    const-string v11, "CPS.SVC-1008"

    move-object v10, v2

    invoke-direct/range {v10 .. v15}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 689
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 693
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v5, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 695
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v6

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v7

    const-string v4, "CpsDefaultError"

    const/4 v8, 0x0

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 693
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 697
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v11, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_USE_HEADER_VALUE:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_CREATE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 699
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v12

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 700
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v13

    const-string v10, "RetryAfterRule"

    const/4 v14, 0x0

    move-object v9, v2

    invoke-direct/range {v9 .. v14}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 697
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 705
    .end local v1    # "errCreateAccount":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 706
    .local v1, "errRequestDeleteAccount":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    const-class v3, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestDeleteAccount;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 709
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v6, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 712
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ordinal()I

    move-result v7

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->STOP_BACKUP_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v8

    const-string v5, "default_error_type"

    const/4 v9, 0x0

    move-object v4, v2

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 709
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 714
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v12, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_USE_HEADER_VALUE:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_DELETE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 716
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v13

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->STOP_BACKUP_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 718
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v14

    const-string v11, "RetryAfterRule"

    move-object v10, v2

    invoke-direct/range {v10 .. v15}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 714
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 726
    .end local v1    # "errRequestDeleteAccount":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 727
    .local v1, "errRequestPat":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    const-class v3, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestPat;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 729
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v6, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 732
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ordinal()I

    move-result v7

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v8

    const-string v5, "default_error_type"

    move-object v4, v2

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 729
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 733
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v12, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_ALLOW:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 735
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v13

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v14

    const-string/jumbo v11, "wrong sessionID"

    move-object v10, v2

    invoke-direct/range {v10 .. v15}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 733
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 737
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    sget-object v5, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_USE_HEADER_VALUE:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_PAT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 739
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v6

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->PROVISION_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v7

    const-string v4, "RetryAfterRule"

    const/4 v8, 0x0

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;IILcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorMsg;)V

    .line 737
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 742
    .end local v1    # "errRequestPat":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mFailedCallFlowTranslator:Ljava/util/Map;

    .line 743
    return-void
.end method

.method private initProvisionSuccessfullCallFlowTranslator()V
    .locals 12

    .line 261
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "init provision successful callflow"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    const-string v0, "HAP.DEF"

    .line 264
    .local v0, "HAPPY_PATH_DEFAULT":Ljava/lang/String;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mSuccessfullCallFlowTranslator:Ljava/util/Map;

    .line 273
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 274
    .local v1, "reqTokenFlow":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;>;"
    new-instance v2, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    const-string v4, "HAP.DEF"

    invoke-direct {v2, v4, v3}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 276
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mSuccessfullCallFlowTranslator:Ljava/util/Map;

    const-class v3, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqToken;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 280
    .local v2, "reqSessionFlow":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;>;"
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v5, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_ACCOUNT_ELIGIBILITY:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-direct {v3, v4, v5}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 282
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v5, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_HUI_TOKEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    const-string v6, "HAP.STEADY.STATE.REQ.HUIMSTOKEN"

    invoke-direct {v3, v6, v5}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 284
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v5, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_DELETE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    const-string v6, "HAP.DELETE.ACCOUNT"

    invoke-direct {v3, v6, v5}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 286
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v5, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_CREATE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    const-string v6, "HAP.CREATE.ACCOUNT"

    invoke-direct {v3, v6, v5}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 288
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v5, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SERVICE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    const-string v6, "HAP.GET.SVC.ACCOUNT"

    invoke-direct {v3, v6, v5}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 290
    new-instance v3, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v5, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_GET_TC:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    const-string v6, "HAP.GET.TC"

    invoke-direct {v3, v6, v5}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 292
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mSuccessfullCallFlowTranslator:Ljava/util/Map;

    const-class v5, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-interface {v3, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 297
    .local v3, "requestAccountEligibilityFlow":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;>;"
    new-instance v5, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v6, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SERVICE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-direct {v5, v4, v6}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 299
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mSuccessfullCallFlowTranslator:Ljava/util/Map;

    const-class v6, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

    invoke-interface {v5, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 319
    .local v5, "requestTCFlow":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;>;"
    new-instance v6, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v7, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_CREATE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-direct {v6, v4, v7}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 322
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mSuccessfullCallFlowTranslator:Ljava/util/Map;

    const-class v7, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 326
    .local v6, "requestCreateAccountFlow":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;>;"
    new-instance v7, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v8, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_HUI_TOKEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-direct {v7, v4, v8}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 329
    iget-object v7, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mSuccessfullCallFlowTranslator:Ljava/util/Map;

    const-class v8, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestCreateAccount;

    invoke-interface {v7, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 334
    .local v7, "requestMsSessionFlow":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;>;"
    new-instance v8, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v9, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_PAT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-direct {v8, v4, v9}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 336
    iget-object v8, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mSuccessfullCallFlowTranslator:Ljava/util/Map;

    const-class v9, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestHUIToken;

    invoke-interface {v8, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 340
    .local v8, "requestPatFlow":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;>;"
    new-instance v9, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v10, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->READY_PAT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-direct {v9, v4, v10}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 342
    iget-object v9, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mSuccessfullCallFlowTranslator:Ljava/util/Map;

    const-class v10, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestPat;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 346
    .local v9, "deleteAccountFlow":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;>;"
    new-instance v10, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    sget-object v11, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->DELETE_ACCOUNT_SUCCESS:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-direct {v10, v4, v11}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 348
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mSuccessfullCallFlowTranslator:Ljava/util/Map;

    const-class v10, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestDeleteAccount;

    invoke-interface {v4, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mSuccessfullCallFlowTranslator:Ljava/util/Map;

    .line 352
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mSuccessfullCallFlowTranslator:Ljava/util/Map;

    .line 354
    return-void
.end method

.method private initStandardRetrySchedule()V
    .locals 7

    .line 840
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    .line 842
    sget-boolean v0, Lcom/sec/internal/ims/cmstore/utils/DebugFlag;->DEBUG_RETRY_TIMELINE_FLAG:Z

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    if-eqz v0, :cond_0

    .line 843
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    invoke-interface {v0, v6, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 844
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const/16 v6, 0x1388

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 845
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const/16 v5, 0x2711

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 846
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const/16 v4, 0x2712

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 847
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const/16 v3, 0x2713

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 848
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const/16 v2, 0x2714

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 850
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    invoke-interface {v0, v6, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 851
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const v6, 0x493e0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 852
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const v5, 0x1b7740

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 853
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const v4, 0xdbba00

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 854
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const v3, 0x2932e00

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 856
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const v2, 0x5265c00

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 858
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    .line 859
    return-void
.end method

.method private initSuccessfulCallFlowTranslator()V
    .locals 0

    .line 256
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->initProvisionSuccessfullCallFlowTranslator()V

    .line 257
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->initOMASuccessfulCallFlowTranslator()V

    .line 258
    return-void
.end method


# virtual methods
.method public clearOmaRetryData()V
    .locals 0

    .line 1079
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->clearOmaRetryVariables()V

    .line 1080
    return-void
.end method

.method public getAdaptedRetrySchedule(I)I
    .locals 5
    .param p1, "retryCounter"    # I

    .line 204
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 208
    return v1

    .line 212
    :cond_0
    sget-boolean v0, Lcom/sec/internal/ims/cmstore/utils/DebugFlag;->DEBUG_RETRY_TIMELINE_FLAG:Z

    if-eqz v0, :cond_1

    .line 214
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/utils/DebugFlag;->getRetryTimeLine(I)I

    move-result v0

    return v0

    .line 225
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 226
    .local v0, "standardTimer":I
    new-instance v2, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Ljava/util/Random;-><init>(J)V

    .line 227
    .local v2, "rand":Ljava/util/Random;
    if-eqz p1, :cond_3

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    const/4 v1, 0x4

    if-eq p1, v1, :cond_2

    .line 239
    return v0

    .line 236
    :cond_2
    int-to-float v1, v0

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    mul-float/2addr v1, v3

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v1, v3

    .line 237
    .local v1, "timer":I
    div-int/lit16 v3, v1, 0x3e8

    mul-int/lit16 v3, v3, 0x3e8

    return v3

    .line 231
    .end local v1    # "timer":I
    :cond_3
    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    add-int/2addr v3, v1

    mul-int/lit16 v3, v3, 0x3e8

    add-int/2addr v3, v0

    return v3
.end method

.method public getControllerOfLastFailedApi()Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;
    .locals 1

    .line 1061
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mControllerOfLastFailedAPI:Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;

    return-object v0
.end method

.method public getLastFailedApi()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;",
            ">;"
        }
    .end annotation

    .line 1066
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mLastFailedAPI:Ljava/lang/Class;

    return-object v0
.end method

.method public getNativeLine()Ljava/lang/String;
    .locals 1

    .line 936
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNcHost()Ljava/lang/String;
    .locals 4

    .line 912
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->isGcmReplacePolling()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 913
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getNcHost()Ljava/lang/String;

    move-result-object v0

    .line 914
    .local v0, "ncHost":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 915
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "use hard code for ncHost."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 916
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->DEFAULT_PRODUCT_NC_HOST:Ljava/lang/String;

    .line 918
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "use host for gcm, NC Host value="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 919
    return-object v0

    .line 921
    .end local v0    # "ncHost":Ljava/lang/String;
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getNcHost()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNmsHost()Ljava/lang/String;
    .locals 4

    .line 896
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->isGcmReplacePolling()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 897
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getNmsHost()Ljava/lang/String;

    move-result-object v0

    .line 898
    .local v0, "nmsHost":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "use host for gcm, NMS Host value="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 899
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 900
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getAcsNmsHost()Ljava/lang/String;

    move-result-object v0

    .line 901
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 902
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->DEFAULT_NMS_HOST:Ljava/lang/String;

    .line 905
    :cond_0
    return-object v0

    .line 907
    .end local v0    # "nmsHost":Ljava/lang/String;
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getNmsHost()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOMAApiVersion()Ljava/lang/String;
    .locals 1

    .line 926
    const-string/jumbo v0, "v1"

    return-object v0
.end method

.method public getStoreName()Ljava/lang/String;
    .locals 1

    .line 931
    const-string v0, "base"

    return-object v0
.end method

.method public getTypeUsingMessageContext(Ljava/lang/String;)I
    .locals 1
    .param p1, "value"    # Ljava/lang/String;

    .line 941
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTMessageContextValues;->pagerMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 942
    const/4 v0, 0x3

    return v0

    .line 943
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTMessageContextValues;->multiMediaMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 944
    const/4 v0, 0x4

    return v0

    .line 945
    :cond_1
    const-string v0, "chat-message"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 946
    const/16 v0, 0xb

    return v0

    .line 947
    :cond_2
    const-string v0, "file-message"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 948
    const/16 v0, 0xc

    return v0

    .line 949
    :cond_3
    const-string/jumbo v0, "standalone-message"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 950
    const/16 v0, 0xe

    return v0

    .line 951
    :cond_4
    const-string v0, "imdn-message"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 952
    const/16 v0, 0xd

    return v0

    .line 953
    :cond_5
    sget-object v0, Lcom/sec/internal/omanetapi/nms/data/MessageContextValues;->voiceMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 954
    const/16 v0, 0x11

    return v0

    .line 955
    :cond_6
    sget-object v0, Lcom/sec/internal/omanetapi/nms/data/MessageContextValues;->faxMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 956
    const/16 v0, 0x15

    return v0

    .line 958
    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public getValidTokenByLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "linenum"    # Ljava/lang/String;

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bearer PAT_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getValidPAT()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected initOmaFailureCommonFlow()V
    .locals 2

    .line 747
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "override default failure common flow initilization"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 775
    return-void
.end method

.method protected isCarrierStrategyBreakCommonRule(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;I)Z
    .locals 3
    .param p1, "api"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "statusCode"    # I

    .line 1038
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isCarrierStrategyBreakCommonRule()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1039
    instance-of v0, p1, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualSubscription;

    const/16 v1, 0x12e

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    if-eq p2, v1, :cond_0

    .line 1043
    return v2

    .line 1045
    :cond_0
    instance-of v0, p1, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageDeleteIndividualChannel;

    if-eqz v0, :cond_1

    if-eq p2, v1, :cond_1

    .line 1049
    return v2

    .line 1051
    :cond_1
    instance-of v0, p1, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLargeDataPolling;

    if-eqz v0, :cond_2

    .line 1053
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "CloudMessageCreateLargeDataPolling, other status code"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1054
    return v2

    .line 1056
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public onOmaApiCredentialFailed(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;I)V
    .locals 7
    .param p1, "controller"    # Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;
    .param p2, "netAPIEventListener"    # Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;
    .param p3, "api"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p4, "delaySecs"    # I

    .line 997
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OMA API failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " times before"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 998
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;->setOnApiSucceedOnceListener(Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;)V

    .line 999
    iget v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->getMaxRetryCounter()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 1000
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OMA API retired more than "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->getMaxRetryCounter()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " times, pop up error screen"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1003
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->clearOmaRetryVariables()V

    .line 1004
    invoke-interface {p2}, Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;->onOmaFailExceedMaxCount()V

    .line 1005
    return-void

    .line 1007
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mApiFailCount:I

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->getAdaptedRetrySchedule(I)I

    move-result v0

    int-to-long v0, v0

    .line 1008
    .local v0, "delay":J
    const-wide/16 v2, 0x3e8

    if-lez p4, :cond_1

    .line 1009
    int-to-long v4, p4

    mul-long/2addr v4, v2

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 1011
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Go ahead fallback to SessionGen after "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-long v2, v0, v2

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " seconds"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1012
    new-instance v2, Landroid/os/Message;

    invoke-direct {v2}, Landroid/os/Message;-><init>()V

    .line 1013
    .local v2, "msg":Landroid/os/Message;
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CREDENTIAL_EXPIRED:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v3

    iput v3, v2, Landroid/os/Message;->what:I

    .line 1014
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iput-object v3, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1015
    invoke-interface {p1, v2}, Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;->updateMessage(Landroid/os/Message;)Z

    .line 1016
    invoke-direct {p0, p3, p1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->increaseFailedCount(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;)V

    .line 1017
    return-void
.end method

.method public onOmaSuccess(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 2
    .param p1, "api"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 1022
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->mLastFailedAPI:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1023
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Clear last failed API"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1024
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy;->clearOmaRetryVariables()V

    .line 1033
    :cond_0
    return-void
.end method

.method public shouldEnableNetAPIWorking(ZZZZ)Z
    .locals 1
    .param p1, "mIsNetworkValid"    # Z
    .param p2, "mIsDefaultMsgAppNative"    # Z
    .param p3, "mIsUserDeleteAccount"    # Z
    .param p4, "mIsProvisionSuccess"    # Z

    .line 966
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    if-nez p3, :cond_0

    if-eqz p4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
