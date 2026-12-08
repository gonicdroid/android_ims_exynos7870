.class Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;
.super Ljava/lang/Object;
.source "XDMPushNotification.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DeletedObject"
.end annotation


# instance fields
.field private message:Lcom/sec/internal/ims/scab/XDMPushNotification$Message;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;)Lcom/sec/internal/ims/scab/XDMPushNotification$Message;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;->message:Lcom/sec/internal/ims/scab/XDMPushNotification$Message;

    return-object v0
.end method
