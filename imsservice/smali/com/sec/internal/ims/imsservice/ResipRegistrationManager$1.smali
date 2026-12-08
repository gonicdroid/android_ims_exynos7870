.class Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;
.super Ljava/lang/Object;
.source "ResipRegistrationManager.java"

# interfaces
.implements Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->createUserAgent(Lcom/sec/ims/settings/ImsProfile;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;ILjava/lang/String;ZLandroid/net/Network;Ljava/lang/String;ILcom/sec/internal/ims/imsservice/RcsRegistration$Builder;I)Lcom/sec/internal/ims/imsservice/UserAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

.field final synthetic val$phoneId:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;I)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1106
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iput p2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->val$phoneId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onContactActivated(Lcom/sec/internal/ims/imsservice/UserAgent;I)V
    .locals 3
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "handle"    # I

    .line 1245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onContactActivated: handle-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1246
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1247
    .local v0, "bundle":Landroid/os/Bundle;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v1

    const-string/jumbo v2, "profileId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1248
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v1

    const-string/jumbo v2, "phoneId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1249
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const/16 v2, 0x329

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 1250
    return-void
.end method

.method public onCreated(Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 8
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1111
    if-eqz p1, :cond_0

    iget v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->val$phoneId:I

    if-gez v0, :cond_2

    .line 1112
    :cond_0
    const v0, 0x11020003

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->val$phoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",UA FAIL"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_1

    const-string v2, ":null"

    goto :goto_0

    :cond_1
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1115
    :cond_2
    const/4 v0, 0x0

    const-string v1, "UACreateFailed"

    const-string v2, "ResipRegiMgr"

    if-nez p1, :cond_3

    .line 1116
    const-string v3, "failed to create UA. restart imsService."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1117
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->val$phoneId:I

    invoke-virtual {v2, v3, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1118
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 1119
    return-void

    .line 1122
    :cond_3
    iget v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->val$phoneId:I

    if-gez v3, :cond_4

    .line 1123
    const-string v3, "onCreated: Invalid phoneId"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1124
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->val$phoneId:I

    invoke-virtual {v2, v3, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1125
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 1126
    return-void

    .line 1129
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreated: UA handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1131
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 1134
    .local v0, "profile":Lcom/sec/ims/settings/ImsProfile;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    if-nez v1, :cond_5

    .line 1135
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    new-instance v3, Lcom/sec/internal/ims/imsservice/PaniGenerator;

    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iget-object v5, v5, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-direct {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/PaniGenerator;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/PdnController;)V

    iput-object v3, v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 1138
    :cond_5
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v1

    .line 1139
    .local v1, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 1140
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v3

    const/4 v4, 0x2

    if-lt v3, v4, :cond_6

    .line 1142
    iget v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->val$phoneId:I

    const-string/jumbo v4, "updating geolocation for UA Creation"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1143
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateGeolocation(Lcom/sec/internal/ims/gls/LocationInfo;)V

    .line 1146
    :cond_6
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iget-object v3, v3, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPdn()I

    move-result v4

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getOperator()Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->val$phoneId:I

    invoke-virtual {v3, v4, v5, v6}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->generate(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 1147
    .local v3, "pani":Ljava/lang/String;
    if-nez v3, :cond_7

    .line 1148
    iget v4, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->val$phoneId:I

    const-string v5, "onCreated: pani is null"

    invoke-static {v2, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1149
    return-void

    .line 1151
    :cond_7
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_9

    .line 1152
    const-string v4, ""

    .line 1153
    .local v4, "plani":Ljava/lang/String;
    const-string v5, "IEEE-802.11"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 1154
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iget-object v5, v5, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->val$phoneId:I

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v6, v0, v7}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getLastPani(ILcom/sec/ims/settings/ImsProfile;Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    .line 1155
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iget-object v5, v5, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->needCellInfoAge(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 1156
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iget-object v5, v5, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->val$phoneId:I

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getTimeInPlani(I)J

    move-result-wide v5

    invoke-virtual {p1, v5, v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateTimeInPlani(J)V

    .line 1159
    :cond_8
    invoke-virtual {p1, v3, v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->updatePani(Ljava/lang/String;Ljava/lang/String;)V

    .line 1162
    .end local v4    # "plani":Ljava/lang/String;
    :cond_9
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->isUicclessEmergency()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 1163
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 1165
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const/16 v4, 0x77

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v5

    const/4 v6, -0x1

    invoke-virtual {v2, v4, v5, v6}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 1166
    return-void

    .line 1169
    :cond_a
    const-string/jumbo v4, "trigger registration."

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1170
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->register()I

    .line 1172
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateCallwaitingStatus()V

    .line 1173
    return-void
.end method

.method public onDeregistered(Lcom/sec/internal/ims/imsservice/UserAgent;ZLcom/sec/ims/util/SipError;I)V
    .locals 3
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "isRequestedDeregi"    # Z
    .param p3, "error"    # Lcom/sec/ims/util/SipError;
    .param p4, "retryAfter"    # I

    .line 1184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDeregistered: UA handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " isRequestedDeregi "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " retryAfter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const/16 v1, 0x64

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeMessages(ILjava/lang/Object;)V

    .line 1188
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1189
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "error"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1190
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v1

    const-string/jumbo v2, "phoneId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1191
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v1

    const-string/jumbo v2, "profileId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1192
    const-string v1, "isRequestedDeregi"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1193
    const-string/jumbo v1, "retryAfter"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1194
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const/16 v2, 0x65

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 1195
    return-void
.end method

.method public onRefreshRegNotification(I)V
    .locals 3
    .param p1, "mHandle"    # I

    .line 1237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRefreshRegNotification : handle"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1238
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1239
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "mHandle"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1240
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const/16 v2, 0x8d

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 1241
    return-void
.end method

.method public onRegEventContactUriNotification(ILjava/util/List;)V
    .locals 3
    .param p1, "handle"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 1254
    .local p2, "contactUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegEventContactUriNotification: handle-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1255
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1256
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "handle"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1257
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v2, "contact_uri_list"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 1258
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const/16 v2, 0x32a

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 1259
    return-void
.end method

.method public onRegistered(Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 2
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistered: UA handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1178
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const/16 v1, 0x64

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 1179
    return-void
.end method

.method public onRegistrationError(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/SipError;I)V
    .locals 3
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "retryAfter"    # I

    .line 1199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: UA handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " errorCode "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " retryAfter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1202
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1203
    .local v0, "bundle":Landroid/os/Bundle;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v1

    const-string/jumbo v2, "phoneId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1204
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v1

    const-string/jumbo v2, "profileId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1205
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v1

    const-string v2, "handle"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1206
    const-string v1, "error"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1207
    const-string/jumbo v1, "retryAfter"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1208
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const/16 v2, 0x68

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 1209
    return-void
.end method

.method public onSubscribeError(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/SipError;)V
    .locals 3
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 1213
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onSubscribeError: UA handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " errorCode "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1216
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1217
    .local v0, "bundle":Landroid/os/Bundle;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v1

    const-string/jumbo v2, "phoneId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1218
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v1

    const-string/jumbo v2, "profileId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1219
    const-string v1, "error"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1220
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    const/16 v2, 0x6c

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 1221
    return-void
.end method

.method public onUpdatePani(Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 2
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1225
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1$1;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1$1;-><init>(Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1232
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1233
    return-void
.end method
