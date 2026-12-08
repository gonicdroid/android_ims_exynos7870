.class Lcom/sec/internal/ims/scab/XDMPushNotification$Message;
.super Ljava/lang/Object;
.source "XDMPushNotification.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/XDMPushNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Message"
.end annotation


# instance fields
.field private docResourceURL:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "docResourceURL"
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/scab/XDMPushNotification$Message;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/XDMPushNotification$Message;

    .line 158
    iget-object v0, p0, Lcom/sec/internal/ims/scab/XDMPushNotification$Message;->docResourceURL:Ljava/lang/String;

    return-object v0
.end method
