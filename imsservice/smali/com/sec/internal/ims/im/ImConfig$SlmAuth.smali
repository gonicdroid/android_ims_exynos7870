.class public final enum Lcom/sec/internal/ims/im/ImConfig$SlmAuth;
.super Ljava/lang/Enum;
.source "ImConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SlmAuth"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImConfig$SlmAuth;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

.field public static final enum DISABLED:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

.field public static final enum ENABLED:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

.field public static final enum RECEIVING_ONLY:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 207
    new-instance v0, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    const/4 v1, 0x0

    const-string v2, "DISABLED"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;->DISABLED:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    new-instance v0, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    const/4 v2, 0x1

    const-string v3, "ENABLED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;->ENABLED:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    new-instance v0, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    const/4 v3, 0x2

    const-string v4, "RECEIVING_ONLY"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;->RECEIVING_ONLY:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    .line 206
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    sget-object v4, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;->DISABLED:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;->ENABLED:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;->RECEIVING_ONLY:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;->$VALUES:[Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 206
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConfig$SlmAuth;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 206
    const-class v0, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImConfig$SlmAuth;
    .locals 1

    .line 206
    sget-object v0, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;->$VALUES:[Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImConfig$SlmAuth;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    return-object v0
.end method
