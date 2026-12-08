.class Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;
.super Ljava/lang/Object;
.source "XDMPushNotification.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NmsEvent"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;,
        Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;,
        Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$ChangedObject;,
        Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$AddedObject;
    }
.end annotation


# instance fields
.field private addedObject:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$AddedObject;

.field private changedObject:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$ChangedObject;

.field private deletedObject:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;

.field private notifyObject:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->notifyObject:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$AddedObject;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->addedObject:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$AddedObject;

    return-object v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$ChangedObject;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->changedObject:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$ChangedObject;

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->deletedObject:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;

    return-object v0
.end method
