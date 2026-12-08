.class public Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;
.super Lcom/sec/internal/ims/im/FtMessage;
.source "FtHttpOutgoingMessage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;,
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder2;,
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;
    }
.end annotation


# static fields
.field private static final EVENT_RETRY_UPLOAD:I = 0x131

.field private static final EVENT_SEND_MESSAGE_DONE:I = 0x130

.field private static final EVENT_UPLOAD_CANCELED:I = 0x12f

.field private static final EVENT_UPLOAD_COMPLETED:I = 0x12e

.field private static final EVENT_UPLOAD_PROGRESS:I = 0xc9

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MESSAGE_CONTENT_TYPE:Ljava/lang/String; = "application/vnd.gsma.rcs-ft-http+xml"


# instance fields
.field private isUseDeaccentedFilePath:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 68
    const-class v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder<",
            "*>;)V"
        }
    .end annotation

    .line 98
    .local p1, "builder":Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;, "Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder<*>;"
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtMessage;-><init>(Lcom/sec/internal/ims/im/FtMessage$Builder;)V

    .line 99
    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 66
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4100(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    .line 66
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->isUseDeaccentedFilePath:Z

    return v0
.end method

.method static synthetic access$4102(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;
    .param p1, "x1"    # Z

    .line 66
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->isUseDeaccentedFilePath:Z

    return p1
.end method

.method static synthetic access$4400(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->sendRCSMInfoToHQM(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$5800(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    .line 66
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->deleteTemporaryFile()V

    return-void
.end method

.method public static builder()Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder<",
            "*>;"
        }
    .end annotation

    .line 94
    new-instance v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder2;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder2;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V

    return-object v0
.end method

.method private deleteTemporaryFile()V
    .locals 3

    .line 1161
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->isUseDeaccentedFilePath:Z

    if-nez v0, :cond_0

    .line 1162
    return-void

    .line 1165
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mDeaccentedFilePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1166
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1167
    sget-object v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Success to delete temporary file"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1169
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Fail to delete temporary file"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1171
    :goto_0
    return-void
.end method

.method private getImsRegistrationCurrentRat(I)I
    .locals 6
    .param p1, "phoneId"    # I

    .line 1175
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 1176
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationInfoByPhoneId(I)[Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    .line 1177
    .local v1, "regis":[Lcom/sec/ims/ImsRegistration;
    if-eqz v1, :cond_1

    .line 1178
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 1179
    .local v4, "regi":Lcom/sec/ims/ImsRegistration;
    const-string v5, "ft_http"

    invoke-virtual {v4, v5}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1180
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    .line 1178
    .end local v4    # "regi":Lcom/sec/ims/ImsRegistration;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1186
    .end local v0    # "rm":Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .end local v1    # "regis":[Lcom/sec/ims/ImsRegistration;
    :cond_1
    goto :goto_1

    .line 1184
    :catch_0
    move-exception v0

    .line 1185
    .local v0, "e":Ljava/lang/NullPointerException;
    sget-object v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getImsRegistrationCurrentRat: NullPointerException e = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :goto_1
    const/4 v0, -0x1

    return v0
.end method

.method private sendRCSMInfoToHQM(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 9
    .param p1, "orst"    # Ljava/lang/String;
    .param p2, "cause"    # Ljava/lang/String;

    .line 1191
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 1192
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mChatId:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestParticipantUris(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1193
    .local v1, "participantUris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    iget-boolean v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsGroupChat:Z

    if-nez v2, :cond_0

    invoke-static {v1}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1194
    .local v2, "hasChatbotParticipant":Z
    :goto_0
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1196
    .local v3, "rcsmKeys":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v4, "ORST"

    invoke-interface {v3, v4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1197
    const-string v4, "0"

    const-string v5, "MDIR"

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1198
    nop

    .line 1199
    iget-boolean v5, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsGroupChat:Z

    if-eqz v5, :cond_1

    const-string v4, "1"

    goto :goto_1

    .line 1200
    :cond_1
    nop

    .line 1198
    :goto_1
    const-string v5, "MGRP"

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1201
    nop

    .line 1202
    if-eqz v2, :cond_2

    const-string v4, "FT_CHATBOT"

    goto :goto_2

    :cond_2
    const-string v4, "FT"

    .line 1201
    :goto_2
    const-string v5, "MTYP"

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1203
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getChatId()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MCID"

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1204
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getImdnId()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MIID"

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1205
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getFileSize()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    const-string v5, "MSIZ"

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1206
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "PTCN"

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1207
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getImsRegistrationCurrentRat(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 1208
    .local v4, "rat":Ljava/lang/String;
    nop

    .line 1209
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->isWifiConnected()Z

    move-result v5

    if-eqz v5, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "_WIFI"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    :cond_3
    move-object v5, v4

    .line 1208
    :goto_3
    const-string v6, "MRAT"

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1210
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getFileName()Ljava/lang/String;

    move-result-object v5

    .line 1211
    .local v5, "fileName":Ljava/lang/String;
    const-string v6, ""

    .line 1212
    .local v6, "fileExt":Ljava/lang/String;
    if-eqz v5, :cond_4

    .line 1213
    const/16 v7, 0x2e

    invoke-virtual {v5, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 1214
    .local v7, "i":I
    const/4 v8, -0x1

    if-le v7, v8, :cond_4

    .line 1215
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v5, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 1218
    .end local v7    # "i":I
    :cond_4
    const-string v7, "FTYP"

    invoke-interface {v3, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1219
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getRetryCount()I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "FTRC"

    invoke-interface {v3, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1220
    const-string v7, "HTTP"

    invoke-interface {v3, v7, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1222
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "RCSM"

    invoke-static {v7, v8, v0, v3}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->sendRCSInfoToHQM(Landroid/content/Context;Ljava/lang/String;ILjava/util/Map;)Z

    move-result v7

    return v7
.end method


# virtual methods
.method protected createFtStateMachine(Ljava/lang/String;Landroid/os/Looper;)Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 1127
    new-instance v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FtHttpOutgoingMessage#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1, p2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;Ljava/lang/String;Landroid/os/Looper;)V

    return-object v0
.end method

.method public getStateId()I
    .locals 1

    .line 1112
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getStateId()I

    move-result v0

    return v0
.end method

.method public getStateName()Ljava/lang/String;
    .locals 1

    .line 1117
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getState()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTransferMech()I
    .locals 1

    .line 1122
    const/4 v0, 0x1

    return v0
.end method

.method public isAutoResumable()Z
    .locals 2

    .line 1107
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "cancel_for_deregi_promptly"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V
    .locals 3
    .param p1, "result"    # Lcom/sec/internal/ims/im/event/Result;
    .param p2, "strategyResponse"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    .line 1142
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onSendMessageDone()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1144
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v0, v1, :cond_0

    .line 1145
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v0, v1, :cond_1

    .line 1146
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onSendMessageDone() success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1147
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferCompleted(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1148
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->setSentTimestamp(J)V

    .line 1149
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 1150
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/im/FtMessageListener;->onMessageSendingSucceeded(Lcom/sec/internal/ims/im/MessageBase;)V

    goto :goto_0

    .line 1153
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSendMessageDone failed : mid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mBody = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mBody:Ljava/lang/String;

    .line 1154
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mStatus = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1153
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1155
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 1156
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    invoke-interface {v0, p0, p2, p1}, Lcom/sec/internal/ims/im/FtMessageListener;->onMessageSendingFailed(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/event/Result;)V

    .line 1158
    :cond_1
    :goto_0
    return-void
.end method

.method protected sendDeliveredNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V
    .locals 0
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "conversationId"    # Ljava/lang/String;
    .param p3, "contributionId"    # Ljava/lang/String;
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "ownImsi"    # Ljava/lang/String;
    .param p6, "isGroupchat"    # Z

    .line 1133
    return-void
.end method

.method protected sendDisplayedNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V
    .locals 0
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "conversationId"    # Ljava/lang/String;
    .param p3, "contributionId"    # Ljava/lang/String;
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "ownImsi"    # Ljava/lang/String;
    .param p6, "isGroupchat"    # Z

    .line 1138
    return-void
.end method
