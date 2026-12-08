.class public final enum Lcom/sec/internal/ims/im/ImConfig$MessagingUX;
.super Ljava/lang/Enum;
.source "ImConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MessagingUX"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImConfig$MessagingUX;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

.field public static final enum INTEGRATED:Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

.field public static final enum SEAMLESS:Lcom/sec/internal/ims/im/ImConfig$MessagingUX;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 203
    new-instance v0, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    const/4 v1, 0x0

    const-string v2, "SEAMLESS"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;->SEAMLESS:Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    new-instance v0, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    const/4 v2, 0x1

    const-string v3, "INTEGRATED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;->INTEGRATED:Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    .line 202
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    sget-object v3, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;->SEAMLESS:Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;->INTEGRATED:Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;->$VALUES:[Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 202
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConfig$MessagingUX;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 202
    const-class v0, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImConfig$MessagingUX;
    .locals 1

    .line 202
    sget-object v0, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;->$VALUES:[Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImConfig$MessagingUX;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    return-object v0
.end method
