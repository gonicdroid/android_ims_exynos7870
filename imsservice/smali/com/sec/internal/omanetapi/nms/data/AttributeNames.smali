.class public Lcom/sec/internal/omanetapi/nms/data/AttributeNames;
.super Ljava/lang/Object;
.source "AttributeNames.java"


# static fields
.field public static bcc:Ljava/lang/String;

.field public static cc:Ljava/lang/String;

.field public static content_location:Ljava/lang/String;

.field public static content_type:Ljava/lang/String;

.field public static date:Ljava/lang/String;

.field public static direction:Ljava/lang/String;

.field public static from:Ljava/lang/String;

.field public static message_context:Ljava/lang/String;

.field public static subject:Ljava/lang/String;

.field public static textcontent:Ljava/lang/String;

.field public static to:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    const-string v0, "Date"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->date:Ljava/lang/String;

    .line 9
    const-string v0, "Message-Context"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->message_context:Ljava/lang/String;

    .line 10
    const-string v0, "Direction"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->direction:Ljava/lang/String;

    .line 11
    const-string v0, "From"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->from:Ljava/lang/String;

    .line 12
    const-string v0, "To"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->to:Ljava/lang/String;

    .line 13
    const-string v0, "Cc"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->cc:Ljava/lang/String;

    .line 14
    const-string v0, "Bcc"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->bcc:Ljava/lang/String;

    .line 15
    const-string v0, "Subject"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->subject:Ljava/lang/String;

    .line 16
    const-string v0, "TextContent"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->textcontent:Ljava/lang/String;

    .line 17
    const-string v0, "Content-Type"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->content_type:Ljava/lang/String;

    .line 18
    const-string v0, "Content-Location"

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->content_location:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
