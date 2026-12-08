.class public Lcom/sec/internal/ims/scab/XDMPushNotification;
.super Ljava/lang/Object;
.source "XDMPushNotification.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;,
        Lcom/sec/internal/ims/scab/XDMPushNotification$Message;,
        Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;
    }
.end annotation


# static fields
.field public static final ATTRIBUTE:Ljava/lang/String; = "id"

.field private static final ATTRIBUTE_PATERN:Ljava/util/regex/Pattern;

.field public static final CONTACT_NODE_NAME:Ljava/lang/String; = "contact"

.field private static final COTNACT_PATERN:Ljava/util/regex/Pattern;

.field private static final FILE_NAME_PATERN:Ljava/util/regex/Pattern;

.field private static final IMPU_PATERN:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "XDMPushNotification"

.field private static final URL_PATERN:Ljava/util/regex/Pattern;

.field private static final XDM_PNS_SUB_TYPE:Ljava/lang/String; = "Doc Change"

.field private static final XDM_PNS_TYPE:Ljava/lang/String; = "Sync"


# instance fields
.field public mAction:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

.field public mContactId:Ljava/lang/String;

.field public mContactPosition:I

.field private mDocResourceURL:Ljava/lang/String;

.field public mFileName:Ljava/lang/String;

.field public mIMPU:Ljava/lang/String;

.field public mMSISDN:Ljava/lang/String;

.field public mMSISDNList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMessage:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    const-string v0, "(?:^|[\\W])((ht|f)tp(s?):\\/\\/|www\\.)(([\\w\\-]+\\.){1,}?([\\w\\-.~]+\\/?)*[\\p{Alnum}.,%_=?&#\\-+()\\[\\]\\*$~@!:/{};\']*)"

    const/16 v1, 0x2a

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification;->URL_PATERN:Ljava/util/regex/Pattern;

    .line 21
    const-string/jumbo v0, "sip:\\d+@[[\\w\\-]\\.]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification;->IMPU_PATERN:Ljava/util/regex/Pattern;

    .line 22
    const-string v0, "contact\\[\\d+\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification;->COTNACT_PATERN:Ljava/util/regex/Pattern;

    .line 23
    const-string v0, "[\\w\\-]+\\.xml"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification;->FILE_NAME_PATERN:Ljava/util/regex/Pattern;

    .line 24
    const-string v0, "\\[@id=\"\\w+\\d+\"\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification;->ATTRIBUTE_PATERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .param p1, "pnsType"    # Ljava/lang/String;
    .param p2, "pnsSubType"    # Ljava/lang/String;
    .param p4, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 41
    .local p3, "msisdnList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    sget-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->UNKNOWN:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    iput-object v0, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mAction:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    .line 42
    iput-object p4, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMessage:Ljava/lang/String;

    .line 43
    iput-object p3, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMSISDNList:Ljava/util/List;

    .line 45
    invoke-static {p1, p2}, Lcom/sec/internal/ims/scab/XDMPushNotification;->isXDMPushNotification(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 46
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/XDMPushNotification;->parseParams()V

    .line 48
    :cond_0
    return-void
.end method

.method public static isXDMPushNotification(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2
    .param p0, "pnsType"    # Ljava/lang/String;
    .param p1, "pnsSubType"    # Ljava/lang/String;

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isXDMPushNotification: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XDMPushNotification"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    const-string v0, "Sync"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Doc Change"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 57
    :cond_0
    const/4 v0, 0x1

    return v0

    .line 54
    :cond_1
    :goto_0
    const-string v0, "not XDM notification."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    const/4 v0, 0x0

    return v0
.end method

.method private parseParams()V
    .locals 10

    .line 61
    const-string v0, "XDMPushNotification"

    const-string/jumbo v1, "parseParams"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMessage:Ljava/lang/String;

    const-class v3, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;

    invoke-virtual {v1, v2, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;

    .line 65
    .local v1, "xdmPNM":Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;
    const/4 v2, 0x0

    if-eqz v1, :cond_5

    invoke-static {v1}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;->access$000(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-static {v1}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;->access$000(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;->access$100(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;)[Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 66
    invoke-static {v1}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;->access$000(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;->access$100(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;)[Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;

    move-result-object v3

    array-length v3, v3

    if-lez v3, :cond_5

    .line 67
    invoke-static {v1}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;->access$000(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;->access$100(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEventList;)[Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;

    move-result-object v3

    aget-object v3, v3, v2

    .line 68
    .local v3, "nmsEvent":Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;
    const/4 v4, 0x0

    .line 69
    .local v4, "url":Ljava/lang/String;
    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$200(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$200(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;->access$300(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;)Lcom/sec/internal/ims/scab/XDMPushNotification$Message;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 70
    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$200(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;->access$300(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$NotifyObject;)Lcom/sec/internal/ims/scab/XDMPushNotification$Message;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$Message;->access$400(Lcom/sec/internal/ims/scab/XDMPushNotification$Message;)Ljava/lang/String;

    move-result-object v4

    .line 71
    sget-object v5, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    iput-object v5, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mAction:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    goto :goto_0

    .line 72
    :cond_0
    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$500(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$AddedObject;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$500(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$AddedObject;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$AddedObject;->access$600(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$AddedObject;)Lcom/sec/internal/ims/scab/XDMPushNotification$Message;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 73
    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$500(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$AddedObject;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$AddedObject;->access$600(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$AddedObject;)Lcom/sec/internal/ims/scab/XDMPushNotification$Message;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$Message;->access$400(Lcom/sec/internal/ims/scab/XDMPushNotification$Message;)Ljava/lang/String;

    move-result-object v4

    .line 74
    sget-object v5, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ADD:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    iput-object v5, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mAction:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    goto :goto_0

    .line 75
    :cond_1
    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$700(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$ChangedObject;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$700(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$ChangedObject;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$ChangedObject;->access$800(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$ChangedObject;)Lcom/sec/internal/ims/scab/XDMPushNotification$Message;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 76
    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$700(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$ChangedObject;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$ChangedObject;->access$800(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$ChangedObject;)Lcom/sec/internal/ims/scab/XDMPushNotification$Message;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$Message;->access$400(Lcom/sec/internal/ims/scab/XDMPushNotification$Message;)Ljava/lang/String;

    move-result-object v4

    .line 77
    sget-object v5, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->MODIFY:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    iput-object v5, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mAction:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    goto :goto_0

    .line 78
    :cond_2
    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$900(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$900(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;->access$1000(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;)Lcom/sec/internal/ims/scab/XDMPushNotification$Message;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 79
    invoke-static {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;->access$900(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;->access$1000(Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent$DeletedObject;)Lcom/sec/internal/ims/scab/XDMPushNotification$Message;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$Message;->access$400(Lcom/sec/internal/ims/scab/XDMPushNotification$Message;)Ljava/lang/String;

    move-result-object v4

    .line 80
    sget-object v5, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->DELETE:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    iput-object v5, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mAction:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    .line 83
    :cond_3
    :goto_0
    if-eqz v4, :cond_4

    sget-object v5, Lcom/sec/internal/ims/scab/XDMPushNotification;->URL_PATERN:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 85
    :try_start_0
    const-string v5, "UTF-8"

    invoke-static {v4, v5}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mDocResourceURL:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 86
    :catch_0
    move-exception v5

    .line 87
    .local v5, "e":Ljava/io/UnsupportedEncodingException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "UnsupportedEncodingException: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/io/UnsupportedEncodingException;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    .end local v5    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_1
    goto :goto_2

    .line 90
    :cond_4
    const-string/jumbo v5, "url is not URL format."

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    .end local v3    # "nmsEvent":Lcom/sec/internal/ims/scab/XDMPushNotification$XDMPushNotificationMesssage$NmsEvent;
    .end local v4    # "url":Ljava/lang/String;
    :cond_5
    :goto_2
    iget-object v3, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mDocResourceURL:Ljava/lang/String;

    if-eqz v3, :cond_a

    .line 95
    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 96
    .local v3, "parts":[Ljava/lang/String;
    array-length v4, v3

    :goto_3
    if-ge v2, v4, :cond_a

    aget-object v5, v3, v2

    .line 97
    .local v5, "s":Ljava/lang/String;
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v6, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 98
    sget-object v6, Lcom/sec/internal/ims/scab/XDMPushNotification;->IMPU_PATERN:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 99
    iput-object v5, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mIMPU:Ljava/lang/String;

    .line 100
    iget-object v6, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mIMPU:Ljava/lang/String;

    iget-object v7, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMSISDN:Ljava/lang/String;

    const/16 v8, 0x3a

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    iget-object v8, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMSISDN:Ljava/lang/String;

    const/16 v9, 0x40

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMSISDN:Ljava/lang/String;

    goto :goto_5

    .line 101
    :cond_6
    sget-object v6, Lcom/sec/internal/ims/scab/XDMPushNotification;->FILE_NAME_PATERN:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_7

    .line 102
    iput-object v5, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mFileName:Ljava/lang/String;

    goto :goto_5

    .line 103
    :cond_7
    sget-object v6, Lcom/sec/internal/ims/scab/XDMPushNotification;->COTNACT_PATERN:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_8

    .line 104
    const-string v6, "["

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    const-string v7, "]"

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 106
    .local v6, "contactId":Ljava/lang/String;
    :try_start_1
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mContactPosition:I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 109
    goto :goto_4

    .line 107
    :catch_1
    move-exception v7

    .line 108
    .local v7, "e":Ljava/lang/NumberFormatException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "NumberFormatException: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/NumberFormatException;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 110
    .end local v6    # "contactId":Ljava/lang/String;
    .end local v7    # "e":Ljava/lang/NumberFormatException;
    :cond_8
    sget-object v6, Lcom/sec/internal/ims/scab/XDMPushNotification;->ATTRIBUTE_PATERN:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_9

    .line 111
    const-string v6, "\""

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mContactId:Ljava/lang/String;

    goto :goto_5

    .line 110
    :cond_9
    :goto_4
    nop

    .line 96
    .end local v5    # "s":Ljava/lang/String;
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_3

    .line 116
    .end local v3    # "parts":[Ljava/lang/String;
    :cond_a
    invoke-virtual {p0}, Lcom/sec/internal/ims/scab/XDMPushNotification;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "XDMPushNotification:[ action:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mAction:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", impu:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mIMPU:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", msisdn list:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMSISDNList:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mContactPosition:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mContactPosition:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mContactId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mContactId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", file name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mFileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", url:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/XDMPushNotification;->mDocResourceURL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
