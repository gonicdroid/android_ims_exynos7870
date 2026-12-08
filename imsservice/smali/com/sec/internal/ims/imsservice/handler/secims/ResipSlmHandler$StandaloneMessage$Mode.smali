.class public final enum Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;
.super Ljava/lang/Enum;
.source "ResipSlmHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

.field public static final enum LARGE_MESSAGE:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

.field public static final enum PAGER:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

.field public static final enum UNKOWN:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 188
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    const/4 v1, 0x0

    const-string v2, "UNKOWN"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->UNKOWN:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    .line 189
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    const/4 v2, 0x1

    const-string v3, "PAGER"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->PAGER:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    .line 190
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    const/4 v3, 0x2

    const-string v4, "LARGE_MESSAGE"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->LARGE_MESSAGE:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    .line 187
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->UNKOWN:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->PAGER:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->LARGE_MESSAGE:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->$VALUES:[Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 187
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 187
    const-class v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;
    .locals 1

    .line 187
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->$VALUES:[Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    return-object v0
.end method
