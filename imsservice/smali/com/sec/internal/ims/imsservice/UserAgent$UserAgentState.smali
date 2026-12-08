.class public final enum Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;
.super Ljava/lang/Enum;
.source "UserAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/UserAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "UserAgentState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

.field public static final enum DEFAULT:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

.field public static final enum DEREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

.field public static final enum EMERGENCY:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

.field public static final enum INITIAL:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

.field public static final enum PROHIBITTED:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

.field public static final enum READY:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

.field public static final enum REGISTERED:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

.field public static final enum REGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

.field public static final enum REREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

.field public static final enum TERMINATING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 111
    new-instance v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    const/4 v1, 0x0

    const-string v2, "DEFAULT"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->DEFAULT:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    const/4 v2, 0x1

    const-string v3, "INITIAL"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->INITIAL:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    const/4 v3, 0x2

    const-string v4, "READY"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->READY:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    const/4 v4, 0x3

    const-string v5, "REGISTERING"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->REGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    const/4 v5, 0x4

    const-string v6, "REGISTERED"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->REGISTERED:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    const/4 v6, 0x5

    const-string v7, "REREGISTERING"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->REREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    const/4 v7, 0x6

    const-string v8, "DEREGISTERING"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    const/4 v8, 0x7

    const-string v9, "TERMINATING"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->TERMINATING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    .line 112
    new-instance v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    const/16 v9, 0x8

    const-string v10, "EMERGENCY"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->EMERGENCY:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    const/16 v10, 0x9

    const-string v11, "PROHIBITTED"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->PROHIBITTED:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    .line 110
    const/16 v0, 0xa

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    sget-object v11, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->DEFAULT:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    aput-object v11, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->INITIAL:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->READY:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->REGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->REGISTERED:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->REREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->TERMINATING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->EMERGENCY:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->PROHIBITTED:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    aput-object v1, v0, v10

    sput-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->$VALUES:[Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 110
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 110
    const-class v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;
    .locals 1

    .line 110
    sget-object v0, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->$VALUES:[Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    return-object v0
.end method
