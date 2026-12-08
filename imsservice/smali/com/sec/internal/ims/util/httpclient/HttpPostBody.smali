.class public Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
.super Ljava/lang/Object;
.source "HttpPostBody.java"


# static fields
.field public static final CONTENT_DISPOSITION_ATTACHMENT:Ljava/lang/String; = "attachment"

.field public static final CONTENT_DISPOSITION_FORM_DATA:Ljava/lang/String; = "form-data"

.field public static final CONTENT_DISPOSITION_ICON:Ljava/lang/String; = "icon"

.field public static final CONTENT_TRANSFER_ENCODING_BASE64:Ljava/lang/String; = "base64"

.field public static final CONTENT_TYPE_APPLICATION_JSON:Ljava/lang/String; = "application/json"

.field public static final CONTENT_TYPE_DEFAULT:Ljava/lang/String; = "application/octet-stream"

.field public static final CONTENT_TYPE_MULTIPART:Ljava/lang/String; = "multipart/"

.field public static final CONTENT_TYPE_MULTIPART_FORMDATA:Ljava/lang/String; = "multipart/form-data"

.field public static final CONTENT_TYPE_MULTIPART_MIXED:Ljava/lang/String; = "multipart/mixed"

.field public static final CONTENT_TYPE_MULTIPART_RELATED:Ljava/lang/String; = "multipart/related"

.field public static final CONTENT_TYPE_TEXT_PLAIN:Ljava/lang/String; = "text/plain"

.field public static final CONTENT_TYPE_X_WWW_FORM_URLENCODED:Ljava/lang/String; = "application/x-www-form-urlencoded"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mBody:Ljava/lang/String;

.field private mBodySize:J

.field private mContentDisposition:Ljava/lang/String;

.field private mContentId:Ljava/lang/String;

.field private mContentTransferEncoding:Ljava/lang/String;

.field private mContentType:Ljava/lang/String;

.field private mData:[B

.field private mFile:Ljava/io/File;

.field private mFileIcon:Ljava/lang/String;

.field private mJSONBody:Lorg/json/JSONObject;

.field private mMultiparts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/util/httpclient/HttpPostBody;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const-class v0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 2
    .param p1, "file"    # Ljava/io/File;

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 64
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 66
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 68
    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2
    .param p1, "body"    # Ljava/lang/String;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 51
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 52
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 53
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .locals 5
    .param p1, "contentDisposition"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;
    .param p3, "file"    # Ljava/io/File;

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 129
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 130
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 131
    iput-object p2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 132
    iget-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 133
    iput-object p3, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 135
    iget-wide v1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 138
    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "contentDisposition"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;
    .param p3, "body"    # Ljava/lang/String;

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 92
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 93
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 95
    iput-object p2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 96
    iget-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 98
    iput-object p3, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 99
    iget-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 100
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 6
    .param p1, "contentDisposition"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/util/httpclient/HttpPostBody;",
            ">;)V"
        }
    .end annotation

    .line 140
    .local p3, "multipart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 141
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 142
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 143
    iput-object p2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 144
    iget-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 145
    iput-object p3, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 146
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    .line 147
    .local v1, "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    iget-wide v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getBodySize()J

    move-result-wide v4

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 148
    .end local v1    # "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    goto :goto_0

    .line 149
    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 5
    .param p1, "contentDisposition"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;
    .param p3, "data"    # [B

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 103
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 104
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 105
    iput-object p2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 106
    iget-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 107
    iput-object p3, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    if-eqz v0, :cond_0

    .line 109
    iget-wide v1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    array-length v0, v0

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 111
    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "contentDisposition"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;
    .param p3, "data"    # [B
    .param p4, "fileIcon"    # Ljava/lang/String;
    .param p5, "contentId"    # Ljava/lang/String;

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 114
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 116
    iput-object p2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 117
    iget-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 118
    iput-object p3, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    if-eqz v0, :cond_0

    .line 120
    iget-wide v1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    array-length v0, v0

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 122
    :cond_0
    iput-object p4, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 123
    iget-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 124
    iput-object p5, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 125
    iget-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 126
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/util/httpclient/HttpPostBody;",
            ">;)V"
        }
    .end annotation

    .line 77
    .local p1, "multipart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 78
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 79
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 80
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    .line 81
    .local v1, "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    iget-wide v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getBodySize()J

    move-result-wide v4

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 82
    .end local v1    # "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    goto :goto_0

    .line 84
    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 86
    .local p1, "postParameters":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 87
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->convertPrams(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 88
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 89
    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 2
    .param p1, "jsonBody"    # Lorg/json/JSONObject;

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 56
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 57
    if-eqz p1, :cond_0

    .line 58
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 60
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getFieldSize(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 61
    return-void
.end method

.method public constructor <init>([B)V
    .locals 2
    .param p1, "data"    # [B

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 71
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    .line 72
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    if-eqz v0, :cond_0

    .line 73
    array-length v0, v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    .line 75
    :cond_0
    return-void
.end method

.method private convertPrams(Ljava/util/Map;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 201
    .local p1, "parameters":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :try_start_0
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->convertPrams(Ljava/util/Map;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 202
    :catch_0
    move-exception v0

    .line 203
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "should not happen since it uses system default chatset."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 205
    const/4 v1, 0x0

    return-object v1
.end method

.method private convertPrams(Ljava/util/Map;Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 6
    .param p2, "charSet"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/nio/charset/Charset;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 211
    .local p1, "parameters":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v0, 0x1

    .line 212
    .local v0, "isFirstEntry":Z
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 213
    .local v1, "result":Ljava/lang/StringBuffer;
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 215
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v0, :cond_0

    .line 216
    const/4 v0, 0x0

    goto :goto_1

    .line 218
    :cond_0
    const-string v4, "&"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 221
    :goto_1
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 222
    const-string v4, "="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 223
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 224
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 225
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private getFieldSize(Ljava/lang/String;)I
    .locals 1
    .param p1, "field"    # Ljava/lang/String;

    .line 281
    if-eqz p1, :cond_0

    .line 282
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    return v0

    .line 284
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private makeIndent(I)Ljava/lang/String;
    .locals 4
    .param p1, "depth"    # I

    .line 273
    const-string v0, "    "

    .line 274
    .local v0, "indent":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    mul-int/lit8 v2, p1, 0x2

    if-ge v1, v2, :cond_0

    .line 275
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "    "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 274
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 277
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private toString(I)Ljava/lang/String;
    .locals 13
    .param p1, "depth"    # I

    .line 240
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->makeIndent(I)Ljava/lang/String;

    move-result-object v0

    .line 241
    .local v0, "indent":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "    "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 243
    .local v1, "indent2":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 244
    .local v2, "multiparts":Ljava/lang/StringBuffer;
    iget-object v3, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    if-nez v3, :cond_0

    .line 245
    const-string v3, "null"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 247
    :cond_0
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    .line 248
    .local v4, "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    add-int/lit8 v5, p1, 0x1

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 249
    .end local v4    # "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    goto :goto_0

    .line 252
    :cond_1
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    const-string v4, "]"

    const-string v5, "mMultiparts: "

    const-string v6, "mFile: "

    const-string v7, "mContentTransferEncoding: "

    const-string v8, "mContentType: "

    const-string v9, "mContentDisposition: "

    const-string v10, ")[\r\n"

    const-string v11, "HttpPostBody(depth"

    const-string v12, "\r\n"

    if-eqz v3, :cond_2

    .line 253
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "mBody: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 260
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "mFileIcon: "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "mContentId: "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "mData: length is "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    iget-object v7, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    if-eqz v7, :cond_3

    array-length v7, v7

    goto :goto_2

    :cond_3
    const/4 v7, 0x0

    :goto_2
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "mData: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    iget-object v7, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    if-eqz v7, :cond_4

    array-length v8, v7

    const/16 v9, 0x2000

    if-ge v8, v9, :cond_4

    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v7}, Ljava/lang/String;-><init>([B)V

    goto :goto_3

    :cond_4
    iget-object v8, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    :goto_3
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 260
    return-object v3
.end method


# virtual methods
.method public getBody()Ljava/lang/String;
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBody:Ljava/lang/String;

    return-object v0
.end method

.method public getBodySize()J
    .locals 2

    .line 152
    iget-wide v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mBodySize:J

    return-wide v0
.end method

.method public getContentDisposition()Ljava/lang/String;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentDisposition:Ljava/lang/String;

    return-object v0
.end method

.method public getContentId()Ljava/lang/String;
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentId:Ljava/lang/String;

    return-object v0
.end method

.method public getContentTransferEncoding()Ljava/lang/String;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public getContentType()Ljava/lang/String;
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentType:Ljava/lang/String;

    return-object v0
.end method

.method public getData()[B
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mData:[B

    return-object v0
.end method

.method public getFile()Ljava/io/File;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFile:Ljava/io/File;

    return-object v0
.end method

.method public getFileIcon()Ljava/lang/String;
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mFileIcon:Ljava/lang/String;

    return-object v0
.end method

.method public getJSONBody()Lorg/json/JSONObject;
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mJSONBody:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getMultiparts()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/util/httpclient/HttpPostBody;",
            ">;"
        }
    .end annotation

    .line 192
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mMultiparts:Ljava/util/List;

    return-object v0
.end method

.method public setContentTransferEncoding(Ljava/lang/String;)V
    .locals 0
    .param p1, "contentTransferEncoding"    # Ljava/lang/String;

    .line 196
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->mContentTransferEncoding:Ljava/lang/String;

    .line 197
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 231
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->toString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 232
    :catch_0
    move-exception v0

    .line 233
    .local v0, "e":Ljava/lang/OutOfMemoryError;
    invoke-virtual {v0}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 236
    .end local v0    # "e":Ljava/lang/OutOfMemoryError;
    const-string v0, ""

    return-object v0
.end method
