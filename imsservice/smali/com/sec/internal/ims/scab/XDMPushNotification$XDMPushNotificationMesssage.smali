.class public Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;
.super Ljava/lang/Object;
.source "XDMPushNotification.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/XDMPushNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "XDMPushNotificationMesssage"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;,
        Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;
    }
.end annotation


# instance fields
.field private nmsEventList:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;

    .line 127
    iget-object v0, p0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;->nmsEventList:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;

    return-object v0
.end method
