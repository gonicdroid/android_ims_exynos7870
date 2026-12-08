.class final enum Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;
.super Ljava/lang/Enum;
.source "ResipVolteHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

.field public static final enum NET_INIT_NOTIFY:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

.field public static final enum NET_INIT_REQUEST:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

.field public static final enum RESPONSE_TO_USER_INIT:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 233
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    const/4 v1, 0x0

    const-string v2, "RESPONSE_TO_USER_INIT"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;->RESPONSE_TO_USER_INIT:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    .line 234
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    const/4 v2, 0x1

    const-string v3, "NET_INIT_REQUEST"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;->NET_INIT_REQUEST:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    .line 235
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    const/4 v3, 0x2

    const-string v4, "NET_INIT_NOTIFY"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;->NET_INIT_NOTIFY:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    .line 232
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;->RESPONSE_TO_USER_INIT:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;->NET_INIT_REQUEST:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;->NET_INIT_NOTIFY:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;->$VALUES:[Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 232
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 232
    const-class v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;
    .locals 1

    .line 232
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;->$VALUES:[Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived$Type;

    return-object v0
.end method
