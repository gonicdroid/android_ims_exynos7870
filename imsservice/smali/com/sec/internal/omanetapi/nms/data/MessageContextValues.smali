.class public Lcom/sec/internal/omanetapi/nms/data/MessageContextValues;
.super Ljava/lang/Object;
.source "MessageContextValues.java"


# static fields
.field public static faxMessage:Ljava/lang/String;

.field public static multiMediaMessage:Ljava/lang/String;

.field public static none:Ljava/lang/String;

.field public static pagerMessage:Ljava/lang/String;

.field public static textMessage:Ljava/lang/String;

.field public static videoMessage:Ljava/lang/String;

.field public static voiceMessage:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    const-string/jumbo v0, "voice-message"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/MessageContextValues;->voiceMessage:Ljava/lang/String;

    .line 9
    const-string/jumbo v0, "video-message"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/MessageContextValues;->videoMessage:Ljava/lang/String;

    .line 10
    const-string v0, "fax-message"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/MessageContextValues;->faxMessage:Ljava/lang/String;

    .line 11
    const-string/jumbo v0, "pager-message"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/MessageContextValues;->pagerMessage:Ljava/lang/String;

    .line 12
    const-string v0, "multimedia-message"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/MessageContextValues;->multiMediaMessage:Ljava/lang/String;

    .line 13
    const-string/jumbo v0, "text-message"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/MessageContextValues;->textMessage:Ljava/lang/String;

    .line 14
    const-string v0, "none"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/MessageContextValues;->none:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
