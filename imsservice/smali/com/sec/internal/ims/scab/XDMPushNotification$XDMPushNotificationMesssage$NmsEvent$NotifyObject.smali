.class Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;
.super Ljava/lang/Object;
.source "XDMPushNotification.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NotifyObject"
.end annotation


# instance fields
.field private message:Lcom/sec/internal/ims/scab/XDMPushNotification$Message;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;)Lcom/sec/internal/ims/scab/XDMPushNotification$Message;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;

    .line 152
    iget-object v0, p0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;->message:Lcom/sec/internal/ims/scab/XDMPushNotification$Message;

    return-object v0
.end method
