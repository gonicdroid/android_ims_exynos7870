.class public final enum Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
.super Ljava/lang/Enum;
.source "IMnoStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "StatusCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum DISPLAY_ERROR_CFS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum FALLBACK_TO_LEGACY_CFS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum FALLBACK_TO_SLM_FILE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum RETRY_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum RETRY_AFTER_REGI:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum RETRY_AFTER_SESSION:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum RETRY_IMMEDIATE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum RETRY_WITH_NEW_CONTACT_HEADER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

.field public static final enum SUCCESS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 37
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/4 v1, 0x0

    const-string v2, "DISPLAY_ERROR"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 38
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/4 v2, 0x1

    const-string v3, "DISPLAY_ERROR_CFS"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR_CFS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 39
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/4 v3, 0x2

    const-string v4, "FALLBACK_TO_LEGACY"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 40
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/4 v4, 0x3

    const-string v5, "FALLBACK_TO_LEGACY_CFS"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY_CFS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 41
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/4 v5, 0x4

    const-string v6, "FALLBACK_TO_SLM"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 42
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/4 v6, 0x5

    const-string v7, "FALLBACK_TO_SLM_FILE"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM_FILE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 43
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/4 v7, 0x6

    const-string v8, "NONE"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 44
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/4 v8, 0x7

    const-string v9, "NO_RETRY"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 45
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/16 v9, 0x8

    const-string v10, "RETRY_IMMEDIATE"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 46
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/16 v10, 0x9

    const-string v11, "RETRY_WITH_NEW_CONTACT_HEADER"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_WITH_NEW_CONTACT_HEADER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 47
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/16 v11, 0xa

    const-string v12, "RETRY_AFTER"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 48
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/16 v12, 0xb

    const-string v13, "RETRY_AFTER_SESSION"

    invoke-direct {v0, v13, v12}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER_SESSION:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 49
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/16 v13, 0xc

    const-string v14, "RETRY_AFTER_REGI"

    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER_REGI:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 50
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    const/16 v14, 0xd

    const-string v15, "SUCCESS"

    invoke-direct {v0, v15, v14}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->SUCCESS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 36
    const/16 v0, 0xe

    new-array v0, v0, [Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    sget-object v15, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v15, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR_CFS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY_CFS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM_FILE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_WITH_NEW_CONTACT_HEADER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER_SESSION:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER_REGI:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v13

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->SUCCESS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    aput-object v1, v0, v14

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->$VALUES:[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 36
    const-class v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    .locals 1

    .line 36
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->$VALUES:[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0
.end method
