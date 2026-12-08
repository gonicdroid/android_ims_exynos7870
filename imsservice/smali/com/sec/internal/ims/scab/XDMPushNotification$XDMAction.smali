.class public final enum Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;
.super Ljava/lang/Enum;
.source "XDMPushNotification.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/XDMPushNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "XDMAction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

.field public static final enum ADD:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

.field public static final enum DELETE:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

.field public static final enum FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

.field public static final enum MODIFY:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 164
    new-instance v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    const/4 v1, 0x0

    const-string v2, "FULL"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    .line 165
    new-instance v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    const/4 v2, 0x1

    const-string v3, "ADD"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ADD:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    .line 166
    new-instance v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    const/4 v3, 0x2

    const-string v4, "DELETE"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->DELETE:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    .line 167
    new-instance v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    const/4 v4, 0x3

    const-string v5, "MODIFY"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->MODIFY:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    .line 168
    new-instance v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    const/4 v5, 0x4

    const-string v6, "UNKNOWN"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->UNKNOWN:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    .line 163
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    sget-object v6, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    aput-object v6, v0, v1

    sget-object v1, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ADD:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->DELETE:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->MODIFY:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->UNKNOWN:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    aput-object v1, v0, v5

    sput-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->$VALUES:[Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 163
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 163
    const-class v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;
    .locals 1

    .line 163
    sget-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->$VALUES:[Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    return-object v0
.end method
