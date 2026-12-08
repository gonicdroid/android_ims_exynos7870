.class public final enum Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;
.super Ljava/lang/Enum;
.source "ImIncomingSessionEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ImSessionType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

.field public static final enum CONFERENCE:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

.field public static final enum SINGLE:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 59
    new-instance v0, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    const/4 v1, 0x0

    const-string v2, "SINGLE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;->SINGLE:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    .line 60
    new-instance v0, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    const/4 v2, 0x1

    const-string v3, "CONFERENCE"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;->CONFERENCE:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    .line 58
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    sget-object v3, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;->SINGLE:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;->CONFERENCE:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;->$VALUES:[Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 58
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 58
    const-class v0, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;
    .locals 1

    .line 58
    sget-object v0, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;->$VALUES:[Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    return-object v0
.end method
