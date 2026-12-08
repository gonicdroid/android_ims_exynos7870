.class public final enum Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;
.super Ljava/lang/Enum;
.source "CABServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "XdmResponseError"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum ALTERNATIVE_SERVICE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum BAD_GATEWAY:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum BAD_REQUEST:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum CONFLICT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum DOC_CREATED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum FORBIDDEN:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum GONE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum INTERNAL_SERVER_ERROR:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum LENGTH_REQUIRED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum METHOD_NOT_ALLOWED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum NOT_ACCEPTABLE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum NOT_FOUND:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum NOT_IMPLEMENT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum NOT_MODIFIED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum PRECONDITION_FAILED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum REQUEST_ENTITY_TOO_LARGE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum REQUEST_TIMEOUT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum REQUEST_URI_TOO_LARGE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum SERVER_TIMEOUT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum SERVER_UNAVAILABLE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum SUCCESS:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum UNAUTHORIZED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum UNSUPPORTED_MEDIA_TYPE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

.field public static final enum USE_PROXY:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;


# instance fields
.field public mErrorCode:I

.field public mErrorMessage:Ljava/lang/String;

.field public mStrategy:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 1614
    new-instance v6, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v5, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v1, "SUCCESS"

    const/4 v2, 0x0

    const/16 v3, 0xc8

    const-string v4, "OK"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->SUCCESS:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1615
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "DOC_CREATED"

    const/4 v9, 0x1

    const/16 v10, 0xc9

    const-string v11, "Created"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->DOC_CREATED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1616
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v2, "NOT_MODIFIED"

    const/4 v3, 0x2

    const/16 v4, 0x130

    const-string v5, "Not Modified"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->NOT_MODIFIED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1617
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "USE_PROXY"

    const/4 v9, 0x3

    const/16 v10, 0x131

    const-string v11, ""

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->USE_PROXY:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1618
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v2, "ALTERNATIVE_SERVICE"

    const/4 v3, 0x4

    const/16 v4, 0x17c

    const-string v5, ""

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->ALTERNATIVE_SERVICE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1619
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_DNS_LOOPKIP:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "BAD_REQUEST"

    const/4 v9, 0x5

    const/16 v10, 0x190

    const-string v11, "Unable to perform operation one resource."

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->BAD_REQUEST:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1621
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v2, "UNAUTHORIZED"

    const/4 v3, 0x6

    const/16 v4, 0x191

    const-string v5, ""

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->UNAUTHORIZED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1622
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_DNS_LOOPKIP:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "FORBIDDEN"

    const/4 v9, 0x7

    const/16 v10, 0x193

    const-string v11, "Unable to retrieve resouce."

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->FORBIDDEN:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1623
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v2, "NOT_FOUND"

    const/16 v3, 0x8

    const/16 v4, 0x194

    const-string v5, "Unable to retrieve resource."

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->NOT_FOUND:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1624
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "METHOD_NOT_ALLOWED"

    const/16 v9, 0x9

    const/16 v10, 0x195

    const-string v11, "Unable to retrieve resource."

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->METHOD_NOT_ALLOWED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1625
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v2, "NOT_ACCEPTABLE"

    const/16 v3, 0xa

    const/16 v4, 0x196

    const-string v5, ""

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->NOT_ACCEPTABLE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1626
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_DNS_LOOPKIP:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "REQUEST_TIMEOUT"

    const/16 v9, 0xb

    const/16 v10, 0x198

    const-string v11, "Resource time out."

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->REQUEST_TIMEOUT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1627
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v2, "CONFLICT"

    const/16 v3, 0xc

    const/16 v4, 0x199

    const-string v5, "Unknown conflict error."

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->CONFLICT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1628
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "GONE"

    const/16 v9, 0xd

    const/16 v10, 0x19a

    const-string v11, "Unable to retrieve resource."

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->GONE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1629
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v2, "LENGTH_REQUIRED"

    const/16 v3, 0xe

    const/16 v4, 0x19b

    const-string v5, ""

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->LENGTH_REQUIRED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1630
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "PRECONDITION_FAILED"

    const/16 v9, 0xf

    const/16 v10, 0x19c

    const-string v11, "Update Error"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->PRECONDITION_FAILED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1631
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v2, "REQUEST_ENTITY_TOO_LARGE"

    const/16 v3, 0x10

    const/16 v4, 0x19d

    const-string v5, "Address Book too large."

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->REQUEST_ENTITY_TOO_LARGE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1632
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "REQUEST_URI_TOO_LARGE"

    const/16 v9, 0x11

    const/16 v10, 0x19e

    const-string v11, "Address Book URI is too long."

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->REQUEST_URI_TOO_LARGE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1633
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v2, "UNSUPPORTED_MEDIA_TYPE"

    const/16 v3, 0x12

    const/16 v4, 0x19f

    const-string v5, "Unsupported Address Book Entry."

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->UNSUPPORTED_MEDIA_TYPE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1634
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_AFTER:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "INTERNAL_SERVER_ERROR"

    const/16 v9, 0x13

    const/16 v10, 0x1f4

    const-string v11, "Server error."

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->INTERNAL_SERVER_ERROR:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1635
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v2, "NOT_IMPLEMENT"

    const/16 v3, 0x14

    const/16 v4, 0x1f5

    const-string v5, "Not implemeted error."

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->NOT_IMPLEMENT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1636
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETYR_AFTER_WITH_NEW_DNS_ELSE_RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "BAD_GATEWAY"

    const/16 v9, 0x15

    const/16 v10, 0x1f6

    const-string v11, "Server error."

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->BAD_GATEWAY:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1638
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETYR_AFTER_WITH_NEW_DNS_ELSE_RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v2, "SERVER_UNAVAILABLE"

    const/16 v3, 0x16

    const/16 v4, 0x1f7

    const-string v5, "Server error."

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->SERVER_UNAVAILABLE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1640
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v12, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETYR_AFTER_WITH_NEW_DNS_ELSE_RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const-string v8, "SERVER_TIMEOUT"

    const/16 v9, 0x17

    const/16 v10, 0x1f8

    const-string v11, "Server error."

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;-><init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->SERVER_TIMEOUT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    .line 1613
    const/16 v0, 0x18

    new-array v0, v0, [Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->SUCCESS:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->DOC_CREATED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->NOT_MODIFIED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->USE_PROXY:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->ALTERNATIVE_SERVICE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->BAD_REQUEST:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->UNAUTHORIZED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->FORBIDDEN:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->NOT_FOUND:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->METHOD_NOT_ALLOWED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0x9

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->NOT_ACCEPTABLE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0xa

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->REQUEST_TIMEOUT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0xb

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->CONFLICT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0xc

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->GONE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->LENGTH_REQUIRED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->PRECONDITION_FAILED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->REQUEST_ENTITY_TOO_LARGE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->REQUEST_URI_TOO_LARGE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->UNSUPPORTED_MEDIA_TYPE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->INTERNAL_SERVER_ERROR:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->NOT_IMPLEMENT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->BAD_GATEWAY:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->SERVER_UNAVAILABLE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0x16

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->SERVER_TIMEOUT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    const/16 v2, 0x17

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->$VALUES:[Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;)V
    .locals 0
    .param p3, "code"    # I
    .param p4, "message"    # Ljava/lang/String;
    .param p5, "strategy"    # Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;",
            ")V"
        }
    .end annotation

    .line 1649
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1650
    iput p3, p0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->mErrorCode:I

    .line 1651
    iput-object p4, p0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->mErrorMessage:Ljava/lang/String;

    .line 1652
    iput-object p5, p0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->mStrategy:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    .line 1653
    return-void
.end method

.method public static getErrorStrategy(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;)Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .locals 8
    .param p0, "errorCode"    # I
    .param p1, "operation"    # Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    .line 1656
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    .line 1657
    .local v0, "result":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    invoke-static {}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->values()[Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_e

    aget-object v4, v1, v3

    .line 1658
    .local v4, "type":Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;
    iget v5, v4, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->mErrorCode:I

    if-ne v5, p0, :cond_d

    .line 1659
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->NOT_FOUND:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    iget v1, v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->mErrorCode:I

    const/4 v2, 0x5

    const/4 v3, 0x3

    const/4 v6, 0x2

    if-ne v5, v1, :cond_1

    .line 1660
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$8;->$SwitchMap$com$sec$internal$ims$scab$CABServiceModule$Operation:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->ordinal()I

    move-result v5

    aget v1, v1, v5

    if-eq v1, v6, :cond_0

    if-eq v1, v3, :cond_0

    const/4 v3, 0x4

    if-eq v1, v3, :cond_0

    if-eq v1, v2, :cond_0

    .line 1667
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1665
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1669
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->CONFLICT:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    iget v1, v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->mErrorCode:I

    const/4 v7, 0x1

    if-ne v5, v1, :cond_4

    .line 1670
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$8;->$SwitchMap$com$sec$internal$ims$scab$CABServiceModule$Operation:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->ordinal()I

    move-result v2

    aget v1, v1, v2

    if-eq v1, v7, :cond_3

    if-eq v1, v6, :cond_2

    if-eq v1, v3, :cond_2

    .line 1677
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1675
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1672
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1679
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->GONE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    iget v1, v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->mErrorCode:I

    if-ne v5, v1, :cond_6

    .line 1680
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$8;->$SwitchMap$com$sec$internal$ims$scab$CABServiceModule$Operation:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->ordinal()I

    move-result v3

    aget v1, v1, v3

    if-eq v1, v2, :cond_5

    .line 1684
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1682
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1686
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->PRECONDITION_FAILED:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    iget v1, v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->mErrorCode:I

    if-ne v5, v1, :cond_9

    .line 1687
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$8;->$SwitchMap$com$sec$internal$ims$scab$CABServiceModule$Operation:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->ordinal()I

    move-result v5

    aget v1, v1, v5

    if-eq v1, v7, :cond_8

    if-eq v1, v6, :cond_8

    if-eq v1, v3, :cond_8

    if-eq v1, v2, :cond_7

    .line 1695
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1693
    :cond_7
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1691
    :cond_8
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1697
    :cond_9
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->REQUEST_ENTITY_TOO_LARGE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    iget v1, v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->mErrorCode:I

    if-eq v5, v1, :cond_b

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->UNSUPPORTED_MEDIA_TYPE:Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    iget v1, v1, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->mErrorCode:I

    if-ne v5, v1, :cond_a

    goto :goto_1

    .line 1708
    :cond_a
    iget-object v1, v4, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->mStrategy:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1699
    :cond_b
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$8;->$SwitchMap$com$sec$internal$ims$scab$CABServiceModule$Operation:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->ordinal()I

    move-result v2

    aget v1, v1, v2

    if-eq v1, v7, :cond_c

    if-eq v1, v6, :cond_c

    if-eq v1, v3, :cond_c

    .line 1705
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1703
    :cond_c
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v1

    .line 1657
    .end local v4    # "type":Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;
    :cond_d
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 1713
    :cond_e
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1613
    const-class v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;
    .locals 1

    .line 1613
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->$VALUES:[Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;

    return-object v0
.end method
