.class public final enum Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;
.super Ljava/lang/Enum;
.source "OptionsEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/OptionsEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OptionsFailureReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

.field public static final enum AUTOMATA_PRESENT:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

.field public static final enum DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

.field public static final enum ERROR:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

.field public static final enum FORBIDDEN_403:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

.field public static final enum INVALID_DATA:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

.field public static final enum REQUEST_TIMED_OUT:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

.field public static final enum USER_AVAILABLE_OFFLINE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

.field public static final enum USER_NOT_AVAILABLE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

.field public static final enum USER_NOT_REACHABLE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

.field public static final enum USER_NOT_REGISTERED:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 123
    new-instance v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    const/4 v1, 0x0

    const-string v2, "USER_NOT_AVAILABLE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_NOT_AVAILABLE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    .line 124
    new-instance v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    const/4 v2, 0x1

    const-string v3, "DOES_NOT_EXIST_ANYWHERE"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    .line 125
    new-instance v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    const/4 v3, 0x2

    const-string v4, "USER_NOT_REGISTERED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    .line 126
    new-instance v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    const/4 v4, 0x3

    const-string v5, "USER_NOT_REACHABLE"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_NOT_REACHABLE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    .line 127
    new-instance v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    const/4 v5, 0x4

    const-string v6, "FORBIDDEN_403"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->FORBIDDEN_403:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    .line 128
    new-instance v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    const/4 v6, 0x5

    const-string v7, "REQUEST_TIMED_OUT"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->REQUEST_TIMED_OUT:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    .line 129
    new-instance v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    const/4 v7, 0x6

    const-string v8, "AUTOMATA_PRESENT"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->AUTOMATA_PRESENT:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    .line 130
    new-instance v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    const/4 v8, 0x7

    const-string v9, "INVALID_DATA"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->INVALID_DATA:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    .line 133
    new-instance v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    const/16 v9, 0x8

    const-string v10, "USER_AVAILABLE_OFFLINE"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_AVAILABLE_OFFLINE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    .line 134
    new-instance v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    const/16 v10, 0x9

    const-string v11, "ERROR"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->ERROR:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    .line 122
    const/16 v0, 0xa

    new-array v0, v0, [Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    sget-object v11, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_NOT_AVAILABLE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    aput-object v11, v0, v1

    sget-object v1, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_NOT_REACHABLE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->FORBIDDEN_403:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->REQUEST_TIMED_OUT:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->AUTOMATA_PRESENT:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->INVALID_DATA:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_AVAILABLE_OFFLINE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->ERROR:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    aput-object v1, v0, v10

    sput-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->$VALUES:[Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 122
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 122
    const-class v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;
    .locals 1

    .line 122
    sget-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->$VALUES:[Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    return-object v0
.end method
