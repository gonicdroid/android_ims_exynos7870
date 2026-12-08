.class public final enum Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
.super Ljava/lang/Enum;
.source "HttpRequestParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Method"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

.field public static final enum DELETE:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

.field public static final enum GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

.field public static final enum HEAD:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

.field public static final enum OPTIONS:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

.field public static final enum POST:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

.field public static final enum PUT:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

.field public static final enum TRACE:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 20
    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const/4 v1, 0x0

    const-string v2, "GET"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const/4 v2, 0x1

    const-string v3, "POST"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->POST:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const/4 v3, 0x2

    const-string v4, "PUT"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->PUT:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const/4 v4, 0x3

    const-string v5, "DELETE"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->DELETE:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const/4 v5, 0x4

    const-string v6, "TRACE"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->TRACE:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const/4 v6, 0x5

    const-string v7, "HEAD"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->HEAD:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const/4 v7, 0x6

    const-string v8, "OPTIONS"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->OPTIONS:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    .line 19
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    sget-object v8, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    aput-object v8, v0, v1

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->POST:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->PUT:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->DELETE:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->TRACE:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->HEAD:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->OPTIONS:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    aput-object v1, v0, v7

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->$VALUES:[Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 19
    const-class v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    .locals 1

    .line 19
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->$VALUES:[Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    return-object v0
.end method
